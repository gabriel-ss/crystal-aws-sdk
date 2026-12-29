require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::NetworkFlowMonitor
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # An account that you can add to the monitoring scope for a monitor, so
  # that Network Flow Monitor can resolve the network paths for traffic to
  # and from resources in the account.
  class AccountToAdd
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the account that you can add to the monitoring scope.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The Amazon Web Services Region of the traffic that Network Flow
    # Monitor identified for the account.
    member region : ::String, "region", required: true

    # **Required.**
    # Whether the account is a member of the same organization as the
    # account that owns the monitor. The membership status can be one of the
    # following
    #
    # - `IN_ORG`: The account is a member of the same organization.
    # - `NOT_IN_ORG`: The account isn't a member of the same organization.
    # - `UNKNOWN`: Network Flow Monitor can't determine the organization
    #   membership of the account.
    member membership : (AWS::NetworkFlowMonitor::OrgMembershipStatus | ::String), "membership", converter: AWS::NetworkFlowMonitor::Converters::OrgMembershipStatus, required: true

    define_shape_methods
  end

  # Additional information about a network flow, such as the network that
  # the remote address belongs to and the location of the client.
  class AdditionalFlowInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network that the remote address of the network flow belongs to.
    member network : AWS::NetworkFlowMonitor::Network, "network"

    # The location of the client for the network flow.
    member client_location : AWS::NetworkFlowMonitor::ClientLocation, "clientLocation"

    define_shape_methods
  end

  # The geographic location of the client for a network flow.
  class ClientLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The city where the client is located.
    member city : ::String, "city"

    # The subdivision, such as a state or province, where the client is
    # located.
    member subdivision : ::String, "subdivision"

    # The country where the client is located.
    member country : ::String, "country"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource is in use.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The local resources to monitor. A local resource in a workload is the
    # location of the host, or hosts, where the Network Flow Monitor agent
    # is installed. For example, if a workload consists of an interaction
    # between a web service and a backend database (for example, Amazon
    # Dynamo DB), the subnet with the EC2 instance that hosts the web
    # service, which also runs the agent, is the local resource.
    #
    # Be aware that all local resources must belong to the current Region.
    member local_resources : ::Array(AWS::NetworkFlowMonitor::MonitorLocalResource), "localResources", required: true

    # The remote resources to monitor. A remote resource is the other
    # endpoint in the bi-directional flow of a workload, with a local
    # resource. For example, Amazon Dynamo DB can be a remote resource.
    #
    # When you specify remote resources, be aware that specific combinations
    # of resources are allowed and others are not, including the following
    # constraints:
    #
    # - All remote resources that you specify must all belong to a single
    #   Region.
    # - If you specify Amazon Web Services services as remote resources, any
    #   other remote resources that you specify must be in the current
    #   Region.
    # - When you specify a remote resource for another Region, you can only
    #   specify the `Region` resource type. You cannot specify a subnet,
    #   VPC, or Availability Zone in another Region.
    # - If you leave the `RemoteResources` parameter empty, the monitor will
    #   include all network flows that terminate in the current Region.
    member remote_resources : ::Array(AWS::NetworkFlowMonitor::MonitorRemoteResource), "remoteResources"

    # **Required.**
    # The Amazon Resource Name (ARN) of the scope for the monitor.
    member scope_arn : ::String, "scopeArn", required: true

    # A unique, case-sensitive string of up to 64 ASCII characters that you
    # specify to make an idempotent API request. Don't reuse the same client
    # token for other API requests.
    member client_token : ::String, "clientToken"

    # The tags for a monitor. You can add a maximum of 200 tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The status of a monitor. The status can be one of the following
    #
    # - `PENDING`: The monitor is in the process of being created.
    # - `ACTIVE`: The monitor is active.
    # - `INACTIVE`: The monitor is inactive.
    # - `ERROR`: Monitor creation failed due to an error.
    # - `DELETING`: The monitor is in the process of being deleted.
    member monitor_status : (AWS::NetworkFlowMonitor::MonitorStatus | ::String), "monitorStatus", converter: AWS::NetworkFlowMonitor::Converters::MonitorStatus, required: true

    # **Required.**
    # The local resources to monitor. A local resource in a workload is the
    # location of hosts where the Network Flow Monitor agent is installed.
    member local_resources : ::Array(AWS::NetworkFlowMonitor::MonitorLocalResource), "localResources", required: true

    # **Required.**
    # The remote resources to monitor. A remote resource is the other
    # endpoint specified for the network flow of a workload, with a local
    # resource. For example, Amazon Dynamo DB can be a remote resource.
    member remote_resources : ::Array(AWS::NetworkFlowMonitor::MonitorRemoteResource), "remoteResources", required: true

    # **Required.**
    # The date and time when the monitor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The last date and time that the monitor was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags for a monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePerformanceMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", required: true

    # The Amazon Resource Name (ARN) of the scope for the performance
    # monitor.
    member scope_arn : ::String, "scopeArn"

    # **Required.**
    # The resources to monitor. Each target identifies a resource, currently
    # a VPC, for which you can track network performance. For a VPC, specify
    # the VPC ARN.
    member targets : ::Array(AWS::NetworkFlowMonitor::PerformanceMonitorTarget), "targets", required: true

    # A unique, case-sensitive string of up to 64 ASCII characters that you
    # specify to make an idempotent API request. If the token matches a
    # previous request, the service ignores the request without returning an
    # error. Don't reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    # The tags for a performance monitor. You can add a maximum of 200 tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePerformanceMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the performance monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The status of a performance monitor. The status can be one of the
    # following
    #
    # - `PENDING`: The performance monitor is in the process of being
    #   created.
    # - `ACTIVE`: The performance monitor is active.
    # - `INACTIVE`: The performance monitor is inactive.
    # - `ERROR`: The performance monitor can't be created or updated.
    # - `DELETING`: The performance monitor is in the process of being
    #   deleted.
    member monitor_status : (AWS::NetworkFlowMonitor::MonitorStatus | ::String), "monitorStatus", converter: AWS::NetworkFlowMonitor::Converters::MonitorStatus, required: true

    # **Required.**
    # The type of resource that you monitor determines the type of the
    # performance monitor.
    member monitor_type : (AWS::NetworkFlowMonitor::PerformanceMonitorType | ::String), "monitorType", converter: AWS::NetworkFlowMonitor::Converters::PerformanceMonitorType, required: true

    # **Required.**
    # The resources that the performance monitor tracks network performance
    # for.
    member targets : ::Array(AWS::NetworkFlowMonitor::PerformanceMonitorTarget), "targets", required: true

    # **Required.**
    # The date and time when the performance monitor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the performance monitor was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags for a performance monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The targets to define the scope to be monitored. A target is an array
    # of targetResources, which are currently Region-account pairs, defined
    # by targetResource constructs.
    member targets : ::Array(AWS::NetworkFlowMonitor::TargetResource), "targets", required: true

    # A unique, case-sensitive string of up to 64 ASCII characters that you
    # specify to make an idempotent API request. Don't reuse the same client
    # token for other API requests.
    member client_token : ::String, "clientToken"

    # The tags for a scope. You can add a maximum of 200 tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get metrics for. A scope ID is an internally-generated identifier that
    # includes all the resources for a specific root account.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The status for a scope. The status can be one of the following:
    # `SUCCEEDED`, `IN_PROGRESS`, `FAILED`, `DEACTIVATING`, or
    # `DEACTIVATED`.
    #
    # A status of `DEACTIVATING` means that you've requested a scope to be
    # deactivated and Network Flow Monitor is in the process of deactivating
    # the scope. A status of `DEACTIVATED` means that the deactivating
    # process is complete.
    member status : (AWS::NetworkFlowMonitor::ScopeStatus | ::String), "status", converter: AWS::NetworkFlowMonitor::Converters::ScopeStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scope.
    member scope_arn : ::String, "scopeArn", required: true

    # The tags for a scope.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DeleteMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor to delete.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    define_shape_methods
  end

  class DeleteMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePerformanceMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    define_shape_methods
  end

  class DeletePerformanceMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    define_shape_methods
  end

  class DeleteScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::DestinationCategory, DestinationCategory,
    {IntraAz, "INTRA_AZ", ""},
    {InterAz, "INTER_AZ", ""},
    {InterVpc, "INTER_VPC", ""},
    {Unclassified, "UNCLASSIFIED", ""},
    {AmazonS3, "AMAZON_S3", ""},
    {AmazonDynamodb, "AMAZON_DYNAMODB", ""},
    {InterRegion, "INTER_REGION", ""},
    {Internet, "INTERNET", ""},
    {AwsService, "AWS_SERVICE", ""},
    {LocalZone, "LOCAL_ZONE", ""},
    {TransitGateway, "TRANSIT_GATEWAY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::FilterOperator, FilterOperator,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {In, "IN", ""},
    {Contains, "CONTAINS", ""},
  )

  # A filter for a query, to return a subset of the results.
  class FilterParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field that you want to filter on. The fields that you
    # can specify depend on the type of query.
    member field : ::String, "field", required: true

    # **Required.**
    # The operator to use to compare the field with the values that you
    # specify. The operator can be one of the following
    #
    # - `EQUALS`: The field matches a single value.
    # - `NOT_EQUALS`: The field doesn't match a single value.
    # - `IN`: The field matches any one of several values.
    # - `CONTAINS`: The field contains a value.
    member operator : (AWS::NetworkFlowMonitor::FilterOperator | ::String), "operator", converter: AWS::NetworkFlowMonitor::Converters::FilterOperator, required: true

    # **Required.**
    # The values to compare the field with.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  class GetMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    define_shape_methods
  end

  class GetMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The status of a monitor. The status can be one of the following
    #
    # - `PENDING`: The monitor is in the process of being created.
    # - `ACTIVE`: The monitor is active.
    # - `INACTIVE`: The monitor is inactive.
    # - `ERROR`: Monitor creation failed due to an error.
    # - `DELETING`: The monitor is in the process of being deleted.
    member monitor_status : (AWS::NetworkFlowMonitor::MonitorStatus | ::String), "monitorStatus", converter: AWS::NetworkFlowMonitor::Converters::MonitorStatus, required: true

    # **Required.**
    # The local resources to monitor. A local resource in a workload is the
    # location of the hosts where the Network Flow Monitor agent is
    # installed.
    member local_resources : ::Array(AWS::NetworkFlowMonitor::MonitorLocalResource), "localResources", required: true

    # **Required.**
    # The remote resources to monitor. A remote resource is the other
    # endpoint specified for the network flow of a workload, with a local
    # resource. For example, Amazon Dynamo DB can be a remote resource.
    member remote_resources : ::Array(AWS::NetworkFlowMonitor::MonitorRemoteResource), "remoteResources", required: true

    # **Required.**
    # The date and time when the monitor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the monitor was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags for a monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetMonitorScopeSuggestionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor that you want to return
    # scope suggestions for.
    member monitor_arn : ::String, "monitorArn", ignore_serialize: true, required: true, http: {location: :query, wire: "monitorArn"}

    # The number of query results that you want to return with this call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetMonitorScopeSuggestionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The coverage status of the monitoring scope for the monitor. The
    # status can be one of the following
    #
    # - `COMPLETE`: The scope includes every account that sends traffic to,
    #   or receives traffic from, resources in the monitor.
    # - `INCOMPLETE`: There are accounts that you can add to the scope.
    # - `PENDING`: Network Flow Monitor is determining the coverage of the
    #   scope.
    # - `STALE`: The coverage of the scope was last determined too long ago
    #   to be current.
    member status : (AWS::NetworkFlowMonitor::ScopeCoverageStatus | ::String), "status", converter: AWS::NetworkFlowMonitor::Converters::ScopeCoverageStatus, required: true

    # **Required.**
    # The accounts that you can add to the monitoring scope, so that Network
    # Flow Monitor can resolve the network paths for traffic to and from
    # resources in those accounts.
    member accounts_to_add : ::Array(AWS::NetworkFlowMonitor::AccountToAdd), "accountsToAdd", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken"

    # The date and time when Network Flow Monitor last determined the
    # coverage of the monitoring scope.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetPerformanceMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    define_shape_methods
  end

  class GetPerformanceMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the performance monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The status of a performance monitor. The status can be one of the
    # following
    #
    # - `PENDING`: The performance monitor is in the process of being
    #   created.
    # - `ACTIVE`: The performance monitor is active.
    # - `INACTIVE`: The performance monitor is inactive.
    # - `ERROR`: The performance monitor can't be created or updated.
    # - `DELETING`: The performance monitor is in the process of being
    #   deleted.
    member monitor_status : (AWS::NetworkFlowMonitor::MonitorStatus | ::String), "monitorStatus", converter: AWS::NetworkFlowMonitor::Converters::MonitorStatus, required: true

    # **Required.**
    # The type of resource that you monitor determines the type of the
    # performance monitor.
    member monitor_type : (AWS::NetworkFlowMonitor::PerformanceMonitorType | ::String), "monitorType", converter: AWS::NetworkFlowMonitor::Converters::PerformanceMonitorType, required: true

    # **Required.**
    # The resources that the performance monitor tracks network performance
    # for.
    member targets : ::Array(AWS::NetworkFlowMonitor::PerformanceMonitorTarget), "targets", required: true

    # **Required.**
    # The date and time when the performance monitor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the performance monitor was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags for a performance monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetQueryResultsMonitorTopContributorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to create a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The number of query results that you want to return with this call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetQueryResultsMonitorTopContributorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The units for a metric returned by the query.
    member unit : (AWS::NetworkFlowMonitor::MetricUnit | ::String), "unit", converter: AWS::NetworkFlowMonitor::Converters::MetricUnit

    # The top contributor network flows overall for a specific metric type,
    # for example, the number of retransmissions.
    member top_contributors : ::Array(AWS::NetworkFlowMonitor::MonitorTopContributorsRow), "topContributors"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetQueryResultsPerformanceMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to start a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The number of query results that you want to return with this call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetQueryResultsPerformanceMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The columns that the query returns, in the order that the values for
    # each row appear in `data`.
    member fields : ::Array(AWS::NetworkFlowMonitor::QueryField), "fields", required: true

    # **Required.**
    # The results of the query. Each row contains the values for the columns
    # that `fields` describes, in the same order.
    member data : ::Array(::Array(::String?)), "data", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetQueryResultsWorkloadInsightsTopContributorsDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to create a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The number of query results that you want to return with this call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetQueryResultsWorkloadInsightsTopContributorsDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The units for a metric returned by the query.
    member unit : (AWS::NetworkFlowMonitor::MetricUnit | ::String), "unit", converter: AWS::NetworkFlowMonitor::Converters::MetricUnit, required: true

    # **Required.**
    # The datapoints returned by the query.
    member datapoints : ::Array(AWS::NetworkFlowMonitor::WorkloadInsightsTopContributorsDataPoint), "datapoints", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetQueryResultsWorkloadInsightsTopContributorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to create a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The number of query results that you want to return with this call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class GetQueryResultsWorkloadInsightsTopContributorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The top contributor network flows overall for a specific metric type,
    # for example, the number of retransmissions.
    member top_contributors : ::Array(AWS::NetworkFlowMonitor::WorkloadInsightsTopContributorsRow), "topContributors"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetQueryStatusMonitorTopContributorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to start a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class GetQueryStatusMonitorTopContributorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When you run a query, use this call to check the status of the query
    # to make sure that the query has `SUCCEEDED` before you review the
    # results.
    #
    # - `QUEUED`: The query is scheduled to run.
    # - `RUNNING`: The query is in progress but not complete.
    # - `SUCCEEDED`: The query completed sucessfully.
    # - `FAILED`: The query failed due to an error.
    # - `CANCELED`: The query was canceled.
    member status : (AWS::NetworkFlowMonitor::QueryStatus | ::String), "status", converter: AWS::NetworkFlowMonitor::Converters::QueryStatus, required: true

    define_shape_methods
  end

  class GetQueryStatusPerformanceMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to start a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class GetQueryStatusPerformanceMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When you run a query, use this call to check the status of the query
    # to make sure that the query has `SUCCEEDED` before you review the
    # results.
    #
    # - `QUEUED`: The query is scheduled to run.
    # - `RUNNING`: The query is in progress but not complete.
    # - `SUCCEEDED`: The query completed successfully.
    # - `FAILED`: The query failed due to an error.
    # - `CANCELED`: The query was canceled.
    member status : (AWS::NetworkFlowMonitor::QueryStatus | ::String), "status", converter: AWS::NetworkFlowMonitor::Converters::QueryStatus, required: true

    define_shape_methods
  end

  class GetQueryStatusWorkloadInsightsTopContributorsDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account. A scope
    # ID is returned from a `CreateScope` API call.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to start a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class GetQueryStatusWorkloadInsightsTopContributorsDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of a query for top contributors data.
    #
    # - `QUEUED`: The query is scheduled to run.
    # - `RUNNING`: The query is in progress but not complete.
    # - `SUCCEEDED`: The query completed sucessfully.
    # - `FAILED`: The query failed due to an error.
    # - `CANCELED`: The query was canceled.
    member status : (AWS::NetworkFlowMonitor::QueryStatus | ::String), "status", converter: AWS::NetworkFlowMonitor::Converters::QueryStatus, required: true

    define_shape_methods
  end

  class GetQueryStatusWorkloadInsightsTopContributorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to start a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class GetQueryStatusWorkloadInsightsTopContributorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When you run a query, use this call to check the status of the query
    # to make sure that the query has `SUCCEEDED` before you review the
    # results.
    #
    # - `QUEUED`: The query is scheduled to run.
    # - `RUNNING`: The query is in progress but not complete.
    # - `SUCCEEDED`: The query completed sucessfully.
    # - `FAILED`: The query failed due to an error.
    # - `CANCELED`: The query was canceled.
    member status : (AWS::NetworkFlowMonitor::QueryStatus | ::String), "status", converter: AWS::NetworkFlowMonitor::Converters::QueryStatus, required: true

    define_shape_methods
  end

  class GetScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account. A scope
    # ID is returned from a `CreateScope` API call.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    define_shape_methods
  end

  class GetScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account. A scope
    # ID is returned from a `CreateScope` API call.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The status for a scope. The status can be one of the following:
    # `SUCCEEDED`, `IN_PROGRESS`, `FAILED`, `DEACTIVATING`, or
    # `DEACTIVATED`.
    #
    # A status of `DEACTIVATING` means that you've requested a scope to be
    # deactivated and Network Flow Monitor is in the process of deactivating
    # the scope. A status of `DEACTIVATED` means that the deactivating
    # process is complete.
    member status : (AWS::NetworkFlowMonitor::ScopeStatus | ::String), "status", converter: AWS::NetworkFlowMonitor::Converters::ScopeStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scope.
    member scope_arn : ::String, "scopeArn", required: true

    # **Required.**
    # The targets to define the scope to be monitored. A target is an array
    # of targetResources, which are currently Region-account pairs, defined
    # by targetResource constructs.
    member targets : ::Array(AWS::NetworkFlowMonitor::TargetResource), "targets", required: true

    # The tags for a scope.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Meta data about Kubernetes resources.
  class KubernetesMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service name for a local resource.
    member local_service_name : ::String, "localServiceName"

    # The name of the pod for a local resource.
    member local_pod_name : ::String, "localPodName"

    # The namespace of the pod for a local resource.
    member local_pod_namespace : ::String, "localPodNamespace"

    # The service name for a remote resource.
    member remote_service_name : ::String, "remoteServiceName"

    # The name of the pod for a remote resource.
    member remote_pod_name : ::String, "remotePodName"

    # The namespace of the pod for a remote resource.
    member remote_pod_namespace : ::String, "remotePodNamespace"

    define_shape_methods
  end

  class ListMonitorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The number of query results that you want to return with this call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The status of a monitor. The status can be one of the following
    #
    # - `PENDING`: The monitor is in the process of being created.
    # - `ACTIVE`: The monitor is active.
    # - `INACTIVE`: The monitor is inactive.
    # - `ERROR`: Monitor creation failed due to an error.
    # - `DELETING`: The monitor is in the process of being deleted.
    member monitor_status : (AWS::NetworkFlowMonitor::MonitorStatus | ::String), "monitorStatus", converter: AWS::NetworkFlowMonitor::Converters::MonitorStatus, ignore_serialize: true, http: {location: :query, wire: "monitorStatus"}

    define_shape_methods
  end

  class ListMonitorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The monitors that are in an account.
    member monitors : ::Array(AWS::NetworkFlowMonitor::MonitorSummary), "monitors", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPerformanceMonitorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The number of performance monitors that you want to return with this
    # call. If you don't specify a value, the default is 25.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The status of the performance monitors that you want to return. If you
    # don't specify a status, Network Flow Monitor returns performance
    # monitors with any status.
    member monitor_status : (AWS::NetworkFlowMonitor::MonitorStatus | ::String), "monitorStatus", converter: AWS::NetworkFlowMonitor::Converters::MonitorStatus, ignore_serialize: true, http: {location: :query, wire: "monitorStatus"}

    # The type of the performance monitors that you want to return. If you
    # don't specify a type, Network Flow Monitor returns performance
    # monitors of any type.
    member monitor_type : (AWS::NetworkFlowMonitor::PerformanceMonitorType | ::String), "monitorType", converter: AWS::NetworkFlowMonitor::Converters::PerformanceMonitorType, ignore_serialize: true, http: {location: :query, wire: "monitorType"}

    define_shape_methods
  end

  class ListPerformanceMonitorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The performance monitors in the account.
    member monitors : ::Array(AWS::NetworkFlowMonitor::PerformanceMonitorSummary), "monitors", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListScopesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The number of query results that you want to return with this call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListScopesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scopes returned by the call.
    member scopes : ::Array(AWS::NetworkFlowMonitor::ScopeSummary), "scopes", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for a resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::MetricUnit, MetricUnit,
    {Seconds, "Seconds", ""},
    {Microseconds, "Microseconds", ""},
    {Milliseconds, "Milliseconds", ""},
    {Bytes, "Bytes", ""},
    {Kilobytes, "Kilobytes", ""},
    {Megabytes, "Megabytes", ""},
    {Gigabytes, "Gigabytes", ""},
    {Terabytes, "Terabytes", ""},
    {Bits, "Bits", ""},
    {Kilobits, "Kilobits", ""},
    {Megabits, "Megabits", ""},
    {Gigabits, "Gigabits", ""},
    {Terabits, "Terabits", ""},
    {Percent, "Percent", ""},
    {Count, "Count", ""},
    {BytesPerSecond, "Bytes/Second", ""},
    {KilobytesPerSecond, "Kilobytes/Second", ""},
    {MegabytesPerSecond, "Megabytes/Second", ""},
    {GigabytesPerSecond, "Gigabytes/Second", ""},
    {TerabytesPerSecond, "Terabytes/Second", ""},
    {BitsPerSecond, "Bits/Second", ""},
    {KilobitsPerSecond, "Kilobits/Second", ""},
    {MegabitsPerSecond, "Megabits/Second", ""},
    {GigabitsPerSecond, "Gigabits/Second", ""},
    {TerabitsPerSecond, "Terabits/Second", ""},
    {CountPerSecond, "Count/Second", ""},
    {None, "None", ""},
  )

  # A local resource is the host where the agent is installed. Local
  # resources can be a a subnet, a VPC, an Availability Zone, an EKS cluster
  # or an Amazon Web Services Region.
  class MonitorLocalResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the local resource. Valid values are `AWS::EC2::VPC`
    # `AWS::AvailabilityZone`, `AWS::EC2::Subnet`, `AWS::EKS::Cluster`, or
    # `AWS::Region`.
    member type_ : (AWS::NetworkFlowMonitor::MonitorLocalResourceType | ::String), "type", converter: AWS::NetworkFlowMonitor::Converters::MonitorLocalResourceType, required: true

    # **Required.**
    # The identifier of the local resource. The values you can specify are
    # the following:
    #
    # - For a VPC, subnet or EKS cluster, this identifier is the VPC Amazon
    #   Resource Name (ARN), subnet ARN or cluster ARN.
    # - For an Availability Zone, this identifier is the AZ name, for
    #   example, us-west-2b.
    # - For a Region, this identifier is the Region name, for example,
    #   us-west-2.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::MonitorLocalResourceType, MonitorLocalResourceType,
    {AwsVpc, "AWS::EC2::VPC", ""},
    {AwsAz, "AWS::AvailabilityZone", ""},
    {AwsSubnet, "AWS::EC2::Subnet", ""},
    {AwsRegion, "AWS::Region", ""},
    {EksCluster, "AWS::EKS::Cluster", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::MonitorMetric, MonitorMetric,
    {RoundTripTime, "ROUND_TRIP_TIME", ""},
    {Timeouts, "TIMEOUTS", ""},
    {Retransmissions, "RETRANSMISSIONS", ""},
    {DataTransferred, "DATA_TRANSFERRED", ""},
  )

  # A remote resource is the other endpoint in a network flow. That is, one
  # endpoint is the local resource and the other is the remote resource. The
  # values you can specify are the following:
  #
  # - For a VPC or subnet, this identifier is the VPC Amazon Resource Name
  #   (ARN) or subnet ARN.
  # - For a service, this identifier is one of the following strings: `S3`
  #   or `DynamoDB`.
  # - For an Availability Zone, this identifier is the AZ name, for example,
  #   us-west-2b.
  # - For a Region, this identifier is the Region name, for example,
  #   us-west-2.
  #
  # When a remote resource is an Amazon Web Services Region, Network Flow
  # Monitor provides network performance measurements up to the edge of the
  # Region that you specify.
  class MonitorRemoteResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the remote resource. Valid values are `AWS::EC2::VPC`
    # `AWS::AvailabilityZone`, `AWS::EC2::Subnet`, `AWS::AWSService`, or
    # `AWS::Region`.
    member type_ : (AWS::NetworkFlowMonitor::MonitorRemoteResourceType | ::String), "type", converter: AWS::NetworkFlowMonitor::Converters::MonitorRemoteResourceType, required: true

    # **Required.**
    # The identifier of the remote resource. For a VPC or subnet, this
    # identifier is the VPC Amazon Resource Name (ARN) or subnet ARN. For an
    # Availability Zone, this identifier is the AZ name, for example,
    # us-west-2b. For an Amazon Web Services Region , this identifier is the
    # Region name, for example, us-west-2.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::MonitorRemoteResourceType, MonitorRemoteResourceType,
    {AwsVpc, "AWS::EC2::VPC", ""},
    {AwsAz, "AWS::AvailabilityZone", ""},
    {AwsSubnet, "AWS::EC2::Subnet", ""},
    {AwsService, "AWS::AWSService", ""},
    {AwsRegion, "AWS::Region", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::MonitorStatus, MonitorStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Error, "ERROR", ""},
    {Deleting, "DELETING", ""},
  )

  # A summary of information about a monitor, including the ARN, the name,
  # and the status.
  class MonitorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The status of a monitor. The status can be one of the following
    #
    # - `PENDING`: The monitor is in the process of being created.
    # - `ACTIVE`: The monitor is active.
    # - `INACTIVE`: The monitor is inactive.
    # - `ERROR`: Monitor creation failed due to an error.
    # - `DELETING`: The monitor is in the process of being deleted.
    member monitor_status : (AWS::NetworkFlowMonitor::MonitorStatus | ::String), "monitorStatus", converter: AWS::NetworkFlowMonitor::Converters::MonitorStatus, required: true

    define_shape_methods
  end

  # A set of information for a top contributor network flow in a monitor. In
  # a monitor, Network Flow Monitor returns information about the network
  # flows for top contributors for each metric. Top contributors are network
  # flows with the top values for each metric type.
  class MonitorTopContributorsRow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address of the local resource for a top contributor network
    # flow.
    member local_ip : ::String, "localIp"

    # The secure network address translation (SNAT) IP address for a top
    # contributor network flow.
    member snat_ip : ::String, "snatIp"

    # The instance identifier for the local resource for a top contributor
    # network flow.
    member local_instance_id : ::String, "localInstanceId"

    # The VPC ID for a top contributor network flow for the local resource.
    member local_vpc_id : ::String, "localVpcId"

    # The Amazon Web Services Region for the local resource for a top
    # contributor network flow.
    member local_region : ::String, "localRegion"

    # The Availability Zone for the local resource for a top contributor
    # network flow.
    member local_az : ::String, "localAz"

    # The subnet ID for the local resource for a top contributor network
    # flow.
    member local_subnet_id : ::String, "localSubnetId"

    # The target port.
    member target_port : ::Int32, "targetPort"

    # The destination category for a top contributors row. Destination
    # categories can be one of the following:
    #
    # - `INTRA_AZ`: Top contributor network flows within a single
    #   Availability Zone
    # - `INTER_AZ`: Top contributor network flows between Availability Zones
    # - `INTER_REGION`: Top contributor network flows between Regions (to
    #   the edge of another Region)
    # - `INTER_VPC`: Top contributor network flows between VPCs
    # - `AWS_SERVICES`: Top contributor network flows to or from Amazon Web
    #   Services services
    # - `UNCLASSIFIED`: Top contributor network flows that do not have a
    #   bucket classification
    member destination_category : (AWS::NetworkFlowMonitor::DestinationCategory | ::String), "destinationCategory", converter: AWS::NetworkFlowMonitor::Converters::DestinationCategory

    # The VPC ID for a top contributor network flow for the remote resource.
    member remote_vpc_id : ::String, "remoteVpcId"

    # The Amazon Web Services Region for the remote resource for a top
    # contributor network flow.
    member remote_region : ::String, "remoteRegion"

    # The Availability Zone for the remote resource for a top contributor
    # network flow.
    member remote_az : ::String, "remoteAz"

    # The subnet ID for the remote resource for a top contributor network
    # flow.
    member remote_subnet_id : ::String, "remoteSubnetId"

    # The instance identifier for the remote resource for a top contributor
    # network flow.
    member remote_instance_id : ::String, "remoteInstanceId"

    # The IP address of the remote resource for a top contributor network
    # flow.
    member remote_ip : ::String, "remoteIp"

    # The destination network address translation (DNAT) IP address for a
    # top contributor network flow.
    member dnat_ip : ::String, "dnatIp"

    # The value of the metric for a top contributor network flow.
    member value : ::Int64, "value"

    # The constructs traversed by a network flow.
    member traversed_constructs : ::Array(AWS::NetworkFlowMonitor::TraversedComponent), "traversedConstructs"

    # Meta data about Kubernetes resources.
    member kubernetes_metadata : AWS::NetworkFlowMonitor::KubernetesMetadata, "kubernetesMetadata"

    # The Amazon Resource Name (ARN) of a local resource.
    member local_instance_arn : ::String, "localInstanceArn"

    # The Amazon Resource Name (ARN) of a local subnet.
    member local_subnet_arn : ::String, "localSubnetArn"

    # The Amazon Resource Name (ARN) of a local VPC.
    member local_vpc_arn : ::String, "localVpcArn"

    # The Amazon Resource Name (ARN) of a remote resource.
    member remote_instance_arn : ::String, "remoteInstanceArn"

    # The Amazon Resource Name (ARN) of a remote subnet.
    member remote_subnet_arn : ::String, "remoteSubnetArn"

    # The Amazon Resource Name (ARN) of a remote VPC.
    member remote_vpc_arn : ::String, "remoteVpcArn"

    # Additional information about the network flow, such as the network
    # that the remote address belongs to and the location of the client.
    member additional_flow_info : AWS::NetworkFlowMonitor::AdditionalFlowInfo, "additionalFlowInfo"

    define_shape_methods
  end

  # The network that an address in a network flow belongs to.
  class Network
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the autonomous system that the network belongs to.
    member as_name : ::String, "asName"

    # The autonomous system number (ASN) of the autonomous system that the
    # network belongs to.
    member as_number : ::Int64, "asNumber"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::OrgMembershipStatus, OrgMembershipStatus,
    {InOrg, "IN_ORG", ""},
    {NotInOrg, "NOT_IN_ORG", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::PerformanceMonitorQueryType, PerformanceMonitorQueryType,
    {TopPaths, "TOP_PATHS", ""},
  )

  # A summary of information about a performance monitor, including the ARN,
  # the name, the status, and the resources that it tracks network
  # performance for.
  class PerformanceMonitorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the performance monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The status of a performance monitor. The status can be one of the
    # following
    #
    # - `PENDING`: The performance monitor is in the process of being
    #   created.
    # - `ACTIVE`: The performance monitor is active.
    # - `INACTIVE`: The performance monitor is inactive.
    # - `ERROR`: The performance monitor can't be created or updated.
    # - `DELETING`: The performance monitor is in the process of being
    #   deleted.
    member monitor_status : (AWS::NetworkFlowMonitor::MonitorStatus | ::String), "monitorStatus", converter: AWS::NetworkFlowMonitor::Converters::MonitorStatus, required: true

    # **Required.**
    # The type of resource that you monitor determines the type of the
    # performance monitor.
    member monitor_type : (AWS::NetworkFlowMonitor::PerformanceMonitorType | ::String), "monitorType", converter: AWS::NetworkFlowMonitor::Converters::PerformanceMonitorType, required: true

    # The resources that the performance monitor tracks network performance
    # for.
    member targets : ::Array(AWS::NetworkFlowMonitor::PerformanceMonitorTarget), "targets"

    define_shape_methods
  end

  # A resource that a performance monitor tracks network performance for.
  class PerformanceMonitorTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the resource that you want Network Flow Monitor to track
    # network performance for. Specify `AWS::EC2::VPC`.
    member type_ : (AWS::NetworkFlowMonitor::PerformanceMonitorTargetType | ::String), "type", converter: AWS::NetworkFlowMonitor::Converters::PerformanceMonitorTargetType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want Network
    # Flow Monitor to track network performance for.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::PerformanceMonitorTargetType, PerformanceMonitorTargetType,
    {AwsVpc, "AWS::EC2::VPC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::PerformanceMonitorType, PerformanceMonitorType,
    {Vpc, "VPC", ""},
  )

  # A column that a query returns, with its name and data type.
  class QueryField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the column.
    member name : ::String, "name", required: true

    # **Required.**
    # The data type of the values in the column.
    member type_ : ::String, "type", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::QueryStatus, QueryStatus,
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request specifies a resource that doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::ScopeCoverageStatus, ScopeCoverageStatus,
    {Complete, "COMPLETE", ""},
    {Incomplete, "INCOMPLETE", ""},
    {Pending, "PENDING", ""},
    {Stale, "STALE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::ScopeStatus, ScopeStatus,
    {Succeeded, "SUCCEEDED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Deactivating, "DEACTIVATING", ""},
    {Deactivated, "DEACTIVATED", ""},
  )

  # A summary of information about a scope, including the ARN, target ID,
  # and Amazon Web Services Region.
  class ScopeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the scope that includes the resources that you want
    # to get data results for. A scope ID is an internally-generated
    # identifier that includes all the resources for the accounts in a
    # scope.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The status for a scope. The status can be one of the following:
    # `SUCCEEDED`, `IN_PROGRESS`, `FAILED`, `DEACTIVATING`, or
    # `DEACTIVATED`.
    #
    # A status of `DEACTIVATING` means that you've requested a scope to be
    # deactivated and Network Flow Monitor is in the process of deactivating
    # the scope. A status of `DEACTIVATED` means that the deactivating
    # process is complete.
    member status : (AWS::NetworkFlowMonitor::ScopeStatus | ::String), "status", converter: AWS::NetworkFlowMonitor::Converters::ScopeStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scope.
    member scope_arn : ::String, "scopeArn", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeded a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class StartQueryMonitorTopContributorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The timestamp that is the date and time that is the beginning of the
    # period that you want to retrieve results for with your query.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp that is the date and time end of the period that you
    # want to retrieve results for with your query.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The metric that you want to query top contributors for. That is, you
    # can specify a metric with this call and return the top contributor
    # network flows, for that type of metric, for a monitor and (optionally)
    # within a specific category, such as network flows between Availability
    # Zones.
    member metric_name : (AWS::NetworkFlowMonitor::MonitorMetric | ::String), "metricName", converter: AWS::NetworkFlowMonitor::Converters::MonitorMetric, required: true

    # **Required.**
    # The category that you want to query top contributors for, for a
    # specific monitor. Destination categories can be one of the following:
    #
    # - `INTRA_AZ`: Top contributor network flows within a single
    #   Availability Zone
    # - `INTER_AZ`: Top contributor network flows between Availability Zones
    # - `INTER_REGION`: Top contributor network flows between Regions (to
    #   the edge of another Region)
    # - `INTER_VPC`: Top contributor network flows between VPCs
    # - `AMAZON_S3`: Top contributor network flows to or from Amazon S3
    # - `AMAZON_DYNAMODB`: Top contributor network flows to or from Amazon
    #   Dynamo DB
    # - `UNCLASSIFIED`: Top contributor network flows that do not have a
    #   bucket classification
    member destination_category : (AWS::NetworkFlowMonitor::DestinationCategory | ::String), "destinationCategory", converter: AWS::NetworkFlowMonitor::Converters::DestinationCategory, required: true

    # The maximum number of top contributors to return.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class StartQueryMonitorTopContributorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to start a
    # query.
    member query_id : ::String, "queryId", required: true

    define_shape_methods
  end

  class StartQueryPerformanceMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The timestamp that is the date and time that is the beginning of the
    # period that you want to retrieve results for with your query.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp that is the date and time end of the period that you
    # want to retrieve results for with your query.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The type of query that you want to create. Specify `TOP_PATHS` to
    # return the top paths for the performance monitor.
    member query_type : (AWS::NetworkFlowMonitor::PerformanceMonitorQueryType | ::String), "queryType", converter: AWS::NetworkFlowMonitor::Converters::PerformanceMonitorQueryType, required: true

    # The filters for the query, to return a subset of the top paths. For a
    # `TOP_PATHS` query, you can filter on the following fields:
    #
    # - `local_az_id`: The Availability Zone ID of the local end of a path
    # - `remote_az_id`: The Availability Zone ID of the remote end of a path
    # - `impact_level`: The impact level of a path
    #
    # When you filter on `impact_level`, Network Flow Monitor compares the
    # filter with the most severe impact level for the path over the time
    # period of the query, and the traffic and round-trip time that Network
    # Flow Monitor returns for each path still cover the full time period.
    # Paths that have no impact data don't match an `impact_level` filter,
    # including a `NOT_EQUALS` filter. Network Flow Monitor doesn't filter
    # the subnet pairs within a path by impact level.
    member filter_parameters : ::Array(AWS::NetworkFlowMonitor::FilterParameter), "filterParameters"

    # The maximum number of top paths that you want the query to return.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class StartQueryPerformanceMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to start a
    # query.
    member query_id : ::String, "queryId", required: true

    define_shape_methods
  end

  class StartQueryWorkloadInsightsTopContributorsDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    # **Required.**
    # The timestamp that is the date and time that is the beginning of the
    # period that you want to retrieve results for with your query.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp that is the date and time end of the period that you
    # want to retrieve results for with your query.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The metric that you want to query top contributors for. That is, you
    # can specify this metric to return the top contributor network flows,
    # for this type of metric, for a monitor and (optionally) within a
    # specific category, such as network flows between Availability Zones.
    member metric_name : (AWS::NetworkFlowMonitor::WorkloadInsightsMetric | ::String), "metricName", converter: AWS::NetworkFlowMonitor::Converters::WorkloadInsightsMetric, required: true

    # **Required.**
    # The destination category for a top contributors. Destination
    # categories can be one of the following:
    #
    # - `INTRA_AZ`: Top contributor network flows within a single
    #   Availability Zone
    # - `INTER_AZ`: Top contributor network flows between Availability Zones
    # - `INTER_REGION`: Top contributor network flows between Regions (to
    #   the edge of another Region)
    # - `INTER_VPC`: Top contributor network flows between VPCs
    # - `AWS_SERVICES`: Top contributor network flows to or from Amazon Web
    #   Services services
    # - `UNCLASSIFIED`: Top contributor network flows that do not have a
    #   bucket classification
    member destination_category : (AWS::NetworkFlowMonitor::DestinationCategory | ::String), "destinationCategory", converter: AWS::NetworkFlowMonitor::Converters::DestinationCategory, required: true

    define_shape_methods
  end

  class StartQueryWorkloadInsightsTopContributorsDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to start a
    # query.
    member query_id : ::String, "queryId", required: true

    define_shape_methods
  end

  class StartQueryWorkloadInsightsTopContributorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account. A scope
    # ID is returned from a `CreateScope` API call.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    # **Required.**
    # The timestamp that is the date and time that is the beginning of the
    # period that you want to retrieve results for with your query.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp that is the date and time end of the period that you
    # want to retrieve results for with your query.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The metric that you want to query top contributors for. That is, you
    # can specify this metric to return the top contributor network flows,
    # for this type of metric, for a monitor and (optionally) within a
    # specific category, such as network flows between Availability Zones.
    member metric_name : (AWS::NetworkFlowMonitor::WorkloadInsightsMetric | ::String), "metricName", converter: AWS::NetworkFlowMonitor::Converters::WorkloadInsightsMetric, required: true

    # **Required.**
    # The destination category for a top contributors row. Destination
    # categories can be one of the following:
    #
    # - `INTRA_AZ`: Top contributor network flows within a single
    #   Availability Zone
    # - `INTER_AZ`: Top contributor network flows between Availability Zones
    # - `INTER_REGION`: Top contributor network flows between Regions (to
    #   the edge of another Region)
    # - `INTER_VPC`: Top contributor network flows between VPCs
    # - `AWS_SERVICES`: Top contributor network flows to or from Amazon Web
    #   Services services
    # - `UNCLASSIFIED`: Top contributor network flows that do not have a
    #   bucket classification
    member destination_category : (AWS::NetworkFlowMonitor::DestinationCategory | ::String), "destinationCategory", converter: AWS::NetworkFlowMonitor::Converters::DestinationCategory, required: true

    # The maximum number of top contributors to return.
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class StartQueryWorkloadInsightsTopContributorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to start a
    # query.
    member query_id : ::String, "queryId", required: true

    define_shape_methods
  end

  class StopQueryMonitorTopContributorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to create a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class StopQueryMonitorTopContributorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopQueryPerformanceMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to start a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class StopQueryPerformanceMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopQueryWorkloadInsightsTopContributorsDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to create a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class StopQueryWorkloadInsightsTopContributorsDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopQueryWorkloadInsightsTopContributorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    # **Required.**
    # The identifier for the query. A query ID is an internally-generated
    # identifier for a specific query returned from an API call to create a
    # query.
    member query_id : ::String, "queryId", ignore_serialize: true, required: true, http: {location: :label, wire: "queryId"}

    define_shape_methods
  end

  class StopQueryWorkloadInsightsTopContributorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags for a resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A target ID is an internally-generated identifier for a target. A target
  # allows you to identify all the resources in a Network Flow Monitor scope.
  # Currently, a target is always an Amazon Web Services account.
  module TargetId
    module Readers
      define_variant_readers(
        {as_account_id, Variants::AccountId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The identifier for the account for a target.
      class AccountId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_account_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AccountId | Unknown

    define_variant_factories(
      {account_id, AccountId, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "accountId" then Variants::AccountId.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TargetId",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TargetId",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AccountId then "accountId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkFlowMonitor::TargetId::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::NetworkFlowMonitor::TargetId.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkFlowMonitor::TargetId.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkFlowMonitor::TargetId.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkFlowMonitor::TargetId.to_json(__v, json) } }
        end
      end
    end
  end

  # A target identifier is a pair of identifying information for a scope
  # that is included in a target. A target identifier is made up of a target
  # ID and a target type. Currently the target ID is always an account ID
  # and the target type is always ACCOUNT.
  class TargetIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for a target, which is currently always an account ID .
    member target_id : AWS::NetworkFlowMonitor::TargetId::Type, "targetId", converter: AWS::NetworkFlowMonitor::TargetId, required: true

    # **Required.**
    # The type of a target. A target type is currently always `ACCOUNT`.
    member target_type : (AWS::NetworkFlowMonitor::TargetType | ::String), "targetType", converter: AWS::NetworkFlowMonitor::Converters::TargetType, required: true

    define_shape_methods
  end

  # A target resource in a scope. The resource is identified by a Region and
  # an account, defined by a target identifier. A target identifier is made
  # up of a target ID (currently always an account ID) and a target type
  # (currently always `ACCOUNT`).
  class TargetResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A target identifier is a pair of identifying information for a scope.
    # A target identifier is made up of a targetID (currently always an
    # account ID) and a targetType (currently always an account).
    member target_identifier : AWS::NetworkFlowMonitor::TargetIdentifier, "targetIdentifier", required: true

    # **Required.**
    # The Amazon Web Services Region for the scope.
    member region : ::String, "region", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::TargetType, TargetType,
    {Account, "ACCOUNT", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # A section of the network that a network flow has traveled through.
  class TraversedComponent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the traversed component.
    member component_id : ::String, "componentId"

    # The type of component that was traversed.
    member component_type : ::String, "componentType"

    # The Amazon Resource Name (ARN) of a traversed component.
    member component_arn : ::String, "componentArn"

    # The service name for the traversed component.
    member service_name : ::String, "serviceName"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Keys that you specified when you tagged a resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # Additional local resources to specify network flows for a monitor, as
    # an array of resources with identifiers and types. A local resource in
    # a workload is the location of hosts where the Network Flow Monitor
    # agent is installed.
    member local_resources_to_add : ::Array(AWS::NetworkFlowMonitor::MonitorLocalResource), "localResourcesToAdd"

    # The local resources to remove, as an array of resources with
    # identifiers and types.
    member local_resources_to_remove : ::Array(AWS::NetworkFlowMonitor::MonitorLocalResource), "localResourcesToRemove"

    # The remote resources to add, as an array of resources with identifiers
    # and types.
    #
    # A remote resource is the other endpoint in the flow of a workload,
    # with a local resource. For example, Amazon Dynamo DB can be a remote
    # resource.
    member remote_resources_to_add : ::Array(AWS::NetworkFlowMonitor::MonitorRemoteResource), "remoteResourcesToAdd"

    # The remote resources to remove, as an array of resources with
    # identifiers and types.
    #
    # A remote resource is the other endpoint specified for the network flow
    # of a workload, with a local resource. For example, Amazon Dynamo DB
    # can be a remote resource.
    member remote_resources_to_remove : ::Array(AWS::NetworkFlowMonitor::MonitorRemoteResource), "remoteResourcesToRemove"

    # A unique, case-sensitive string of up to 64 ASCII characters that you
    # specify to make an idempotent API request. Don't reuse the same client
    # token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The status of a monitor. The status can be one of the following
    #
    # - `PENDING`: The monitor is in the process of being created.
    # - `ACTIVE`: The monitor is active.
    # - `INACTIVE`: The monitor is inactive.
    # - `ERROR`: Monitor creation failed due to an error.
    # - `DELETING`: The monitor is in the process of being deleted.
    member monitor_status : (AWS::NetworkFlowMonitor::MonitorStatus | ::String), "monitorStatus", converter: AWS::NetworkFlowMonitor::Converters::MonitorStatus, required: true

    # **Required.**
    # The local resources to monitor. A local resource in a workload is the
    # location of hosts where the Network Flow Monitor agent is installed.
    member local_resources : ::Array(AWS::NetworkFlowMonitor::MonitorLocalResource), "localResources", required: true

    # **Required.**
    # The remote resources updated for a monitor, as an array of resources
    # with identifiers and types.
    #
    # A remote resource is the other endpoint specified for the network flow
    # of a workload, with a local resource. For example, Amazon Dynamo DB
    # can be a remote resource.
    member remote_resources : ::Array(AWS::NetworkFlowMonitor::MonitorRemoteResource), "remoteResources", required: true

    # **Required.**
    # The date and time when the monitor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The last date and time that the monitor was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags for a monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class UpdatePerformanceMonitorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", ignore_serialize: true, required: true, http: {location: :label, wire: "monitorName"}

    # The resources to add to the performance monitor.
    member targets_to_add : ::Array(AWS::NetworkFlowMonitor::PerformanceMonitorTarget), "targetsToAdd"

    # The resources to remove from the performance monitor.
    member targets_to_remove : ::Array(AWS::NetworkFlowMonitor::PerformanceMonitorTarget), "targetsToRemove"

    # A unique, case-sensitive string of up to 64 ASCII characters that you
    # specify to make an idempotent API request. If the token matches a
    # previous request, the service ignores the request without returning an
    # error. Don't reuse the same client token for other API requests.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdatePerformanceMonitorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the performance monitor.
    member monitor_arn : ::String, "monitorArn", required: true

    # **Required.**
    # The name of the performance monitor.
    member monitor_name : ::String, "monitorName", required: true

    # **Required.**
    # The status of a performance monitor. The status can be one of the
    # following
    #
    # - `PENDING`: The performance monitor is in the process of being
    #   created.
    # - `ACTIVE`: The performance monitor is active.
    # - `INACTIVE`: The performance monitor is inactive.
    # - `ERROR`: The performance monitor can't be created or updated.
    # - `DELETING`: The performance monitor is in the process of being
    #   deleted.
    member monitor_status : (AWS::NetworkFlowMonitor::MonitorStatus | ::String), "monitorStatus", converter: AWS::NetworkFlowMonitor::Converters::MonitorStatus, required: true

    # **Required.**
    # The type of resource that you monitor determines the type of the
    # performance monitor.
    member monitor_type : (AWS::NetworkFlowMonitor::PerformanceMonitorType | ::String), "monitorType", converter: AWS::NetworkFlowMonitor::Converters::PerformanceMonitorType, required: true

    # **Required.**
    # The resources that the performance monitor tracks network performance
    # for.
    member targets : ::Array(AWS::NetworkFlowMonitor::PerformanceMonitorTarget), "targets", required: true

    # **Required.**
    # The date and time when the performance monitor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the performance monitor was last modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tags for a performance monitor.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class UpdateScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account.
    member scope_id : ::String, "scopeId", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeId"}

    # A list of resources to add to a scope.
    member resources_to_add : ::Array(AWS::NetworkFlowMonitor::TargetResource), "resourcesToAdd"

    # A list of resources to delete from a scope.
    member resources_to_delete : ::Array(AWS::NetworkFlowMonitor::TargetResource), "resourcesToDelete"

    define_shape_methods
  end

  class UpdateScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the scope that includes the resources you want to
    # get data results for. A scope ID is an internally-generated identifier
    # that includes all the resources for a specific root account.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The status for a scope. The status can be one of the following:
    # `SUCCEEDED`, `IN_PROGRESS`, `FAILED`, `DEACTIVATING`, or
    # `DEACTIVATED`.
    #
    # A status of `DEACTIVATING` means that you've requested a scope to be
    # deactivated and Network Flow Monitor is in the process of deactivating
    # the scope. A status of `DEACTIVATED` means that the deactivating
    # process is complete.
    member status : (AWS::NetworkFlowMonitor::ScopeStatus | ::String), "status", converter: AWS::NetworkFlowMonitor::Converters::ScopeStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scope.
    member scope_arn : ::String, "scopeArn", required: true

    # The tags for a scope.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Invalid request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkFlowMonitor::WorkloadInsightsMetric, WorkloadInsightsMetric,
    {Timeouts, "TIMEOUTS", ""},
    {Retransmissions, "RETRANSMISSIONS", ""},
    {DataTransferred, "DATA_TRANSFERRED", ""},
  )

  # A data point for a top contributor network flow in a scope. Network Flow
  # Monitor returns information about the network flows with the top values
  # for each metric type, which are called top contributors.
  class WorkloadInsightsTopContributorsDataPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of the timestamps for the data point.
    member timestamps : ::Array(::Time), "timestamps", converter: ::JSON::ArrayConverter(AWS::JSON::DateTimeStringConverter), required: true

    # **Required.**
    # The values for the data point.
    member values : ::Array(::Float64), "values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), required: true

    # **Required.**
    # The label identifying the data point.
    member label : ::String, "label", required: true

    define_shape_methods
  end

  # A row for a top contributor for a scope.
  class WorkloadInsightsTopContributorsRow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account ID for a specific row of data.
    member account_id : ::String, "accountId"

    # The subnet identifier for the local resource.
    member local_subnet_id : ::String, "localSubnetId"

    # The identifier for the Availability Zone where the local resource is
    # located.
    member local_az : ::String, "localAz"

    # The identifier for the VPC for the local resource.
    member local_vpc_id : ::String, "localVpcId"

    # The Amazon Web Services Region where the local resource is located.
    member local_region : ::String, "localRegion"

    # The identifier of a remote resource. For a VPC or subnet, this
    # identifier is the VPC Amazon Resource Name (ARN) or subnet ARN. For an
    # Availability Zone, this identifier is the AZ name, for example,
    # us-west-2b. For an Amazon Web Services Region , this identifier is the
    # Region name, for example, us-west-2.
    member remote_identifier : ::String, "remoteIdentifier"

    # The value for a metric.
    member value : ::Int64, "value"

    # The Amazon Resource Name (ARN) of a local subnet.
    member local_subnet_arn : ::String, "localSubnetArn"

    # The Amazon Resource Name (ARN) of a local VPC.
    member local_vpc_arn : ::String, "localVpcArn"

    define_shape_methods
  end
end
