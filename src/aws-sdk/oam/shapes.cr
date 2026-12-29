require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::OAM
  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "Message"

    # The name of the exception.
    member amzn_error_type : ::String, "amznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # A resource was in an inconsistent state during an update or a deletion.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message", http: true
  end

  class CreateLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify a friendly human-readable name to use to identify this source
    # account when you are viewing data from it in the monitoring account.
    #
    # You can use a custom label or use the following variables:
    #
    # - `$AccountName` is the name of the account
    # - `$AccountEmail` is the globally unique email address of the account
    # - `$AccountEmailNoDomain` is the email address of the account without
    #   the domain name
    #
    # **Note:**
    #
    # In the Amazon Web Services GovCloud (US-East) and Amazon Web Services
    # GovCloud (US-West) Regions, the only supported option is to use custom
    # labels, and the `$AccountName`, `$AccountEmail`, and
    # `$AccountEmailNoDomain` variables all resolve as *account-id* instead
    # of the specified variable.
    member label_template : ::String, "LabelTemplate", required: true

    # **Required.**
    # An array of strings that define which types of data that the source
    # account shares with the monitoring account.
    member resource_types : ::Array((AWS::OAM::ResourceType | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::OAM::Converters::ResourceType), required: true

    # **Required.**
    # The ARN of the sink to use to create this link. You can use
    # [ListSinks](https://docs.aws.amazon.com/OAM/latest/APIReference/API_ListSinks.html)
    # to find the ARNs of sinks.
    #
    # For more information about sinks, see
    # [CreateSink](https://docs.aws.amazon.com/OAM/latest/APIReference/API_CreateSink.html).
    member sink_identifier : ::String, "SinkIdentifier", required: true

    # Assigns one or more tags (key-value pairs) to the link.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # For more information about using tags to control access, see
    # [Controlling access to Amazon Web Services resources using
    # tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html).
    member tags : ::Hash(::String, ::String), "Tags"

    # Use this structure to optionally create filters that specify that only
    # some metric namespaces or log groups are to be shared from the source
    # account to the monitoring account.
    member link_configuration : AWS::OAM::LinkConfiguration, "LinkConfiguration"

    define_shape_methods
  end

  class CreateLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the link that is newly created.
    member arn : ::String, "Arn"

    # The random ID string that Amazon Web Services generated as part of the
    # link ARN.
    member id : ::String, "Id"

    # The label that you assigned to this link. If the `labelTemplate`
    # includes variables, this field displays the variables resolved to
    # their actual values.
    member label : ::String, "Label"

    # The exact label template that you specified, with the variables not
    # resolved.
    member label_template : ::String, "LabelTemplate"

    # The resource types supported by this link.
    member resource_types : ::Array(::String), "ResourceTypes"

    # The ARN of the sink that is used for this link.
    member sink_arn : ::String, "SinkArn"

    # The tags assigned to the link.
    member tags : ::Hash(::String, ::String), "Tags"

    # This structure includes filters that specify which metric namespaces
    # and which log groups are shared from the source account to the
    # monitoring account.
    member link_configuration : AWS::OAM::LinkConfiguration, "LinkConfiguration"

    define_shape_methods
  end

  class CreateSinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the sink.
    member name : ::String, "Name", required: true

    # Assigns one or more tags (key-value pairs) to the link.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # For more information about using tags to control access, see
    # [Controlling access to Amazon Web Services resources using
    # tags](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_tags.html).
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateSinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the sink that is newly created.
    member arn : ::String, "Arn"

    # The random ID string that Amazon Web Services generated as part of the
    # sink ARN.
    member id : ::String, "Id"

    # The name of the sink.
    member name : ::String, "Name"

    # The tags assigned to the sink.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class DeleteLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the link to delete.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class DeleteLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the sink to delete.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class DeleteSinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the link to retrieve information for.
    member identifier : ::String, "Identifier", required: true

    # Specifies whether to include the tags associated with the link in the
    # response. When `IncludeTags` is set to `true` and the caller has the
    # required permission, `oam:ListTagsForResource`, the API will return
    # the tags for the specified resource. If the caller doesn't have the
    # required permission, `oam:ListTagsForResource`, the API will raise an
    # exception.
    #
    # The default value is `false`.
    member include_tags : ::Bool, "IncludeTags"

    define_shape_methods
  end

  class GetLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the link.
    member arn : ::String, "Arn"

    # The random ID string that Amazon Web Services generated as part of the
    # link ARN.
    member id : ::String, "Id"

    # The label that you assigned to this link, with the variables resolved
    # to their actual values.
    member label : ::String, "Label"

    # The exact label template that was specified when the link was created,
    # with the template variables not resolved.
    member label_template : ::String, "LabelTemplate"

    # The resource types supported by this link.
    member resource_types : ::Array(::String), "ResourceTypes"

    # The ARN of the sink that is used for this link.
    member sink_arn : ::String, "SinkArn"

    # The tags assigned to the link.
    member tags : ::Hash(::String, ::String), "Tags"

    # This structure includes filters that specify which metric namespaces
    # and which log groups are shared from the source account to the
    # monitoring account.
    member link_configuration : AWS::OAM::LinkConfiguration, "LinkConfiguration"

    define_shape_methods
  end

  class GetSinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the sink to retrieve information for.
    member identifier : ::String, "Identifier", required: true

    # Specifies whether to include the tags associated with the sink in the
    # response. When `IncludeTags` is set to `true` and the caller has the
    # required permission, `oam:ListTagsForResource`, the API will return
    # the tags for the specified resource. If the caller doesn't have the
    # required permission, `oam:ListTagsForResource`, the API will raise an
    # exception.
    #
    # The default value is `false`.
    member include_tags : ::Bool, "IncludeTags"

    define_shape_methods
  end

  class GetSinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the sink.
    member arn : ::String, "Arn"

    # The random ID string that Amazon Web Services generated as part of the
    # sink ARN.
    member id : ::String, "Id"

    # The name of the sink.
    member name : ::String, "Name"

    # The tags assigned to the sink.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetSinkPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the sink to retrieve the policy of.
    member sink_identifier : ::String, "SinkIdentifier", required: true

    define_shape_methods
  end

  class GetSinkPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the sink.
    member sink_arn : ::String, "SinkArn"

    # The random ID string that Amazon Web Services generated as part of the
    # sink ARN.
    member sink_id : ::String, "SinkId"

    # The policy that you specified, in JSON format.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  struct InternalServiceFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "Message"

    # The name of the exception.
    member amzn_error_type : ::String, "amznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # Unexpected error while processing the request. Retry the request.
  class InternalServiceFault < ServiceError
    json_error InternalServiceFaultPayload, message: message, message_key: "Message", http: true
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "message"

    # The name of the exception.
    member amzn_error_type : ::String, "amznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # A parameter is specified incorrectly.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message", http: true
  end

  # Use this structure to optionally create filters that specify that only
  # some metric namespaces or log groups are to be shared from the source
  # account to the monitoring account.
  class LinkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use this structure to filter which log groups are to send log events
    # from the source account to the monitoring account.
    member log_group_configuration : AWS::OAM::LogGroupConfiguration, "LogGroupConfiguration"

    # Use this structure to filter which metric namespaces are to be shared
    # from the source account to the monitoring account.
    member metric_configuration : AWS::OAM::MetricConfiguration, "MetricConfiguration"

    define_shape_methods
  end

  class ListAttachedLinksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Limits the number of returned links to the specified number.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. You received this token
    # from a previous call.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The ARN of the sink that you want to retrieve links for.
    member sink_identifier : ::String, "SinkIdentifier", required: true

    define_shape_methods
  end

  # A structure that contains information about one link attached to this
  # monitoring account sink.
  class ListAttachedLinksItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The label that was assigned to this link at creation, with the
    # variables resolved to their actual values.
    member label : ::String, "Label"

    # The ARN of the link.
    member link_arn : ::String, "LinkArn"

    # The resource types supported by this link.
    member resource_types : ::Array(::String), "ResourceTypes"

    define_shape_methods
  end

  class ListAttachedLinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures that contain the information about the attached
    # links.
    member items : ::Array(AWS::OAM::ListAttachedLinksItem), "Items", required: true

    # The token to use when requesting the next set of links.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLinksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Limits the number of returned links to the specified number.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. You received this token
    # from a previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A structure that contains information about one of this source account's
  # links to a monitoring account.
  class ListLinksItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the link.
    member arn : ::String, "Arn"

    # The random ID string that Amazon Web Services generated as part of the
    # link ARN.
    member id : ::String, "Id"

    # The label that was assigned to this link at creation, with the
    # variables resolved to their actual values.
    member label : ::String, "Label"

    # The resource types supported by this link.
    member resource_types : ::Array(::String), "ResourceTypes"

    # The ARN of the sink that this link is attached to.
    member sink_arn : ::String, "SinkArn"

    define_shape_methods
  end

  class ListLinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures that contain the information about the returned
    # links.
    member items : ::Array(AWS::OAM::ListLinksItem), "Items", required: true

    # The token to use when requesting the next set of links.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSinksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Limits the number of returned links to the specified number.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. You received this token
    # from a previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A structure that contains information about one of this monitoring
  # account's sinks.
  class ListSinksItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the sink.
    member arn : ::String, "Arn"

    # The random ID string that Amazon Web Services generated as part of the
    # sink ARN.
    member id : ::String, "Id"

    # The name of the sink.
    member name : ::String, "Name"

    define_shape_methods
  end

  class ListSinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures that contain the information about the returned
    # sinks.
    member items : ::Array(AWS::OAM::ListSinksItem), "Items", required: true

    # The token to use when requesting the next set of sinks.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource that you want to view tags for.
    #
    # The ARN format of a sink is
    # `arn:aws:oam:Region:account-id:sink/sink-id`
    #
    # The ARN format of a link is
    # `arn:aws:oam:Region:account-id:link/link-id`
    #
    # For more information about ARN format, see [CloudWatch Logs resources
    # and
    # operations](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/iam-access-control-overview-cwl.html).
    #
    # **Important:**
    #
    # Unlike tagging permissions in other Amazon Web Services services, to
    # retrieve the list of tags for links or sinks you must have the
    # `oam:RequestTag` permission. The `aws:ReguestTag` permission does not
    # allow you to tag and untag links and sinks.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with the requested resource.>
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # This structure contains the `Filter` parameter which you can use to
  # specify which log groups are to share log events from this source
  # account to the monitoring account.
  class LogGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Use this field to specify which log groups are to share their log
    # events with the monitoring account. Use the term `LogGroupName` and
    # one or more of the following operands. Use single quotation marks (')
    # around log group names. The matching of log group names is case
    # sensitive. Each filter has a limit of five conditional operands.
    # Conditional operands are `AND` and `OR`.
    #
    # - `=` and `!=`
    # - `AND`
    # - `OR`
    # - `LIKE` and `NOT LIKE`. These can be used only as prefix searches.
    #   Include a `%` at the end of the string that you want to search for
    #   and include.
    # - `IN` and `NOT IN`, using parentheses `( )`
    #
    # Examples:
    #
    # - `LogGroupName IN ('This-Log-Group', 'Other-Log-Group')` includes
    #   only the log groups with names `This-Log-Group` and
    #   `Other-Log-Group`.
    # - `LogGroupName NOT IN ('Private-Log-Group', 'Private-Log-Group-2')`
    #   includes all log groups except the log groups with names
    #   `Private-Log-Group` and `Private-Log-Group-2`.
    # - `LogGroupName LIKE 'aws/lambda/%' OR LogGroupName LIKE 'AWSLogs%'`
    #   includes all log groups that have names that start with
    #   `aws/lambda/` or `AWSLogs`.
    #
    # **Note:**
    #
    # If you are updating a link that uses filters, you can specify `*` as
    # the only value for the `filter` parameter to delete the filter and
    # share all log groups with the monitoring account.
    member filter : ::String, "Filter", required: true

    define_shape_methods
  end

  # This structure contains the `Filter` parameter which you can use to
  # specify which metric namespaces are to be shared from this source
  # account to the monitoring account.
  class MetricConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Use this field to specify which metrics are to be shared with the
    # monitoring account. Use the term `Namespace` and one or more of the
    # following operands. Use single quotation marks (') around namespace
    # names. The matching of namespace names is case sensitive. Each filter
    # has a limit of five conditional operands. Conditional operands are
    # `AND` and `OR`.
    #
    # - `=` and `!=`
    # - `AND`
    # - `OR`
    # - `LIKE` and `NOT LIKE`. These can be used only as prefix searches.
    #   Include a `%` at the end of the string that you want to search for
    #   and include.
    # - `IN` and `NOT IN`, using parentheses `( )`
    #
    # Examples:
    #
    # - `Namespace NOT LIKE 'AWS/%'` includes only namespaces that don't
    #   start with `AWS/`, such as custom namespaces.
    # - `Namespace IN ('AWS/EC2', 'AWS/ELB', 'AWS/S3')` includes only the
    #   metrics in the EC2, Elastic Load Balancing, and Amazon S3
    #   namespaces.
    # - `Namespace = 'AWS/EC2' OR Namespace NOT LIKE 'AWS/%'` includes only
    #   the EC2 namespace and your custom namespaces.
    #
    # **Note:**
    #
    # If you are updating a link that uses filters, you can specify `*` as
    # the only value for the `filter` parameter to delete the filter and
    # share all metric namespaces with the monitoring account.
    member filter : ::String, "Filter", required: true

    define_shape_methods
  end

  struct MissingRequiredParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "message"

    # The name of the exception.
    member amzn_error_type : ::String, "amznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # A required parameter is missing from the request.
  class MissingRequiredParameterException < ServiceError
    json_error MissingRequiredParameterExceptionPayload, message: message, message_key: "message", http: true
  end

  class PutSinkPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the sink to attach this policy to.
    member sink_identifier : ::String, "SinkIdentifier", required: true

    # **Required.**
    # The JSON policy to use. If you are updating an existing policy, the
    # entire existing policy is replaced by what you specify here.
    #
    # The policy must be in JSON string format with quotation marks escaped
    # and no newlines.
    #
    # For examples of different types of policies, see the **Examples**
    # section on this page.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutSinkPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the sink.
    member sink_arn : ::String, "SinkArn"

    # The random ID string that Amazon Web Services generated as part of the
    # sink ARN.
    member sink_id : ::String, "SinkId"

    # The policy that you specified.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "Message"

    # The name of the exception.
    member amzn_error_type : ::String, "amznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request references a resource that does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::OAM::ResourceType, ResourceType,
    {AwsCloudwatchMetric, "AWS::CloudWatch::Metric", ""},
    {AwsLogsLoggroup, "AWS::Logs::LogGroup", ""},
    {AwsXrayTrace, "AWS::XRay::Trace", ""},
    {AwsApplicationinsightsApplication, "AWS::ApplicationInsights::Application", ""},
    {AwsInternetmonitorMonitor, "AWS::InternetMonitor::Monitor", ""},
    {AwsApplicationSignalsService, "AWS::ApplicationSignals::Service", ""},
    {AwsApplicationSignalsSlo, "AWS::ApplicationSignals::ServiceLevelObjective", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "Message"

    # The name of the exception.
    member amzn_error_type : ::String, "amznErrorType", ignore: true, http: {location: :header, wire: "x-amzn-ErrorType"}

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message", http: true
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource that you're adding tags to.
    #
    # The ARN format of a sink is
    # `arn:aws:oam:Region:account-id:sink/sink-id`
    #
    # The ARN format of a link is
    # `arn:aws:oam:Region:account-id:link/link-id`
    #
    # For more information about ARN format, see [CloudWatch Logs resources
    # and
    # operations](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/iam-access-control-overview-cwl.html).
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

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource can have no more than 50 tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource that you're removing tags from.
    #
    # The ARN format of a sink is
    # `arn:aws:oam:Region:account-id:sink/sink-id`
    #
    # The ARN format of a link is
    # `arn:aws:oam:Region:account-id:link/link-id`
    #
    # For more information about ARN format, see [CloudWatch Logs resources
    # and
    # operations](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/iam-access-control-overview-cwl.html).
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

  class UpdateLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the link that you want to update.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # An array of strings that define which types of data that the source
    # account will send to the monitoring account.
    #
    # Your input here replaces the current set of data types that are
    # shared.
    member resource_types : ::Array((AWS::OAM::ResourceType | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::OAM::Converters::ResourceType), required: true

    # Use this structure to filter which metric namespaces and which log
    # groups are to be shared from the source account to the monitoring
    # account.
    member link_configuration : AWS::OAM::LinkConfiguration, "LinkConfiguration"

    # Specifies whether to include the tags associated with the link in the
    # response after the update operation. When `IncludeTags` is set to
    # `true` and the caller has the required permission,
    # `oam:ListTagsForResource`, the API will return the tags for the
    # specified resource. If the caller doesn't have the required
    # permission, `oam:ListTagsForResource`, the API will raise an
    # exception.
    #
    # The default value is `false`.
    member include_tags : ::Bool, "IncludeTags"

    define_shape_methods
  end

  class UpdateLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the link that you have updated.
    member arn : ::String, "Arn"

    # The random ID string that Amazon Web Services generated as part of the
    # sink ARN.
    member id : ::String, "Id"

    # The label assigned to this link, with the variables resolved to their
    # actual values.
    member label : ::String, "Label"

    # The exact label template that was specified when the link was created,
    # with the template variables not resolved.
    member label_template : ::String, "LabelTemplate"

    # The resource types now supported by this link.
    member resource_types : ::Array(::String), "ResourceTypes"

    # The ARN of the sink that is used for this link.
    member sink_arn : ::String, "SinkArn"

    # The tags assigned to the link.
    member tags : ::Hash(::String, ::String), "Tags"

    # This structure includes filters that specify which metric namespaces
    # and which log groups are shared from the source account to the
    # monitoring account.
    member link_configuration : AWS::OAM::LinkConfiguration, "LinkConfiguration"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The value of a parameter in the request caused an error.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
