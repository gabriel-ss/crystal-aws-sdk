require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::RUM
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A RUM app monitor collects telemetry data from your application and
  # sends that data to RUM. The data includes performance and reliability
  # information such as page load time, client-side errors, and user
  # behavior.
  class AppMonitor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the app monitor.
    member name : ::String, "Name"

    # The top-level internet domain name for which your application has
    # administrative authority.
    member domain : ::String, "Domain"

    # List the domain names for which your application has administrative
    # authority.
    member domain_list : ::Array(::String), "DomainList"

    # The unique ID of this app monitor.
    member id : ::String, "Id"

    # The date and time that this app monitor was created.
    member created : ::String, "Created"

    # The date and time of the most recent changes to this app monitor's
    # configuration.
    member last_modified : ::String, "LastModified"

    # The list of tag keys and values associated with this app monitor.
    member tags : ::Hash(::String, ::String), "Tags"

    # The current state of the app monitor.
    member state : (AWS::RUM::StateEnum | ::String), "State", converter: AWS::RUM::Converters::StateEnum

    # A structure that contains much of the configuration data for the app
    # monitor.
    member app_monitor_configuration : AWS::RUM::AppMonitorConfiguration, "AppMonitorConfiguration"

    # A structure that contains information about whether this app monitor
    # stores a copy of the telemetry data that RUM collects using CloudWatch
    # Logs.
    member data_storage : AWS::RUM::DataStorage, "DataStorage"

    # Specifies whether this app monitor allows the web client to define and
    # send custom events.
    #
    # For more information about custom events, see [Send custom
    # events](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-custom-events.html).
    member custom_events : AWS::RUM::CustomEvents, "CustomEvents"

    # A structure that contains the configuration for how an app monitor can
    # deobfuscate stack traces.
    member deobfuscation_configuration : AWS::RUM::DeobfuscationConfiguration, "DeobfuscationConfiguration"

    # The platform type for this app monitor. Valid values are `Web` for web
    # applications , `Android` for Android applications, and `iOS` for IOS
    # applications.
    member platform : (AWS::RUM::AppMonitorPlatform | ::String), "Platform", converter: AWS::RUM::Converters::AppMonitorPlatform

    define_shape_methods
  end

  # This structure contains much of the configuration data for the app
  # monitor.
  class AppMonitorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the Amazon Cognito identity pool that is used to authorize
    # the sending of data to RUM.
    member identity_pool_id : ::String, "IdentityPoolId"

    # A list of URLs in your website or application to exclude from RUM data
    # collection.
    #
    # You can't include both `ExcludedPages` and `IncludedPages` in the same
    # operation.
    member excluded_pages : ::Array(::String), "ExcludedPages"

    # If this app monitor is to collect data from only certain pages in your
    # application, this structure lists those pages.
    #
    # You can't include both `ExcludedPages` and `IncludedPages` in the same
    # operation.
    member included_pages : ::Array(::String), "IncludedPages"

    # A list of pages in your application that are to be displayed with a
    # "favorite" icon in the CloudWatch RUM console.
    member favorite_pages : ::Array(::String), "FavoritePages"

    # Specifies the portion of user sessions to use for RUM data collection.
    # Choosing a higher portion gives you more data but also incurs more
    # costs.
    #
    # The range for this value is 0 to 1 inclusive. Setting this to 1 means
    # that 100% of user sessions are sampled, and setting it to 0.1 means
    # that 10% of user sessions are sampled.
    #
    # If you omit this parameter, the default of 0.1 is used, and 10% of
    # sessions will be sampled.
    member session_sample_rate : ::Float64, "SessionSampleRate", default: 0.0, converter: AWS::JSON::Float64Converter

    # The ARN of the guest IAM role that is attached to the Amazon Cognito
    # identity pool that is used to authorize the sending of data to RUM.
    #
    # **Note:**
    #
    # It is possible that an app monitor does not have a value for
    # `GuestRoleArn`. For example, this can happen when you use the console
    # to create an app monitor and you allow CloudWatch RUM to create a new
    # identity pool for Authorization. In this case, `GuestRoleArn` is not
    # present in the
    # [GetAppMonitor](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_GetAppMonitor.html)
    # response because it is not stored by the service.
    #
    # If this issue affects you, you can take one of the following steps:
    #
    # - Use the Cloud Development Kit (CDK) to create an identity pool and
    #   the associated IAM role, and use that for your app monitor.
    # - Make a separate
    #   [GetIdentityPoolRoles](https://docs.aws.amazon.com/cognitoidentity/latest/APIReference/API_GetIdentityPoolRoles.html)
    #   call to Amazon Cognito to retrieve the `GuestRoleArn`.
    member guest_role_arn : ::String, "GuestRoleArn"

    # If you set this to `true`, the RUM web client sets two cookies, a
    # session cookie and a user cookie. The cookies allow the RUM web client
    # to collect data relating to the number of users an application has and
    # the behavior of the application across a sequence of events. Cookies
    # are stored in the top-level domain of the current page.
    member allow_cookies : ::Bool, "AllowCookies"

    # An array that lists the types of telemetry data that this app monitor
    # is to collect.
    #
    # - `errors` indicates that RUM collects data about unhandled JavaScript
    #   errors raised by your application.
    # - `performance` indicates that RUM collects performance data about how
    #   your application and its resources are loaded and rendered. This
    #   includes Core Web Vitals.
    # - `http` indicates that RUM collects data about HTTP errors thrown by
    #   your application.
    member telemetries : ::Array((AWS::RUM::Telemetry | ::String)), "Telemetries", converter: ::JSON::ArrayConverter(AWS::RUM::Converters::Telemetry)

    # If you set this to `true`, RUM enables X-Ray tracing for the user
    # sessions that RUM samples. RUM adds an X-Ray trace header to allowed
    # HTTP requests. It also records an X-Ray segment for allowed HTTP
    # requests. You can see traces and segments from these user sessions in
    # the X-Ray console and the CloudWatch ServiceLens console. For more
    # information, see [What is
    # X-Ray?](https://docs.aws.amazon.com/xray/latest/devguide/aws-xray.html)
    member enable_x_ray : ::Bool, "EnableXRay"

    define_shape_methods
  end

  # A structure that contains information about the RUM app monitor.
  class AppMonitorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the app monitor.
    member name : ::String, "name"

    # The unique ID of the app monitor.
    member id : ::String, "id"

    # The version of the app monitor.
    member version : ::String, "version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RUM::AppMonitorPlatform, AppMonitorPlatform,
    {Web, "Web", ""},
    {Android, "Android", ""},
    {Ios, "iOS", ""},
  )

  # A structure that includes some data about app monitors and their
  # settings.
  class AppMonitorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of this app monitor.
    member name : ::String, "Name"

    # The unique ID of this app monitor.
    member id : ::String, "Id"

    # The date and time that the app monitor was created.
    member created : ::String, "Created"

    # The date and time of the most recent changes to this app monitor's
    # configuration.
    member last_modified : ::String, "LastModified"

    # The current state of this app monitor.
    member state : (AWS::RUM::StateEnum | ::String), "State", converter: AWS::RUM::Converters::StateEnum

    # The platform type for this app monitor. Valid values are `Web` for web
    # applications, `Android` for Android applications, and `iOS` for IOS
    # applications.
    member platform : (AWS::RUM::AppMonitorPlatform | ::String), "Platform", converter: AWS::RUM::Converters::AppMonitorPlatform

    define_shape_methods
  end

  # A structure that defines one error caused by a
  # [BatchCreateRumMetricsDefinitions](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_BatchCreateRumMetricsDefinitions.html)
  # operation.
  class BatchCreateRumMetricDefinitionsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metric definition that caused this error.
    member metric_definition : AWS::RUM::MetricDefinitionRequest, "MetricDefinition", required: true

    # **Required.**
    # The error code.
    member error_code : ::String, "ErrorCode", required: true

    # **Required.**
    # The error message for this metric definition.
    member error_message : ::String, "ErrorMessage", required: true

    define_shape_methods
  end

  class BatchCreateRumMetricDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the CloudWatch RUM app monitor that is to send the
    # metrics.
    member app_monitor_name : ::String, "AppMonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppMonitorName"}

    # **Required.**
    # The destination to send the metrics to. Valid values are `CloudWatch`
    # and `Evidently`. If you specify `Evidently`, you must also specify the
    # Amazon Resource Name (ARN) of the CloudWatchEvidently experiment that
    # will receive the metrics and an IAM role that has permission to write
    # to the experiment.
    member destination : (AWS::RUM::MetricDestination | ::String), "Destination", converter: AWS::RUM::Converters::MetricDestination, required: true

    # **Required.**
    # An array of structures which define the metrics that you want to send.
    member metric_definitions : ::Array(AWS::RUM::MetricDefinitionRequest), "MetricDefinitions", required: true

    # This parameter is required if `Destination` is `Evidently`. If
    # `Destination` is `CloudWatch`, do not use this parameter.
    #
    # This parameter specifies the ARN of the Evidently experiment that is
    # to receive the metrics. You must have already defined this experiment
    # as a valid destination. For more information, see
    # [PutRumMetricsDestination](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_PutRumMetricsDestination.html).
    member destination_arn : ::String, "DestinationArn"

    define_shape_methods
  end

  class BatchCreateRumMetricDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of error objects, if the operation caused any errors.
    member errors : ::Array(AWS::RUM::BatchCreateRumMetricDefinitionsError), "Errors", required: true

    # An array of structures that define the extended metrics.
    member metric_definitions : ::Array(AWS::RUM::MetricDefinition), "MetricDefinitions"

    define_shape_methods
  end

  # A structure that defines one error caused by a
  # [BatchCreateRumMetricsDefinitions](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_BatchDeleteRumMetricsDefinitions.html)
  # operation.
  class BatchDeleteRumMetricDefinitionsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the metric definition that caused this error.
    member metric_definition_id : ::String, "MetricDefinitionId", required: true

    # **Required.**
    # The error code.
    member error_code : ::String, "ErrorCode", required: true

    # **Required.**
    # The error message for this metric definition.
    member error_message : ::String, "ErrorMessage", required: true

    define_shape_methods
  end

  class BatchDeleteRumMetricDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the CloudWatch RUM app monitor that is sending these
    # metrics.
    member app_monitor_name : ::String, "AppMonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppMonitorName"}

    # **Required.**
    # Defines the destination where you want to stop sending the specified
    # metrics. Valid values are `CloudWatch` and `Evidently`. If you specify
    # `Evidently`, you must also specify the ARN of the CloudWatchEvidently
    # experiment that is to be the destination and an IAM role that has
    # permission to write to the experiment.
    member destination : (AWS::RUM::MetricDestination | ::String), "Destination", converter: AWS::RUM::Converters::MetricDestination, ignore_serialize: true, required: true, http: {location: :query, wire: "destination"}

    # **Required.**
    # An array of structures which define the metrics that you want to stop
    # sending.
    member metric_definition_ids : ::Array(::String), "MetricDefinitionIds", ignore_serialize: true, required: true, http: {location: :query, wire: "metricDefinitionIds", list: true}

    # This parameter is required if `Destination` is `Evidently`. If
    # `Destination` is `CloudWatch`, do not use this parameter.
    #
    # This parameter specifies the ARN of the Evidently experiment that was
    # receiving the metrics that are being deleted.
    member destination_arn : ::String, "DestinationArn", ignore_serialize: true, http: {location: :query, wire: "destinationArn"}

    define_shape_methods
  end

  class BatchDeleteRumMetricDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of error objects, if the operation caused any errors.
    member errors : ::Array(AWS::RUM::BatchDeleteRumMetricDefinitionsError), "Errors", required: true

    # The IDs of the metric definitions that were deleted.
    member metric_definition_ids : ::Array(::String), "MetricDefinitionIds"

    define_shape_methods
  end

  class BatchGetRumMetricDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the CloudWatch RUM app monitor that is sending the
    # metrics.
    member app_monitor_name : ::String, "AppMonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppMonitorName"}

    # **Required.**
    # The type of destination that you want to view metrics for. Valid
    # values are `CloudWatch` and `Evidently`.
    member destination : (AWS::RUM::MetricDestination | ::String), "Destination", converter: AWS::RUM::Converters::MetricDestination, ignore_serialize: true, required: true, http: {location: :query, wire: "destination"}

    # This parameter is required if `Destination` is `Evidently`. If
    # `Destination` is `CloudWatch`, do not use this parameter.
    #
    # This parameter specifies the ARN of the Evidently experiment that
    # corresponds to the destination.
    member destination_arn : ::String, "DestinationArn", ignore_serialize: true, http: {location: :query, wire: "destinationArn"}

    # The maximum number of results to return in one operation. The default
    # is 50. The maximum that you can specify is 100.
    #
    # To retrieve the remaining results, make another call with the returned
    # `NextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Use the token returned by the previous operation to request the next
    # page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class BatchGetRumMetricDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of structures that display information about the metrics that
    # are sent by the specified app monitor to the specified destination.
    member metric_definitions : ::Array(AWS::RUM::MetricDefinition), "MetricDefinitions"

    # A token that you can use in a subsequent operation to retrieve the
    # next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The name of the resource that is associated with the error.
    member resource_name : ::String, "resourceName"

    # The type of the resource that is associated with the error.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # This operation attempted to create a resource that already exists.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateAppMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the app monitor.
    member name : ::String, "Name", required: true

    # The top-level internet domain name for which your application has
    # administrative authority.
    member domain : ::String, "Domain"

    # List the domain names for which your application has administrative
    # authority. The `CreateAppMonitor` requires either the domain or the
    # domain list.
    member domain_list : ::Array(::String), "DomainList"

    # Assigns one or more tags (key-value pairs) to the app monitor.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # Tags don't have any semantic meaning to Amazon Web Services and are
    # interpreted strictly as strings of characters.
    #
    # You can associate as many as 50 tags with an app monitor.
    #
    # For more information, see [Tagging Amazon Web Services
    # resources](https://docs.aws.amazon.com/general/latest/gr/aws_tagging.html).
    member tags : ::Hash(::String, ::String), "Tags"

    # A structure that contains much of the configuration data for the app
    # monitor. If you are using Amazon Cognito for authorization, you must
    # include this structure in your request, and it must include the ID of
    # the Amazon Cognito identity pool to use for authorization. If you
    # don't include `AppMonitorConfiguration`, you must set up your own
    # authorization method. For more information, see [Authorize your
    # application to send data to Amazon Web
    # Services](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-get-started-authorization.html).
    #
    # If you omit this argument, the sample rate used for RUM is set to 10%
    # of the user sessions.
    member app_monitor_configuration : AWS::RUM::AppMonitorConfiguration, "AppMonitorConfiguration"

    # Data collected by RUM is kept by RUM for 30 days and then deleted.
    # This parameter specifies whether RUM sends a copy of this telemetry
    # data to Amazon CloudWatch Logs in your account. This enables you to
    # keep the telemetry data for more than 30 days, but it does incur
    # Amazon CloudWatch Logs charges.
    #
    # If you omit this parameter, the default is `false`.
    member cw_log_enabled : ::Bool, "CwLogEnabled"

    # Specifies whether this app monitor allows the web client to define and
    # send custom events. If you omit this parameter, custom events are
    # `DISABLED`.
    #
    # For more information about custom events, see [Send custom
    # events](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-custom-events.html).
    member custom_events : AWS::RUM::CustomEvents, "CustomEvents"

    # A structure that contains the configuration for how an app monitor can
    # deobfuscate stack traces.
    member deobfuscation_configuration : AWS::RUM::DeobfuscationConfiguration, "DeobfuscationConfiguration"

    # The platform type for the app monitor. Valid values are `Web` for web
    # applications, `Android` for Android applications, and `iOS` for IOS
    # applications. If you omit this parameter, the default is `Web`.
    member platform : (AWS::RUM::AppMonitorPlatform | ::String), "Platform", converter: AWS::RUM::Converters::AppMonitorPlatform

    define_shape_methods
  end

  class CreateAppMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the new app monitor.
    member id : ::String, "Id"

    define_shape_methods
  end

  # A structure that contains information about custom events for this app
  # monitor.
  class CustomEvents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether this app monitor allows the web client to define and
    # send custom events. The default is for custom events to be `DISABLED`.
    member status : (AWS::RUM::CustomEventsStatus | ::String), "Status", converter: AWS::RUM::Converters::CustomEventsStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RUM::CustomEventsStatus, CustomEventsStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A structure that contains the information about whether the app monitor
  # stores copies of the data that RUM collects in CloudWatch Logs. If it
  # does, this structure also contains the name of the log group.
  class CwLog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicated whether the app monitor stores copies of the data that RUM
    # collects in CloudWatch Logs.
    member cw_log_enabled : ::Bool, "CwLogEnabled"

    # The name of the log group where the copies are stored.
    member cw_log_group : ::String, "CwLogGroup"

    define_shape_methods
  end

  # A structure that contains information about whether this app monitor
  # stores a copy of the telemetry data that RUM collects using CloudWatch
  # Logs.
  class DataStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the information about whether the app
    # monitor stores copies of the data that RUM collects in CloudWatch
    # Logs. If it does, this structure also contains the name of the log
    # group.
    member cw_log : AWS::RUM::CwLog, "CwLog"

    define_shape_methods
  end

  class DeleteAppMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app monitor to delete.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteAppMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app monitor that you want to remove the resource policy from.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # Specifies a specific policy revision to delete. Provide a
    # `PolicyRevisionId` to ensure an atomic delete operation. If the
    # revision ID that you provide doesn't match the latest policy revision
    # ID, the request will be rejected with an
    # `InvalidPolicyRevisionIdException` error.
    member policy_revision_id : ::String, "PolicyRevisionId", ignore_serialize: true, http: {location: :query, wire: "policyRevisionId"}

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The revision ID of the policy that was removed, if it had one.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  class DeleteRumMetricsDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app monitor that is sending metrics to the destination
    # that you want to delete.
    member app_monitor_name : ::String, "AppMonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppMonitorName"}

    # **Required.**
    # The type of destination to delete. Valid values are `CloudWatch` and
    # `Evidently`.
    member destination : (AWS::RUM::MetricDestination | ::String), "Destination", converter: AWS::RUM::Converters::MetricDestination, ignore_serialize: true, required: true, http: {location: :query, wire: "destination"}

    # This parameter is required if `Destination` is `Evidently`. If
    # `Destination` is `CloudWatch`, do not use this parameter. This
    # parameter specifies the ARN of the Evidently experiment that
    # corresponds to the destination to delete.
    member destination_arn : ::String, "DestinationArn", ignore_serialize: true, http: {location: :query, wire: "destinationArn"}

    define_shape_methods
  end

  class DeleteRumMetricsDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure that contains the configuration for how an app monitor can
  # deobfuscate stack traces.
  class DeobfuscationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A structure that contains the configuration for how an app monitor can
    # unminify JavaScript error stack traces using source maps.
    member java_script_source_maps : AWS::RUM::JavaScriptSourceMaps, "JavaScriptSourceMaps"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RUM::DeobfuscationStatus, DeobfuscationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class GetAppMonitorDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app monitor that collected the data that you want to
    # retrieve.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # A structure that defines the time range that you want to retrieve
    # results from.
    member time_range : AWS::RUM::TimeRange, "TimeRange", required: true

    # An array of structures that you can use to filter the results to those
    # that match one or more sets of key-value pairs that you specify.
    member filters : ::Array(AWS::RUM::QueryFilter), "Filters"

    # The maximum number of results to return in one operation.
    member max_results : ::Int32, "MaxResults"

    # Use the token returned by the previous operation to request the next
    # page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetAppMonitorDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The events that RUM collected that match your request.
    member events : ::Array(::String), "Events"

    # A token that you can use in a subsequent operation to retrieve the
    # next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetAppMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app monitor to retrieve information for.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetAppMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure containing all the configuration information for the app
    # monitor.
    member app_monitor : AWS::RUM::AppMonitor, "AppMonitor"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app monitor that is associated with the resource-based
    # policy that you want to view.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON policy document that you requested.
    member policy_document : ::String, "PolicyDocument"

    # The revision ID information for this version of the policy document
    # that you requested.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The value of a parameter in the request caused an error.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Internal service exception.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  struct InvalidPolicyRevisionIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The policy revision ID that you provided doeesn't match the latest
  # policy revision ID.
  class InvalidPolicyRevisionIdException < ServiceError
    json_error InvalidPolicyRevisionIdExceptionPayload, message: message, message_key: "message"
  end

  # A structure that contains the configuration for how an app monitor can
  # unminify JavaScript error stack traces using source maps.
  class JavaScriptSourceMaps
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether JavaScript error stack traces should be unminified
    # for this app monitor. The default is for JavaScript error stack trace
    # unminification to be `DISABLED`.
    member status : (AWS::RUM::DeobfuscationStatus | ::String), "Status", converter: AWS::RUM::Converters::DeobfuscationStatus, required: true

    # The S3Uri of the bucket or folder that stores the source map files. It
    # is required if status is ENABLED.
    member s3_uri : ::String, "S3Uri"

    define_shape_methods
  end

  class ListAppMonitorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in one operation. The default
    # is 50. The maximum that you can specify is 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Use the token returned by the previous operation to request the next
    # page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAppMonitorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that you can use in a subsequent operation to retrieve the
    # next set of results.
    member next_token : ::String, "NextToken"

    # An array of structures that contain information about the returned app
    # monitors.
    member app_monitor_summaries : ::Array(AWS::RUM::AppMonitorSummary), "AppMonitorSummaries"

    define_shape_methods
  end

  class ListRumMetricsDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app monitor associated with the destinations that you
    # want to retrieve.
    member app_monitor_name : ::String, "AppMonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppMonitorName"}

    # The maximum number of results to return in one operation. The default
    # is 50. The maximum that you can specify is 100.
    #
    # To retrieve the remaining results, make another call with the returned
    # `NextToken` value.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Use the token returned by the previous operation to request the next
    # page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRumMetricsDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of CloudWatch RUM extended metrics destinations associated
    # with the app monitor that you specified.
    member destinations : ::Array(AWS::RUM::MetricDestinationSummary), "Destinations"

    # A token that you can use in a subsequent operation to retrieve the
    # next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource that you want to see the tags of.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource that you are viewing.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The list of tag keys and values associated with the resource you
    # specified.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  struct MalformedPolicyDocumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The policy document that you specified is not formatted correctly.
  class MalformedPolicyDocumentException < ServiceError
    json_error MalformedPolicyDocumentExceptionPayload, message: message, message_key: "message"
  end

  # A structure that displays the definition of one extended metric that RUM
  # sends to CloudWatch or CloudWatch Evidently. For more information, see
  # [Additional metrics that you can send to CloudWatch and CloudWatch
  # Evidently](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-vended-metrics.html).
  class MetricDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of this metric definition.
    member metric_definition_id : ::String, "MetricDefinitionId", required: true

    # **Required.**
    # The name of the metric that is defined in this structure.
    member name : ::String, "Name", required: true

    # The field within the event object that the metric value is sourced
    # from.
    member value_key : ::String, "ValueKey"

    # Use this field only if you are sending this metric to CloudWatch. It
    # defines the CloudWatch metric unit that this metric is measured in.
    member unit_label : ::String, "UnitLabel"

    # This field is a map of field paths to dimension names. It defines the
    # dimensions to associate with this metric in CloudWatch The value of
    # this field is used only if the metric destination is `CloudWatch`. If
    # the metric destination is `Evidently`, the value of `DimensionKeys` is
    # ignored.
    member dimension_keys : ::Hash(::String, ::String), "DimensionKeys"

    # The pattern that defines the metric. RUM checks events that happen in
    # a user's session against the pattern, and events that match the
    # pattern are sent to the metric destination.
    #
    # If the metrics destination is `CloudWatch` and the event also matches
    # a value in `DimensionKeys`, then the metric is published with the
    # specified dimensions.
    member event_pattern : ::String, "EventPattern"

    # If this metric definition is for a custom metric instead of an
    # extended metric, this field displays the metric namespace that the
    # custom metric is published to.
    member namespace : ::String, "Namespace"

    define_shape_methods
  end

  # Use this structure to define one extended metric or custom metric that
  # RUM will send to CloudWatch or CloudWatch Evidently. For more
  # information, see [Custom metrics and extended metrics that you can send
  # to CloudWatch and CloudWatch
  # Evidently](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-custom-and-extended-metrics.html).
  #
  # This structure is validated differently for extended metrics and custom
  # metrics. For extended metrics that are sent to the `AWS/RUM` namespace,
  # the following validations apply:
  #
  # - The `Namespace` parameter must be omitted or set to `AWS/RUM`.
  # - Only certain combinations of values for `Name`, `ValueKey`, and
  #   `EventPattern` are valid. In addition to what is displayed in the
  #   following list, the `EventPattern` can also include information used
  #   by the `DimensionKeys` field. If `Name` is
  #   `PerformanceNavigationDuration`, then `ValueKey`must be
  #   `event_details.duration` and the `EventPattern` must include
  #   `{"event_type":["com.amazon.rum.performance_navigation_event"]}`
  # - If `Name` is `PerformanceResourceDuration`, then `ValueKey`must be
  #   `event_details.duration` and the `EventPattern` must include
  #   `{"event_type":["com.amazon.rum.performance_resource_event"]}`
  # - If `Name` is `NavigationSatisfiedTransaction`, then `ValueKey`must be
  #   null and the `EventPattern` must include `{ "event_type":
  #   ["com.amazon.rum.performance_navigation_event"], "event_details": {
  #   "duration": [{ "numeric": [">",2000] }] } }`
  # - If `Name` is `NavigationToleratedTransaction`, then `ValueKey`must be
  #   null and the `EventPattern` must include `{ "event_type":
  #   ["com.amazon.rum.performance_navigation_event"], "event_details": {
  #   "duration": [{ "numeric": [">=",2000,"
  # - If `Name` is `NavigationFrustratedTransaction`, then `ValueKey`must be
  #   null and the `EventPattern` must include `{ "event_type":
  #   ["com.amazon.rum.performance_navigation_event"], "event_details": {
  #   "duration": [{ "numeric": [">=",8000] }] } }`
  # - If `Name` is `WebVitalsCumulativeLayoutShift`, then `ValueKey`must be
  #   `event_details.value` and the `EventPattern` must include
  #   `{"event_type":["com.amazon.rum.cumulative_layout_shift_event"]}`
  # - If `Name` is `WebVitalsFirstInputDelay`, then `ValueKey`must be
  #   `event_details.value` and the `EventPattern` must include
  #   `{"event_type":["com.amazon.rum.first_input_delay_event"]}`
  # - If `Name` is `WebVitalsLargestContentfulPaint`, then `ValueKey`must be
  #   `event_details.value` and the `EventPattern` must include
  #   `{"event_type":["com.amazon.rum.largest_contentful_paint_event"]}`
  # - If `Name` is `JsErrorCount`, then `ValueKey`must be null and the
  #   `EventPattern` must include
  #   `{"event_type":["com.amazon.rum.js_error_event"]}`
  # - If `Name` is `HttpErrorCount`, then `ValueKey`must be null and the
  #   `EventPattern` must include
  #   `{"event_type":["com.amazon.rum.http_event"]}`
  # - If `Name` is `SessionCount`, then `ValueKey`must be null and the
  #   `EventPattern` must include
  #   `{"event_type":["com.amazon.rum.session_start_event"]}`
  # - If `Name` is `PageViewCount`, then `ValueKey`must be null and the
  #   `EventPattern` must include
  #   `{"event_type":["com.amazon.rum.page_view_event"]}`
  # - If `Name` is `Http4xxCount`, then `ValueKey`must be null and the
  #   `EventPattern` must include `{"event_type":
  #   ["com.amazon.rum.http_event"],"event_details":{"response":{"status":[{"numeric":[">=",400,"
  # - If `Name` is `Http5xxCount`, then `ValueKey`must be null and the
  #   `EventPattern` must include `{"event_type":
  #   ["com.amazon.rum.http_event"],"event_details":{"response":{"status":[{"numeric":[">=",500,"
  #
  # For custom metrics, the following validation rules apply:
  #
  # - The namespace can't be omitted and can't be `AWS/RUM`. You can use the
  #   `AWS/RUM` namespace only for extended metrics.
  # - All dimensions listed in the `DimensionKeys` field must be present in
  #   the value of `EventPattern`.
  # - The values that you specify for `ValueKey`, `EventPattern`, and
  #   `DimensionKeys` must be fields in RUM events, so all first-level keys
  #   in these fields must be one of the keys in the list later in this
  #   section.
  # - If you set a value for `EventPattern`, it must be a JSON object.
  # - For every non-empty `event_details`, there must be a non-empty
  #   `event_type`.
  # - If `EventPattern` contains an `event_details` field, it must also
  #   contain an `event_type`. For every built-in `event_type` that you use,
  #   you must use a value for `event_details` that corresponds to that
  #   `event_type`. For information about event details that correspond to
  #   event types, see [RUM event
  #   details](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-datacollected.html#CloudWatch-RUM-datacollected-eventDetails).
  # - In `EventPattern`, any JSON array must contain only one value.
  #
  # Valid key values for first-level keys in the `ValueKey`, `EventPattern`,
  # and `DimensionKeys` fields:
  #
  # - `account_id`
  # - `application_Id`
  # - `application_version`
  # - `application_name`
  # - `batch_id`
  # - `event_details`
  # - `event_id`
  # - `event_interaction`
  # - `event_timestamp`
  # - `event_type`
  # - `event_version`
  # - `log_stream`
  # - `metadata`
  # - `sessionId`
  # - `user_details`
  # - `userId`
  class MetricDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the metric that is defined in this structure. For custom
    # metrics, you can specify any name that you like. For extended metrics,
    # valid values are the following:
    #
    # - `PerformanceNavigationDuration`
    # - `PerformanceResourceDuration`
    # - `NavigationSatisfiedTransaction`
    # - `NavigationToleratedTransaction`
    # - `NavigationFrustratedTransaction`
    # - `WebVitalsCumulativeLayoutShift`
    # - `WebVitalsFirstInputDelay`
    # - `WebVitalsLargestContentfulPaint`
    # - `JsErrorCount`
    # - `HttpErrorCount`
    # - `SessionCount`
    member name : ::String, "Name", required: true

    # The field within the event object that the metric value is sourced
    # from.
    #
    # If you omit this field, a hardcoded value of 1 is pushed as the metric
    # value. This is useful if you want to count the number of events that
    # the filter catches.
    #
    # If this metric is sent to CloudWatch Evidently, this field will be
    # passed to Evidently raw. Evidently will handle data extraction from
    # the event.
    member value_key : ::String, "ValueKey"

    # The CloudWatch metric unit to use for this metric. If you omit this
    # field, the metric is recorded with no unit.
    member unit_label : ::String, "UnitLabel"

    # Use this field only if you are sending the metric to CloudWatch.
    #
    # This field is a map of field paths to dimension names. It defines the
    # dimensions to associate with this metric in CloudWatch. For extended
    # metrics, valid values for the entries in this field are the following:
    #
    # - `"metadata.pageId": "PageId"`
    # - `"metadata.browserName": "BrowserName"`
    # - `"metadata.deviceType": "DeviceType"`
    # - `"metadata.osName": "OSName"`
    # - `"metadata.countryCode": "CountryCode"`
    # - `"event_details.fileType": "FileType"`
    #
    # For both extended metrics and custom metrics, all dimensions listed in
    # this field must also be included in `EventPattern`.
    member dimension_keys : ::Hash(::String, ::String), "DimensionKeys"

    # The pattern that defines the metric, specified as a JSON object. RUM
    # checks events that happen in a user's session against the pattern, and
    # events that match the pattern are sent to the metric destination.
    #
    # When you define extended metrics, the metric definition is not valid
    # if `EventPattern` is omitted.
    #
    # Example event patterns:
    #
    # - `'{ "event_type": ["com.amazon.rum.js_error_event"], "metadata": {
    #   "browserName": [ "Chrome", "Safari" ], } }'`
    # - `'{ "event_type": ["com.amazon.rum.performance_navigation_event"],
    #   "metadata": { "browserName": [ "Chrome", "Firefox" ] },
    #   "event_details": { "duration": [{ "numeric": [ "
    # - `'{ "event_type": ["com.amazon.rum.performance_navigation_event"],
    #   "metadata": { "browserName": [ "Chrome", "Safari" ], "countryCode":
    #   [ "US" ] }, "event_details": { "duration": [{ "numeric": [ ">=",
    #   2000, "
    #
    # If the metrics destination is `CloudWatch` and the event also matches
    # a value in `DimensionKeys`, then the metric is published with the
    # specified dimensions.
    member event_pattern : ::String, "EventPattern"

    # If this structure is for a custom metric instead of an extended
    # metrics, use this parameter to define the metric namespace for that
    # custom metric. Do not specify this parameter if this structure is for
    # an extended metric.
    #
    # You cannot use any string that starts with `AWS/` for your namespace.
    member namespace : ::String, "Namespace"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RUM::MetricDestination, MetricDestination,
    {CloudWatch, "CloudWatch", ""},
    {Evidently, "Evidently", ""},
  )

  # A structure that displays information about one destination that
  # CloudWatch RUM sends extended metrics to.
  class MetricDestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the destination is `CloudWatch` or `Evidently`.
    member destination : (AWS::RUM::MetricDestination | ::String), "Destination", converter: AWS::RUM::Converters::MetricDestination

    # If the destination is `Evidently`, this specifies the ARN of the
    # Evidently experiment that receives the metrics.
    member destination_arn : ::String, "DestinationArn"

    # This field appears only when the destination is `Evidently`. It
    # specifies the ARN of the IAM role that is used to write to the
    # Evidently experiment that receives the metrics.
    member iam_role_arn : ::String, "IamRoleArn"

    define_shape_methods
  end

  struct PolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource-based policy doesn't exist on this app monitor.
  class PolicyNotFoundException < ServiceError
    json_error PolicyNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct PolicySizeLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The policy document is too large. The limit is 4 KB.
  class PolicySizeLimitExceededException < ServiceError
    json_error PolicySizeLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app monitor that you want to apply this resource-based
    # policy to. To find the names of your app monitors, you can use the
    # [ListAppMonitors](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_ListAppMonitors.html)
    # operation.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The JSON to use as the resource policy. The document can be up to 4 KB
    # in size. For more information about the contents and syntax for this
    # policy, see [Using resource-based policies with CloudWatch
    # RUM](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-resource-policies.html).
    member policy_document : ::String, "PolicyDocument", required: true

    # A string value that you can use to conditionally update your policy.
    # You can provide the revision ID of your existing policy to make
    # mutating requests against that policy.
    #
    # When you assign a policy revision ID, then later requests about that
    # policy will be rejected with an `InvalidPolicyRevisionIdException`
    # error if they don't provide the correct current revision ID.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON policy document that you specified.
    member policy_document : ::String, "PolicyDocument"

    # The policy revision ID information that you specified.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  class PutRumEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app monitor that is sending this data.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    # A unique identifier for this batch of RUM event data.
    member batch_id : ::String, "BatchId", required: true

    # **Required.**
    # A structure that contains information about the app monitor that
    # collected this telemetry information.
    member app_monitor_details : AWS::RUM::AppMonitorDetails, "AppMonitorDetails", required: true

    # **Required.**
    # A structure that contains information about the user session that this
    # batch of events was collected from.
    member user_details : AWS::RUM::UserDetails, "UserDetails", required: true

    # **Required.**
    # An array of structures that contain the telemetry event data.
    member rum_events : ::Array(AWS::RUM::RumEvent), "RumEvents", required: true

    # If the app monitor uses a resource-based policy that requires
    # `PutRumEvents` requests to specify a certain alias, specify that alias
    # here. This alias will be compared to the `rum:alias` context key in
    # the resource-based policy. For more information, see [Using
    # resource-based policies with CloudWatch
    # RUM](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-resource-policies.html).
    member alias_ : ::String, "Alias"

    # A JSON serialization of attributes that apply to every event in this
    # batch, such as the browser, device, and operating system of the end
    # user. CloudWatch RUM merges these attributes into each event in the
    # batch, so you send them once for the batch instead of once for each
    # event. If an attribute appears both here and in an individual event's
    # `metadata`, CloudWatch RUM uses the value in the event's `metadata`.
    member session_metadata : ::String, "SessionMetadata"

    define_shape_methods
  end

  class PutRumEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutRumMetricsDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the CloudWatch RUM app monitor that will send the metrics.
    member app_monitor_name : ::String, "AppMonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppMonitorName"}

    # **Required.**
    # Defines the destination to send the metrics to. Valid values are
    # `CloudWatch` and `Evidently`. If you specify `Evidently`, you must
    # also specify the ARN of the CloudWatchEvidently experiment that is to
    # be the destination and an IAM role that has permission to write to the
    # experiment.
    member destination : (AWS::RUM::MetricDestination | ::String), "Destination", converter: AWS::RUM::Converters::MetricDestination, required: true

    # Use this parameter only if `Destination` is `Evidently`. This
    # parameter specifies the ARN of the Evidently experiment that will
    # receive the extended metrics.
    member destination_arn : ::String, "DestinationArn"

    # This parameter is required if `Destination` is `Evidently`. If
    # `Destination` is `CloudWatch`, don't use this parameter.
    #
    # This parameter specifies the ARN of an IAM role that RUM will assume
    # to write to the Evidently experiment that you are sending metrics to.
    # This role must have permission to write to that experiment.
    #
    # If you specify this parameter, you must be signed on to a role that
    # has
    # [PassRole](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_passrole.html)
    # permissions attached to it, to allow the role to be passed. The
    # [CloudWatchAmazonCloudWatchRUMFullAccess](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/auth-and-access-control-cw.html#managed-policies-cloudwatch-RUM)
    # policy doesn't include `PassRole` permissions.
    member iam_role_arn : ::String, "IamRoleArn"

    define_shape_methods
  end

  class PutRumMetricsDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure that defines a key and values that you can use to filter the
  # results. The only performance events that are returned are those that
  # have values matching the ones that you specify in one of your
  # `QueryFilter` structures.
  #
  # For example, you could specify `Browser` as the `Name` and specify
  # `Chrome,Firefox` as the `Values` to return events generated only from
  # those browsers.
  #
  # Specifying `Invert` as the `Name` works as a "not equal to" filter. For
  # example, specify `Invert` as the `Name` and specify `Chrome` as the
  # value to return all events except events from user sessions with the
  # Chrome browser.
  class QueryFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of a key to search for. The filter returns only the events
    # that match the `Name` and `Values` that you specify.
    #
    # Valid values for `Name` are `Browser` | `Device` | `Country` | `Page`
    # | `OS` | `EventType` | `Invert`
    member name : ::String, "Name"

    # The values of the `Name` that are to be be included in the returned
    # results.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The name of the resource that is associated with the error.
    member resource_name : ::String, "resourceName"

    # The type of the resource that is associated with the error.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Resource not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A structure that contains the information for one performance event that
  # RUM collects from a user session with your application.
  class RumEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique ID for this event.
    member id : ::String, "id", required: true

    # **Required.**
    # The exact time that this event occurred.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The JSON schema that denotes the type of event this is, such as a page
    # load or a new session.
    member type_ : ::String, "type", required: true

    # **Required.**
    # A string containing details about the event.
    member details : ::String, "details", required: true

    # Metadata about this event, which contains a JSON serialization of the
    # identity of the user for this session. The user information comes from
    # information such as the HTTP user-agent request header and document
    # interface.
    member metadata : ::String, "metadata"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # This request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::RUM::StateEnum, StateEnum,
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
    {Active, "ACTIVE", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the CloudWatch RUM resource that you're adding tags to.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The list of key-value pairs to associate with the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RUM::Telemetry, Telemetry,
    {Errors, "errors", "Includes JS error event plugin"},
    {Performance, "performance", "Includes navigation, paint, resource and web vital event plugins"},
    {Http, "http", "Includes X-Ray Xhr and X-Ray Fetch plugin"},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The ID of the service that is associated with the error.
    member service_code : ::String, "serviceCode"

    # The ID of the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    # The value of a parameter in the request caused an error.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was throttled because of quota limits.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # A structure that defines the time range that you want to retrieve
  # results from.
  class TimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The beginning of the time range to retrieve performance events from.
    member after : ::Int64, "After", default: 0_i64, required: true

    # The end of the time range to retrieve performance events from. If you
    # omit this, the time range extends to the time that this operation is
    # performed.
    member before : ::Int64, "Before", default: 0_i64

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the CloudWatch RUM resource that you're removing tags from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAppMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app monitor to update.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The top-level internet domain name for which your application has
    # administrative authority.
    member domain : ::String, "Domain"

    # List the domain names for which your application has administrative
    # authority. The `UpdateAppMonitor` allows either the domain or the
    # domain list.
    member domain_list : ::Array(::String), "DomainList"

    # A structure that contains much of the configuration data for the app
    # monitor. If you are using Amazon Cognito for authorization, you must
    # include this structure in your request, and it must include the ID of
    # the Amazon Cognito identity pool to use for authorization. If you
    # don't include `AppMonitorConfiguration`, you must set up your own
    # authorization method. For more information, see [Authorize your
    # application to send data to Amazon Web
    # Services](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-get-started-authorization.html).
    member app_monitor_configuration : AWS::RUM::AppMonitorConfiguration, "AppMonitorConfiguration"

    # Data collected by RUM is kept by RUM for 30 days and then deleted.
    # This parameter specifies whether RUM sends a copy of this telemetry
    # data to Amazon CloudWatch Logs in your account. This enables you to
    # keep the telemetry data for more than 30 days, but it does incur
    # Amazon CloudWatch Logs charges.
    member cw_log_enabled : ::Bool, "CwLogEnabled"

    # Specifies whether this app monitor allows the web client to define and
    # send custom events. The default is for custom events to be `DISABLED`.
    #
    # For more information about custom events, see [Send custom
    # events](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-RUM-custom-events.html).
    member custom_events : AWS::RUM::CustomEvents, "CustomEvents"

    # A structure that contains the configuration for how an app monitor can
    # deobfuscate stack traces.
    member deobfuscation_configuration : AWS::RUM::DeobfuscationConfiguration, "DeobfuscationConfiguration"

    define_shape_methods
  end

  class UpdateAppMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRumMetricDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the CloudWatch RUM app monitor that sends these metrics.
    member app_monitor_name : ::String, "AppMonitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppMonitorName"}

    # **Required.**
    # The destination to send the metrics to. Valid values are `CloudWatch`
    # and `Evidently`. If you specify `Evidently`, you must also specify the
    # ARN of the CloudWatchEvidently experiment that will receive the
    # metrics and an IAM role that has permission to write to the
    # experiment.
    member destination : (AWS::RUM::MetricDestination | ::String), "Destination", converter: AWS::RUM::Converters::MetricDestination, required: true

    # **Required.**
    # A structure that contains the new definition that you want to use for
    # this metric.
    member metric_definition : AWS::RUM::MetricDefinitionRequest, "MetricDefinition", required: true

    # **Required.**
    # The ID of the metric definition to update.
    member metric_definition_id : ::String, "MetricDefinitionId", required: true

    # This parameter is required if `Destination` is `Evidently`. If
    # `Destination` is `CloudWatch`, do not use this parameter.
    #
    # This parameter specifies the ARN of the Evidently experiment that is
    # to receive the metrics. You must have already defined this experiment
    # as a valid destination. For more information, see
    # [PutRumMetricsDestination](https://docs.aws.amazon.com/cloudwatchrum/latest/APIReference/API_PutRumMetricsDestination.html).
    member destination_arn : ::String, "DestinationArn"

    define_shape_methods
  end

  class UpdateRumMetricDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure that contains information about the user session that this
  # batch of events was collected from.
  class UserDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the user for this user session. This ID is generated by RUM
    # and does not include any personally identifiable information about the
    # user.
    member user_id : ::String, "userId"

    # The session ID that the performance events are from.
    member session_id : ::String, "sessionId"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # One of the arguments for the request is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
