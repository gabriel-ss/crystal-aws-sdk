require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LambdaWeb
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the access denied error.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permission to perform this operation. Check the IAM
  # policies for your identity and any resource-based policy on the web
  # function.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The quotas that apply to web functions in your account in the current
  # AWS Region.
  class AccountQuotas
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum total number of Arm vCPUs that you can allocate across all
    # of your web functions in the current AWS Region.
    member max_total_arm_v_cpus : ::Int32, "maxTotalArmVCpus", required: true

    # **Required.**
    # The maximum number of requests per second allowed across all of your
    # web function endpoints in your account in the current AWS Region.
    member max_total_rate_limit : ::Int32, "maxTotalRateLimit", required: true

    # **Required.**
    # The maximum number of revisions that a single web function can have.
    member max_revisions_per_function : ::Int32, "maxRevisionsPerFunction", required: true

    # **Required.**
    # The maximum number of endpoints that a single web function can have.
    member max_endpoints_per_function : ::Int32, "maxEndpointsPerFunction", required: true

    define_shape_methods
  end

  # Contains your current web function usage for the current AWS Region.
  class AccountUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of web functions in your account in the current AWS Region.
    # This count includes web functions in all states, not only functions in
    # the `Active` state.
    member function_count : ::Int32, "functionCount", required: true

    define_shape_methods
  end

  # The log level for application logs. Lambda sends logs at the selected
  # level and at all more severe levels. Possible values, from least to most
  # severe:
  #
  # - `TRACE` – The most detailed information, for tracing code paths.
  # - `DEBUG` – Detailed information for debugging.
  # - `INFO` – General information about application progress.
  # - `WARN` – Potential issues that don't prevent the application from
  #   running.
  # - `ERROR` – Errors that prevent an operation from completing.
  # - `FATAL` – Severe errors that cause the application to stop.
  ::AWS::Core.define_aws_enum(::AWS::LambdaWeb::ApplicationLogLevel, ApplicationLogLevel,
    {Trace, "TRACE", ""},
    {Debug, "DEBUG", ""},
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
    {Error, "ERROR", ""},
    {Fatal, "FATAL", ""},
  )

  # The authorization type for a web function endpoint.
  #
  # Valid values:
  #
  # - `ApplicationManaged` – Your application handles authorization.
  # - `IamAuth` – Lambda uses IAM to authorize requests, which must be
  #   signed with Signature Version 4 (SigV4).
  ::AWS::Core.define_aws_enum(::AWS::LambdaWeb::AuthType, AuthType,
    {ApplicationManaged, "ApplicationManaged", ""},
    {IamAuth, "IamAuth", ""},
  )

  # The auto-deployment mode for a web function endpoint.
  #
  # Valid values:
  #
  # - `LatestRevision` – The endpoint automatically serves the newest
  #   revision.
  # - `Disabled` – Revision routing stays fixed until you change it.
  ::AWS::Core.define_aws_enum(::AWS::LambdaWeb::AutoDeploymentMode, AutoDeploymentMode,
    {LatestRevision, "LatestRevision", ""},
    {Disabled, "Disabled", ""},
  )

  # The build configuration for a web function revision, including code
  # location and runtime settings.
  class BuildConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The code configuration specifying where the deployment artifact is
    # stored.
    member code_config : AWS::LambdaWeb::CodeConfig, "codeConfig", required: true

    # **Required.**
    # The runtime configuration for the revision.
    member runtime_config : AWS::LambdaWeb::RuntimeConfig, "runtimeConfig", required: true

    define_shape_methods
  end

  # The code configuration specifying the location of the deployment
  # artifact.
  class CodeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 location of the deployment artifact.
    member s3_object : AWS::LambdaWeb::S3Object, "s3Object", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the conflict.
    member message : ::String, "message"

    # The identifier of the resource in conflict.
    member resource_id : ::String, "resourceId"

    # The type of the resource in conflict.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. For
  # example, the resource is being modified by another request, you tried to
  # delete a revision that is serving traffic on an endpoint, or the policy
  # revision ID that you specified doesn't match the current policy. Resolve
  # the conflict and try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The request to create a web function endpoint.
  class CreateWebFunctionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function to create the endpoint for.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    # **Required.**
    # The name of the endpoint to create. The name can contain letters,
    # numbers, hyphens (-), and underscores (_), and can't begin or end with
    # a hyphen or an underscore. The name is limited to 64 characters in
    # length.
    member endpoint_name : ::String, "endpointName", required: true

    # A description of the endpoint.
    member description : ::String, "description"

    # **Required.**
    # The type of endpoint to create. Determines how traffic is served and
    # routed across Regions.
    #
    # Valid values:
    #
    # - `HomeRegion` – Serves traffic from the Region where you created
    #   the web function.
    # - `MultiRegion` – Replicates across the Regions that you choose and
    #   routes each request to the nearest one.
    # - `PerRegion` – Creates a separate endpoint in each Region that you
    #   choose.
    member endpoint_type : (AWS::LambdaWeb::EndpointType | ::String), "endpointType", converter: AWS::LambdaWeb::Converters::EndpointType, required: true

    # **Required.**
    # The authorization type for the endpoint.
    #
    # Valid values:
    #
    # - `ApplicationManaged` – Your application handles authorization.
    # - `IamAuth` – Lambda uses IAM to authorize requests, which must be
    #   signed with Signature Version 4 (SigV4).
    member auth_type : (AWS::LambdaWeb::AuthType | ::String), "authType", converter: AWS::LambdaWeb::Converters::AuthType, required: true

    # The auto-deployment mode for the endpoint. Controls whether the
    # endpoint automatically serves the newest revision. If you don't
    # specify a value, the default is `Disabled`, and this default is
    # returned in the response.
    #
    # Valid values:
    #
    # - `LatestRevision` – The endpoint automatically serves the newest
    #   revision.
    # - `Disabled` – Revision routing stays fixed until you change it.
    member auto_deployment_mode : (AWS::LambdaWeb::AutoDeploymentMode | ::String), "autoDeploymentMode", converter: AWS::LambdaWeb::Converters::AutoDeploymentMode

    # A list of revision weights that determine how traffic is distributed
    # across revisions. You can specify up to two revisions for canary or
    # blue-green deployments.
    member revision_weights : ::Array(AWS::LambdaWeb::RevisionWeight), "revisionWeights"

    # The list of Regions for the endpoint. Required when the endpoint type
    # is `MultiRegion` or `PerRegion`: specify at least one Region other
    # than the Region where you create the endpoint (the home Region). The
    # home Region is added automatically if you don't include it; specifying
    # only the home Region isn't allowed. When the endpoint type is
    # `HomeRegion`, omit this field or specify only the home Region.
    member regions : ::Array(::String), "regions"

    # The scaling configuration for the endpoint. There is no default value.
    # If you don't specify a scaling configuration, it is absent from the
    # response.
    member scaling_config : AWS::LambdaWeb::ScalingConfig, "scalingConfig"

    # The throttling configuration for the endpoint. There is no default
    # value. If you don't specify a throttling configuration, it is absent
    # from the response.
    member throttle_config : AWS::LambdaWeb::ThrottleConfig, "throttleConfig"

    define_shape_methods
  end

  # Contains details about the created endpoint.
  class CreateWebFunctionEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member function_arn : ::String, "functionArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint.
    member endpoint_arn : ::String, "endpointArn", required: true

    # **Required.**
    # The name of the endpoint.
    member endpoint_name : ::String, "endpointName", required: true

    # **Required.**
    member endpoint_type : (AWS::LambdaWeb::EndpointType | ::String), "endpointType", converter: AWS::LambdaWeb::Converters::EndpointType, required: true

    # **Required.**
    # The domain name assigned to the endpoint.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    member auth_type : (AWS::LambdaWeb::AuthType | ::String), "authType", converter: AWS::LambdaWeb::Converters::AuthType, required: true

    # **Required.**
    member auto_deployment_mode : (AWS::LambdaWeb::AutoDeploymentMode | ::String), "autoDeploymentMode", converter: AWS::LambdaWeb::Converters::AutoDeploymentMode, required: true

    # **Required.**
    # The traffic distribution across revisions for the endpoint. Each entry
    # maps a revision to a weight from 1 to 100.
    member revision_weights : ::Array(AWS::LambdaWeb::RevisionWeight), "revisionWeights", required: true

    # **Required.**
    # The Regions configured for the endpoint.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The current state of the endpoint.
    member state : (AWS::LambdaWeb::EndpointState | ::String), "state", converter: AWS::LambdaWeb::Converters::EndpointState, required: true

    # **Required.**
    # The reason for the current state of the endpoint.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The list of regional endpoint configurations.
    member regional_endpoints : ::Hash(::String, AWS::LambdaWeb::RegionalEndpoint), "regionalEndpoints", required: true

    # **Required.**
    # The date and time the endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the endpoint.
    member description : ::String, "description"

    member scaling_config : AWS::LambdaWeb::ScalingConfig, "scalingConfig"

    member throttle_config : AWS::LambdaWeb::ThrottleConfig, "throttleConfig"

    member update_status : (AWS::LambdaWeb::EndpointUpdateStatus | ::String), "updateStatus", converter: AWS::LambdaWeb::Converters::EndpointUpdateStatus

    # The reason for the endpoint's most recent update status.
    member update_status_reason : ::String, "updateStatusReason"

    define_shape_methods
  end

  # The request to create a web function.
  class CreateWebFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the web function. The name can contain letters, numbers,
    # hyphens (-), and underscores (_), and can't begin or end with a hyphen
    # or an underscore. The name is limited to 64 characters in length.
    member function_name : ::String, "functionName", required: true

    # The configuration for the initial revision of the web function,
    # including code and service settings.
    member revision_config : AWS::LambdaWeb::RevisionConfig, "revisionConfig"

    # The configuration for the initial endpoint of the web function.
    member endpoint_config : AWS::LambdaWeb::EndpointConfig, "endpointConfig"

    # A map of tag keys and values to apply to the web function.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_name="
      @function_name.inspect(io)
      io << ", revision_config="
      io << "[REDACTED]"
      io << ", endpoint_config="
      @endpoint_config.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains details about the created web function.
  class CreateWebFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the web function.
    member function_name : ::String, "functionName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member function_arn : ::String, "functionArn", required: true

    # **Required.**
    # The current state of the web function.
    member state : (AWS::LambdaWeb::FunctionState | ::String), "state", converter: AWS::LambdaWeb::Converters::FunctionState, required: true

    # **Required.**
    # The reason for the current state of the web function.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The date and time the web function was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the web function was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A summary of the initial revision created with the web function.
    member revision : AWS::LambdaWeb::FunctionRevisionSummary, "revision"

    # A summary of the initial endpoint created with the web function.
    member endpoint : AWS::LambdaWeb::FunctionEndpointSummary, "endpoint"

    # A map of tag keys and values associated with the web function.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The request to create a web function revision.
  class CreateWebFunctionRevisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    # A description of the revision.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the AWS Key Management Service (AWS
    # KMS) key used to encrypt the revision's code and environment
    # variables.
    member kms_key_arn : ::String, "kmsKeyArn"

    # **Required.**
    # The build configuration for the revision, including code location and
    # runtime settings.
    member build_config : AWS::LambdaWeb::BuildConfig, "buildConfig", required: true

    # **Required.**
    # The service configuration for the revision, including execution role,
    # timeout, and concurrency settings.
    member service_config : AWS::LambdaWeb::ServiceConfig, "serviceConfig", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_name="
      @function_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", build_config="
      @build_config.inspect(io)
      io << ", service_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about the created revision.
  class CreateWebFunctionRevisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member function_arn : ::String, "functionArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the revision.
    member revision_arn : ::String, "revisionArn", required: true

    # **Required.**
    # The identifier of the revision.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    member build_config : AWS::LambdaWeb::BuildConfig, "buildConfig", required: true

    # **Required.**
    member service_config : AWS::LambdaWeb::ServiceConfig, "serviceConfig", required: true

    # **Required.**
    # The current state of the revision.
    member state : (AWS::LambdaWeb::RevisionState | ::String), "state", converter: AWS::LambdaWeb::Converters::RevisionState, required: true

    # **Required.**
    # The reason for the current state of the revision.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The date and time the revision was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the revision.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the AWS KMS key used to encrypt the
    # revision's code and environment variables.
    member kms_key_arn : ::String, "kmsKeyArn"

    # A list of errors encountered during revision creation. This field is
    # absent when the revision has no errors.
    member errors : ::Array(AWS::LambdaWeb::RevisionError), "errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_arn="
      @function_arn.inspect(io)
      io << ", revision_arn="
      @revision_arn.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", build_config="
      @build_config.inspect(io)
      io << ", service_config="
      io << "[REDACTED]"
      io << ", state="
      @state.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # The request to delete a resource-based policy.
  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # The revision ID of the policy. Use this to prevent deleting a policy
    # that has been updated since you last retrieved it. If you don't
    # specify a value, the policy is deleted regardless of its current
    # revision.
    member revision_id : ::String, "revisionId", ignore_serialize: true, http: {location: :query, wire: "RevisionId"}

    define_shape_methods
  end

  # The request to delete a web function endpoint.
  class DeleteWebFunctionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    # **Required.**
    # The endpoint to delete.
    #
    # You can specify either of the following:
    #
    # - The endpoint name, for example `my-endpoint`.
    # - The endpoint ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the endpoint name, it is limited to 64 characters in length.
    member endpoint_name : ::String, "endpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "endpointName"}

    define_shape_methods
  end

  # The request to delete a web function.
  class DeleteWebFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function to delete.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    define_shape_methods
  end

  # The request to delete a web function revision.
  class DeleteWebFunctionRevisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    # **Required.**
    # The revision to delete.
    #
    # You can specify either of the following:
    #
    # - The revision identifier.
    # - The revision ARN.
    #
    # The length constraint applies only to the full ARN.
    member revision_id : ::String, "revisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "revisionId"}

    define_shape_methods
  end

  # The configuration for a web function endpoint.
  class EndpointConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the endpoint. The name can contain letters, numbers,
    # hyphens (-), and underscores (_), and can't begin or end with a hyphen
    # or an underscore. The name is limited to 64 characters in length.
    member endpoint_name : ::String, "endpointName", required: true

    # **Required.**
    # The type of endpoint. Determines how traffic is served and routed
    # across Regions.
    #
    # Valid values:
    #
    # - `HomeRegion` – Serves traffic from the Region where you created
    #   the web function.
    # - `MultiRegion` – Replicates across the Regions that you choose and
    #   routes each request to the nearest one.
    # - `PerRegion` – Creates a separate endpoint in each Region that you
    #   choose.
    member endpoint_type : (AWS::LambdaWeb::EndpointType | ::String), "endpointType", converter: AWS::LambdaWeb::Converters::EndpointType, required: true

    # **Required.**
    # The authorization type for the endpoint.
    #
    # Valid values:
    #
    # - `ApplicationManaged` – Your application handles authorization.
    # - `IamAuth` – Lambda uses IAM to authorize requests, which must be
    #   signed with Signature Version 4 (SigV4).
    member auth_type : (AWS::LambdaWeb::AuthType | ::String), "authType", converter: AWS::LambdaWeb::Converters::AuthType, required: true

    # A description of the endpoint.
    member description : ::String, "description"

    # The auto-deployment mode for the endpoint. If you don't specify a
    # value, the default is `Disabled`, and this default is returned in the
    # response.
    #
    # Valid values:
    #
    # - `LatestRevision` – The endpoint automatically serves the newest
    #   revision.
    # - `Disabled` – Revision routing stays fixed until you change it.
    member auto_deployment_mode : (AWS::LambdaWeb::AutoDeploymentMode | ::String), "autoDeploymentMode", converter: AWS::LambdaWeb::Converters::AutoDeploymentMode

    # The list of Regions for the endpoint. Required when the endpoint type
    # is `MultiRegion` or `PerRegion`: specify at least one Region other
    # than the Region where you create the endpoint (the home Region). The
    # home Region is added automatically if you don't include it; specifying
    # only the home Region isn't allowed. When the endpoint type is
    # `HomeRegion`, omit this field or specify only the home Region.
    member regions : ::Array(::String), "regions"

    # The scaling configuration for the endpoint.
    member scaling_config : AWS::LambdaWeb::ScalingConfig, "scalingConfig"

    # The throttling configuration for the endpoint.
    member throttle_config : AWS::LambdaWeb::ThrottleConfig, "throttleConfig"

    define_shape_methods
  end

  # The state of a web function endpoint. Possible values:
  #
  # - `Pending` – The endpoint is being created.
  # - `Active` – The endpoint is ready to receive traffic.
  # - `Failed` – Endpoint creation or update failed.
  # - `Deleting` – The endpoint is being deleted.
  ::AWS::Core.define_aws_enum(::AWS::LambdaWeb::EndpointState, EndpointState,
    {Pending, "Pending", ""},
    {Active, "Active", ""},
    {Failed, "Failed", ""},
    {Deleting, "Deleting", ""},
  )

  # The type of a web function endpoint.
  #
  # Valid values:
  #
  # - `HomeRegion` – Serves traffic from the Region where you created the
  #   web function.
  # - `MultiRegion` – Replicates across the Regions that you choose and
  #   routes each request to the nearest one.
  # - `PerRegion` – Creates a separate endpoint in each Region that you
  #   choose.
  ::AWS::Core.define_aws_enum(::AWS::LambdaWeb::EndpointType, EndpointType,
    {HomeRegion, "HomeRegion", ""},
    {MultiRegion, "MultiRegion", ""},
    {PerRegion, "PerRegion", ""},
  )

  # The status of the most recent update to an endpoint. Possible values:
  #
  # - `InProgress` – The update is in progress.
  # - `Successful` – The update completed successfully.
  # - `Failed` – The update failed.
  ::AWS::Core.define_aws_enum(::AWS::LambdaWeb::EndpointUpdateStatus, EndpointUpdateStatus,
    {InProgress, "InProgress", ""},
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
  )

  # A filter to apply when listing resources.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the filter field.
    member name : ::String, "name", required: true

    # **Required.**
    # The values to match for the filter.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # A summary of a web function endpoint.
  class FunctionEndpointSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint.
    member endpoint_arn : ::String, "endpointArn", required: true

    # **Required.**
    # The name of the endpoint.
    member endpoint_name : ::String, "endpointName", required: true

    # **Required.**
    # The type of the endpoint.
    member endpoint_type : (AWS::LambdaWeb::EndpointType | ::String), "endpointType", converter: AWS::LambdaWeb::Converters::EndpointType, required: true

    # **Required.**
    # The domain name of the endpoint.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The authorization type for the endpoint.
    member auth_type : (AWS::LambdaWeb::AuthType | ::String), "authType", converter: AWS::LambdaWeb::Converters::AuthType, required: true

    # **Required.**
    # The auto-deployment mode for the endpoint.
    member auto_deployment_mode : (AWS::LambdaWeb::AutoDeploymentMode | ::String), "autoDeploymentMode", converter: AWS::LambdaWeb::Converters::AutoDeploymentMode, required: true

    # **Required.**
    # The revision weights for the endpoint.
    member revision_weights : ::Array(AWS::LambdaWeb::RevisionWeight), "revisionWeights", required: true

    # **Required.**
    # The list of Regions for the endpoint.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The current state of the endpoint.
    member state : (AWS::LambdaWeb::EndpointState | ::String), "state", converter: AWS::LambdaWeb::Converters::EndpointState, required: true

    # **Required.**
    # The reason for the current state of the endpoint.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The date and time the endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the endpoint.
    member description : ::String, "description"

    # The scaling configuration for the endpoint. This field is absent if
    # the endpoint has no scaling configuration.
    member scaling_config : AWS::LambdaWeb::ScalingConfig, "scalingConfig"

    # The throttling configuration for the endpoint. This field is absent if
    # the endpoint has no throttling configuration.
    member throttle_config : AWS::LambdaWeb::ThrottleConfig, "throttleConfig"

    # The status of the most recent update to the endpoint.
    member update_status : (AWS::LambdaWeb::EndpointUpdateStatus | ::String), "updateStatus", converter: AWS::LambdaWeb::Converters::EndpointUpdateStatus

    # The reason for the current update status of the endpoint.
    member update_status_reason : ::String, "updateStatusReason"

    define_shape_methods
  end

  # A summary of a web function revision.
  class FunctionRevisionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the revision.
    member revision_arn : ::String, "revisionArn", required: true

    # **Required.**
    # The identifier of the revision.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The current state of the revision.
    member state : (AWS::LambdaWeb::RevisionState | ::String), "state", converter: AWS::LambdaWeb::Converters::RevisionState, required: true

    # **Required.**
    # The reason for the current state of the revision.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The date and time the revision was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # A description of the revision.
    member description : ::String, "description"

    define_shape_methods
  end

  # The state of a web function. Possible values:
  #
  # - `Pending` – The function is being created.
  # - `Active` – The function is ready to use.
  # - `Failed` – Function creation or update failed.
  # - `Deleting` – The function is being deleted.
  ::AWS::Core.define_aws_enum(::AWS::LambdaWeb::FunctionState, FunctionState,
    {Pending, "Pending", ""},
    {Active, "Active", ""},
    {Failed, "Failed", ""},
    {Deleting, "Deleting", ""},
  )

  # A summary of a web function.
  class FunctionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the web function.
    member function_name : ::String, "functionName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member function_arn : ::String, "functionArn", required: true

    # **Required.**
    # The current state of the web function.
    member state : (AWS::LambdaWeb::FunctionState | ::String), "state", converter: AWS::LambdaWeb::Converters::FunctionState, required: true

    # **Required.**
    # The reason for the current state of the web function.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The date and time the web function was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the web function was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The request to retrieve a resource-based policy.
  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  # Contains the resource-based policy and its revision ID.
  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON-formatted resource-based policy attached to the web function.
    member policy : ::String, "Policy", required: true

    # **Required.**
    # The revision ID of the policy.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  class GetWebAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Contains your AWS Lambda Web Functions account quotas and usage for the
  # current AWS Region.
  class GetWebAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The quotas that apply to web functions in your account in the current
    # AWS Region.
    member account_quotas : AWS::LambdaWeb::AccountQuotas, "accountQuotas", required: true

    # **Required.**
    # The current web function usage for your account in the current AWS
    # Region.
    member account_usage : AWS::LambdaWeb::AccountUsage, "accountUsage", required: true

    define_shape_methods
  end

  # The request to retrieve a web function endpoint.
  class GetWebFunctionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    # **Required.**
    # The endpoint to retrieve.
    #
    # You can specify either of the following:
    #
    # - The endpoint name, for example `my-endpoint`.
    # - The endpoint ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the endpoint name, it is limited to 64 characters in length.
    member endpoint_name : ::String, "endpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "endpointName"}

    define_shape_methods
  end

  # Contains details about the web function endpoint.
  class GetWebFunctionEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member function_arn : ::String, "functionArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint.
    member endpoint_arn : ::String, "endpointArn", required: true

    # **Required.**
    # The name of the endpoint.
    member endpoint_name : ::String, "endpointName", required: true

    # **Required.**
    member endpoint_type : (AWS::LambdaWeb::EndpointType | ::String), "endpointType", converter: AWS::LambdaWeb::Converters::EndpointType, required: true

    # **Required.**
    # The domain name assigned to the endpoint.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    member auth_type : (AWS::LambdaWeb::AuthType | ::String), "authType", converter: AWS::LambdaWeb::Converters::AuthType, required: true

    # **Required.**
    member auto_deployment_mode : (AWS::LambdaWeb::AutoDeploymentMode | ::String), "autoDeploymentMode", converter: AWS::LambdaWeb::Converters::AutoDeploymentMode, required: true

    # **Required.**
    # The traffic distribution across revisions for the endpoint. Each entry
    # maps a revision to a weight from 1 to 100.
    member revision_weights : ::Array(AWS::LambdaWeb::RevisionWeight), "revisionWeights", required: true

    # **Required.**
    # The Regions configured for the endpoint.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The current state of the endpoint.
    member state : (AWS::LambdaWeb::EndpointState | ::String), "state", converter: AWS::LambdaWeb::Converters::EndpointState, required: true

    # **Required.**
    # The reason for the current state of the endpoint.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The list of regional endpoint configurations.
    member regional_endpoints : ::Hash(::String, AWS::LambdaWeb::RegionalEndpoint), "regionalEndpoints", required: true

    # **Required.**
    # The date and time the endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the endpoint.
    member description : ::String, "description"

    member scaling_config : AWS::LambdaWeb::ScalingConfig, "scalingConfig"

    member throttle_config : AWS::LambdaWeb::ThrottleConfig, "throttleConfig"

    member update_status : (AWS::LambdaWeb::EndpointUpdateStatus | ::String), "updateStatus", converter: AWS::LambdaWeb::Converters::EndpointUpdateStatus

    # The reason for the endpoint's most recent update status.
    member update_status_reason : ::String, "updateStatusReason"

    define_shape_methods
  end

  # The request to retrieve a web function.
  class GetWebFunctionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function to retrieve.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    define_shape_methods
  end

  # Contains details about the web function.
  class GetWebFunctionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the web function.
    member function_name : ::String, "functionName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member function_arn : ::String, "functionArn", required: true

    # **Required.**
    # The current state of the web function.
    member state : (AWS::LambdaWeb::FunctionState | ::String), "state", converter: AWS::LambdaWeb::Converters::FunctionState, required: true

    # **Required.**
    # The reason for the current state of the web function.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The date and time the web function was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the web function was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The request to retrieve a web function revision.
  class GetWebFunctionRevisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    # **Required.**
    # The revision to retrieve.
    #
    # You can specify either of the following:
    #
    # - The revision identifier.
    # - The revision ARN.
    #
    # The length constraint applies only to the full ARN.
    member revision_id : ::String, "revisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "revisionId"}

    define_shape_methods
  end

  # Contains details about the web function revision.
  class GetWebFunctionRevisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member function_arn : ::String, "functionArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the revision.
    member revision_arn : ::String, "revisionArn", required: true

    # **Required.**
    # The identifier of the revision.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    member build_config : AWS::LambdaWeb::BuildConfig, "buildConfig", required: true

    # **Required.**
    member service_config : AWS::LambdaWeb::ServiceConfig, "serviceConfig", required: true

    # **Required.**
    # The current state of the revision.
    member state : (AWS::LambdaWeb::RevisionState | ::String), "state", converter: AWS::LambdaWeb::Converters::RevisionState, required: true

    # **Required.**
    # The reason for the current state of the revision.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The date and time the revision was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the revision.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the AWS KMS key used to encrypt the
    # revision's code and environment variables.
    member kms_key_arn : ::String, "kmsKeyArn"

    # A list of errors encountered during revision creation. This field is
    # absent when the revision has no errors.
    member errors : ::Array(AWS::LambdaWeb::RevisionError), "errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " function_arn="
      @function_arn.inspect(io)
      io << ", revision_arn="
      @revision_arn.inspect(io)
      io << ", revision_id="
      @revision_id.inspect(io)
      io << ", build_config="
      @build_config.inspect(io)
      io << ", service_config="
      io << "[REDACTED]"
      io << ", state="
      @state.inspect(io)
      io << ", state_reason="
      @state_reason.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing the internal error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because of an internal error in the service. Retry
  # the request. If the error persists, open a support case.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The request to list tags for a resource.
  class ListTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member resource : ::String, "resource", ignore_serialize: true, required: true, http: {location: :label, wire: "resource"}

    define_shape_methods
  end

  # Contains the list of tags.
  class ListTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of tag keys and values associated with the web function.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # The request to list web function endpoints.
  class ListWebFunctionEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    # A list of filters to apply to the results. Supported filter names:
    # `authType`, `autoDeploymentMode`, `endpointType`, `state`, and
    # `updateStatus`. If you don't specify a filter, the operation returns
    # all endpoints for the web function.
    member filters : ::Array(AWS::LambdaWeb::Filter), "filters"

    # The maximum number of results to return in a single call. Minimum
    # value of 1, maximum value of 50. Default is 50.
    member max_results : ::Int32, "maxResults"

    # The pagination token that's returned by a previous request to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains the list of web function endpoints.
  class ListWebFunctionEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of endpoint summaries for the web function.
    member endpoints : ::Array(AWS::LambdaWeb::FunctionEndpointSummary), "endpoints", required: true

    # The pagination token that's included if more results are available.
    # Use this value as the `nextToken` request parameter in a subsequent
    # call to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request to list web function revisions.
  class ListWebFunctionRevisionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    # A list of filters to apply to the results. The only supported filter
    # name is `state`. If you don't specify a filter, the operation returns
    # all revisions for the web function.
    member filters : ::Array(AWS::LambdaWeb::Filter), "filters"

    # The maximum number of results to return in a single call. Minimum
    # value of 1, maximum value of 50. Default is 50.
    member max_results : ::Int32, "maxResults"

    # The pagination token that's returned by a previous request to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains the list of web function revisions.
  class ListWebFunctionRevisionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of revision summaries for the web function.
    member revisions : ::Array(AWS::LambdaWeb::FunctionRevisionSummary), "revisions", required: true

    # The pagination token that's included if more results are available.
    # Use this value as the `nextToken` request parameter in a subsequent
    # call to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request to list web functions.
  class ListWebFunctionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of filters to apply to the results. The only supported filter
    # name is `state`. If you don't specify a filter, the operation returns
    # all web functions.
    member filters : ::Array(AWS::LambdaWeb::Filter), "filters"

    # The maximum number of results to return in a single call. Minimum
    # value of 1, maximum value of 50. Default is 50.
    member max_results : ::Int32, "maxResults"

    # The pagination token that's returned by a previous request to retrieve
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains the list of web functions.
  class ListWebFunctionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of web function summaries.
    member functions : ::Array(AWS::LambdaWeb::FunctionSummary), "functions", required: true

    # The pagination token that's included if more results are available.
    # Use this value as the `nextToken` request parameter in a subsequent
    # call to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The logging configuration for a web function revision.
  class LoggingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the Amazon CloudWatch Logs log group the web function
    # sends logs to. If you don't specify a value, the default is
    # `/aws/lambda/web/{functionName}`, and this default is returned in the
    # response.
    member log_group : ::String, "logGroup"

    # The log level for application logs emitted by the web function. If you
    # don't specify a value, the default is `INFO`, and this default is
    # returned in the response.
    member application_log_level : (AWS::LambdaWeb::ApplicationLogLevel | ::String), "applicationLogLevel", converter: AWS::LambdaWeb::Converters::ApplicationLogLevel

    # The log level for system logs emitted by the Lambda runtime. If you
    # don't specify a value, the default is `INFO`, and this default is
    # returned in the response.
    member system_log_level : (AWS::LambdaWeb::SystemLogLevel | ::String), "systemLogLevel", converter: AWS::LambdaWeb::Converters::SystemLogLevel

    define_shape_methods
  end

  # The request to add or update a resource-based policy.
  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The JSON-formatted resource-based policy to attach to the web
    # function.
    member policy : ::String, "Policy", required: true

    # The revision ID of the existing policy. Use this to prevent conflicts
    # when updating a policy concurrently. If you don't specify a value, the
    # update proceeds without checking the current revision.
    member revision_id : ::String, "RevisionId"

    define_shape_methods
  end

  # Contains the resource-based policy and its revision ID.
  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON-formatted resource-based policy attached to the web function.
    member policy : ::String, "Policy", required: true

    # **Required.**
    # The revision ID of the policy. Use this value in subsequent
    # `PutResourcePolicy` or `DeleteResourcePolicy` requests to prevent
    # conflicts.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  # Represents the endpoint configuration and state in a specific Region.
  class RegionalEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The authorization type for the regional endpoint.
    member auth_type : (AWS::LambdaWeb::AuthType | ::String), "authType", converter: AWS::LambdaWeb::Converters::AuthType, required: true

    # **Required.**
    # The revision weights for the regional endpoint.
    member revision_weights : ::Array(AWS::LambdaWeb::RevisionWeight), "revisionWeights", required: true

    # **Required.**
    # The current state of the regional endpoint.
    member state : (AWS::LambdaWeb::EndpointState | ::String), "state", converter: AWS::LambdaWeb::Converters::EndpointState, required: true

    # **Required.**
    # The reason for the current state of the regional endpoint.
    member state_reason : ::String, "stateReason", required: true

    # The domain name of the regional endpoint.
    member domain_name : ::String, "domainName"

    # The scaling configuration for the regional endpoint. This field is
    # absent if the endpoint has no scaling configuration.
    member scaling_config : AWS::LambdaWeb::ScalingConfig, "scalingConfig"

    # The throttling configuration for the regional endpoint. This field is
    # absent if the endpoint has no throttling configuration.
    member throttle_config : AWS::LambdaWeb::ThrottleConfig, "throttleConfig"

    # The status of the most recent update to the regional endpoint.
    member update_status : (AWS::LambdaWeb::EndpointUpdateStatus | ::String), "updateStatus", converter: AWS::LambdaWeb::Converters::EndpointUpdateStatus

    # The reason for the current update status of the regional endpoint.
    member update_status_reason : ::String, "updateStatusReason"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the resource not found error.
    member message : ::String, "message"

    # The identifier of the resource that was not found.
    member resource_id : ::String, "resourceId"

    # The type of the resource that was not found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The specified web function, revision, endpoint, or resource-based policy
  # doesn't exist. Verify the resource identifier and try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The configuration for a web function revision, including code build
  # settings and service configuration.
  class RevisionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The build configuration for the revision.
    member build_config : AWS::LambdaWeb::BuildConfig, "buildConfig", required: true

    # **Required.**
    # The service configuration for the revision.
    member service_config : AWS::LambdaWeb::ServiceConfig, "serviceConfig", required: true

    # A description of the revision.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the AWS Key Management Service (AWS
    # KMS) key used to encrypt the revision's code and environment
    # variables.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " build_config="
      @build_config.inspect(io)
      io << ", service_config="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ">"
    end
  end

  # A single error encountered while creating or reading a web function
  # revision. The error describes the affected attribute, an error code, and
  # a human-readable message. This structure is present only when the
  # revision has errors.
  class RevisionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the revision attribute that the error applies to.
    member attribute : ::String, "attribute", required: true

    # **Required.**
    # A short, machine-readable code that identifies the error.
    member error_code : ::String, "errorCode", required: true

    # **Required.**
    # A human-readable message describing the error.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # The state of a web function revision. Possible values:
  #
  # - `Pending` – The revision is being built.
  # - `Active` – The revision is ready to serve traffic.
  # - `Failed` – The revision build failed.
  ::AWS::Core.define_aws_enum(::AWS::LambdaWeb::RevisionState, RevisionState,
    {Pending, "Pending", ""},
    {Active, "Active", ""},
    {Failed, "Failed", ""},
  )

  # Specifies a revision and its traffic weight for an endpoint. You can
  # assign weights to up to two revisions to split traffic for canary or
  # blue-green deployments.
  class RevisionWeight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the revision.
    member revision_id : ::String, "revisionId", required: true

    # **Required.**
    # The percentage of traffic to route to this revision. Minimum value of
    # 1, maximum value of 100.
    member weight : ::Int32, "weight", required: true

    define_shape_methods
  end

  # The runtime configuration for a web function revision.
  class RuntimeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The runtime identifier for the web function (for example, a Node.js
    # runtime identifier).
    member runtime : ::String, "runtime", required: true

    define_shape_methods
  end

  # The Amazon S3 location of a deployment artifact.
  class S3Object
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The Amazon S3 object key.
    member key : ::String, "key", required: true

    # The version ID of the Amazon S3 object.
    member version_id : ::String, "versionId"

    define_shape_methods
  end

  # The scaling configuration for a web function endpoint.
  class ScalingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of concurrent execution environments for the
    # endpoint. Minimum value of 2, maximum value of 10000. There is no
    # default value. If you don't specify a value, the scaling configuration
    # is absent from the response. On an update, omit `scalingConfig` to
    # keep the current value, or specify an empty object to clear a
    # previously set value.
    member max_environments : ::Int32, "maxEnvironments"

    define_shape_methods
  end

  # The service configuration for a web function revision, including
  # execution role, timeout, VPC network access, concurrency, and telemetry
  # settings.
  class ServiceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM role that the web function assumes when it runs.
    # This role provides permissions to access AWS services and resources.
    member execution_role_arn : ::String, "executionRoleArn", required: true

    # The amount of time (in seconds) that Lambda allows the web function to
    # run before stopping it. Minimum value of 3, maximum value of 900. If
    # you don't specify a value, the default is 30, and this default is
    # returned in the response.
    member timeout_seconds : ::Int32, "timeoutSeconds", default: 30

    # The Amazon Resource Name (ARN) of the Lambda network connector that
    # gives the web function access to resources in your VPC. You must
    # specify the fully qualified ARN, including the connector version,
    # which pins the revision to that version. If the network connector is
    # deleted, invocations of revisions that reference it fail. Revisions
    # that specify a network connector support only `HomeRegion` endpoints,
    # not `MultiRegion` or `PerRegion`.
    member egress_network_connector_arn : ::String, "egressNetworkConnectorArn"

    # The maximum number of concurrent requests handled per execution
    # environment. Minimum value of 1, maximum value of 128. If you don't
    # specify a value, the default is 64, and this default is returned in
    # the response.
    member max_concurrency_per_environment : ::Int32, "maxConcurrencyPerEnvironment", default: 64

    # A map of environment variable key-value pairs available to the web
    # function at runtime. Environment variable values are sensitive.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The telemetry configuration for the web function, including logging
    # settings.
    member telemetry_config : AWS::LambdaWeb::TelemetryConfig, "telemetryConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " execution_role_arn="
      @execution_role_arn.inspect(io)
      io << ", timeout_seconds="
      @timeout_seconds.inspect(io)
      io << ", egress_network_connector_arn="
      @egress_network_connector_arn.inspect(io)
      io << ", max_concurrency_per_environment="
      @max_concurrency_per_environment.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", telemetry_config="
      @telemetry_config.inspect(io)
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the quota that was exceeded.
    member message : ::String, "message"

    # The identifier of the resource that exceeded the quota.
    member resource_id : ::String, "resourceId"

    # The type of resource that exceeded the quota.
    member resource_type : ::String, "resourceType"

    # The service code of the service that owns the quota.
    member service_code : ::String, "serviceCode"

    # The quota code of the exceeded quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request would exceed a service quota, such as the maximum number of
  # web functions in your account or the maximum number of revisions or
  # endpoints per web function. Request a quota increase or reduce usage and
  # try again.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The log level for system logs from the Lambda runtime. Lambda sends logs
  # at the selected level and at all more severe levels. Possible values,
  # from least to most severe:
  #
  # - `DEBUG` – Detailed information about the runtime, for debugging.
  # - `INFO` – General information about the runtime, such as the start
  #   and end of execution.
  # - `WARN` – Potential issues detected by the runtime.
  ::AWS::Core.define_aws_enum(::AWS::LambdaWeb::SystemLogLevel, SystemLogLevel,
    {Debug, "DEBUG", ""},
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
  )

  # The request to add tags to a resource.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member resource : ::String, "resource", ignore_serialize: true, required: true, http: {location: :label, wire: "resource"}

    # **Required.**
    # A map of tag keys and values to add to the web function.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  # The telemetry configuration for a web function revision.
  class TelemetryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The logging configuration for the web function.
    member logging_config : AWS::LambdaWeb::LoggingConfig, "loggingConfig"

    define_shape_methods
  end

  # The throttling configuration for a web function endpoint.
  class ThrottleConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum request rate per second for the endpoint. The value must
    # be one of the following supported values: `0`, `100`, `200`, `300`,
    # `400`, `500`, `600`, `700`, `800`, `900`, `1000`, `2000`, `3000`,
    # `4000`, `5000`, `6000`, `7000`, `8000`, `9000`, or `10000`. The
    # maximum effective value is also bounded by your account-level maximum
    # total rate limit. There is no default value. If you don't specify a
    # value, the throttling configuration is absent from the response. On an
    # update, omit `throttleConfig` to keep the current value, or specify an
    # empty object to clear a previously set value.
    member rate_limit : ::Int32, "rateLimit"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A message describing the throttling error.
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    # The service code of the throttled service.
    member service_code : ::String, "serviceCode"

    # The quota code that was exceeded, if applicable.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request was denied because it exceeded the request rate that Lambda
  # allows for your account. Reduce the frequency of requests and retry with
  # exponential backoff.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # The request to remove tags from a resource.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member resource : ::String, "resource", ignore_serialize: true, required: true, http: {location: :label, wire: "resource"}

    # **Required.**
    # A list of tag keys to remove from the web function.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # The request to update a web function endpoint.
  class UpdateWebFunctionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The web function.
    #
    # You can specify either of the following:
    #
    # - The function name, for example `my-function`.
    # - The function ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the function name, it is limited to 64 characters in length.
    member function_name : ::String, "functionName", ignore_serialize: true, required: true, http: {location: :label, wire: "functionName"}

    # **Required.**
    # The endpoint to update.
    #
    # You can specify either of the following:
    #
    # - The endpoint name, for example `my-endpoint`.
    # - The endpoint ARN.
    #
    # The length constraint applies only to the full ARN. If you specify
    # only the endpoint name, it is limited to 64 characters in length.
    member endpoint_name : ::String, "endpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "endpointName"}

    # A description of the endpoint. Omit this field to keep the current
    # description.
    member description : ::String, "description"

    # The authorization type for the endpoint. Omit this field to keep the
    # current authorization type.
    #
    # Valid values:
    #
    # - `ApplicationManaged` – Your application handles authorization.
    # - `IamAuth` – Lambda uses IAM to authorize requests, which must be
    #   signed with Signature Version 4 (SigV4).
    member auth_type : (AWS::LambdaWeb::AuthType | ::String), "authType", converter: AWS::LambdaWeb::Converters::AuthType

    # The auto-deployment mode for the endpoint. Omit this field to keep the
    # current auto-deployment mode.
    #
    # Valid values:
    #
    # - `LatestRevision` – The endpoint automatically serves the newest
    #   revision.
    # - `Disabled` – Revision routing stays fixed until you change it.
    member auto_deployment_mode : (AWS::LambdaWeb::AutoDeploymentMode | ::String), "autoDeploymentMode", converter: AWS::LambdaWeb::Converters::AutoDeploymentMode

    # A list of revision weights that determine how traffic is distributed
    # across revisions.
    member revision_weights : ::Array(AWS::LambdaWeb::RevisionWeight), "revisionWeights"

    # The scaling configuration for the endpoint. Omit this field to keep
    # the current scaling configuration. To clear a previously set
    # `maxEnvironments` value, specify an empty object.
    member scaling_config : AWS::LambdaWeb::ScalingConfig, "scalingConfig"

    # The throttling configuration for the endpoint. Omit this field to keep
    # the current throttling configuration. To clear a previously set
    # `rateLimit` value, specify an empty object.
    member throttle_config : AWS::LambdaWeb::ThrottleConfig, "throttleConfig"

    define_shape_methods
  end

  # Contains details about the updated endpoint.
  class UpdateWebFunctionEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the web function.
    member function_arn : ::String, "functionArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the endpoint.
    member endpoint_arn : ::String, "endpointArn", required: true

    # **Required.**
    # The name of the endpoint.
    member endpoint_name : ::String, "endpointName", required: true

    # **Required.**
    member endpoint_type : (AWS::LambdaWeb::EndpointType | ::String), "endpointType", converter: AWS::LambdaWeb::Converters::EndpointType, required: true

    # **Required.**
    # The domain name assigned to the endpoint.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    member auth_type : (AWS::LambdaWeb::AuthType | ::String), "authType", converter: AWS::LambdaWeb::Converters::AuthType, required: true

    # **Required.**
    member auto_deployment_mode : (AWS::LambdaWeb::AutoDeploymentMode | ::String), "autoDeploymentMode", converter: AWS::LambdaWeb::Converters::AutoDeploymentMode, required: true

    # **Required.**
    # The traffic distribution across revisions for the endpoint. Each entry
    # maps a revision to a weight from 1 to 100.
    member revision_weights : ::Array(AWS::LambdaWeb::RevisionWeight), "revisionWeights", required: true

    # **Required.**
    # The Regions configured for the endpoint.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # The current state of the endpoint.
    member state : (AWS::LambdaWeb::EndpointState | ::String), "state", converter: AWS::LambdaWeb::Converters::EndpointState, required: true

    # **Required.**
    # The reason for the current state of the endpoint.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The list of regional endpoint configurations.
    member regional_endpoints : ::Hash(::String, AWS::LambdaWeb::RegionalEndpoint), "regionalEndpoints", required: true

    # **Required.**
    # The date and time the endpoint was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the endpoint was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the endpoint.
    member description : ::String, "description"

    member scaling_config : AWS::LambdaWeb::ScalingConfig, "scalingConfig"

    member throttle_config : AWS::LambdaWeb::ThrottleConfig, "throttleConfig"

    member update_status : (AWS::LambdaWeb::EndpointUpdateStatus | ::String), "updateStatus", converter: AWS::LambdaWeb::Converters::EndpointUpdateStatus

    # The reason for the endpoint's most recent update status.
    member update_status_reason : ::String, "updateStatusReason"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the validation error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed validation because a parameter was missing,
  # malformed, or outside the allowed range. Check the request parameters
  # and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
