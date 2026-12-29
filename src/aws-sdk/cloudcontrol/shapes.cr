require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudControl
  struct AlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource with the name requested already exists.
  class AlreadyExistsException < ServiceError
    json_error AlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  class CancelResourceRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `RequestToken` of the `ProgressEvent` object returned by the
    # resource operation request.
    member request_token : ::String, "RequestToken", required: true

    define_shape_methods
  end

  class CancelResourceRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member progress_event : AWS::CloudControl::ProgressEvent, "ProgressEvent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " progress_event="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ClientTokenConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified client token has already been used in another resource
  # request.
  #
  # It's best practice for client tokens to be unique for each resource
  # operation request. However, client token expire after 36 hours.
  class ClientTokenConflictException < ServiceError
    json_error ClientTokenConflictExceptionPayload, message: message, message_key: "Message"
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource is currently being modified by another operation.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "Message"
  end

  struct ConcurrentOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Another resource operation is currently being performed on this
  # resource.
  class ConcurrentOperationException < ServiceError
    json_error ConcurrentOperationExceptionPayload, message: message, message_key: "Message"
  end

  class CreateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource type.
    member type_name : ::String, "TypeName", required: true

    # **Required.**
    # Structured data format representing the desired state of the resource,
    # consisting of that resource's properties and their desired values.
    #
    # **Note:**
    #
    # Cloud Control API currently supports JSON as a structured data format.
    #
    # Specify the desired state as one of the following:
    #
    # - A JSON blob
    # - A local path containing the desired state in JSON data format
    #
    # For more information, see [Composing the desired state of the
    # resource](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-create.html#resource-operations-create-desiredstate)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    #
    # For more information about the properties of a specific resource,
    # refer to the related topic for the resource in the [Resource and
    # property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation Users Guide*.
    member desired_state : ::String, "DesiredState", required: true

    # For private resource types, the type version to use in this resource
    # operation. If you do not specify a resource version, CloudFormation
    # uses the default version.
    member type_version_id : ::String, "TypeVersionId"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role for Cloud Control API to use when performing this resource
    # operation. The role specified must have the permissions required for
    # this operation. The necessary permissions for each event handler are
    # defined in the `handlers` section of the [resource type definition
    # schema](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html).
    #
    # If you do not specify a role, Cloud Control API uses a temporary
    # session created using your Amazon Web Services user credentials.
    #
    # For more information, see [Specifying
    # credentials](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations.html#resource-operations-permissions)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member role_arn : ::String, "RoleArn"

    # A unique identifier to ensure the idempotency of the resource request.
    # As a best practice, specify this token to ensure idempotency, so that
    # Amazon Web Services Cloud Control API can accurately distinguish
    # between request retries and new resource requests. You might retry a
    # resource request to ensure that it was successfully received.
    #
    # A client token is valid for 36 hours once used. After that, a resource
    # request with the same client token is treated as a new request.
    #
    # If you do not specify a client token, one is generated for inclusion
    # in the request.
    #
    # For more information, see [Ensuring resource operation requests are
    # unique](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations.html#resource-operations-idempotency)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_name="
      @type_name.inspect(io)
      io << ", desired_state="
      io << "[REDACTED]"
      io << ", type_version_id="
      @type_version_id.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the current status of the resource creation request.
    #
    # After you have initiated a resource creation request, you can monitor
    # the progress of your request by calling
    # [GetResourceRequestStatus](https://docs.aws.amazon.com/cloudcontrolapi/latest/APIReference/API_GetResourceRequestStatus.html)
    # using the `RequestToken` of the `ProgressEvent` returned by
    # `CreateResource`.
    member progress_event : AWS::CloudControl::ProgressEvent, "ProgressEvent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " progress_event="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource type.
    member type_name : ::String, "TypeName", required: true

    # **Required.**
    # The identifier for the resource.
    #
    # You can specify the primary identifier, or any secondary identifier
    # defined for the resource type in its resource schema. You can only
    # specify one identifier. Primary identifiers can be specified as a
    # string or JSON; secondary identifiers must be specified as JSON.
    #
    # For compound primary identifiers (that is, one that consists of
    # multiple resource properties strung together), to specify the primary
    # identifier as a string, list the property values *in the order they
    # are specified* in the primary identifier definition, separated by `|`.
    #
    # For more information, see [Identifying
    # resources](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-identifier.html)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member identifier : ::String, "Identifier", required: true

    # For private resource types, the type version to use in this resource
    # operation. If you do not specify a resource version, CloudFormation
    # uses the default version.
    member type_version_id : ::String, "TypeVersionId"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role for Cloud Control API to use when performing this resource
    # operation. The role specified must have the permissions required for
    # this operation. The necessary permissions for each event handler are
    # defined in the `handlers` section of the [resource type definition
    # schema](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html).
    #
    # If you do not specify a role, Cloud Control API uses a temporary
    # session created using your Amazon Web Services user credentials.
    #
    # For more information, see [Specifying
    # credentials](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations.html#resource-operations-permissions)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member role_arn : ::String, "RoleArn"

    # A unique identifier to ensure the idempotency of the resource request.
    # As a best practice, specify this token to ensure idempotency, so that
    # Amazon Web Services Cloud Control API can accurately distinguish
    # between request retries and new resource requests. You might retry a
    # resource request to ensure that it was successfully received.
    #
    # A client token is valid for 36 hours once used. After that, a resource
    # request with the same client token is treated as a new request.
    #
    # If you do not specify a client token, one is generated for inclusion
    # in the request.
    #
    # For more information, see [Ensuring resource operation requests are
    # unique](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations.html#resource-operations-idempotency)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the current status of the resource deletion request.
    #
    # After you have initiated a resource deletion request, you can monitor
    # the progress of your request by calling
    # [GetResourceRequestStatus](https://docs.aws.amazon.com/cloudcontrolapi/latest/APIReference/API_GetResourceRequestStatus.html)
    # using the `RequestToken` of the `ProgressEvent` returned by
    # `DeleteResource`.
    member progress_event : AWS::CloudControl::ProgressEvent, "ProgressEvent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " progress_event="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct GeneralServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource handler has returned that the downstream service generated
  # an error that doesn't map to any other handler error code.
  class GeneralServiceException < ServiceError
    json_error GeneralServiceExceptionPayload, message: message, message_key: "Message"
  end

  class GetResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource type.
    member type_name : ::String, "TypeName", required: true

    # **Required.**
    # The identifier for the resource.
    #
    # You can specify the primary identifier, or any secondary identifier
    # defined for the resource type in its resource schema. You can only
    # specify one identifier. Primary identifiers can be specified as a
    # string or JSON; secondary identifiers must be specified as JSON.
    #
    # For compound primary identifiers (that is, one that consists of
    # multiple resource properties strung together), to specify the primary
    # identifier as a string, list the property values *in the order they
    # are specified* in the primary identifier definition, separated by `|`.
    #
    # For more information, see [Identifying
    # resources](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-identifier.html)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member identifier : ::String, "Identifier", required: true

    # For private resource types, the type version to use in this resource
    # operation. If you do not specify a resource version, CloudFormation
    # uses the default version.
    member type_version_id : ::String, "TypeVersionId"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role for Cloud Control API to use when performing this resource
    # operation. The role specified must have the permissions required for
    # this operation. The necessary permissions for each event handler are
    # defined in the `handlers` section of the [resource type definition
    # schema](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html).
    #
    # If you do not specify a role, Cloud Control API uses a temporary
    # session created using your Amazon Web Services user credentials.
    #
    # For more information, see [Specifying
    # credentials](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations.html#resource-operations-permissions)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class GetResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource type.
    member type_name : ::String, "TypeName"

    member resource_description : AWS::CloudControl::ResourceDescription, "ResourceDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_name="
      @type_name.inspect(io)
      io << ", resource_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetResourceRequestStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique token used to track the progress of the resource operation
    # request.
    #
    # Request tokens are included in the `ProgressEvent` type returned by a
    # resource operation request.
    member request_token : ::String, "RequestToken", required: true

    define_shape_methods
  end

  class GetResourceRequestStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the current status of the resource operation request.
    member progress_event : AWS::CloudControl::ProgressEvent, "ProgressEvent"

    # Lists Hook invocations for the specified target in the request. This
    # is a list since the same target can invoke multiple Hooks.
    member hooks_progress_event : ::Array(AWS::CloudControl::HookProgressEvent), "HooksProgressEvent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " progress_event="
      io << "[REDACTED]"
      io << ", hooks_progress_event="
      @hooks_progress_event.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudControl::HandlerErrorCode, HandlerErrorCode,
    {NotUpdatable, "NotUpdatable", ""},
    {InvalidRequest, "InvalidRequest", ""},
    {AccessDenied, "AccessDenied", ""},
    {UnauthorizedTaggingOperation, "UnauthorizedTaggingOperation", ""},
    {InvalidCredentials, "InvalidCredentials", ""},
    {AlreadyExists, "AlreadyExists", ""},
    {NotFound, "NotFound", ""},
    {ResourceConflict, "ResourceConflict", ""},
    {Throttling, "Throttling", ""},
    {ServiceLimitExceeded, "ServiceLimitExceeded", ""},
    {NotStabilized, "NotStabilized", ""},
    {GeneralServiceException, "GeneralServiceException", ""},
    {ServiceInternalError, "ServiceInternalError", ""},
    {ServiceTimeout, "ServiceTimeout", ""},
    {NetworkFailure, "NetworkFailure", ""},
    {InternalFailure, "InternalFailure", ""},
  )

  struct HandlerFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource handler has failed without a returning a more specific
  # error code. This can include timeouts.
  class HandlerFailureException < ServiceError
    json_error HandlerFailureExceptionPayload, message: message, message_key: "Message"
  end

  struct HandlerInternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource handler has returned that an unexpected error occurred
  # within the resource handler.
  class HandlerInternalFailureException < ServiceError
    json_error HandlerInternalFailureExceptionPayload, message: message, message_key: "Message"
  end

  # Represents the current status of applicable Hooks for a resource
  # operation request. It contains list of Hook invocation information for
  # the resource specified in the request since the same target can invoke
  # multiple Hooks. For more information, see [Managing resource operation
  # requests with Amazon Web Services Cloud Control
  # API](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-manage-requests.html).
  class HookProgressEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type name of the Hook being invoked.
    member hook_type_name : ::String, "HookTypeName"

    # The type version of the Hook being invoked.
    member hook_type_version_id : ::String, "HookTypeVersionId"

    # The ARN of the Hook being invoked.
    member hook_type_arn : ::String, "HookTypeArn"

    # States whether the Hook is invoked before or after resource
    # provisioning.
    member invocation_point : ::String, "InvocationPoint"

    # The status of the Hook invocation. The following are potential
    # statuses:
    #
    # - `HOOK_PENDING`: The Hook was added to the invocation plan, but not
    #   yet invoked.
    # - `HOOK_IN_PROGRESS`: The Hook was invoked, but hasn't completed.
    # - `HOOK_COMPLETE_SUCCEEDED`: The Hook invocation is complete with a
    #   successful result.
    # - `HOOK_COMPLETE_FAILED`: The Hook invocation is complete with a
    #   failed result.
    # - `HOOK_FAILED`: The Hook invocation didn't complete successfully.
    member hook_status : ::String, "HookStatus"

    # The time that the Hook invocation request initiated.
    member hook_event_time : ::Time, "HookEventTime", converter: AWS::JSON::EpochSecondsConverter

    # The message explaining the current Hook status.
    member hook_status_message : ::String, "HookStatusMessage"

    # The failure mode of the invocation. The following are the potential
    # statuses:
    #
    # - `FAIL`: This will fail the Hook invocation and the request
    #   associated with it.
    # - `WARN`: This will fail the Hook invocation, but not the request
    #   associated with it.
    member failure_mode : ::String, "FailureMode"

    define_shape_methods
  end

  struct InvalidCredentialsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource handler has returned that the credentials provided by the
  # user are invalid.
  class InvalidCredentialsException < ServiceError
    json_error InvalidCredentialsExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource handler has returned that invalid input from the user has
  # generated a generic exception.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  class ListResourceRequestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to be returned with a single call. If
    # the number of available results exceeds this maximum, the response
    # includes a `NextToken` value that you can assign to the `NextToken`
    # request parameter to get the next set of results.
    #
    # The default is `20`.
    member max_results : ::Int32, "MaxResults"

    # If the previous paginated request didn't return all of the remaining
    # results, the response object's `NextToken` parameter value is set to a
    # token. To retrieve the next set of results, call this action again and
    # assign that token to the request object's `NextToken` parameter. If
    # there are no remaining results, the previous response object's
    # `NextToken` parameter is set to `null`.
    member next_token : ::String, "NextToken"

    # The filter criteria to apply to the requests returned.
    member resource_request_status_filter : AWS::CloudControl::ResourceRequestStatusFilter, "ResourceRequestStatusFilter"

    define_shape_methods
  end

  class ListResourceRequestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requests that match the specified filter criteria.
    member resource_request_status_summaries : ::Array(AWS::CloudControl::ProgressEvent), "ResourceRequestStatusSummaries"

    # If the request doesn't return all of the remaining results,
    # `NextToken` is set to a token. To retrieve the next set of results,
    # call `ListResources` again and assign that token to the request
    # object's `NextToken` parameter. If the request returns all results,
    # `NextToken` is set to null.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_request_status_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource type.
    member type_name : ::String, "TypeName", required: true

    # For private resource types, the type version to use in this resource
    # operation. If you do not specify a resource version, CloudFormation
    # uses the default version.
    member type_version_id : ::String, "TypeVersionId"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role for Cloud Control API to use when performing this resource
    # operation. The role specified must have the permissions required for
    # this operation. The necessary permissions for each event handler are
    # defined in the `handlers` section of the [resource type definition
    # schema](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html).
    #
    # If you do not specify a role, Cloud Control API uses a temporary
    # session created using your Amazon Web Services user credentials.
    #
    # For more information, see [Specifying
    # credentials](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations.html#resource-operations-permissions)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member role_arn : ::String, "RoleArn"

    # If the previous paginated request didn't return all of the remaining
    # results, the response object's `NextToken` parameter value is set to a
    # token. To retrieve the next set of results, call this action again and
    # assign that token to the request object's `NextToken` parameter. If
    # there are no remaining results, the previous response object's
    # `NextToken` parameter is set to `null`.
    member next_token : ::String, "NextToken"

    # Reserved.
    member max_results : ::Int32, "MaxResults"

    # The resource model to use to select the resources to return.
    member resource_model : ::String, "ResourceModel"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_name="
      @type_name.inspect(io)
      io << ", type_version_id="
      @type_version_id.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", resource_model="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource type.
    member type_name : ::String, "TypeName"

    # Information about the specified resources, including primary
    # identifier and resource model.
    member resource_descriptions : ::Array(AWS::CloudControl::ResourceDescription), "ResourceDescriptions"

    # If the request doesn't return all of the remaining results,
    # `NextToken` is set to a token. To retrieve the next set of results,
    # call `ListResources` again and assign that token to the request
    # object's `NextToken` parameter. If the request returns all results,
    # `NextToken` is set to null.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_name="
      @type_name.inspect(io)
      io << ", resource_descriptions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  struct NetworkFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource handler has returned that the request couldn't be completed
  # due to networking issues, such as a failure to receive a response from
  # the server.
  class NetworkFailureException < ServiceError
    json_error NetworkFailureExceptionPayload, message: message, message_key: "Message"
  end

  struct NotStabilizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource handler has returned that the downstream resource failed to
  # complete all of its ready-state checks.
  class NotStabilizedException < ServiceError
    json_error NotStabilizedExceptionPayload, message: message, message_key: "Message"
  end

  struct NotUpdatableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more properties included in this resource operation are defined
  # as create-only, and therefore can't be updated.
  class NotUpdatableException < ServiceError
    json_error NotUpdatableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudControl::Operation, Operation,
    {Create, "CREATE", ""},
    {Delete, "DELETE", ""},
    {Update, "UPDATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudControl::OperationStatus, OperationStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {CancelInProgress, "CANCEL_IN_PROGRESS", ""},
    {CancelComplete, "CANCEL_COMPLETE", ""},
  )

  struct PrivateTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Cloud Control API hasn't received a valid response from the resource
  # handler, due to a configuration error. This includes issues such as the
  # resource handler returning an invalid response, or timing out.
  class PrivateTypeException < ServiceError
    json_error PrivateTypeExceptionPayload, message: message, message_key: "Message"
  end

  # Represents the current status of a resource operation request. For more
  # information, see [Managing resource operation
  # requests](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-manage-requests.html)
  # in the *Amazon Web Services Cloud Control API User Guide*.
  class ProgressEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource type used in the operation.
    member type_name : ::String, "TypeName"

    # The primary identifier for the resource.
    #
    # **Note:**
    #
    # In some cases, the resource identifier may be available before the
    # resource operation has reached a status of `SUCCESS`.
    member identifier : ::String, "Identifier"

    # The unique token representing this resource operation request.
    #
    # Use the `RequestToken` with
    # [GetResourceRequestStatus](https://docs.aws.amazon.com/cloudcontrolapi/latest/APIReference/API_GetResourceRequestStatus.html)
    # to return the current status of a resource operation request.
    member request_token : ::String, "RequestToken"

    # The unique token representing the Hooks operation for the request.
    member hooks_request_token : ::String, "HooksRequestToken"

    # The resource operation type.
    member operation : (AWS::CloudControl::Operation | ::String), "Operation", converter: AWS::CloudControl::Converters::Operation

    # The current status of the resource operation request.
    #
    # - `PENDING`: The resource operation hasn't yet started.
    # - `IN_PROGRESS`: The resource operation is currently in progress.
    # - `SUCCESS`: The resource operation has successfully completed.
    # - `FAILED`: The resource operation has failed. Refer to the error code
    #   and status message for more information.
    # - `CANCEL_IN_PROGRESS`: The resource operation is in the process of
    #   being canceled.
    # - `CANCEL_COMPLETE`: The resource operation has been canceled.
    member operation_status : (AWS::CloudControl::OperationStatus | ::String), "OperationStatus", converter: AWS::CloudControl::Converters::OperationStatus

    # When the resource operation request was initiated.
    member event_time : ::Time, "EventTime", converter: AWS::JSON::EpochSecondsConverter

    # A JSON string containing the resource model, consisting of each
    # resource property and its current value.
    member resource_model : ::String, "ResourceModel"

    # Any message explaining the current status.
    member status_message : ::String, "StatusMessage"

    # For requests with a status of `FAILED`, the associated error code.
    #
    # For error code definitions, see [Handler error
    # codes](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-test-contract-errors.html)
    # in the *CloudFormation Command Line Interface User Guide for Extension
    # Development*.
    member error_code : (AWS::CloudControl::HandlerErrorCode | ::String), "ErrorCode", converter: AWS::CloudControl::Converters::HandlerErrorCode

    # When to next request the status of this resource operation request.
    member retry_after : ::Time, "RetryAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_name="
      @type_name.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", request_token="
      @request_token.inspect(io)
      io << ", hooks_request_token="
      @hooks_request_token.inspect(io)
      io << ", operation="
      @operation.inspect(io)
      io << ", operation_status="
      @operation_status.inspect(io)
      io << ", event_time="
      @event_time.inspect(io)
      io << ", resource_model="
      io << "[REDACTED]"
      io << ", status_message="
      @status_message.inspect(io)
      io << ", error_code="
      @error_code.inspect(io)
      io << ", retry_after="
      @retry_after.inspect(io)
      io << ">"
    end
  end

  struct RequestTokenNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource operation with the specified request token can't be found.
  class RequestTokenNotFoundException < ServiceError
    json_error RequestTokenNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource is temporarily unavailable to be acted upon. For example,
  # if the resource is currently undergoing an operation and can't be acted
  # upon until that operation is finished.
  class ResourceConflictException < ServiceError
    json_error ResourceConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Represents information about a provisioned resource.
  class ResourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The primary identifier for the resource.
    #
    # For more information, see [Identifying
    # resources](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-identifier.html)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member identifier : ::String, "Identifier"

    # A list of the resource properties and their current values.
    member properties : ::String, "Properties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource with the specified identifier can't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The filter criteria to use in determining the requests returned.
  class ResourceRequestStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The operation types to include in the filter.
    member operations : ::Array((AWS::CloudControl::Operation | ::String)), "Operations", converter: ::JSON::ArrayConverter(AWS::CloudControl::Converters::Operation)

    # The operation statuses to include in the filter.
    #
    # - `PENDING`: The operation has been requested, but not yet initiated.
    # - `IN_PROGRESS`: The operation is in progress.
    # - `SUCCESS`: The operation completed.
    # - `FAILED`: The operation failed.
    # - `CANCEL_IN_PROGRESS`: The operation is in the process of being
    #   canceled.
    # - `CANCEL_COMPLETE`: The operation has been canceled.
    member operation_statuses : ::Array((AWS::CloudControl::OperationStatus | ::String)), "OperationStatuses", converter: ::JSON::ArrayConverter(AWS::CloudControl::Converters::OperationStatus)

    define_shape_methods
  end

  struct ServiceInternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource handler has returned that the downstream service returned
  # an internal error, typically with a `5XX HTTP` status code.
  class ServiceInternalErrorException < ServiceError
    json_error ServiceInternalErrorExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource handler has returned that a non-transient resource limit
  # was reached on the service side.
  class ServiceLimitExceededException < ServiceError
    json_error ServiceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct TypeNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified extension doesn't exist in the CloudFormation registry.
  class TypeNotFoundException < ServiceError
    json_error TypeNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct UnsupportedActionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource doesn't support this resource operation.
  class UnsupportedActionException < ServiceError
    json_error UnsupportedActionExceptionPayload, message: message, message_key: "Message"
  end

  class UpdateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource type.
    member type_name : ::String, "TypeName", required: true

    # **Required.**
    # The identifier for the resource.
    #
    # You can specify the primary identifier, or any secondary identifier
    # defined for the resource type in its resource schema. You can only
    # specify one identifier. Primary identifiers can be specified as a
    # string or JSON; secondary identifiers must be specified as JSON.
    #
    # For compound primary identifiers (that is, one that consists of
    # multiple resource properties strung together), to specify the primary
    # identifier as a string, list the property values *in the order they
    # are specified* in the primary identifier definition, separated by `|`.
    #
    # For more information, see [Identifying
    # resources](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-identifier.html)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # A JavaScript Object Notation (JSON) document listing the patch
    # operations that represent the updates to apply to the current resource
    # properties. For details, see [Composing the patch
    # document](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-update.html#resource-operations-update-patch)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member patch_document : ::String, "PatchDocument", required: true

    # For private resource types, the type version to use in this resource
    # operation. If you do not specify a resource version, CloudFormation
    # uses the default version.
    member type_version_id : ::String, "TypeVersionId"

    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role for Cloud Control API to use when performing this resource
    # operation. The role specified must have the permissions required for
    # this operation. The necessary permissions for each event handler are
    # defined in the `handlers` section of the [resource type definition
    # schema](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html).
    #
    # If you do not specify a role, Cloud Control API uses a temporary
    # session created using your Amazon Web Services user credentials.
    #
    # For more information, see [Specifying
    # credentials](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations.html#resource-operations-permissions)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member role_arn : ::String, "RoleArn"

    # A unique identifier to ensure the idempotency of the resource request.
    # As a best practice, specify this token to ensure idempotency, so that
    # Amazon Web Services Cloud Control API can accurately distinguish
    # between request retries and new resource requests. You might retry a
    # resource request to ensure that it was successfully received.
    #
    # A client token is valid for 36 hours once used. After that, a resource
    # request with the same client token is treated as a new request.
    #
    # If you do not specify a client token, one is generated for inclusion
    # in the request.
    #
    # For more information, see [Ensuring resource operation requests are
    # unique](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations.html#resource-operations-idempotency)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_name="
      @type_name.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", patch_document="
      io << "[REDACTED]"
      io << ", type_version_id="
      @type_version_id.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdateResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents the current status of the resource update request.
    #
    # Use the `RequestToken` of the `ProgressEvent` with
    # [GetResourceRequestStatus](https://docs.aws.amazon.com/cloudcontrolapi/latest/APIReference/API_GetResourceRequestStatus.html)
    # to return the current status of a resource operation request.
    member progress_event : AWS::CloudControl::ProgressEvent, "ProgressEvent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " progress_event="
      io << "[REDACTED]"
      io << ">"
    end
  end
end
