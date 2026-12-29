require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MediaStore
  # This section describes operations that you can perform on an AWS
  # Elemental MediaStore container.
  class Container
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DNS endpoint of the container. Use the endpoint to identify the
    # specific container when sending requests to the data plane. The
    # service assigns this value when the container is created. Once the
    # value has been assigned, it does not change.
    member endpoint : ::String, "Endpoint"

    # Unix timestamp.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the container. The ARN has the
    # following format:
    #
    # arn:aws:::container/
    #
    # For example:
    # arn:aws:mediastore:us-west-2:111122223333:container/movies
    member arn : ::String, "ARN"

    # The name of the container.
    member name : ::String, "Name"

    # The status of container creation or deletion. The status is one of the
    # following: `CREATING`, `ACTIVE`, or `DELETING`. While the service is
    # creating the container, the status is `CREATING`. When the endpoint is
    # available, the status changes to `ACTIVE`.
    member status : (AWS::MediaStore::ContainerStatus | ::String), "Status", converter: AWS::MediaStore::Converters::ContainerStatus

    # The state of access logging on the container. This value is `false` by
    # default, indicating that AWS Elemental MediaStore does not send access
    # logs to Amazon CloudWatch Logs. When you enable access logging on the
    # container, MediaStore changes this value to `true`, indicating that
    # the service delivers access logs for objects stored in that container
    # to CloudWatch Logs.
    member access_logging_enabled : ::Bool, "AccessLoggingEnabled"

    define_shape_methods
  end

  struct ContainerInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The container that you specified in the request already exists or is
  # being updated.
  class ContainerInUseException < ServiceError
    json_error ContainerInUseExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaStore::ContainerLevelMetrics, ContainerLevelMetrics,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct ContainerNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The container that you specified in the request does not exist.
  class ContainerNotFoundException < ServiceError
    json_error ContainerNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaStore::ContainerStatus, ContainerStatus,
    {Active, "ACTIVE", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
  )

  struct CorsPolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The CORS policy that you specified in the request does not exist.
  class CorsPolicyNotFoundException < ServiceError
    json_error CorsPolicyNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A rule for a CORS policy. You can add up to 100 rules to a CORS policy.
  # If more than one rule applies, the service uses the first applicable
  # rule listed.
  class CorsRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more response headers that you want users to be able to access
    # from their applications (for example, from a JavaScript
    # `XMLHttpRequest` object).
    #
    # Each CORS rule must have at least one `AllowedOrigins` element. The
    # string value can include only one wildcard character (*), for example,
    # http://*.example.com. Additionally, you can specify only one wildcard
    # character to allow cross-origin access for all origins.
    member allowed_origins : ::Array(::String), "AllowedOrigins", required: true

    # **Required.**
    # Specifies which headers are allowed in a preflight `OPTIONS` request
    # through the `Access-Control-Request-Headers` header. Each header name
    # that is specified in `Access-Control-Request-Headers` must have a
    # corresponding entry in the rule. Only the headers that were requested
    # are sent back.
    #
    # This element can contain only one wildcard character (*).
    member allowed_headers : ::Array(::String), "AllowedHeaders", required: true

    # Identifies an HTTP method that the origin that is specified in the
    # rule is allowed to execute.
    #
    # Each CORS rule must contain at least one `AllowedMethods` and one
    # `AllowedOrigins` element.
    member allowed_methods : ::Array((AWS::MediaStore::MethodName | ::String)), "AllowedMethods", converter: ::JSON::ArrayConverter(AWS::MediaStore::Converters::MethodName)

    # The time in seconds that your browser caches the preflight response
    # for the specified resource.
    #
    # A CORS rule can have only one `MaxAgeSeconds` element.
    member max_age_seconds : ::Int32, "MaxAgeSeconds", default: 0

    # One or more headers in the response that you want users to be able to
    # access from their applications (for example, from a JavaScript
    # `XMLHttpRequest` object).
    #
    # This element is optional for each rule.
    member expose_headers : ::Array(::String), "ExposeHeaders"

    define_shape_methods
  end

  class CreateContainerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the container. The name must be from 1 to 255 characters.
    # Container names must be unique to your AWS account within a specific
    # region. As an example, you could create a container named `movies` in
    # every region, as long as you don’t have an existing container with
    # that name.
    member container_name : ::String, "ContainerName", required: true

    # An array of key:value pairs that you define. These values can be
    # anything that you want. Typically, the tag key represents a category
    # (such as "environment") and the tag value represents a specific value
    # within that category (such as "test," "development," or "production").
    # You can add up to 50 tags to each container. For more information
    # about tagging, including naming and usage conventions, see [Tagging
    # Resources in
    # MediaStore](https://docs.aws.amazon.com/mediastore/latest/ug/tagging.html).
    member tags : ::Array(AWS::MediaStore::Tag), "Tags"

    define_shape_methods
  end

  class CreateContainerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ContainerARN: The Amazon Resource Name (ARN) of the newly created
    # container. The ARN has the following format: arn:aws:::container/. For
    # example: arn:aws:mediastore:us-west-2:111122223333:container/movies
    #
    # ContainerName: The container name as specified in the request.
    #
    # CreationTime: Unix time stamp.
    #
    # Status: The status of container creation or deletion. The status is
    # one of the following: `CREATING`, `ACTIVE`, or `DELETING`. While the
    # service is creating the container, the status is `CREATING`. When an
    # endpoint is available, the status changes to `ACTIVE`.
    #
    # The return value does not include the container's endpoint. To make
    # downstream requests, you must obtain this value by using
    # DescribeContainer or ListContainers.
    member container : AWS::MediaStore::Container, "Container", required: true

    define_shape_methods
  end

  class DeleteContainerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container to delete.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class DeleteContainerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteContainerPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that holds the policy.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class DeleteContainerPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCorsPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container to remove the policy from.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class DeleteCorsPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that holds the object lifecycle policy.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class DeleteLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMetricPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that is associated with the metric policy
    # that you want to delete.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class DeleteMetricPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeContainerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the container to query.
    member container_name : ::String, "ContainerName"

    define_shape_methods
  end

  class DescribeContainerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the queried container.
    member container : AWS::MediaStore::Container, "Container"

    define_shape_methods
  end

  class GetContainerPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class GetContainerPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The contents of the access policy.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class GetCorsPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that the policy is assigned to.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class GetCorsPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The CORS policy assigned to the container.
    member cors_policy : ::Array(AWS::MediaStore::CorsRule), "CorsPolicy", required: true

    define_shape_methods
  end

  class GetLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that the object lifecycle policy is assigned
    # to.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class GetLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The object lifecycle policy that is assigned to the container.
    member lifecycle_policy : ::String, "LifecyclePolicy", required: true

    define_shape_methods
  end

  class GetMetricPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that is associated with the metric policy.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class GetMetricPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metric policy that is associated with the specific container.
    member metric_policy : AWS::MediaStore::MetricPolicy, "MetricPolicy", required: true

    define_shape_methods
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is temporarily unavailable.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "Message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A service limit has been exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListContainersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Only if you used `MaxResults` in the first command, enter the token
    # (which was included in the previous response) to obtain the next set
    # of containers. This token is included in a response only if there
    # actually are more containers to list.
    member next_token : ::String, "NextToken"

    # Enter the maximum number of containers in the response. Use from 1 to
    # 255 characters.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListContainersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of the containers.
    member containers : ::Array(AWS::MediaStore::Container), "Containers", required: true

    # `NextToken` is the token to use in the next call to `ListContainers`.
    # This token is returned only if you included the `MaxResults` tag in
    # the original command, and only if there are still containers to
    # return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the container.
    member resource : ::String, "Resource", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key:value pairs that are assigned to the container.
    member tags : ::Array(AWS::MediaStore::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaStore::MethodName, MethodName,
    {Put, "PUT", ""},
    {Get, "GET", ""},
    {Delete, "DELETE", ""},
    {Head, "HEAD", ""},
  )

  # The metric policy that is associated with the container. A metric policy
  # allows AWS Elemental MediaStore to send metrics to Amazon CloudWatch. In
  # the policy, you must indicate whether you want MediaStore to send
  # container-level metrics. You can also include rules to define groups of
  # objects that you want MediaStore to send object-level metrics for.
  #
  # To view examples of how to construct a metric policy for your use case,
  # see [Example Metric
  # Policies](https://docs.aws.amazon.com/mediastore/latest/ug/policies-metric-examples.html).
  class MetricPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A setting to enable or disable metrics at the container level.
    member container_level_metrics : (AWS::MediaStore::ContainerLevelMetrics | ::String), "ContainerLevelMetrics", converter: AWS::MediaStore::Converters::ContainerLevelMetrics, required: true

    # A parameter that holds an array of rules that enable metrics at the
    # object level. This parameter is optional, but if you choose to include
    # it, you must also include at least one rule. By default, you can
    # include up to five rules. You can also [request a quota
    # increase](https://console.aws.amazon.com/servicequotas/home?region=us-east-1#!/services/mediastore/quotas)
    # to allow up to 300 rules per policy.
    member metric_policy_rules : ::Array(AWS::MediaStore::MetricPolicyRule), "MetricPolicyRules"

    define_shape_methods
  end

  # A setting that enables metrics at the object level. Each rule contains
  # an object group and an object group name. If the policy includes the
  # MetricPolicyRules parameter, you must include at least one rule. Each
  # metric policy can include up to five rules by default. You can also
  # [request a quota
  # increase](https://console.aws.amazon.com/servicequotas/home?region=us-east-1#!/services/mediastore/quotas)
  # to allow up to 300 rules per policy.
  class MetricPolicyRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A path or file name that defines which objects to include in the
    # group. Wildcards (*) are acceptable.
    member object_group : ::String, "ObjectGroup", required: true

    # **Required.**
    # A name that allows you to refer to the object group.
    member object_group_name : ::String, "ObjectGroupName", required: true

    define_shape_methods
  end

  struct PolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The policy that you specified in the request does not exist.
  class PolicyNotFoundException < ServiceError
    json_error PolicyNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class PutContainerPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container.
    member container_name : ::String, "ContainerName", required: true

    # **Required.**
    # The contents of the policy, which includes the following:
    #
    # - One `Version` tag
    # - One `Statement` tag that contains the standard tags for the policy.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutContainerPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutCorsPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that you want to assign the CORS policy to.
    member container_name : ::String, "ContainerName", required: true

    # **Required.**
    # The CORS policy to apply to the container.
    member cors_policy : ::Array(AWS::MediaStore::CorsRule), "CorsPolicy", required: true

    define_shape_methods
  end

  class PutCorsPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that you want to assign the object lifecycle
    # policy to.
    member container_name : ::String, "ContainerName", required: true

    # **Required.**
    # The object lifecycle policy to apply to the container.
    member lifecycle_policy : ::String, "LifecyclePolicy", required: true

    define_shape_methods
  end

  class PutLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutMetricPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that you want to add the metric policy to.
    member container_name : ::String, "ContainerName", required: true

    # **Required.**
    # The metric policy that you want to associate with the container. In
    # the policy, you must indicate whether you want MediaStore to send
    # container-level metrics. You can also include up to five rules to
    # define groups of objects that you want MediaStore to send object-level
    # metrics for. If you include rules in the policy, construct each rule
    # with both of the following:
    #
    # - An object group that defines which objects to include in the group.
    #   The definition can be a path or a file name, but it can't have more
    #   than 900 characters. Valid characters are: a-z, A-Z, 0-9, _
    #   (underscore), = (equal), : (colon), . (period), - (hyphen), ~
    #   (tilde), / (forward slash), and * (asterisk). Wildcards (*) are
    #   acceptable.
    # - An object group name that allows you to refer to the object group.
    #   The name can't have more than 30 characters. Valid characters are:
    #   a-z, A-Z, 0-9, and _ (underscore).
    member metric_policy : AWS::MediaStore::MetricPolicy, "MetricPolicy", required: true

    define_shape_methods
  end

  class PutMetricPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartAccessLoggingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that you want to start access logging on.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class StartAccessLoggingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopAccessLoggingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the container that you want to stop access logging on.
    member container_name : ::String, "ContainerName", required: true

    define_shape_methods
  end

  class StopAccessLoggingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A collection of tags associated with a container. Each tag consists of a
  # key:value pair, which can be anything you define. Typically, the tag key
  # represents a category (such as "environment") and the tag value
  # represents a specific value within that category (such as "test,"
  # "development," or "production"). You can add up to 50 tags to each
  # container. For more information about tagging, including naming and
  # usage conventions, see [Tagging Resources in
  # MediaStore](https://docs.aws.amazon.com/mediastore/latest/ug/tagging.html).
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Part of the key:value pair that defines a tag. You can use a tag key
    # to describe a category of information, such as "customer." Tag keys
    # are case-sensitive.
    member key : ::String, "Key", required: true

    # Part of the key:value pair that defines a tag. You can use a tag value
    # to describe a specific value within a category, such as "companyA" or
    # "companyB." Tag values are case-sensitive.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the container.
    member resource : ::String, "Resource", required: true

    # **Required.**
    # An array of key:value pairs that you want to add to the container. You
    # need to specify only the tags that you want to add or update. For
    # example, suppose a container already has two tags (customer:CompanyA
    # and priority:High). You want to change the priority tag and also add a
    # third tag (type:Contract). For TagResource, you specify the following
    # tags: priority:Medium, type:Contract. The result is that your
    # container has three tags: customer:CompanyA, priority:Medium, and
    # type:Contract.
    member tags : ::Array(AWS::MediaStore::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the container.
    member resource : ::String, "Resource", required: true

    # **Required.**
    # A comma-separated list of keys for tags that you want to remove from
    # the container. For example, if your container has two tags
    # (customer:CompanyA and priority:High) and you want to remove one of
    # the tags (priority:High), you specify the key for the tag that you
    # want to remove (priority).
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end
end
