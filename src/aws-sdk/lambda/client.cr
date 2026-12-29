require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Lambda
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("lambda", config, sdk_id: "Lambda")
    end

    # Deletes a Lambda Event Function. To delete a specific function
    # version, use the `Qualifier` parameter. Otherwise, all versions and
    # aliases are deleted. This doesn't require the user to have explicit
    # permissions for DeleteAlias.
    #
    # **Note:**
    #
    # A deleted Lambda function cannot be recovered. Ensure that you specify
    # the correct function name and version before deleting.
    #
    # To delete Lambda event source mappings that invoke a function, use
    # DeleteEventSourceMapping. For Amazon Web Services services and
    # resources that invoke your function directly, delete the trigger in
    # the service where you originally configured it.
    rest_operation delete_function, "DeleteFunction", ::AWS::Lambda::DeleteFunctionRequest, ::AWS::Lambda::DeleteFunctionResponse, "DELETE", "/2015-03-31/functions/{FunctionName}", path_shape: "DeleteFunctionRequest", decode: :response,
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Deletes the configuration for asynchronous invocation for a function,
    # version, or alias.
    #
    # To configure options for asynchronous invocation, use
    # PutFunctionEventInvokeConfig.
    rest_operation delete_function_event_invoke_config, "DeleteFunctionEventInvokeConfig", ::AWS::Lambda::DeleteFunctionEventInvokeConfigRequest, nil, "DELETE", "/2019-09-25/functions/{FunctionName}/event-invoke-config", return_type: Nil, path_shape: "DeleteFunctionEventInvokeConfigRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Deletes a [resource-based
    # policy](https://docs.aws.amazon.com/lambda/latest/dg/access-control-resource-based.html)
    # from a Lambda resource.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::Lambda::DeleteResourcePolicyRequest, nil, "DELETE", "/2026-07-09/resource-policy/{ResourceArn}", return_type: Nil, path_shape: "DeleteResourcePolicyRequest",
      errors: [InvalidParameterValueException, PreconditionFailedException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves details about your account's
    # [limits](https://docs.aws.amazon.com/lambda/latest/dg/limits.html) and
    # usage in an Amazon Web Services Region.
    rest_operation get_account_settings, "GetAccountSettings", ::AWS::Lambda::GetAccountSettingsRequest, ::AWS::Lambda::GetAccountSettingsResponse, "GET", "/2016-08-19/account-settings",
      errors: [InvalidParameterValueException, ServiceException, TooManyRequestsException]

    # Retrieves the configuration for asynchronous invocation for a
    # function, version, or alias.
    #
    # To configure options for asynchronous invocation, use
    # PutFunctionEventInvokeConfig.
    rest_operation get_function_event_invoke_config, "GetFunctionEventInvokeConfig", ::AWS::Lambda::GetFunctionEventInvokeConfigRequest, ::AWS::Lambda::FunctionEventInvokeConfig, "GET", "/2019-09-25/functions/{FunctionName}/event-invoke-config", path_shape: "GetFunctionEventInvokeConfigRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves the [resource-based
    # policy](https://docs.aws.amazon.com/lambda/latest/dg/access-control-resource-based.html)
    # attached to a Lambda resource.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::Lambda::GetResourcePolicyRequest, ::AWS::Lambda::GetResourcePolicyResponse, "GET", "/2026-07-09/resource-policy/{ResourceArn}", path_shape: "GetResourcePolicyRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves a list of configurations for asynchronous invocation for a
    # Lambda Event Function. To retrieve more configurations, use the
    # `Marker` parameter.
    #
    # To configure options for asynchronous invocation, use
    # PutFunctionEventInvokeConfig.
    rest_operation list_function_event_invoke_configs, "ListFunctionEventInvokeConfigs", ::AWS::Lambda::ListFunctionEventInvokeConfigsRequest, ::AWS::Lambda::ListFunctionEventInvokeConfigsResponse, "GET", "/2019-09-25/functions/{FunctionName}/event-invoke-config/list", path_shape: "ListFunctionEventInvokeConfigsRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns the
    # [tags](https://docs.aws.amazon.com/lambda/latest/dg/tagging.html) of a
    # function, event source mapping, code signing configuration, capacity
    # provider, network connector, customer-managed runtime, or layer. You
    # can also view function tags with GetFunction.
    rest_operation list_tags, "ListTags", ::AWS::Lambda::ListTagsRequest, ::AWS::Lambda::ListTagsResponse, "GET", "/2017-03-31/tags/{Resource}", path_shape: "ListTagsRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Configures options for [asynchronous
    # invocation](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async.html)
    # on a function, version, or alias. If a configuration already exists
    # for a function, version, or alias, this operation overwrites it. If
    # you exclude any settings, they are removed. To set one option without
    # affecting existing settings for other options, use
    # UpdateFunctionEventInvokeConfig.
    #
    # By default, Lambda retries an asynchronous invocation twice if the
    # function returns an error. It retains events in a queue for up to six
    # hours. When an event fails all processing attempts or stays in the
    # asynchronous invocation queue for too long, Lambda discards it. To
    # retain discarded events, configure a dead-letter queue with
    # UpdateFunctionConfiguration.
    #
    # To send an invocation record to a queue, topic, S3 bucket, function,
    # or event bus, specify a
    # [destination](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async.html#invocation-async-destinations).
    # You can configure separate destinations for successful invocations
    # (on-success) and events that fail all processing attempts
    # (on-failure). You can configure destinations in addition to or instead
    # of a dead-letter queue.
    #
    # **Note:**
    #
    # S3 buckets are supported only for on-failure destinations. To retain
    # records of successful invocations, use another destination type.
    rest_operation put_function_event_invoke_config, "PutFunctionEventInvokeConfig", ::AWS::Lambda::PutFunctionEventInvokeConfigRequest, ::AWS::Lambda::FunctionEventInvokeConfig, "PUT", "/2019-09-25/functions/{FunctionName}/event-invoke-config", path_shape: "PutFunctionEventInvokeConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Adds a [resource-based
    # policy](https://docs.aws.amazon.com/lambda/latest/dg/access-control-resource-based.html)
    # to a Lambda resource. Resource-based policies grant access to other
    # [Amazon Web Services
    # accounts](https://docs.aws.amazon.com/lambda/latest/dg/permissions-function-cross-account.html),
    # [organizations](https://docs.aws.amazon.com/lambda/latest/dg/permissions-function-organization.html),
    # or
    # [services](https://docs.aws.amazon.com/lambda/latest/dg/permissions-function-services.html).
    # Resource-based policies apply to a single Lambda resource (for
    # example, a function, function version, or function alias).
    #
    # **Important:**
    #
    # This operation replaces any existing policy on the Lambda resource. If
    # you previously added permissions using the AddPermission operation,
    # the new policy overwrites those permissions.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::Lambda::PutResourcePolicyRequest, ::AWS::Lambda::PutResourcePolicyResponse, "PUT", "/2026-07-09/resource-policy/{ResourceArn}", path_shape: "PutResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, PolicyLengthExceededException, PreconditionFailedException, PublicPolicyException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Sends a failure response for a callback operation in a durable
    # execution. Use this API when an external system cannot complete a
    # callback operation successfully.
    rest_operation send_durable_execution_callback_failure, "SendDurableExecutionCallbackFailure", ::AWS::Lambda::SendDurableExecutionCallbackFailureRequest, ::AWS::Lambda::SendDurableExecutionCallbackFailureResponse, "POST", "/2025-12-01/durable-execution-callbacks/{CallbackId}/fail", path_shape: "SendDurableExecutionCallbackFailureRequest",
      body: (input.error.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [CallbackTimeoutException, InvalidParameterValueException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Sends a heartbeat signal for a long-running callback operation to
    # prevent timeout. Use this API to extend the callback timeout period
    # while the external operation is still in progress.
    rest_operation send_durable_execution_callback_heartbeat, "SendDurableExecutionCallbackHeartbeat", ::AWS::Lambda::SendDurableExecutionCallbackHeartbeatRequest, ::AWS::Lambda::SendDurableExecutionCallbackHeartbeatResponse, "POST", "/2025-12-01/durable-execution-callbacks/{CallbackId}/heartbeat", path_shape: "SendDurableExecutionCallbackHeartbeatRequest",
      errors: [CallbackTimeoutException, InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Sends a successful completion response for a callback operation in a
    # durable execution. Use this API when an external system has
    # successfully completed a callback operation.
    rest_operation send_durable_execution_callback_success, "SendDurableExecutionCallbackSuccess", ::AWS::Lambda::SendDurableExecutionCallbackSuccessRequest, ::AWS::Lambda::SendDurableExecutionCallbackSuccessResponse, "POST", "/2025-12-01/durable-execution-callbacks/{CallbackId}/succeed", path_shape: "SendDurableExecutionCallbackSuccessRequest",
      body: input.result, content_type: "application/octet-stream",
      errors: [CallbackTimeoutException, InvalidParameterValueException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Adds [tags](https://docs.aws.amazon.com/lambda/latest/dg/tagging.html)
    # to a function, event source mapping, code signing configuration,
    # capacity provider, network connector, customer-managed runtime, or
    # layer.
    rest_operation tag_resource, "TagResource", ::AWS::Lambda::TagResourceRequest, nil, "POST", "/2017-03-31/tags/{Resource}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Removes
    # [tags](https://docs.aws.amazon.com/lambda/latest/dg/tagging.html) from
    # a function, event source mapping, code signing configuration, capacity
    # provider, network connector, customer-managed runtime, or layer.
    rest_operation untag_resource, "UntagResource", ::AWS::Lambda::UntagResourceRequest, nil, "DELETE", "/2017-03-31/tags/{Resource}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates the configuration for asynchronous invocation for a function,
    # version, or alias.
    #
    # To configure options for asynchronous invocation, use
    # PutFunctionEventInvokeConfig.
    rest_operation update_function_event_invoke_config, "UpdateFunctionEventInvokeConfig", ::AWS::Lambda::UpdateFunctionEventInvokeConfigRequest, ::AWS::Lambda::FunctionEventInvokeConfig, "POST", "/2019-09-25/functions/{FunctionName}/event-invoke-config", path_shape: "UpdateFunctionEventInvokeConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves information about a specific capacity provider, including
    # its configuration, state, and associated resources.
    rest_operation get_capacity_provider, "GetCapacityProvider", ::AWS::Lambda::GetCapacityProviderRequest, ::AWS::Lambda::GetCapacityProviderResponse, "GET", "/2025-11-30/capacity-providers/{CapacityProviderName}", path_shape: "GetCapacityProviderRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates the configuration of an existing capacity provider.
    rest_operation update_capacity_provider, "UpdateCapacityProvider", ::AWS::Lambda::UpdateCapacityProviderRequest, ::AWS::Lambda::UpdateCapacityProviderResponse, "PUT", "/2025-11-30/capacity-providers/{CapacityProviderName}", path_shape: "UpdateCapacityProviderRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Deletes a capacity provider. You cannot delete a capacity provider
    # that is currently being used by Lambda functions.
    rest_operation delete_capacity_provider, "DeleteCapacityProvider", ::AWS::Lambda::DeleteCapacityProviderRequest, ::AWS::Lambda::DeleteCapacityProviderResponse, "DELETE", "/2025-11-30/capacity-providers/{CapacityProviderName}", path_shape: "DeleteCapacityProviderRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates a capacity provider that manages compute resources for Lambda
    # Event Functions
    rest_operation create_capacity_provider, "CreateCapacityProvider", ::AWS::Lambda::CreateCapacityProviderRequest, ::AWS::Lambda::CreateCapacityProviderResponse, "POST", "/2025-11-30/capacity-providers",
      body: input.to_json, content_type: "application/json",
      errors: [CapacityProviderLimitExceededException, InvalidParameterValueException, ResourceConflictException, ServiceException, TooManyRequestsException]

    # Returns a list of capacity providers in your account.
    rest_operation list_capacity_providers, "ListCapacityProviders", ::AWS::Lambda::ListCapacityProvidersRequest, ::AWS::Lambda::ListCapacityProvidersResponse, "GET", "/2025-11-30/capacity-providers",
      errors: [InvalidParameterValueException, ServiceException, TooManyRequestsException]

    # Returns a list of function versions that are configured to use a
    # specific capacity provider.
    rest_operation list_function_versions_by_capacity_provider, "ListFunctionVersionsByCapacityProvider", ::AWS::Lambda::ListFunctionVersionsByCapacityProviderRequest, ::AWS::Lambda::ListFunctionVersionsByCapacityProviderResponse, "GET", "/2025-11-30/capacity-providers/{CapacityProviderName}/function-versions", path_shape: "ListFunctionVersionsByCapacityProviderRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates a code signing configuration. A [code signing
    # configuration](https://docs.aws.amazon.com/lambda/latest/dg/configuration-codesigning.html)
    # defines a list of allowed signing profiles and defines the
    # code-signing validation policy (action to be taken if deployment
    # validation checks fail).
    rest_operation create_code_signing_config, "CreateCodeSigningConfig", ::AWS::Lambda::CreateCodeSigningConfigRequest, ::AWS::Lambda::CreateCodeSigningConfigResponse, "POST", "/2020-04-22/code-signing-configs",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ServiceException]

    # Returns a list of [code signing
    # configurations](https://docs.aws.amazon.com/lambda/latest/dg/configuring-codesigning.html).
    # A request returns up to 10,000 configurations per call. You can use
    # the `MaxItems` parameter to return fewer configurations per call.
    rest_operation list_code_signing_configs, "ListCodeSigningConfigs", ::AWS::Lambda::ListCodeSigningConfigsRequest, ::AWS::Lambda::ListCodeSigningConfigsResponse, "GET", "/2020-04-22/code-signing-configs",
      errors: [InvalidParameterValueException, ServiceException]

    # Deletes the code signing configuration. You can delete the code
    # signing configuration only if no function is using it.
    rest_operation delete_code_signing_config, "DeleteCodeSigningConfig", ::AWS::Lambda::DeleteCodeSigningConfigRequest, ::AWS::Lambda::DeleteCodeSigningConfigResponse, "DELETE", "/2020-04-22/code-signing-configs/{CodeSigningConfigArn}", path_shape: "DeleteCodeSigningConfigRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException]

    # Returns information about the specified code signing configuration.
    rest_operation get_code_signing_config, "GetCodeSigningConfig", ::AWS::Lambda::GetCodeSigningConfigRequest, ::AWS::Lambda::GetCodeSigningConfigResponse, "GET", "/2020-04-22/code-signing-configs/{CodeSigningConfigArn}", path_shape: "GetCodeSigningConfigRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException]

    # List the functions that use the specified code signing configuration.
    # You can use this method prior to deleting a code signing
    # configuration, to verify that no functions are using it.
    rest_operation list_functions_by_code_signing_config, "ListFunctionsByCodeSigningConfig", ::AWS::Lambda::ListFunctionsByCodeSigningConfigRequest, ::AWS::Lambda::ListFunctionsByCodeSigningConfigResponse, "GET", "/2020-04-22/code-signing-configs/{CodeSigningConfigArn}/functions", path_shape: "ListFunctionsByCodeSigningConfigRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException]

    # Update the code signing configuration. Changes to the code signing
    # configuration take effect the next time a user tries to deploy a code
    # package to the function.
    rest_operation update_code_signing_config, "UpdateCodeSigningConfig", ::AWS::Lambda::UpdateCodeSigningConfigRequest, ::AWS::Lambda::UpdateCodeSigningConfigResponse, "PUT", "/2020-04-22/code-signing-configs/{CodeSigningConfigArn}", path_shape: "UpdateCodeSigningConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException]

    # Retrieves detailed information about a specific [durable
    # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html),
    # including its current status, input payload, result or error
    # information, and execution metadata such as start time and usage
    # statistics.
    rest_operation get_durable_execution, "GetDurableExecution", ::AWS::Lambda::GetDurableExecutionRequest, ::AWS::Lambda::GetDurableExecutionResponse, "GET", "/2025-12-01/durable-executions/{DurableExecutionArn}", path_shape: "GetDurableExecutionRequest",
      errors: [InvalidParameterValueException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Saves the progress of a [durable
    # function](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html)
    # execution during runtime. This API is used by the Lambda durable
    # functions SDK to checkpoint completed steps and schedule asynchronous
    # operations. You typically don't need to call this API directly as the
    # SDK handles checkpointing automatically.
    #
    # Each checkpoint operation consumes the current checkpoint token and
    # returns a new one for the next checkpoint. This ensures that
    # checkpoints are applied in the correct order and prevents duplicate or
    # out-of-order state updates.
    rest_operation checkpoint_durable_execution, "CheckpointDurableExecution", ::AWS::Lambda::CheckpointDurableExecutionRequest, ::AWS::Lambda::CheckpointDurableExecutionResponse, "POST", "/2025-12-01/durable-executions/{DurableExecutionArn}/checkpoint", path_shape: "CheckpointDurableExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes a completed Lambda [durable
    # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html)
    # and its data. The execution must be in a terminal state (`SUCCEEDED`,
    # `FAILED`, `STOPPED`, or `TIMED_OUT`). Otherwise, this operation
    # returns a `ResourceConflictException`.
    #
    # The execution has `DELETING` status until the deletion finishes. For
    # more information, see [Deleting durable
    # executions](https://docs.aws.amazon.com/lambda/latest/dg/durable-delete.html).
    rest_operation delete_durable_execution, "DeleteDurableExecution", ::AWS::Lambda::DeleteDurableExecutionRequest, ::AWS::Lambda::DeleteDurableExecutionResponse, "DELETE", "/2025-12-01/durable-executions/{DurableExecutionArn}", path_shape: "DeleteDurableExecutionRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves the execution history for a [durable
    # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html),
    # showing all the steps, callbacks, and events that occurred during the
    # execution. This provides a detailed audit trail of the execution's
    # progress over time.
    #
    # The history is available while the execution is running and for a
    # retention period after it completes (1-90 days, default 30 days). You
    # can control whether to include execution data such as step results and
    # callback payloads.
    rest_operation get_durable_execution_history, "GetDurableExecutionHistory", ::AWS::Lambda::GetDurableExecutionHistoryRequest, ::AWS::Lambda::GetDurableExecutionHistoryResponse, "GET", "/2025-12-01/durable-executions/{DurableExecutionArn}/history", path_shape: "GetDurableExecutionHistoryRequest",
      errors: [InvalidParameterValueException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Retrieves the current execution state required for the replay process
    # during [durable
    # function](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html)
    # execution. This API is used by the Lambda durable functions SDK to get
    # state information needed for replay. You typically don't need to call
    # this API directly as the SDK handles state management automatically.
    #
    # The response contains operations ordered by start sequence number in
    # ascending order. Completed operations with children don't include
    # child operation details since they don't need to be replayed.
    rest_operation get_durable_execution_state, "GetDurableExecutionState", ::AWS::Lambda::GetDurableExecutionStateRequest, ::AWS::Lambda::GetDurableExecutionStateResponse, "GET", "/2025-12-01/durable-executions/{DurableExecutionArn}/state", path_shape: "GetDurableExecutionStateRequest",
      errors: [InvalidParameterValueException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Pauses a running [durable
    # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html).
    # While an execution is paused, Lambda doesn't invoke your function, but
    # pending operations such as waits and callbacks continue to complete.
    #
    # If an invocation is in progress, the execution status changes to
    # `PAUSING` until the invocation reaches its next checkpoint, and then
    # changes to `PAUSED`. This operation returns a successful response
    # while the execution status is still `RUNNING`, and the status changes
    # when Lambda processes the request. For more information about pausing
    # executions, see [Pausing and resuming durable
    # executions](https://docs.aws.amazon.com/lambda/latest/dg/durable-pause-resume.html).
    rest_operation pause_durable_execution, "PauseDurableExecution", ::AWS::Lambda::PauseDurableExecutionRequest, ::AWS::Lambda::PauseDurableExecutionResponse, "POST", "/2025-12-01/durable-executions/{DurableExecutionArn}/pause", path_shape: "PauseDurableExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ResourceConflictException, ResourceNotFoundException, ServiceException, ServiceQuotaExceededException, TooManyRequestsException],
      idempotency_token: true

    # Resumes a paused [durable
    # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html).
    # If the pause interrupted an invocation, or an operation completed
    # while the execution was paused, Lambda invokes your function.
    # Otherwise, the execution continues to wait for its pending operations.
    #
    # If the execution status is `PAUSING`, this operation cancels the
    # pause, and the in-progress invocation continues. This operation
    # returns a successful response while the execution status is still
    # `PAUSED` or `PAUSING`, and the status changes to `RUNNING` when Lambda
    # processes the request. For more information about resuming executions,
    # see [Pausing and resuming durable
    # executions](https://docs.aws.amazon.com/lambda/latest/dg/durable-pause-resume.html).
    rest_operation resume_durable_execution, "ResumeDurableExecution", ::AWS::Lambda::ResumeDurableExecutionRequest, ::AWS::Lambda::ResumeDurableExecutionResponse, "POST", "/2025-12-01/durable-executions/{DurableExecutionArn}/resume", path_shape: "ResumeDurableExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      idempotency_token: true

    # Stops a running or paused [durable
    # execution](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html).
    # The execution transitions to STOPPED status and cannot be resumed. Any
    # in-progress operations are terminated.
    rest_operation stop_durable_execution, "StopDurableExecution", ::AWS::Lambda::StopDurableExecutionRequest, ::AWS::Lambda::StopDurableExecutionResponse, "POST", "/2025-12-01/durable-executions/{DurableExecutionArn}/stop", path_shape: "StopDurableExecutionRequest",
      body: (input.error.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InvalidParameterValueException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates a mapping between an event source and an Lambda Event
    # Function. Lambda reads items from the event source and invokes the
    # function.
    #
    # For details about how to configure different event sources, see the
    # following topics.
    #
    # - [Amazon DynamoDB
    #   Streams](https://docs.aws.amazon.com/lambda/latest/dg/with-ddb.html#services-dynamodb-eventsourcemapping)
    # - [Amazon
    #   Kinesis](https://docs.aws.amazon.com/lambda/latest/dg/with-kinesis.html#services-kinesis-eventsourcemapping)
    # - [Amazon
    #   SQS](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html#events-sqs-eventsource)
    # - [Amazon MQ and
    #   RabbitMQ](https://docs.aws.amazon.com/lambda/latest/dg/with-mq.html#services-mq-eventsourcemapping)
    # - [Amazon
    #   MSK](https://docs.aws.amazon.com/lambda/latest/dg/with-msk.html)
    # - [Apache
    #   Kafka](https://docs.aws.amazon.com/lambda/latest/dg/kafka-smaa.html)
    # - [Amazon
    #   DocumentDB](https://docs.aws.amazon.com/lambda/latest/dg/with-documentdb.html)
    #
    # The following error handling options are available for stream sources
    # (DynamoDB, Kinesis, Amazon MSK, and self-managed Apache Kafka):
    #
    # - `BisectBatchOnFunctionError` – If the function returns an error,
    #   split the batch in two and retry.
    # - `MaximumRecordAgeInSeconds` – Discard records older than the
    #   specified age. The default value is infinite (-1). When set to
    #   infinite (-1), failed records are retried until the record expires
    # - `MaximumRetryAttempts` – Discard records after the specified
    #   number of retries. The default value is infinite (-1). When set to
    #   infinite (-1), failed records are retried until the record expires.
    # - `OnFailure` – Send discarded records to an Amazon SQS queue,
    #   Amazon SNS topic, Kafka topic, or Amazon S3 bucket. For more
    #   information, see [Adding a
    #   destination](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async-retain-records.html#invocation-async-destinations).
    #
    # The following option is available only for DynamoDB and Kinesis event
    # sources:
    #
    # - `ParallelizationFactor` – Process multiple batches from each shard
    #   concurrently.
    #
    # For information about which configuration parameters apply to each
    # event source, see the following topics.
    #
    # - [Amazon DynamoDB
    #   Streams](https://docs.aws.amazon.com/lambda/latest/dg/with-ddb.html#services-ddb-params)
    # - [Amazon
    #   Kinesis](https://docs.aws.amazon.com/lambda/latest/dg/with-kinesis.html#services-kinesis-params)
    # - [Amazon
    #   SQS](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html#services-sqs-params)
    # - [Amazon MQ and
    #   RabbitMQ](https://docs.aws.amazon.com/lambda/latest/dg/with-mq.html#services-mq-params)
    # - [Amazon
    #   MSK](https://docs.aws.amazon.com/lambda/latest/dg/with-msk.html#services-msk-parms)
    # - [Apache
    #   Kafka](https://docs.aws.amazon.com/lambda/latest/dg/with-kafka.html#services-kafka-parms)
    # - [Amazon
    #   DocumentDB](https://docs.aws.amazon.com/lambda/latest/dg/with-documentdb.html#docdb-configuration)
    rest_operation create_event_source_mapping, "CreateEventSourceMapping", ::AWS::Lambda::CreateEventSourceMappingRequest, ::AWS::Lambda::EventSourceMappingConfiguration, "POST", "/2015-03-31/event-source-mappings",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns details about an event source mapping. You can get the
    # identifier of a mapping from the output of ListEventSourceMappings.
    rest_operation get_event_source_mapping, "GetEventSourceMapping", ::AWS::Lambda::GetEventSourceMappingRequest, ::AWS::Lambda::EventSourceMappingConfiguration, "GET", "/2015-03-31/event-source-mappings/{UUID}", path_shape: "GetEventSourceMappingRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates an event source mapping. You can change the function that
    # Lambda invokes, or pause invocation and resume later from the same
    # location.
    #
    # For details about how to configure different event sources, see the
    # following topics.
    #
    # - [Amazon DynamoDB
    #   Streams](https://docs.aws.amazon.com/lambda/latest/dg/with-ddb.html#services-dynamodb-eventsourcemapping)
    # - [Amazon
    #   Kinesis](https://docs.aws.amazon.com/lambda/latest/dg/with-kinesis.html#services-kinesis-eventsourcemapping)
    # - [Amazon
    #   SQS](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html#events-sqs-eventsource)
    # - [Amazon MQ and
    #   RabbitMQ](https://docs.aws.amazon.com/lambda/latest/dg/with-mq.html#services-mq-eventsourcemapping)
    # - [Amazon
    #   MSK](https://docs.aws.amazon.com/lambda/latest/dg/with-msk.html)
    # - [Apache
    #   Kafka](https://docs.aws.amazon.com/lambda/latest/dg/kafka-smaa.html)
    # - [Amazon
    #   DocumentDB](https://docs.aws.amazon.com/lambda/latest/dg/with-documentdb.html)
    #
    # The following error handling options are available for stream sources
    # (DynamoDB, Kinesis, Amazon MSK, and self-managed Apache Kafka):
    #
    # - `BisectBatchOnFunctionError` – If the function returns an error,
    #   split the batch in two and retry.
    # - `MaximumRecordAgeInSeconds` – Discard records older than the
    #   specified age. The default value is infinite (-1). When set to
    #   infinite (-1), failed records are retried until the record expires
    # - `MaximumRetryAttempts` – Discard records after the specified
    #   number of retries. The default value is infinite (-1). When set to
    #   infinite (-1), failed records are retried until the record expires.
    # - `OnFailure` – Send discarded records to an Amazon SQS queue,
    #   Amazon SNS topic, Kafka topic, or Amazon S3 bucket. For more
    #   information, see [Adding a
    #   destination](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async-retain-records.html#invocation-async-destinations).
    #
    # The following option is available only for DynamoDB and Kinesis event
    # sources:
    #
    # - `ParallelizationFactor` – Process multiple batches from each shard
    #   concurrently.
    #
    # For information about which configuration parameters apply to each
    # event source, see the following topics.
    #
    # - [Amazon DynamoDB
    #   Streams](https://docs.aws.amazon.com/lambda/latest/dg/with-ddb.html#services-ddb-params)
    # - [Amazon
    #   Kinesis](https://docs.aws.amazon.com/lambda/latest/dg/with-kinesis.html#services-kinesis-params)
    # - [Amazon
    #   SQS](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html#services-sqs-params)
    # - [Amazon MQ and
    #   RabbitMQ](https://docs.aws.amazon.com/lambda/latest/dg/with-mq.html#services-mq-params)
    # - [Amazon
    #   MSK](https://docs.aws.amazon.com/lambda/latest/dg/with-msk.html#services-msk-parms)
    # - [Apache
    #   Kafka](https://docs.aws.amazon.com/lambda/latest/dg/with-kafka.html#services-kafka-parms)
    # - [Amazon
    #   DocumentDB](https://docs.aws.amazon.com/lambda/latest/dg/with-documentdb.html#docdb-configuration)
    rest_operation update_event_source_mapping, "UpdateEventSourceMapping", ::AWS::Lambda::UpdateEventSourceMappingRequest, ::AWS::Lambda::EventSourceMappingConfiguration, "PUT", "/2015-03-31/event-source-mappings/{UUID}", path_shape: "UpdateEventSourceMappingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceInUseException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Deletes an [event source
    # mapping](https://docs.aws.amazon.com/lambda/latest/dg/intro-invocation-modes.html).
    # You can get the identifier of a mapping from the output of
    # ListEventSourceMappings.
    #
    # When you delete an event source mapping, it enters a `Deleting` state
    # and might not be completely deleted for several seconds.
    rest_operation delete_event_source_mapping, "DeleteEventSourceMapping", ::AWS::Lambda::DeleteEventSourceMappingRequest, ::AWS::Lambda::EventSourceMappingConfiguration, "DELETE", "/2015-03-31/event-source-mappings/{UUID}", path_shape: "DeleteEventSourceMappingRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceInUseException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Lists event source mappings. Specify an `EventSourceArn` to show only
    # event source mappings for a single event source.
    rest_operation list_event_source_mappings, "ListEventSourceMappings", ::AWS::Lambda::ListEventSourceMappingsRequest, ::AWS::Lambda::ListEventSourceMappingsResponse, "GET", "/2015-03-31/event-source-mappings",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates a Lambda Event Function. To create a function, you need a
    # [deployment
    # package](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-package.html)
    # and an [execution
    # role](https://docs.aws.amazon.com/lambda/latest/dg/intro-permission-model.html#lambda-intro-execution-role).
    # The deployment package is a .zip file archive or container image that
    # contains your function code. The execution role grants the function
    # permission to use Amazon Web Services services, such as Amazon
    # CloudWatch Logs for log streaming and X-Ray for request tracing.
    #
    # If the deployment package is a [container
    # image](https://docs.aws.amazon.com/lambda/latest/dg/lambda-images.html),
    # then you set the package type to `Image`. For a container image, the
    # code property must include the URI of a container image in the Amazon
    # ECR registry. You do not need to specify the handler and runtime
    # properties.
    #
    # If the deployment package is a [.zip file
    # archive](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-package.html#gettingstarted-package-zip),
    # then you set the package type to `Zip`. For a .zip file archive, the
    # code property specifies the location of the .zip file. You must also
    # specify the handler and runtime properties. The code in the deployment
    # package must be compatible with the target instruction set
    # architecture of the function (`x86-64` or `arm64`). If you do not
    # specify the architecture, then the default value is `x86-64`.
    #
    # When you create a function, Lambda provisions an instance of the
    # function and its supporting resources. If your function connects to a
    # VPC, this process can take a minute or so. During this time, you can't
    # invoke or modify the function. The `State`, `StateReason`, and
    # `StateReasonCode` fields in the response from GetFunctionConfiguration
    # indicate when the function is ready to invoke. For more information,
    # see [Lambda function
    # states](https://docs.aws.amazon.com/lambda/latest/dg/functions-states.html).
    #
    # A function has an unpublished version, and can have published versions
    # and aliases. The unpublished version changes when you update your
    # function's code and configuration. A published version is a snapshot
    # of your function code and configuration that can't be changed. An
    # alias is a named resource that maps to a version, and can be changed
    # to map to a different version. Use the `Publish` parameter to create
    # version `1` of your function from its initial configuration.
    #
    # The other parameters let you configure version-specific and
    # function-level settings. You can modify version-specific settings
    # later with UpdateFunctionConfiguration. Function-level settings apply
    # to both the unpublished and published versions of the function, and
    # include tags (TagResource) and per-function concurrency limits
    # (PutFunctionConcurrency).
    #
    # You can use code signing if your deployment package is a .zip file
    # archive. To enable code signing for this function, specify the ARN of
    # a code-signing configuration. When a user attempts to deploy a code
    # package with UpdateFunctionCode, Lambda checks that the code package
    # has a valid signature from a trusted publisher. The code-signing
    # configuration includes set of signing profiles, which define the
    # trusted publishers for this function.
    #
    # If another Amazon Web Services account or an Amazon Web Services
    # service invokes your function, use AddPermission to grant permission
    # by creating a resource-based Identity and Access Management (IAM)
    # policy. You can grant permissions at the function level, on a version,
    # or on an alias.
    #
    # To invoke your function directly, use Invoke. To invoke your function
    # in response to events in other Amazon Web Services services, create an
    # event source mapping (CreateEventSourceMapping), or configure a
    # function trigger in the other service. For more information, see
    # [Invoking Lambda
    # functions](https://docs.aws.amazon.com/lambda/latest/dg/lambda-invocation.html).
    rest_operation create_function, "CreateFunction", ::AWS::Lambda::CreateFunctionRequest, ::AWS::Lambda::FunctionConfiguration, "POST", "/2015-03-31/functions",
      body: input.to_json, content_type: "application/json",
      errors: [CodeSigningConfigNotFoundException, CodeStorageExceededException, CodeVerificationFailedException, FunctionVersionsPerCapacityProviderLimitExceededException, InvalidCodeSignatureException, InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Returns a list of Lambda Event Functions, with the version-specific
    # configuration of each. Lambda returns up to 50 functions per call.
    #
    # Set `FunctionVersion` to `ALL` to include all published versions of
    # each function in addition to the unpublished version.
    #
    # **Note:**
    #
    # The `ListFunctions` operation returns a subset of the
    # FunctionConfiguration fields. To get the additional fields (State,
    # StateReasonCode, StateReason, LastUpdateStatus,
    # LastUpdateStatusReason, LastUpdateStatusReasonCode,
    # RuntimeVersionConfig) for a function or version, use GetFunction.
    rest_operation list_functions, "ListFunctions", ::AWS::Lambda::ListFunctionsRequest, ::AWS::Lambda::ListFunctionsResponse, "GET", "/2015-03-31/functions",
      errors: [InvalidParameterValueException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Removes a concurrent execution limit from a Lambda Event Function.
    rest_operation delete_function_concurrency, "DeleteFunctionConcurrency", ::AWS::Lambda::DeleteFunctionConcurrencyRequest, nil, "DELETE", "/2017-10-31/functions/{FunctionName}/concurrency", return_type: Nil, path_shape: "DeleteFunctionConcurrencyRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns details about the reserved concurrency configuration for a
    # function. To set a concurrency limit for a function, use
    # PutFunctionConcurrency.
    rest_operation get_function_concurrency, "GetFunctionConcurrency", ::AWS::Lambda::GetFunctionConcurrencyRequest, ::AWS::Lambda::GetFunctionConcurrencyResponse, "GET", "/2019-09-30/functions/{FunctionName}/concurrency", path_shape: "GetFunctionConcurrencyRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves a list of provisioned concurrency configurations for a
    # function.
    rest_operation list_provisioned_concurrency_configs, "ListProvisionedConcurrencyConfigs", ::AWS::Lambda::ListProvisionedConcurrencyConfigsRequest, ::AWS::Lambda::ListProvisionedConcurrencyConfigsResponse, "GET", "/2019-09-30/functions/{FunctionName}/provisioned-concurrency?List=ALL", path_shape: "ListProvisionedConcurrencyConfigsRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Sets the maximum number of simultaneous executions for a Lambda Event
    # Function, and reserves capacity for that concurrency level.
    #
    # Concurrency settings apply to the function as a whole, including all
    # published versions and the unpublished version. Reserving concurrency
    # both ensures that your function has capacity to process the specified
    # number of events simultaneously, and prevents it from scaling beyond
    # that level. Use GetFunction to see the current setting for a function.
    #
    # Use GetAccountSettings to see your Regional concurrency limit. You can
    # reserve concurrency for as many functions as you like, as long as you
    # leave at least 100 simultaneous executions unreserved for functions
    # that aren't configured with a per-function limit. For more
    # information, see [Lambda function
    # scaling](https://docs.aws.amazon.com/lambda/latest/dg/invocation-scaling.html).
    rest_operation put_function_concurrency, "PutFunctionConcurrency", ::AWS::Lambda::PutFunctionConcurrencyRequest, ::AWS::Lambda::Concurrency, "PUT", "/2017-10-31/functions/{FunctionName}/concurrency", path_shape: "PutFunctionConcurrencyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates a Lambda Event Function's code. If code signing is enabled for
    # the function, the code package must be signed by a trusted publisher.
    # For more information, see [Configuring code signing for
    # Lambda](https://docs.aws.amazon.com/lambda/latest/dg/configuration-codesigning.html).
    #
    # If the function's package type is `Image`, then you must specify the
    # code package in `ImageUri` as the URI of a [container
    # image](https://docs.aws.amazon.com/lambda/latest/dg/lambda-images.html)
    # in the Amazon ECR registry.
    #
    # If the function's package type is `Zip`, then you must specify the
    # deployment package as a [.zip file
    # archive](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-package.html#gettingstarted-package-zip).
    # Enter the Amazon S3 bucket and key of the code .zip file location. You
    # can also provide the function code inline using the `ZipFile` field.
    #
    # The code in the deployment package must be compatible with the target
    # instruction set architecture of the function (`x86-64` or `arm64`).
    #
    # The function's code is locked when you publish a version. You can't
    # modify the code of a published version, only the unpublished version.
    #
    # **Note:**
    #
    # For a function defined as a container image, Lambda resolves the image
    # tag to an image digest. In Amazon ECR, if you update the image tag to
    # a new image, Lambda does not automatically update the function.
    rest_operation update_function_code, "UpdateFunctionCode", ::AWS::Lambda::UpdateFunctionCodeRequest, ::AWS::Lambda::FunctionConfiguration, "PUT", "/2015-03-31/functions/{FunctionName}/code", path_shape: "UpdateFunctionCodeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CodeSigningConfigNotFoundException, CodeStorageExceededException, CodeVerificationFailedException, InvalidCodeSignatureException, InvalidParameterValueException, PreconditionFailedException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Modifies the version-specific settings of a Lambda Event Function.
    #
    # When you update a function, Lambda provisions an instance of the
    # function and its supporting resources. If your function connects to a
    # VPC, this process can take a minute. During this time, you can't
    # modify the function, but you can still invoke it. The
    # `LastUpdateStatus`, `LastUpdateStatusReason`, and
    # `LastUpdateStatusReasonCode` fields in the response from
    # GetFunctionConfiguration indicate when the update is complete and the
    # function is processing events with the new configuration. For more
    # information, see [Lambda function
    # states](https://docs.aws.amazon.com/lambda/latest/dg/functions-states.html).
    #
    # These settings can vary between versions of a function and are locked
    # when you publish a version. You can't modify the configuration of a
    # published version, only the unpublished version.
    #
    # To configure function concurrency, use PutFunctionConcurrency. To
    # grant invoke permissions to an Amazon Web Services account or Amazon
    # Web Services service, use AddPermission.
    rest_operation update_function_configuration, "UpdateFunctionConfiguration", ::AWS::Lambda::UpdateFunctionConfigurationRequest, ::AWS::Lambda::FunctionConfiguration, "PUT", "/2015-03-31/functions/{FunctionName}/configuration", path_shape: "UpdateFunctionConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CodeSigningConfigNotFoundException, CodeVerificationFailedException, InvalidCodeSignatureException, InvalidParameterValueException, PreconditionFailedException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Cancels a job. The job status changes to `CANCELLING`, and then to
    # `CANCELLED`. If the job finishes before Lambda processes the
    # cancellation, its status changes to `COMPLETED`, `FAILED`, or
    # `TIMED_OUT` instead. Executions that the job already stopped stay
    # stopped.
    #
    # If the job status is already `CANCELLING` or `CANCELLED`, this
    # operation returns a successful response with the current status. If
    # the job already finished with the status `COMPLETED`, `FAILED`, or
    # `TIMED_OUT`, this operation returns a `ResourceConflictException`.
    #
    # For more information, see [Cancelling a
    # job](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs.html#durable-execution-jobs-cancel).
    rest_operation cancel_durable_execution_job, "CancelDurableExecutionJob", ::AWS::Lambda::CancelDurableExecutionJobRequest, ::AWS::Lambda::CancelDurableExecutionJobResponse, "POST", "/2025-12-01/functions/{FunctionName}/durable-execution-jobs/cancel", path_shape: "CancelDurableExecutionJobRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates a Lambda function URL with the specified configuration
    # parameters. A function URL is a dedicated HTTP(S) endpoint that you
    # can use to invoke your function.
    rest_operation create_function_url_config, "CreateFunctionUrlConfig", ::AWS::Lambda::CreateFunctionUrlConfigRequest, ::AWS::Lambda::CreateFunctionUrlConfigResponse, "POST", "/2021-10-31/functions/{FunctionName}/url", path_shape: "CreateFunctionUrlConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Removes the code signing configuration from the function.
    rest_operation delete_function_code_signing_config, "DeleteFunctionCodeSigningConfig", ::AWS::Lambda::DeleteFunctionCodeSigningConfigRequest, nil, "DELETE", "/2020-06-30/functions/{FunctionName}/code-signing-config", return_type: Nil, path_shape: "DeleteFunctionCodeSigningConfigRequest",
      errors: [CodeSigningConfigNotFoundException, InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Deletes a Lambda function URL. When you delete a function URL, you
    # can't recover it. Creating a new function URL results in a different
    # URL address.
    rest_operation delete_function_url_config, "DeleteFunctionUrlConfig", ::AWS::Lambda::DeleteFunctionUrlConfigRequest, nil, "DELETE", "/2021-10-31/functions/{FunctionName}/url", return_type: Nil, path_shape: "DeleteFunctionUrlConfigRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns details about a job, including its status. For a
    # `StopDurableExecutionsByFunction` job, the response also includes the
    # filters that you specified and how many executions the job has
    # stopped. Lambda keeps a job for at least 90 days after it finishes.
    #
    # For more information, see [Tracking
    # jobs](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs.html#durable-execution-jobs-track).
    rest_operation get_durable_execution_job, "GetDurableExecutionJob", ::AWS::Lambda::GetDurableExecutionJobRequest, ::AWS::Lambda::GetDurableExecutionJobResponse, "GET", "/2025-12-01/functions/{FunctionName}/durable-execution-jobs/job", path_shape: "GetDurableExecutionJobRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns information about a Lambda Event Function or function version,
    # with a link to download the deployment package that's valid for 10
    # minutes. If you specify a function version, only details that are
    # specific to that version are returned.
    rest_operation get_function, "GetFunction", ::AWS::Lambda::GetFunctionRequest, ::AWS::Lambda::GetFunctionResponse, "GET", "/2015-03-31/functions/{FunctionName}", path_shape: "GetFunctionRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Returns the code signing configuration for the specified function.
    rest_operation get_function_code_signing_config, "GetFunctionCodeSigningConfig", ::AWS::Lambda::GetFunctionCodeSigningConfigRequest, ::AWS::Lambda::GetFunctionCodeSigningConfigResponse, "GET", "/2020-06-30/functions/{FunctionName}/code-signing-config", path_shape: "GetFunctionCodeSigningConfigRequest",
      errors: [CodeSigningConfigNotFoundException, InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns the version-specific settings of a Lambda Event Function or
    # version. The output includes only options that can vary between
    # versions of a function. To modify these settings, use
    # UpdateFunctionConfiguration.
    #
    # To get all of a function's details, including function-level settings,
    # use GetFunction.
    rest_operation get_function_configuration, "GetFunctionConfiguration", ::AWS::Lambda::GetFunctionConfigurationRequest, ::AWS::Lambda::FunctionConfiguration, "GET", "/2015-03-31/functions/{FunctionName}/configuration", path_shape: "GetFunctionConfigurationRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Returns your function's [recursive loop
    # detection](https://docs.aws.amazon.com/lambda/latest/dg/invocation-recursion.html)
    # configuration.
    rest_operation get_function_recursion_config, "GetFunctionRecursionConfig", ::AWS::Lambda::GetFunctionRecursionConfigRequest, ::AWS::Lambda::GetFunctionRecursionConfigResponse, "GET", "/2024-08-31/functions/{FunctionName}/recursion-config", path_shape: "GetFunctionRecursionConfigRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves the scaling configuration for a Lambda Managed Instances
    # function.
    rest_operation get_function_scaling_config, "GetFunctionScalingConfig", ::AWS::Lambda::GetFunctionScalingConfigRequest, ::AWS::Lambda::GetFunctionScalingConfigResponse, "GET", "/2025-11-30/functions/{FunctionName}/function-scaling-config", path_shape: "GetFunctionScalingConfigRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns details about a Lambda function URL.
    rest_operation get_function_url_config, "GetFunctionUrlConfig", ::AWS::Lambda::GetFunctionUrlConfigRequest, ::AWS::Lambda::GetFunctionUrlConfigResponse, "GET", "/2021-10-31/functions/{FunctionName}/url", path_shape: "GetFunctionUrlConfigRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns the [resource-based IAM
    # policy](https://docs.aws.amazon.com/lambda/latest/dg/access-control-resource-based.html)
    # for a function, version, or alias.
    rest_operation get_policy, "GetPolicy", ::AWS::Lambda::GetPolicyRequest, ::AWS::Lambda::GetPolicyResponse, "GET", "/2015-03-31/functions/{FunctionName}/policy", path_shape: "GetPolicyRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves the runtime management configuration for a function's
    # version. If the runtime update mode is **Manual**, this includes the
    # ARN of the runtime version and the runtime update mode. If the runtime
    # update mode is **Auto** or **Function update**, this includes the
    # runtime update mode and `null` is returned for the ARN. For more
    # information, see [Runtime
    # updates](https://docs.aws.amazon.com/lambda/latest/dg/runtimes-update.html).
    rest_operation get_runtime_management_config, "GetRuntimeManagementConfig", ::AWS::Lambda::GetRuntimeManagementConfigRequest, ::AWS::Lambda::GetRuntimeManagementConfigResponse, "GET", "/2021-07-20/functions/{FunctionName}/runtime-management-config", path_shape: "GetRuntimeManagementConfigRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Invokes a Lambda Event Function. You can invoke a function
    # synchronously (and wait for the response), or asynchronously. By
    # default, Lambda invokes your function synchronously (i.e.
    # the`InvocationType` is `RequestResponse`). To invoke a function
    # asynchronously, set `InvocationType` to `Event`. Lambda passes the
    # `ClientContext` object to your function for synchronous invocations
    # only.
    #
    # For synchronous invocations, the maximum payload size is 6 MB. For
    # asynchronous invocations, the maximum payload size is 1 MB.
    #
    # For [synchronous
    # invocation](https://docs.aws.amazon.com/lambda/latest/dg/invocation-sync.html),
    # details about the function response, including errors, are included in
    # the response body and headers. For either invocation type, you can
    # find more information in the [execution
    # log](https://docs.aws.amazon.com/lambda/latest/dg/monitoring-functions.html)
    # and
    # [trace](https://docs.aws.amazon.com/lambda/latest/dg/lambda-x-ray.html).
    #
    # When an error occurs, your function may be invoked multiple times.
    # Retry behavior varies by error type, client, event source, and
    # invocation type. For example, if you invoke a function asynchronously
    # and it returns an error, Lambda executes the function up to two more
    # times. For more information, see [Error handling and automatic retries
    # in
    # Lambda](https://docs.aws.amazon.com/lambda/latest/dg/invocation-retries.html).
    #
    # For [asynchronous
    # invocation](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async.html),
    # Lambda adds events to a queue before sending them to your function. If
    # your function does not have enough capacity to keep up with the queue,
    # events may be lost. Occasionally, your function may receive the same
    # event multiple times, even if no error occurs. To retain events that
    # were not processed, configure your function with a [dead-letter
    # queue](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async.html#invocation-dlq).
    #
    # The status code in the API response doesn't reflect function errors.
    # Error codes are reserved for errors that prevent your function from
    # executing, such as permissions errors,
    # [quota](https://docs.aws.amazon.com/lambda/latest/dg/gettingstarted-limits.html)
    # errors, or issues with your function's code and configuration. For
    # example, Lambda returns `TooManyRequestsException` if running the
    # function would cause you to exceed a concurrency limit at either the
    # account level (`ConcurrentInvocationLimitExceeded`) or function level
    # (`ReservedFunctionConcurrentInvocationLimitExceeded`).
    #
    # For functions with a long timeout, your client might disconnect during
    # synchronous invocation while it waits for a response. Configure your
    # HTTP client, SDK, firewall, proxy, or operating system to allow for
    # long connections with timeout or keep-alive settings. Synchronous
    # invocations can run for up to 30 minutes. Set the read timeout of your
    # client higher than the function timeout, and turn on TCP keep-alive.
    #
    # This operation requires permission for the
    # [lambda:InvokeFunction](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_awslambda.html)
    # action. For details on how to set up permissions for cross-account
    # invocations, see [Granting function access to other
    # accounts](https://docs.aws.amazon.com/lambda/latest/dg/access-control-resource-based.html#permissions-resource-xaccountinvoke).
    rest_operation invoke, "Invoke", ::AWS::Lambda::InvocationRequest, ::AWS::Lambda::InvocationResponse, "POST", "/2015-03-31/functions/{FunctionName}/invocations", path_shape: "InvocationRequest", decode: :response,
      body: input.payload, content_type: "application/octet-stream",
      errors: [CodeArtifactUserDeletedException, CodeArtifactUserFailedException, CodeArtifactUserPendingException, DurableExecutionAlreadyStartedException, EC2AccessDeniedException, EC2ThrottledException, EC2UnexpectedException, EFSIOException, EFSMountConnectivityException, EFSMountFailureException, EFSMountTimeoutException, ENILimitReachedException, ENINotReadyException, InvalidParameterValueException, InvalidRequestContentException, InvalidRuntimeException, InvalidSecurityGroupIDException, InvalidSubnetIDException, InvalidZipFileException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ModeNotSupportedException, NoPublishedVersionException, RecursiveInvocationException, RequestTooLargeException, ResourceConflictException, ResourceNotFoundException, ResourceNotReadyException, RuntimeAliasDeletedException, RuntimeVersionDeletedException, S3FilesMountConnectivityException, S3FilesMountFailureException, S3FilesMountTimeoutException, SerializedRequestEntityTooLargeException, ServiceException, ServiceQuotaExceededException, SnapStartException, SnapStartNotReadyException, SnapStartRegenerationFailureException, SnapStartTimeoutException, SubnetIPAddressLimitReachedException, TooManyRequestsException, UnsupportedMediaTypeException],
      traits: {response_contains_sensitive: true}

    # **Deprecated.**
    #
    # **Note:**
    #
    # For asynchronous function invocation, use Invoke.
    #
    # Invokes a function asynchronously.
    #
    # **Note:**
    #
    # The payload limit is 256KB. For larger payloads, for up to 1MB, use
    # Invoke.
    #
    # **Note:**
    #
    # If you do use the InvokeAsync action, note that it doesn't support the
    # use of X-Ray active tracing. Trace ID is not propagated to the
    # function, even if X-Ray active tracing is turned on.
    @[Deprecated("deprecated")]
    rest_operation invoke_async, "InvokeAsync", ::AWS::Lambda::InvokeAsyncRequest, ::AWS::Lambda::InvokeAsyncResponse, "POST", "/2014-11-13/functions/{FunctionName}/invoke-async",
      path: {"/2014-11-13/functions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.function_name, "InvokeAsyncRequest", "function_name"))), "/invoke-async"}.join(""), decode: :response,
      body: input.invoke_args, content_type: "application/octet-stream",
      errors: [EC2AccessDeniedException, EC2ThrottledException, EC2UnexpectedException, EFSIOException, EFSMountConnectivityException, EFSMountFailureException, EFSMountTimeoutException, ENILimitReachedException, InvalidRequestContentException, InvalidRuntimeException, InvalidSecurityGroupIDException, InvalidSubnetIDException, KMSAccessDeniedException, KMSDisabledException, KMSInvalidStateException, KMSNotFoundException, ModeNotSupportedException, ResourceConflictException, ResourceNotFoundException, S3FilesMountConnectivityException, S3FilesMountFailureException, S3FilesMountTimeoutException, ServiceException, ServiceQuotaExceededException, SnapStartException, SnapStartNotReadyException, SnapStartRegenerationFailureException, SnapStartTimeoutException, SubnetIPAddressLimitReachedException],
      traits: {request_streaming: true}

    # Configure your Lambda Event Functions to stream response payloads back
    # to clients. For more information, see [Configuring a Lambda function
    # to stream
    # responses](https://docs.aws.amazon.com/lambda/latest/dg/configuration-response-streaming.html).
    #
    # This operation requires permission for the
    # [lambda:InvokeFunction](https://docs.aws.amazon.com/IAM/latest/UserGuide/list_awslambda.html)
    # action. For details on how to set up permissions for cross-account
    # invocations, see [Granting function access to other
    # accounts](https://docs.aws.amazon.com/lambda/latest/dg/access-control-resource-based.html#permissions-resource-xaccountinvoke).
    def invoke_with_response_stream(input : InvokeWithResponseStreamRequest, &__user_block : ::AWS::Lambda::InvokeWithResponseStreamResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/2021-11-15/functions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.function_name, "InvokeWithResponseStreamRequest", "function_name"))), "/response-streaming-invocations"}.join("")
      headers = input.make_headers
      body = input.payload
      stream_exec("POST", path, "InvokeWithResponseStream", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true, event_stream: true), endpoint_params: ::AWS::Lambda::Client::EndpointParams.new, static_endpoint_params: ::AWS::Lambda::Client::EndpointParams.new) do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "PayloadChunk"
              ::AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::PayloadChunk.new(::AWS::Lambda::InvokeResponseStreamUpdate.new(payload: __payload)).as(::AWS::Lambda::InvokeWithResponseStreamResponseEvent::Type?)
            when "InvokeComplete"
              ::AWS::Lambda::InvokeWithResponseStreamResponseEvent::Variants::InvokeComplete.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::Lambda::InvokeWithResponseStreamResponseEvent::Type?)
            else ::AWS::Lambda::InvokeWithResponseStreamResponseEvent::Unknown.new.as(::AWS::Lambda::InvokeWithResponseStreamResponseEvent::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::Lambda::InvokeWithResponseStreamResponseEvent::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::Lambda::InvokeWithResponseStreamResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "CodeArtifactUserDeletedException"         then raise CodeArtifactUserDeletedException.from_response(__response, __err_body)
          when "CodeArtifactUserFailedException"          then raise CodeArtifactUserFailedException.from_response(__response, __err_body)
          when "CodeArtifactUserPendingException"         then raise CodeArtifactUserPendingException.from_response(__response, __err_body)
          when "EC2AccessDeniedException"                 then raise EC2AccessDeniedException.from_response(__response, __err_body)
          when "EC2ThrottledException"                    then raise EC2ThrottledException.from_response(__response, __err_body)
          when "EC2UnexpectedException"                   then raise EC2UnexpectedException.from_response(__response, __err_body)
          when "EFSIOException"                           then raise EFSIOException.from_response(__response, __err_body)
          when "EFSMountConnectivityException"            then raise EFSMountConnectivityException.from_response(__response, __err_body)
          when "EFSMountFailureException"                 then raise EFSMountFailureException.from_response(__response, __err_body)
          when "EFSMountTimeoutException"                 then raise EFSMountTimeoutException.from_response(__response, __err_body)
          when "ENILimitReachedException"                 then raise ENILimitReachedException.from_response(__response, __err_body)
          when "InvalidParameterValueException"           then raise InvalidParameterValueException.from_response(__response, __err_body)
          when "InvalidRequestContentException"           then raise InvalidRequestContentException.from_response(__response, __err_body)
          when "InvalidRuntimeException"                  then raise InvalidRuntimeException.from_response(__response, __err_body)
          when "InvalidSecurityGroupIDException"          then raise InvalidSecurityGroupIDException.from_response(__response, __err_body)
          when "InvalidSubnetIDException"                 then raise InvalidSubnetIDException.from_response(__response, __err_body)
          when "InvalidZipFileException"                  then raise InvalidZipFileException.from_response(__response, __err_body)
          when "KMSAccessDeniedException"                 then raise KMSAccessDeniedException.from_response(__response, __err_body)
          when "KMSDisabledException"                     then raise KMSDisabledException.from_response(__response, __err_body)
          when "KMSInvalidStateException"                 then raise KMSInvalidStateException.from_response(__response, __err_body)
          when "KMSNotFoundException"                     then raise KMSNotFoundException.from_response(__response, __err_body)
          when "NoPublishedVersionException"              then raise NoPublishedVersionException.from_response(__response, __err_body)
          when "RecursiveInvocationException"             then raise RecursiveInvocationException.from_response(__response, __err_body)
          when "RequestTooLargeException"                 then raise RequestTooLargeException.from_response(__response, __err_body)
          when "ResourceConflictException"                then raise ResourceConflictException.from_response(__response, __err_body)
          when "ResourceNotFoundException"                then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ResourceNotReadyException"                then raise ResourceNotReadyException.from_response(__response, __err_body)
          when "RuntimeAliasDeletedException"             then raise RuntimeAliasDeletedException.from_response(__response, __err_body)
          when "RuntimeVersionDeletedException"           then raise RuntimeVersionDeletedException.from_response(__response, __err_body)
          when "S3FilesMountConnectivityException"        then raise S3FilesMountConnectivityException.from_response(__response, __err_body)
          when "S3FilesMountFailureException"             then raise S3FilesMountFailureException.from_response(__response, __err_body)
          when "S3FilesMountTimeoutException"             then raise S3FilesMountTimeoutException.from_response(__response, __err_body)
          when "SerializedRequestEntityTooLargeException" then raise SerializedRequestEntityTooLargeException.from_response(__response, __err_body)
          when "ServiceException"                         then raise ServiceException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException"            then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "SnapStartException"                       then raise SnapStartException.from_response(__response, __err_body)
          when "SnapStartNotReadyException"               then raise SnapStartNotReadyException.from_response(__response, __err_body)
          when "SnapStartRegenerationFailureException"    then raise SnapStartRegenerationFailureException.from_response(__response, __err_body)
          when "SnapStartTimeoutException"                then raise SnapStartTimeoutException.from_response(__response, __err_body)
          when "SubnetIPAddressLimitReachedException"     then raise SubnetIPAddressLimitReachedException.from_response(__response, __err_body)
          when "TooManyRequestsException"                 then raise TooManyRequestsException.from_response(__response, __err_body)
          when "UnsupportedMediaTypeException"            then raise UnsupportedMediaTypeException.from_response(__response, __err_body)
          else                                                 raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_with_response_stream, ::AWS::Lambda::InvokeWithResponseStreamRequest, ::AWS::Lambda::InvokeWithResponseStreamResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_with_response_stream_request_parts(input : InvokeWithResponseStreamRequest) : ::AWS::PreparedRequest(::AWS::Lambda::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/2021-11-15/functions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.function_name, "InvokeWithResponseStreamRequest", "function_name"))), "/response-streaming-invocations"}.join("")
      ::AWS::PreparedRequest(::AWS::Lambda::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeWithResponseStream",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Lambda::Client::EndpointParams.new,
        body: input.payload,
        content_type: "application/octet-stream",
      )
    end

    # Returns the jobs for a Lambda durable function, newest first. You can
    # filter the results by job status, job type, and whether the job is a
    # dry run.
    #
    # If you specify a version in `FunctionName` or `Qualifier`, this
    # operation returns only the jobs that you started for that version, not
    # jobs that cover all versions. If you don't specify a version, this
    # operation returns every job for the function. A job that you just
    # started might not appear right away. To get a job by ID, call
    # `GetDurableExecutionJob`.
    #
    # For more information, see [Tracking
    # jobs](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs.html#durable-execution-jobs-track).
    rest_operation list_durable_execution_jobs, "ListDurableExecutionJobs", ::AWS::Lambda::ListDurableExecutionJobsRequest, ::AWS::Lambda::ListDurableExecutionJobsResponse, "GET", "/2025-12-01/functions/{FunctionName}/durable-execution-jobs", path_shape: "ListDurableExecutionJobsRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns a list of [durable
    # executions](https://docs.aws.amazon.com/lambda/latest/dg/durable-functions.html)
    # for a specified Lambda function. You can filter the results by
    # execution name, status, and start time range. This API supports
    # pagination for large result sets.
    rest_operation list_durable_executions_by_function, "ListDurableExecutionsByFunction", ::AWS::Lambda::ListDurableExecutionsByFunctionRequest, ::AWS::Lambda::ListDurableExecutionsByFunctionResponse, "GET", "/2025-12-01/functions/{FunctionName}/durable-executions", path_shape: "ListDurableExecutionsByFunctionRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns a list of Lambda function URLs for the specified function.
    rest_operation list_function_url_configs, "ListFunctionUrlConfigs", ::AWS::Lambda::ListFunctionUrlConfigsRequest, ::AWS::Lambda::ListFunctionUrlConfigsResponse, "GET", "/2021-10-31/functions/{FunctionName}/urls", path_shape: "ListFunctionUrlConfigsRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Update the code signing configuration for the function. Changes to the
    # code signing configuration take effect the next time a user tries to
    # deploy a code package to the function.
    rest_operation put_function_code_signing_config, "PutFunctionCodeSigningConfig", ::AWS::Lambda::PutFunctionCodeSigningConfigRequest, ::AWS::Lambda::PutFunctionCodeSigningConfigResponse, "PUT", "/2020-06-30/functions/{FunctionName}/code-signing-config", path_shape: "PutFunctionCodeSigningConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CodeSigningConfigNotFoundException, InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Sets the [recursive loop
    # detection](https://docs.aws.amazon.com/lambda/latest/dg/invocation-recursion.html)
    # configuration for a Lambda Event Function.
    #
    # When you configure a Lambda function to output to the same service or
    # resource that invokes the function, it's possible to create an
    # infinite recursive loop. For example, a Lambda function might write a
    # message to an Amazon Simple Queue Service (Amazon SQS) queue, which
    # then invokes the same function. This invocation causes the function to
    # write another message to the queue, which in turn invokes the function
    # again.
    #
    # Lambda can detect certain types of recursive loops shortly after they
    # occur. When Lambda detects a recursive loop and your function's
    # recursive loop detection configuration is set to `Terminate`, it stops
    # your function being invoked and notifies you.
    rest_operation put_function_recursion_config, "PutFunctionRecursionConfig", ::AWS::Lambda::PutFunctionRecursionConfigRequest, ::AWS::Lambda::PutFunctionRecursionConfigResponse, "PUT", "/2024-08-31/functions/{FunctionName}/recursion-config", path_shape: "PutFunctionRecursionConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Sets the scaling configuration for a Lambda Managed Instances
    # function. The scaling configuration defines the minimum and maximum
    # number of execution environments that can be provisioned for the
    # function, allowing you to control scaling behavior and resource
    # allocation.
    rest_operation put_function_scaling_config, "PutFunctionScalingConfig", ::AWS::Lambda::PutFunctionScalingConfigRequest, ::AWS::Lambda::PutFunctionScalingConfigResponse, "PUT", "/2025-11-30/functions/{FunctionName}/function-scaling-config", path_shape: "PutFunctionScalingConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Sets the runtime management configuration for a function's version.
    # For more information, see [Runtime
    # updates](https://docs.aws.amazon.com/lambda/latest/dg/runtimes-update.html).
    rest_operation put_runtime_management_config, "PutRuntimeManagementConfig", ::AWS::Lambda::PutRuntimeManagementConfigRequest, ::AWS::Lambda::PutRuntimeManagementConfigResponse, "PUT", "/2021-07-20/functions/{FunctionName}/runtime-management-config", path_shape: "PutRuntimeManagementConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Starts a [durable execution
    # job](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs.html)
    # that stops the durable executions of a Lambda durable function that
    # match the filters. Stopped executions change to `STOPPED` and can't be
    # resumed. You get a job ID back right away. To track the job, call
    # `GetDurableExecutionJob`, and to stop it, call
    # `CancelDurableExecutionJob`.
    #
    # To use this operation, you must also have permission for
    # `lambda:StopDurableExecution` on the function's durable executions,
    # because the job stops each execution by calling `StopDurableExecution`
    # as you. If a stop request is denied or fails with an error that can't
    # be retried, the job fails, and `FailureReason` says why. Executions
    # that the job already stopped stay stopped. For more information, see
    # [Permissions for durable execution
    # jobs](https://docs.aws.amazon.com/lambda/latest/dg/durable-security.html#durable-bulk-job-permissions).
    #
    # The job can miss an execution that changes status while the job runs,
    # or one that started shortly before the job and isn't listed yet. If
    # matching executions remain after the job finishes, start another job.
    #
    # A function version can have one active job (status `IN_PROGRESS` or
    # `CANCELLING`), and a job that covers all versions blocks every other
    # job for the function. A conflicting request returns a
    # `ResourceConflictException`. An account can have up to 5 active jobs
    # in each Amazon Web Services Region. Beyond that, this operation
    # returns a `TooManyRequestsException` with the reason
    # `ConcurrentJobLimitExceeded`. Wait for a job to finish, or cancel one,
    # before you start another. For more information, see [Stop job
    # limits](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs-stop.html#durable-execution-jobs-stop-limits).
    #
    # For more information, see [Stopping executions in
    # bulk](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs-stop.html).
    rest_operation stop_durable_executions_by_function, "StopDurableExecutionsByFunction", ::AWS::Lambda::StopDurableExecutionsByFunctionRequest, ::AWS::Lambda::StopDurableExecutionsByFunctionResponse, "POST", "/2025-12-01/functions/{FunctionName}/durable-executions/stop", path_shape: "StopDurableExecutionsByFunctionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates the configuration for a function URL of a Lambda Event
    # Function.
    rest_operation update_function_url_config, "UpdateFunctionUrlConfig", ::AWS::Lambda::UpdateFunctionUrlConfigRequest, ::AWS::Lambda::UpdateFunctionUrlConfigResponse, "PUT", "/2021-10-31/functions/{FunctionName}/url", path_shape: "UpdateFunctionUrlConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns details about a Lambda Event Function
    # [alias](https://docs.aws.amazon.com/lambda/latest/dg/configuration-aliases.html).
    rest_operation get_alias, "GetAlias", ::AWS::Lambda::GetAliasRequest, ::AWS::Lambda::AliasConfiguration, "GET", "/2015-03-31/functions/{FunctionName}/aliases/{Name}", path_shape: "GetAliasRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates the configuration of a Lambda Event Function
    # [alias](https://docs.aws.amazon.com/lambda/latest/dg/configuration-aliases.html).
    rest_operation update_alias, "UpdateAlias", ::AWS::Lambda::UpdateAliasRequest, ::AWS::Lambda::AliasConfiguration, "PUT", "/2015-03-31/functions/{FunctionName}/aliases/{Name}", path_shape: "UpdateAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, PreconditionFailedException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Deletes a Lambda Event Function
    # [alias](https://docs.aws.amazon.com/lambda/latest/dg/configuration-aliases.html).
    rest_operation delete_alias, "DeleteAlias", ::AWS::Lambda::DeleteAliasRequest, nil, "DELETE", "/2015-03-31/functions/{FunctionName}/aliases/{Name}", return_type: Nil, path_shape: "DeleteAliasRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates an
    # [alias](https://docs.aws.amazon.com/lambda/latest/dg/configuration-aliases.html)
    # for a Lambda Event Function version. Use aliases to provide clients
    # with a function identifier that you can update to invoke a different
    # version.
    #
    # You can also map an alias to split invocation requests between two
    # versions. Use the `RoutingConfig` parameter to specify a second
    # version and the percentage of invocation requests that it receives.
    rest_operation create_alias, "CreateAlias", ::AWS::Lambda::CreateAliasRequest, ::AWS::Lambda::AliasConfiguration, "POST", "/2015-03-31/functions/{FunctionName}/aliases", path_shape: "CreateAliasRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AliasLimitExceededException, InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns a list of
    # [aliases](https://docs.aws.amazon.com/lambda/latest/dg/configuration-aliases.html)
    # for a Lambda Event Function.
    rest_operation list_aliases, "ListAliases", ::AWS::Lambda::ListAliasesRequest, ::AWS::Lambda::ListAliasesResponse, "GET", "/2015-03-31/functions/{FunctionName}/aliases", path_shape: "ListAliasesRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates a
    # [version](https://docs.aws.amazon.com/lambda/latest/dg/versioning-aliases.html)
    # from the current code and configuration of a Lambda Event Function.
    # Use versions to create a snapshot of your function code and
    # configuration that doesn't change.
    #
    # Lambda doesn't publish a version if the function's configuration and
    # code haven't changed since the last version. Use UpdateFunctionCode or
    # UpdateFunctionConfiguration to update the function before publishing a
    # version.
    #
    # Clients can invoke versions directly or with an alias. To create an
    # alias, use CreateAlias.
    rest_operation publish_version, "PublishVersion", ::AWS::Lambda::PublishVersionRequest, ::AWS::Lambda::FunctionConfiguration, "POST", "/2015-03-31/functions/{FunctionName}/versions", path_shape: "PublishVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CodeStorageExceededException, FunctionVersionsPerCapacityProviderLimitExceededException, InvalidParameterValueException, PreconditionFailedException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Returns a list of
    # [versions](https://docs.aws.amazon.com/lambda/latest/dg/versioning-aliases.html)
    # of a Lambda Event Function, with the version-specific configuration of
    # each. Lambda returns up to 50 versions per call.
    rest_operation list_versions_by_function, "ListVersionsByFunction", ::AWS::Lambda::ListVersionsByFunctionRequest, ::AWS::Lambda::ListVersionsByFunctionResponse, "GET", "/2015-03-31/functions/{FunctionName}/versions", path_shape: "ListVersionsByFunctionRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Gets information about an [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html)
    # resource, including its state and description. To get information
    # about a version of the layer, use GetLayerVersion.
    #
    # If the layer name has versions but no layer resource, GetLayer returns
    # `ResourceNotFoundException`. To get information about those versions,
    # use ListLayerVersions and GetLayerVersion.
    rest_operation get_layer, "GetLayer", ::AWS::Lambda::GetLayerRequest, ::AWS::Lambda::GetLayerResponse, "GET", "/2018-10-31/layers/{LayerName}", path_shape: "GetLayerRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Updates the description of an [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html)
    # resource. The layer must be in the `Active` state. To change the
    # layer's tags, use TagResource.
    #
    # The layer's `LastUpdateStatus` is `InProgress` until the update
    # finishes. Use GetLayer to check when the `LastUpdateStatus` is
    # `Successful`.
    rest_operation update_layer, "UpdateLayer", ::AWS::Lambda::UpdateLayerRequest, ::AWS::Lambda::UpdateLayerResponse, "PUT", "/2018-10-31/layers/{LayerName}", path_shape: "UpdateLayerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Deletes an [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html)
    # resource and all of its versions. Lambda also deletes the permissions
    # of each version and the tags of the layer.
    #
    # The layer enters the `Deleting` state and might not be deleted
    # immediately. You can't recover a deleted layer. After you delete a
    # layer, it can take several minutes before you can create a layer with
    # the same name. If the layer name has versions but no layer resource,
    # `DeleteLayer` returns `ResourceNotFoundException`.
    rest_operation delete_layer, "DeleteLayer", ::AWS::Lambda::DeleteLayerRequest, ::AWS::Lambda::DeleteLayerResponse, "DELETE", "/2018-10-31/layers/{LayerName}", path_shape: "DeleteLayerRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates an [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html)
    # resource. You can add a description and tags to the layer. You can use
    # tags with attribute-based access control (ABAC) to control access to
    # the layer and its versions. For more information, see [Define
    # permissions based on attributes with ABAC
    # authorization](https://docs.aws.amazon.com/IAM/latest/UserGuide/introduction_attribute-based-access-control.html).
    # To add a version to the layer, use PublishLayerVersion.
    #
    # If the layer name has versions but no layer resource, those versions
    # become versions of the new layer. Lambda uses the layer's tags for
    # ABAC on requests for those versions. The versions and their
    # permissions don't change. If a layer with this name already exists,
    # `CreateLayer` returns `ResourceConflictException`.
    #
    # The layer's `State` is `Pending` until the layer is ready. Use
    # GetLayer to check when the `State` is `Active`.
    rest_operation create_layer, "CreateLayer", ::AWS::Lambda::CreateLayerRequest, ::AWS::Lambda::CreateLayerResponse, "POST", "/2018-10-31/layers",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ServiceException, TooManyRequestsException]

    # Lists [Lambda
    # layers](https://docs.aws.amazon.com/lambda/latest/dg/invocation-layers.html)
    # and shows information about the latest version of each. Specify a
    # [runtime
    # identifier](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html)
    # to list only layers that indicate that they're compatible with that
    # runtime. Specify a compatible architecture to include only layers that
    # are compatible with that [instruction set
    # architecture](https://docs.aws.amazon.com/lambda/latest/dg/foundation-arch.html).
    rest_operation list_layers, "ListLayers", ::AWS::Lambda::ListLayersRequest, ::AWS::Lambda::ListLayersResponse, "GET", "/2018-10-31/layers",
      errors: [InvalidParameterValueException, ServiceException, TooManyRequestsException]

    # Lists the versions of an [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
    # Versions that have been deleted aren't listed. Specify a [runtime
    # identifier](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html)
    # to list only versions that indicate that they're compatible with that
    # runtime. Specify a compatible architecture to include only layer
    # versions that are compatible with that architecture.
    rest_operation list_layer_versions, "ListLayerVersions", ::AWS::Lambda::ListLayerVersionsRequest, ::AWS::Lambda::ListLayerVersionsResponse, "GET", "/2018-10-31/layers/{LayerName}/versions", path_shape: "ListLayerVersionsRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Adds permissions to the resource-based policy of a version of an
    # [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
    # Use this action to grant layer usage permission to other accounts. You
    # can grant permission to a single account, all accounts in an
    # organization, or all Amazon Web Services accounts.
    #
    # To revoke permission, call RemoveLayerVersionPermission with the
    # statement ID that you specified when you added it.
    rest_operation add_layer_version_permission, "AddLayerVersionPermission", ::AWS::Lambda::AddLayerVersionPermissionRequest, ::AWS::Lambda::AddLayerVersionPermissionResponse, "POST", "/2018-10-31/layers/{LayerName}/versions/{VersionNumber}/policy", path_shape: "AddLayerVersionPermissionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, PolicyLengthExceededException, PreconditionFailedException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Deletes a version of an [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
    # Deleted versions can no longer be viewed or added to functions. To
    # avoid breaking functions, a copy of the version remains in Lambda
    # until no functions refer to it.
    rest_operation delete_layer_version, "DeleteLayerVersion", ::AWS::Lambda::DeleteLayerVersionRequest, nil, "DELETE", "/2018-10-31/layers/{LayerName}/versions/{VersionNumber}", return_type: Nil, path_shape: "DeleteLayerVersionRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns information about a version of an [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html),
    # with a link to download the layer archive that's valid for 10 minutes.
    rest_operation get_layer_version, "GetLayerVersion", ::AWS::Lambda::GetLayerVersionRequest, ::AWS::Lambda::GetLayerVersionResponse, "GET", "/2018-10-31/layers/{LayerName}/versions/{VersionNumber}", path_shape: "GetLayerVersionRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns information about a version of an [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html),
    # with a link to download the layer archive that's valid for 10 minutes.
    rest_operation get_layer_version_by_arn, "GetLayerVersionByArn", ::AWS::Lambda::GetLayerVersionByArnRequest, ::AWS::Lambda::GetLayerVersionResponse, "GET", "/2018-10-31/layers?find=LayerVersion",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Returns the permission policy for a version of an [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
    # For more information, see AddLayerVersionPermission.
    rest_operation get_layer_version_policy, "GetLayerVersionPolicy", ::AWS::Lambda::GetLayerVersionPolicyRequest, ::AWS::Lambda::GetLayerVersionPolicyResponse, "GET", "/2018-10-31/layers/{LayerName}/versions/{VersionNumber}/policy", path_shape: "GetLayerVersionPolicyRequest",
      errors: [InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Creates an [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html)
    # from a ZIP archive. Each time you call `PublishLayerVersion` with the
    # same layer name, a new version is created.
    #
    # Add layers to your function with CreateFunction or
    # UpdateFunctionConfiguration.
    rest_operation publish_layer_version, "PublishLayerVersion", ::AWS::Lambda::PublishLayerVersionRequest, ::AWS::Lambda::PublishLayerVersionResponse, "POST", "/2018-10-31/layers/{LayerName}/versions", path_shape: "PublishLayerVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [CodeStorageExceededException, InvalidParameterValueException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Removes a statement from the permissions policy for a version of an
    # [Lambda
    # layer](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html).
    # For more information, see AddLayerVersionPermission.
    rest_operation remove_layer_version_permission, "RemoveLayerVersionPermission", ::AWS::Lambda::RemoveLayerVersionPermissionRequest, nil, "DELETE", "/2018-10-31/layers/{LayerName}/versions/{VersionNumber}/policy/{StatementId}", return_type: Nil, path_shape: "RemoveLayerVersionPermissionRequest",
      errors: [InvalidParameterValueException, PreconditionFailedException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Grants a
    # [principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html#Principal_specifying)
    # permission to use a function. You can apply the policy at the function
    # level, or specify a qualifier to restrict access to a single version
    # or alias. If you use a qualifier, the invoker must use the full Amazon
    # Resource Name (ARN) of that version or alias to invoke the function.
    # Note: Lambda does not support adding policies to version $LATEST.
    #
    # To grant permission to another account, specify the account ID as the
    # `Principal`. To grant permission to an organization defined in
    # Organizations, specify the organization ID as the `PrincipalOrgID`.
    # For Amazon Web Services services, the principal is a domain-style
    # identifier that the service defines, such as `s3.amazonaws.com` or
    # `sns.amazonaws.com`. For Amazon Web Services services, you can also
    # specify the ARN of the associated resource as the `SourceArn`. If you
    # grant permission to a service principal without specifying the source,
    # other accounts could potentially configure resources in their account
    # to invoke your Lambda function.
    #
    # This operation adds a statement to a resource-based permissions policy
    # for the function. For more information about function policies, see
    # [Using resource-based policies for
    # Lambda](https://docs.aws.amazon.com/lambda/latest/dg/access-control-resource-based.html).
    rest_operation add_permission, "AddPermission", ::AWS::Lambda::AddPermissionRequest, ::AWS::Lambda::AddPermissionResponse, "POST", "/2015-03-31/functions/{FunctionName}/policy", path_shape: "AddPermissionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, PolicyLengthExceededException, PreconditionFailedException, PublicPolicyException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Revokes function-use permission from an Amazon Web Services service or
    # another Amazon Web Services account. You can get the ID of the
    # statement from the output of GetPolicy.
    rest_operation remove_permission, "RemovePermission", ::AWS::Lambda::RemovePermissionRequest, nil, "DELETE", "/2015-03-31/functions/{FunctionName}/policy/{StatementId}", return_type: Nil, path_shape: "RemovePermissionRequest",
      errors: [InvalidParameterValueException, PreconditionFailedException, PublicPolicyException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Retrieves the provisioned concurrency configuration for a function's
    # alias or version.
    rest_operation get_provisioned_concurrency_config, "GetProvisionedConcurrencyConfig", ::AWS::Lambda::GetProvisionedConcurrencyConfigRequest, ::AWS::Lambda::GetProvisionedConcurrencyConfigResponse, "GET", "/2019-09-30/functions/{FunctionName}/provisioned-concurrency", path_shape: "GetProvisionedConcurrencyConfigRequest",
      errors: [InvalidParameterValueException, ProvisionedConcurrencyConfigNotFoundException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Deletes the provisioned concurrency configuration for a function.
    rest_operation delete_provisioned_concurrency_config, "DeleteProvisionedConcurrencyConfig", ::AWS::Lambda::DeleteProvisionedConcurrencyConfigRequest, nil, "DELETE", "/2019-09-30/functions/{FunctionName}/provisioned-concurrency", return_type: Nil, path_shape: "DeleteProvisionedConcurrencyConfigRequest",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    # Adds a provisioned concurrency configuration to a function's alias or
    # version.
    rest_operation put_provisioned_concurrency_config, "PutProvisionedConcurrencyConfig", ::AWS::Lambda::PutProvisionedConcurrencyConfigRequest, ::AWS::Lambda::PutProvisionedConcurrencyConfigResponse, "PUT", "/2019-09-30/functions/{FunctionName}/provisioned-concurrency", path_shape: "PutProvisionedConcurrencyConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, ResourceConflictException, ResourceNotFoundException, ServiceException, TooManyRequestsException]

    def list_function_event_invoke_configs_pages(input : ListFunctionEventInvokeConfigsRequest) : ::Iterator(ListFunctionEventInvokeConfigsResponse)
      Paginators::ListFunctionEventInvokeConfigs.new(self, input)
    end

    define_kwargs_overload(:list_function_event_invoke_configs_pages, ListFunctionEventInvokeConfigsRequest, ::Iterator(ListFunctionEventInvokeConfigsResponse))

    def list_function_event_invoke_configs_each_item(input : ListFunctionEventInvokeConfigsRequest) : ::Iterator(FunctionEventInvokeConfig)
      list_function_event_invoke_configs_pages(input).flat_map do |page|
        page.function_event_invoke_configs || ::Array(FunctionEventInvokeConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_function_event_invoke_configs_each_item, ListFunctionEventInvokeConfigsRequest, ::Iterator(FunctionEventInvokeConfig))

    def list_capacity_providers_pages(input : ListCapacityProvidersRequest) : ::Iterator(ListCapacityProvidersResponse)
      Paginators::ListCapacityProviders.new(self, input)
    end

    define_kwargs_overload(:list_capacity_providers_pages, ListCapacityProvidersRequest, ::Iterator(ListCapacityProvidersResponse))

    def list_capacity_providers_each_item(input : ListCapacityProvidersRequest) : ::Iterator(CapacityProvider)
      list_capacity_providers_pages(input).flat_map do |page|
        page.capacity_providers || ::Array(CapacityProvider?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_capacity_providers_each_item, ListCapacityProvidersRequest, ::Iterator(CapacityProvider))

    def list_function_versions_by_capacity_provider_pages(input : ListFunctionVersionsByCapacityProviderRequest) : ::Iterator(ListFunctionVersionsByCapacityProviderResponse)
      Paginators::ListFunctionVersionsByCapacityProvider.new(self, input)
    end

    define_kwargs_overload(:list_function_versions_by_capacity_provider_pages, ListFunctionVersionsByCapacityProviderRequest, ::Iterator(ListFunctionVersionsByCapacityProviderResponse))

    def list_function_versions_by_capacity_provider_each_item(input : ListFunctionVersionsByCapacityProviderRequest) : ::Iterator(FunctionVersionsByCapacityProviderListItem)
      list_function_versions_by_capacity_provider_pages(input).flat_map do |page|
        page.function_versions || ::Array(FunctionVersionsByCapacityProviderListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_function_versions_by_capacity_provider_each_item, ListFunctionVersionsByCapacityProviderRequest, ::Iterator(FunctionVersionsByCapacityProviderListItem))

    def list_code_signing_configs_pages(input : ListCodeSigningConfigsRequest) : ::Iterator(ListCodeSigningConfigsResponse)
      Paginators::ListCodeSigningConfigs.new(self, input)
    end

    define_kwargs_overload(:list_code_signing_configs_pages, ListCodeSigningConfigsRequest, ::Iterator(ListCodeSigningConfigsResponse))

    def list_code_signing_configs_each_item(input : ListCodeSigningConfigsRequest) : ::Iterator(CodeSigningConfig)
      list_code_signing_configs_pages(input).flat_map do |page|
        page.code_signing_configs || ::Array(CodeSigningConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_code_signing_configs_each_item, ListCodeSigningConfigsRequest, ::Iterator(CodeSigningConfig))

    def list_functions_by_code_signing_config_pages(input : ListFunctionsByCodeSigningConfigRequest) : ::Iterator(ListFunctionsByCodeSigningConfigResponse)
      Paginators::ListFunctionsByCodeSigningConfig.new(self, input)
    end

    define_kwargs_overload(:list_functions_by_code_signing_config_pages, ListFunctionsByCodeSigningConfigRequest, ::Iterator(ListFunctionsByCodeSigningConfigResponse))

    def list_functions_by_code_signing_config_each_item(input : ListFunctionsByCodeSigningConfigRequest) : ::Iterator(::String)
      list_functions_by_code_signing_config_pages(input).flat_map do |page|
        page.function_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_functions_by_code_signing_config_each_item, ListFunctionsByCodeSigningConfigRequest, ::Iterator(::String))

    def get_durable_execution_history_pages(input : GetDurableExecutionHistoryRequest) : ::Iterator(GetDurableExecutionHistoryResponse)
      Paginators::GetDurableExecutionHistory.new(self, input)
    end

    define_kwargs_overload(:get_durable_execution_history_pages, GetDurableExecutionHistoryRequest, ::Iterator(GetDurableExecutionHistoryResponse))

    def get_durable_execution_history_each_item(input : GetDurableExecutionHistoryRequest) : ::Iterator(Event)
      get_durable_execution_history_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_durable_execution_history_each_item, GetDurableExecutionHistoryRequest, ::Iterator(Event))

    def get_durable_execution_state_pages(input : GetDurableExecutionStateRequest) : ::Iterator(GetDurableExecutionStateResponse)
      Paginators::GetDurableExecutionState.new(self, input)
    end

    define_kwargs_overload(:get_durable_execution_state_pages, GetDurableExecutionStateRequest, ::Iterator(GetDurableExecutionStateResponse))

    def get_durable_execution_state_each_item(input : GetDurableExecutionStateRequest) : ::Iterator(Operation)
      get_durable_execution_state_pages(input).flat_map do |page|
        page.operations || ::Array(Operation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_durable_execution_state_each_item, GetDurableExecutionStateRequest, ::Iterator(Operation))

    def list_event_source_mappings_pages(input : ListEventSourceMappingsRequest) : ::Iterator(ListEventSourceMappingsResponse)
      Paginators::ListEventSourceMappings.new(self, input)
    end

    define_kwargs_overload(:list_event_source_mappings_pages, ListEventSourceMappingsRequest, ::Iterator(ListEventSourceMappingsResponse))

    def list_event_source_mappings_each_item(input : ListEventSourceMappingsRequest) : ::Iterator(EventSourceMappingConfiguration)
      list_event_source_mappings_pages(input).flat_map do |page|
        page.event_source_mappings || ::Array(EventSourceMappingConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_source_mappings_each_item, ListEventSourceMappingsRequest, ::Iterator(EventSourceMappingConfiguration))

    def list_functions_pages(input : ListFunctionsRequest) : ::Iterator(ListFunctionsResponse)
      Paginators::ListFunctions.new(self, input)
    end

    define_kwargs_overload(:list_functions_pages, ListFunctionsRequest, ::Iterator(ListFunctionsResponse))

    def list_functions_each_item(input : ListFunctionsRequest) : ::Iterator(FunctionConfiguration)
      list_functions_pages(input).flat_map do |page|
        page.functions || ::Array(FunctionConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_functions_each_item, ListFunctionsRequest, ::Iterator(FunctionConfiguration))

    def list_provisioned_concurrency_configs_pages(input : ListProvisionedConcurrencyConfigsRequest) : ::Iterator(ListProvisionedConcurrencyConfigsResponse)
      Paginators::ListProvisionedConcurrencyConfigs.new(self, input)
    end

    define_kwargs_overload(:list_provisioned_concurrency_configs_pages, ListProvisionedConcurrencyConfigsRequest, ::Iterator(ListProvisionedConcurrencyConfigsResponse))

    def list_provisioned_concurrency_configs_each_item(input : ListProvisionedConcurrencyConfigsRequest) : ::Iterator(ProvisionedConcurrencyConfigListItem)
      list_provisioned_concurrency_configs_pages(input).flat_map do |page|
        page.provisioned_concurrency_configs || ::Array(ProvisionedConcurrencyConfigListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_provisioned_concurrency_configs_each_item, ListProvisionedConcurrencyConfigsRequest, ::Iterator(ProvisionedConcurrencyConfigListItem))

    def list_durable_execution_jobs_pages(input : ListDurableExecutionJobsRequest) : ::Iterator(ListDurableExecutionJobsResponse)
      Paginators::ListDurableExecutionJobs.new(self, input)
    end

    define_kwargs_overload(:list_durable_execution_jobs_pages, ListDurableExecutionJobsRequest, ::Iterator(ListDurableExecutionJobsResponse))

    def list_durable_execution_jobs_each_item(input : ListDurableExecutionJobsRequest) : ::Iterator(DurableExecutionJob)
      list_durable_execution_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(DurableExecutionJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_durable_execution_jobs_each_item, ListDurableExecutionJobsRequest, ::Iterator(DurableExecutionJob))

    def list_durable_executions_by_function_pages(input : ListDurableExecutionsByFunctionRequest) : ::Iterator(ListDurableExecutionsByFunctionResponse)
      Paginators::ListDurableExecutionsByFunction.new(self, input)
    end

    define_kwargs_overload(:list_durable_executions_by_function_pages, ListDurableExecutionsByFunctionRequest, ::Iterator(ListDurableExecutionsByFunctionResponse))

    def list_durable_executions_by_function_each_item(input : ListDurableExecutionsByFunctionRequest) : ::Iterator(Execution)
      list_durable_executions_by_function_pages(input).flat_map do |page|
        page.durable_executions || ::Array(Execution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_durable_executions_by_function_each_item, ListDurableExecutionsByFunctionRequest, ::Iterator(Execution))

    def list_function_url_configs_pages(input : ListFunctionUrlConfigsRequest) : ::Iterator(ListFunctionUrlConfigsResponse)
      Paginators::ListFunctionUrlConfigs.new(self, input)
    end

    define_kwargs_overload(:list_function_url_configs_pages, ListFunctionUrlConfigsRequest, ::Iterator(ListFunctionUrlConfigsResponse))

    def list_function_url_configs_each_item(input : ListFunctionUrlConfigsRequest) : ::Iterator(FunctionUrlConfig)
      list_function_url_configs_pages(input).flat_map do |page|
        page.function_url_configs || ::Array(FunctionUrlConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_function_url_configs_each_item, ListFunctionUrlConfigsRequest, ::Iterator(FunctionUrlConfig))

    def list_aliases_pages(input : ListAliasesRequest) : ::Iterator(ListAliasesResponse)
      Paginators::ListAliases.new(self, input)
    end

    define_kwargs_overload(:list_aliases_pages, ListAliasesRequest, ::Iterator(ListAliasesResponse))

    def list_aliases_each_item(input : ListAliasesRequest) : ::Iterator(AliasConfiguration)
      list_aliases_pages(input).flat_map do |page|
        page.aliases || ::Array(AliasConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_aliases_each_item, ListAliasesRequest, ::Iterator(AliasConfiguration))

    def list_versions_by_function_pages(input : ListVersionsByFunctionRequest) : ::Iterator(ListVersionsByFunctionResponse)
      Paginators::ListVersionsByFunction.new(self, input)
    end

    define_kwargs_overload(:list_versions_by_function_pages, ListVersionsByFunctionRequest, ::Iterator(ListVersionsByFunctionResponse))

    def list_versions_by_function_each_item(input : ListVersionsByFunctionRequest) : ::Iterator(FunctionConfiguration)
      list_versions_by_function_pages(input).flat_map do |page|
        page.versions || ::Array(FunctionConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_versions_by_function_each_item, ListVersionsByFunctionRequest, ::Iterator(FunctionConfiguration))

    def list_layers_pages(input : ListLayersRequest) : ::Iterator(ListLayersResponse)
      Paginators::ListLayers.new(self, input)
    end

    define_kwargs_overload(:list_layers_pages, ListLayersRequest, ::Iterator(ListLayersResponse))

    def list_layers_each_item(input : ListLayersRequest) : ::Iterator(LayersListItem)
      list_layers_pages(input).flat_map do |page|
        page.layers || ::Array(LayersListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_layers_each_item, ListLayersRequest, ::Iterator(LayersListItem))

    def list_layer_versions_pages(input : ListLayerVersionsRequest) : ::Iterator(ListLayerVersionsResponse)
      Paginators::ListLayerVersions.new(self, input)
    end

    define_kwargs_overload(:list_layer_versions_pages, ListLayerVersionsRequest, ::Iterator(ListLayerVersionsResponse))

    def list_layer_versions_each_item(input : ListLayerVersionsRequest) : ::Iterator(LayerVersionsListItem)
      list_layer_versions_pages(input).flat_map do |page|
        page.layer_versions || ::Array(LayerVersionsListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_layer_versions_each_item, ListLayerVersionsRequest, ::Iterator(LayerVersionsListItem))

    # Waits for the function's State to be Active. This waiter uses
    # GetFunction API. This should be used after new function creation.
    def wait_until_function_active_v2(input : GetFunctionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetFunctionResponse
      AWS::Waiters.poll(
        waiter_name: "FunctionActiveV2",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetFunctionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_function(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.configuration).try(&.state).try { |__v| __v.to_s == "Active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.configuration).try(&.state).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.configuration).try(&.state).try { |__v| __v.to_s == "Pending" }))))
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
      end.as(GetFunctionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_function_active_v2, GetFunctionRequest, GetFunctionResponse)

    def wait_until_function_exists(input : GetFunctionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetFunctionResponse
      AWS::Waiters.poll(
        waiter_name: "FunctionExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 20.seconds,
      ) do
        __output : GetFunctionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_function(input)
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
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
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
      end.as(GetFunctionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_function_exists, GetFunctionRequest, GetFunctionResponse)

    # Waits for the function's LastUpdateStatus to be Successful. This
    # waiter uses GetFunction API. This should be used after function
    # updates.
    def wait_until_function_updated_v2(input : GetFunctionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetFunctionResponse
      AWS::Waiters.poll(
        waiter_name: "FunctionUpdatedV2",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetFunctionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_function(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.configuration).try(&.last_update_status).try { |__v| __v.to_s == "Successful" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.configuration).try(&.last_update_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.configuration).try(&.last_update_status).try { |__v| __v.to_s == "InProgress" }))))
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
      end.as(GetFunctionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_function_updated_v2, GetFunctionRequest, GetFunctionResponse)

    # Waits for the function's State to be Active. This waiter uses
    # GetFunctionConfiguration API. This should be used after new function
    # creation.
    def wait_until_function_active(input : GetFunctionConfigurationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : FunctionConfiguration
      AWS::Waiters.poll(
        waiter_name: "FunctionActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 300.seconds,
      ) do
        __output : FunctionConfiguration? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_function_configuration(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Pending" }))))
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
      end.as(FunctionConfiguration)
    end

    define_kwargs_overload_for_waiter(:wait_until_function_active, GetFunctionConfigurationRequest, FunctionConfiguration)

    # Waits for the function's LastUpdateStatus to be Successful. This
    # waiter uses GetFunctionConfiguration API. This should be used after
    # function updates.
    def wait_until_function_updated(input : GetFunctionConfigurationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : FunctionConfiguration
      AWS::Waiters.poll(
        waiter_name: "FunctionUpdated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 300.seconds,
      ) do
        __output : FunctionConfiguration? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_function_configuration(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.last_update_status).try { |__v| __v.to_s == "Successful" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.last_update_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.last_update_status).try { |__v| __v.to_s == "InProgress" }))))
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
      end.as(FunctionConfiguration)
    end

    define_kwargs_overload_for_waiter(:wait_until_function_updated, GetFunctionConfigurationRequest, FunctionConfiguration)

    # Waits for the published version's State to be Active. This waiter uses
    # GetFunctionConfiguration API. This should be used after new version is
    # published.
    def wait_until_published_version_active(input : GetFunctionConfigurationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : FunctionConfiguration
      AWS::Waiters.poll(
        waiter_name: "PublishedVersionActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 1560.seconds,
      ) do
        __output : FunctionConfiguration? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_function_configuration(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Pending" }))))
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
      end.as(FunctionConfiguration)
    end

    define_kwargs_overload_for_waiter(:wait_until_published_version_active, GetFunctionConfigurationRequest, FunctionConfiguration)

    # Waits for the layer's State to be Active. This waiter uses GetLayer
    # API. This should be used after new layer creation.
    def wait_until_layer_active(input : GetLayerRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetLayerResponse
      AWS::Waiters.poll(
        waiter_name: "LayerActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetLayerResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_layer(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Pending" }))))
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
      end.as(GetLayerResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_layer_active, GetLayerRequest, GetLayerResponse)

    # Waits for the layer's LastUpdateStatus to be Successful. This waiter
    # uses GetLayer API. This should be used after layer updates.
    def wait_until_layer_updated(input : GetLayerRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetLayerResponse
      AWS::Waiters.poll(
        waiter_name: "LayerUpdated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetLayerResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_layer(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.last_update_status).try { |__v| __v.to_s == "Successful" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.last_update_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.last_update_status).try { |__v| __v.to_s == "InProgress" }))))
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
      end.as(GetLayerResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_layer_updated, GetLayerRequest, GetLayerResponse)
    OPERATIONS = {
      {name: :delete_function, input: DeleteFunctionRequest, output: DeleteFunctionResponse, kind: :request},
      {name: :delete_function_event_invoke_config, input: DeleteFunctionEventInvokeConfigRequest, output: Nil, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: Nil, kind: :request},
      {name: :get_account_settings, input: GetAccountSettingsRequest, output: GetAccountSettingsResponse, kind: :request},
      {name: :get_function_event_invoke_config, input: GetFunctionEventInvokeConfigRequest, output: FunctionEventInvokeConfig, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_function_event_invoke_configs, input: ListFunctionEventInvokeConfigsRequest, output: ListFunctionEventInvokeConfigsResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :put_function_event_invoke_config, input: PutFunctionEventInvokeConfigRequest, output: FunctionEventInvokeConfig, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :send_durable_execution_callback_failure, input: SendDurableExecutionCallbackFailureRequest, output: SendDurableExecutionCallbackFailureResponse, kind: :request},
      {name: :send_durable_execution_callback_heartbeat, input: SendDurableExecutionCallbackHeartbeatRequest, output: SendDurableExecutionCallbackHeartbeatResponse, kind: :request},
      {name: :send_durable_execution_callback_success, input: SendDurableExecutionCallbackSuccessRequest, output: SendDurableExecutionCallbackSuccessResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_function_event_invoke_config, input: UpdateFunctionEventInvokeConfigRequest, output: FunctionEventInvokeConfig, kind: :request},
      {name: :get_capacity_provider, input: GetCapacityProviderRequest, output: GetCapacityProviderResponse, kind: :request},
      {name: :update_capacity_provider, input: UpdateCapacityProviderRequest, output: UpdateCapacityProviderResponse, kind: :request},
      {name: :delete_capacity_provider, input: DeleteCapacityProviderRequest, output: DeleteCapacityProviderResponse, kind: :request},
      {name: :create_capacity_provider, input: CreateCapacityProviderRequest, output: CreateCapacityProviderResponse, kind: :request},
      {name: :list_capacity_providers, input: ListCapacityProvidersRequest, output: ListCapacityProvidersResponse, kind: :request},
      {name: :list_function_versions_by_capacity_provider, input: ListFunctionVersionsByCapacityProviderRequest, output: ListFunctionVersionsByCapacityProviderResponse, kind: :request},
      {name: :create_code_signing_config, input: CreateCodeSigningConfigRequest, output: CreateCodeSigningConfigResponse, kind: :request},
      {name: :list_code_signing_configs, input: ListCodeSigningConfigsRequest, output: ListCodeSigningConfigsResponse, kind: :request},
      {name: :delete_code_signing_config, input: DeleteCodeSigningConfigRequest, output: DeleteCodeSigningConfigResponse, kind: :request},
      {name: :get_code_signing_config, input: GetCodeSigningConfigRequest, output: GetCodeSigningConfigResponse, kind: :request},
      {name: :list_functions_by_code_signing_config, input: ListFunctionsByCodeSigningConfigRequest, output: ListFunctionsByCodeSigningConfigResponse, kind: :request},
      {name: :update_code_signing_config, input: UpdateCodeSigningConfigRequest, output: UpdateCodeSigningConfigResponse, kind: :request},
      {name: :get_durable_execution, input: GetDurableExecutionRequest, output: GetDurableExecutionResponse, kind: :request},
      {name: :checkpoint_durable_execution, input: CheckpointDurableExecutionRequest, output: CheckpointDurableExecutionResponse, kind: :request},
      {name: :delete_durable_execution, input: DeleteDurableExecutionRequest, output: DeleteDurableExecutionResponse, kind: :request},
      {name: :get_durable_execution_history, input: GetDurableExecutionHistoryRequest, output: GetDurableExecutionHistoryResponse, kind: :request},
      {name: :get_durable_execution_state, input: GetDurableExecutionStateRequest, output: GetDurableExecutionStateResponse, kind: :request},
      {name: :pause_durable_execution, input: PauseDurableExecutionRequest, output: PauseDurableExecutionResponse, kind: :request},
      {name: :resume_durable_execution, input: ResumeDurableExecutionRequest, output: ResumeDurableExecutionResponse, kind: :request},
      {name: :stop_durable_execution, input: StopDurableExecutionRequest, output: StopDurableExecutionResponse, kind: :request},
      {name: :create_event_source_mapping, input: CreateEventSourceMappingRequest, output: EventSourceMappingConfiguration, kind: :request},
      {name: :get_event_source_mapping, input: GetEventSourceMappingRequest, output: EventSourceMappingConfiguration, kind: :request},
      {name: :update_event_source_mapping, input: UpdateEventSourceMappingRequest, output: EventSourceMappingConfiguration, kind: :request},
      {name: :delete_event_source_mapping, input: DeleteEventSourceMappingRequest, output: EventSourceMappingConfiguration, kind: :request},
      {name: :list_event_source_mappings, input: ListEventSourceMappingsRequest, output: ListEventSourceMappingsResponse, kind: :request},
      {name: :create_function, input: CreateFunctionRequest, output: FunctionConfiguration, kind: :request},
      {name: :list_functions, input: ListFunctionsRequest, output: ListFunctionsResponse, kind: :request},
      {name: :delete_function_concurrency, input: DeleteFunctionConcurrencyRequest, output: Nil, kind: :request},
      {name: :get_function_concurrency, input: GetFunctionConcurrencyRequest, output: GetFunctionConcurrencyResponse, kind: :request},
      {name: :list_provisioned_concurrency_configs, input: ListProvisionedConcurrencyConfigsRequest, output: ListProvisionedConcurrencyConfigsResponse, kind: :request},
      {name: :put_function_concurrency, input: PutFunctionConcurrencyRequest, output: Concurrency, kind: :request},
      {name: :update_function_code, input: UpdateFunctionCodeRequest, output: FunctionConfiguration, kind: :request},
      {name: :update_function_configuration, input: UpdateFunctionConfigurationRequest, output: FunctionConfiguration, kind: :request},
      {name: :cancel_durable_execution_job, input: CancelDurableExecutionJobRequest, output: CancelDurableExecutionJobResponse, kind: :request},
      {name: :create_function_url_config, input: CreateFunctionUrlConfigRequest, output: CreateFunctionUrlConfigResponse, kind: :request},
      {name: :delete_function_code_signing_config, input: DeleteFunctionCodeSigningConfigRequest, output: Nil, kind: :request},
      {name: :delete_function_url_config, input: DeleteFunctionUrlConfigRequest, output: Nil, kind: :request},
      {name: :get_durable_execution_job, input: GetDurableExecutionJobRequest, output: GetDurableExecutionJobResponse, kind: :request},
      {name: :get_function, input: GetFunctionRequest, output: GetFunctionResponse, kind: :request},
      {name: :get_function_code_signing_config, input: GetFunctionCodeSigningConfigRequest, output: GetFunctionCodeSigningConfigResponse, kind: :request},
      {name: :get_function_configuration, input: GetFunctionConfigurationRequest, output: FunctionConfiguration, kind: :request},
      {name: :get_function_recursion_config, input: GetFunctionRecursionConfigRequest, output: GetFunctionRecursionConfigResponse, kind: :request},
      {name: :get_function_scaling_config, input: GetFunctionScalingConfigRequest, output: GetFunctionScalingConfigResponse, kind: :request},
      {name: :get_function_url_config, input: GetFunctionUrlConfigRequest, output: GetFunctionUrlConfigResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :get_runtime_management_config, input: GetRuntimeManagementConfigRequest, output: GetRuntimeManagementConfigResponse, kind: :request},
      {name: :invoke, input: InvocationRequest, output: InvocationResponse, kind: :request},
      {name: :invoke_async, input: InvokeAsyncRequest, output: InvokeAsyncResponse, kind: :request},
      {name: :invoke_with_response_stream, input: InvokeWithResponseStreamRequest, output: InvokeWithResponseStreamResponse, kind: :event_stream},
      {name: :list_durable_execution_jobs, input: ListDurableExecutionJobsRequest, output: ListDurableExecutionJobsResponse, kind: :request},
      {name: :list_durable_executions_by_function, input: ListDurableExecutionsByFunctionRequest, output: ListDurableExecutionsByFunctionResponse, kind: :request},
      {name: :list_function_url_configs, input: ListFunctionUrlConfigsRequest, output: ListFunctionUrlConfigsResponse, kind: :request},
      {name: :put_function_code_signing_config, input: PutFunctionCodeSigningConfigRequest, output: PutFunctionCodeSigningConfigResponse, kind: :request},
      {name: :put_function_recursion_config, input: PutFunctionRecursionConfigRequest, output: PutFunctionRecursionConfigResponse, kind: :request},
      {name: :put_function_scaling_config, input: PutFunctionScalingConfigRequest, output: PutFunctionScalingConfigResponse, kind: :request},
      {name: :put_runtime_management_config, input: PutRuntimeManagementConfigRequest, output: PutRuntimeManagementConfigResponse, kind: :request},
      {name: :stop_durable_executions_by_function, input: StopDurableExecutionsByFunctionRequest, output: StopDurableExecutionsByFunctionResponse, kind: :request},
      {name: :update_function_url_config, input: UpdateFunctionUrlConfigRequest, output: UpdateFunctionUrlConfigResponse, kind: :request},
      {name: :get_alias, input: GetAliasRequest, output: AliasConfiguration, kind: :request},
      {name: :update_alias, input: UpdateAliasRequest, output: AliasConfiguration, kind: :request},
      {name: :delete_alias, input: DeleteAliasRequest, output: Nil, kind: :request},
      {name: :create_alias, input: CreateAliasRequest, output: AliasConfiguration, kind: :request},
      {name: :list_aliases, input: ListAliasesRequest, output: ListAliasesResponse, kind: :request},
      {name: :publish_version, input: PublishVersionRequest, output: FunctionConfiguration, kind: :request},
      {name: :list_versions_by_function, input: ListVersionsByFunctionRequest, output: ListVersionsByFunctionResponse, kind: :request},
      {name: :get_layer, input: GetLayerRequest, output: GetLayerResponse, kind: :request},
      {name: :update_layer, input: UpdateLayerRequest, output: UpdateLayerResponse, kind: :request},
      {name: :delete_layer, input: DeleteLayerRequest, output: DeleteLayerResponse, kind: :request},
      {name: :create_layer, input: CreateLayerRequest, output: CreateLayerResponse, kind: :request},
      {name: :list_layers, input: ListLayersRequest, output: ListLayersResponse, kind: :request},
      {name: :list_layer_versions, input: ListLayerVersionsRequest, output: ListLayerVersionsResponse, kind: :request},
      {name: :add_layer_version_permission, input: AddLayerVersionPermissionRequest, output: AddLayerVersionPermissionResponse, kind: :request},
      {name: :delete_layer_version, input: DeleteLayerVersionRequest, output: Nil, kind: :request},
      {name: :get_layer_version, input: GetLayerVersionRequest, output: GetLayerVersionResponse, kind: :request},
      {name: :get_layer_version_by_arn, input: GetLayerVersionByArnRequest, output: GetLayerVersionResponse, kind: :request},
      {name: :get_layer_version_policy, input: GetLayerVersionPolicyRequest, output: GetLayerVersionPolicyResponse, kind: :request},
      {name: :publish_layer_version, input: PublishLayerVersionRequest, output: PublishLayerVersionResponse, kind: :request},
      {name: :remove_layer_version_permission, input: RemoveLayerVersionPermissionRequest, output: Nil, kind: :request},
      {name: :add_permission, input: AddPermissionRequest, output: AddPermissionResponse, kind: :request},
      {name: :remove_permission, input: RemovePermissionRequest, output: Nil, kind: :request},
      {name: :get_provisioned_concurrency_config, input: GetProvisionedConcurrencyConfigRequest, output: GetProvisionedConcurrencyConfigResponse, kind: :request},
      {name: :delete_provisioned_concurrency_config, input: DeleteProvisionedConcurrencyConfigRequest, output: Nil, kind: :request},
      {name: :put_provisioned_concurrency_config, input: PutProvisionedConcurrencyConfigRequest, output: PutProvisionedConcurrencyConfigResponse, kind: :request},
    }
  end
end
