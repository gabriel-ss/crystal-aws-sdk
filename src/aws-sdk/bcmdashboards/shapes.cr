require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BCMDashboards
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient permissions to perform this action. Verify
  # your IAM permissions and any resource policies.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request could not be completed due to a conflict with the current
  # state of the resource. For example, attempting to create a resource that
  # already exists or is being created.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Defines the parameters for retrieving Amazon Web Services cost and usage
  # data. Includes specifications for metrics, time periods, granularity,
  # grouping dimensions, and filtering conditions.
  class CostAndUsageQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The specific cost and usage metrics to retrieve.
    #
    # **Note:**
    #
    # Valid values for CostAndUsageQuery metrics are `AmortizedCost`,
    # `BlendedCost`, `NetAmortizedCost`, `NetUnblendedCost`,
    # `NormalizedUsageAmount`, `UnblendedCost`, and `UsageQuantity`.
    member metrics : ::Array((AWS::BCMDashboards::MetricName | ::String)), "metrics", converter: ::JSON::ArrayConverter(AWS::BCMDashboards::Converters::MetricName), required: true

    # **Required.**
    # The time period for which to retrieve data. Can be specified as
    # absolute dates or relative time periods.
    member time_range : AWS::BCMDashboards::DateTimeRange, "timeRange", required: true

    # **Required.**
    # The granularity of the retrieved data: `HOURLY`, `DAILY`, or
    # `MONTHLY`.
    member granularity : (AWS::BCMDashboards::Granularity | ::String), "granularity", converter: AWS::BCMDashboards::Converters::Granularity, required: true

    # Specifies how to group the retrieved data, such as by `SERVICE`,
    # `ACCOUNT`, or `TAG`.
    member group_by : ::Array(AWS::BCMDashboards::GroupDefinition), "groupBy"

    # The filter expression to be applied to the cost and usage data.
    member filter : AWS::BCMDashboards::Expression, "filter"

    define_shape_methods
  end

  # Specifies the values and match options for cost category-based filtering
  # in cost and usage queries.
  class CostCategoryValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of the cost category to filter on.
    member key : ::String, "key"

    # The values to match for the specified cost category key.
    member values : ::Array(::String), "values"

    # The match options for cost category values, such as `EQUALS`,
    # `CONTAINS`, `STARTS_WITH`, or `ENDS_WITH`.
    member match_options : ::Array((AWS::BCMDashboards::MatchOption | ::String)), "matchOptions", converter: ::JSON::ArrayConverter(AWS::BCMDashboards::Converters::MatchOption)

    define_shape_methods
  end

  class CreateDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dashboard. The name must be unique within your
    # account.
    member name : ::String, "name", required: true

    # A description of the dashboard's purpose or contents.
    member description : ::String, "description"

    # **Required.**
    # An array of widget configurations that define the visualizations to be
    # displayed in the dashboard. Each dashboard can contain up to 20
    # widgets.
    member widgets : ::Array(AWS::BCMDashboards::Widget), "widgets", required: true

    # The tags to apply to the dashboard resource for organization and
    # management.
    member resource_tags : ::Array(AWS::BCMDashboards::ResourceTag), "resourceTags"

    define_shape_methods
  end

  class CreateDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the newly created dashboard.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class CreateScheduledReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration for the scheduled report, including the dashboard to
    # report on, the schedule, and the execution role that the service will
    # use to generate the dashboard snapshot.
    member scheduled_report : AWS::BCMDashboards::ScheduledReportInput, "scheduledReport", required: true

    # The tags to apply to the scheduled report resource for organization
    # and management.
    member resource_tags : ::Array(AWS::BCMDashboards::ResourceTag), "resourceTags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateScheduledReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the newly created scheduled report.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Contains basic information about a dashboard, including its ARN, name,
  # type, and timestamps.
  class DashboardReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the referenced dashboard.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the referenced dashboard.
    member name : ::String, "name", required: true

    # **Required.**
    # The dashboard type.
    member type_ : (AWS::BCMDashboards::DashboardType | ::String), "type", converter: AWS::BCMDashboards::Converters::DashboardType, required: true

    # **Required.**
    # The timestamp when the dashboard was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the dashboard was last modified.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the referenced dashboard.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::DashboardType, DashboardType,
    {Custom, "CUSTOM", ""},
  )

  # Defines a time period with explicit start and end times for data
  # queries.
  class DateTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start time of the date range for querying data.
    member start_time : AWS::BCMDashboards::DateTimeValue, "startTime", required: true

    # **Required.**
    # The end time of the date range for querying data.
    member end_time : AWS::BCMDashboards::DateTimeValue, "endTime", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::DateTimeType, DateTimeType,
    {Absolute, "ABSOLUTE", ""},
    {Relative, "RELATIVE", ""},
  )

  # Represents a point in time that can be specified as either an absolute
  # date (for example, "2025-07-01") or a relative time period using ISO
  # 8601 duration format (for example, "-P3M" for three months ago).
  class DateTimeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of date/time value: `ABSOLUTE` for specific dates or
    # `RELATIVE` for dynamic time periods.
    member type_ : (AWS::BCMDashboards::DateTimeType | ::String), "type", converter: AWS::BCMDashboards::Converters::DateTimeType, required: true

    # **Required.**
    # The actual date/time value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class DeleteDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the dashboard to be deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the dashboard that was deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteScheduledReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the scheduled report to delete.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class DeleteScheduledReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the scheduled report that was deleted.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::Dimension, Dimension,
    {Az, "AZ", ""},
    {InstanceType, "INSTANCE_TYPE", ""},
    {LinkedAccount, "LINKED_ACCOUNT", ""},
    {Operation, "OPERATION", ""},
    {PurchaseType, "PURCHASE_TYPE", ""},
    {Region, "REGION", ""},
    {Service, "SERVICE", ""},
    {UsageType, "USAGE_TYPE", ""},
    {UsageTypeGroup, "USAGE_TYPE_GROUP", ""},
    {RecordType, "RECORD_TYPE", ""},
    {ResourceId, "RESOURCE_ID", ""},
    {SubscriptionId, "SUBSCRIPTION_ID", ""},
    {TagKey, "TAG_KEY", ""},
    {OperatingSystem, "OPERATING_SYSTEM", ""},
    {Tenancy, "TENANCY", ""},
    {BillingEntity, "BILLING_ENTITY", ""},
    {ReservationId, "RESERVATION_ID", ""},
    {CostCategoryName, "COST_CATEGORY_NAME", ""},
    {DatabaseEngine, "DATABASE_ENGINE", ""},
    {LegalEntityName, "LEGAL_ENTITY_NAME", ""},
    {SavingsPlansType, "SAVINGS_PLANS_TYPE", ""},
    {InstanceTypeFamily, "INSTANCE_TYPE_FAMILY", ""},
    {CacheEngine, "CACHE_ENGINE", ""},
    {DeploymentOption, "DEPLOYMENT_OPTION", ""},
    {Scope, "SCOPE", ""},
    {Platform, "PLATFORM", ""},
  )

  # Specifies the values and match options for dimension-based filtering in
  # cost and usage queries.
  class DimensionValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the dimension to filter on (for example, `SERVICE`,
    # `USAGE_TYPE`, or `OPERATION`).
    member key : (AWS::BCMDashboards::Dimension | ::String), "key", converter: AWS::BCMDashboards::Converters::Dimension, required: true

    # **Required.**
    # The values to match for the specified dimension key.
    member values : ::Array(::String), "values", required: true

    # The match options for dimension values, such as `EQUALS`, `CONTAINS`,
    # `STARTS_WITH`, or `ENDS_WITH`.
    member match_options : ::Array((AWS::BCMDashboards::MatchOption | ::String)), "matchOptions", converter: ::JSON::ArrayConverter(AWS::BCMDashboards::Converters::MatchOption)

    define_shape_methods
  end

  # Defines how the widget's data should be visualized, including chart type,
  # color schemes, axis configurations, and other display preferences.
  module DisplayConfig
    module Readers
      define_variant_readers(
        {as_graph, Variants::Graph, ::Hash(::String, AWS::BCMDashboards::GraphDisplayConfig)},
        {as_table, Variants::Table, AWS::BCMDashboards::TableDisplayConfigStruct},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for graphical display of the widget data, including
      # chart type and visual options.
      class Graph
        getter value : ::Hash(::String, AWS::BCMDashboards::GraphDisplayConfig)

        def initialize(@value : ::Hash(::String, AWS::BCMDashboards::GraphDisplayConfig))
        end

        include Readers
        override_variant_reader(as_graph, ::Hash(::String, AWS::BCMDashboards::GraphDisplayConfig))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => AWS::BCMDashboards::GraphDisplayConfig
          pull.read_object do |__key|
            h[__key] = AWS::BCMDashboards::GraphDisplayConfig.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for tabular display of the widget data.
      class Table
        getter value : AWS::BCMDashboards::TableDisplayConfigStruct

        def initialize(@value : AWS::BCMDashboards::TableDisplayConfigStruct)
        end

        include Readers
        override_variant_reader(as_table, AWS::BCMDashboards::TableDisplayConfigStruct)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BCMDashboards::TableDisplayConfigStruct.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Graph | Variants::Table | Unknown

    define_variant_factories(
      {graph, Graph, ::Hash(::String, AWS::BCMDashboards::GraphDisplayConfig)},
      {table, Table, AWS::BCMDashboards::TableDisplayConfigStruct},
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
                 when "graph" then Variants::Graph.new(pull)
                 when "table" then Variants::Table.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DisplayConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DisplayConfig",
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
              in Variants::Graph then "graph"
              in Variants::Table then "table"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BCMDashboards::DisplayConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::BCMDashboards::DisplayConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BCMDashboards::DisplayConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BCMDashboards::DisplayConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BCMDashboards::DisplayConfig.to_json(__v, json) } }
        end
      end
    end
  end

  class ExecuteScheduledReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the scheduled report to execute.
    member arn : ::String, "arn", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # When set to `true`, validates the scheduled report configuration
    # without triggering an actual execution.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ExecuteScheduledReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The health status of the scheduled report after the execution request.
    member health_status : AWS::BCMDashboards::HealthStatus, "healthStatus"

    # Indicates whether the execution was successfully triggered.
    member execution_triggered : ::Bool, "executionTriggered"

    define_shape_methods
  end

  # Defines complex filtering conditions using logical operators (`AND`,
  # `OR`, `NOT`) and various filter types.
  class Expression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of expressions to combine with OR logic.
    member or : ::Array(AWS::BCMDashboards::Expression), "or"

    # A list of expressions to combine with AND logic.
    member and : ::Array(AWS::BCMDashboards::Expression), "and"

    # An expression to negate with NOT logic.
    member not : AWS::BCMDashboards::Expression, "not"

    # The dimension values to include in the filter expression.
    member dimensions : AWS::BCMDashboards::DimensionValues, "dimensions"

    # The tag values to include in the filter expression.
    member tags : AWS::BCMDashboards::TagValues, "tags"

    # The cost category values to include in the filter expression.
    member cost_categories : AWS::BCMDashboards::CostCategoryValues, "costCategories"

    define_shape_methods
  end

  class GetDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the dashboard to retrieve. This is required to uniquely
    # identify the dashboard.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the retrieved dashboard.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the retrieved dashboard.
    member name : ::String, "name", required: true

    # **Required.**
    # Indicates the dashboard type.
    member type_ : (AWS::BCMDashboards::DashboardType | ::String), "type", converter: AWS::BCMDashboards::Converters::DashboardType, required: true

    # **Required.**
    # An array of widget configurations that make up the dashboard.
    member widgets : ::Array(AWS::BCMDashboards::Widget), "widgets", required: true

    # **Required.**
    # The timestamp when the dashboard was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the dashboard was last modified.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the retrieved dashboard.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the dashboard whose resource-based policy you want to
    # retrieve.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the dashboard for which the resource-based policy was
    # retrieved.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The JSON policy document that represents the dashboard's
    # resource-based policy.
    member policy_document : ::String, "policyDocument", required: true

    define_shape_methods
  end

  class GetScheduledReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the scheduled report to retrieve.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetScheduledReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scheduled report configuration and metadata.
    member scheduled_report : AWS::BCMDashboards::ScheduledReport, "scheduledReport", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::Granularity, Granularity,
    {Hourly, "HOURLY", ""},
    {Daily, "DAILY", ""},
    {Monthly, "MONTHLY", ""},
  )

  # Defines the visual representation settings for widget data, including
  # the visualization type, styling options, and display preferences for
  # different metric types.
  class GraphDisplayConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of visualization to use for the data.
    member visual_type : (AWS::BCMDashboards::VisualType | ::String), "visualType", converter: AWS::BCMDashboards::Converters::VisualType, required: true

    define_shape_methods
  end

  # Specifies how to group cost and usage data.
  class GroupDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key to use for grouping cost and usage data.
    member key : ::String, "key", required: true

    # The type of grouping to apply.
    member type_ : (AWS::BCMDashboards::GroupDefinitionType | ::String), "type", default: AWS::BCMDashboards::GroupDefinitionType::Dimension, converter: AWS::BCMDashboards::Converters::GroupDefinitionType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::GroupDefinitionType, GroupDefinitionType,
    {Dimension, "DIMENSION", ""},
    {Tag, "TAG", ""},
    {CostCategory, "COST_CATEGORY", ""},
  )

  # Contains the health status information for a scheduled report, including
  # the status code and any reasons for an unhealthy state.
  class HealthStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The health status code. `HEALTHY` indicates the scheduled report is
    # configured properly and has all required permissions to execute.
    # `UNHEALTHY` indicates the scheduled report is unable to deliver the
    # notification to the default Amazon EventBridge EventBus in your
    # account and your action is needed. The reason for the unhealthy state
    # is captured in the health status reasons.
    member status_code : (AWS::BCMDashboards::HealthStatusCode | ::String), "statusCode", converter: AWS::BCMDashboards::Converters::HealthStatusCode, required: true

    # The timestamp when the health status was last refreshed.
    member last_refreshed_at : ::Time, "lastRefreshedAt", converter: AWS::JSON::EpochSecondsConverter

    # The list of reasons for the current health status. Only present when
    # the status is `UNHEALTHY`.
    member status_reasons : ::Array((AWS::BCMDashboards::StatusReason | ::String)), "statusReasons", converter: ::JSON::ArrayConverter(AWS::BCMDashboards::Converters::StatusReason)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::HealthStatusCode, HealthStatusCode,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error occurred while processing the request. Retry your
  # request. If the problem persists, contact Amazon Web Services Support.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListDashboardsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to return in a single call. The default
    # value is 20.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results. Use the value returned in the
    # previous response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDashboardsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of dashboard references, containing basic information about
    # each dashboard.
    member dashboards : ::Array(AWS::BCMDashboards::DashboardReference), "dashboards", required: true

    # The token to use to retrieve the next page of results. Not returned if
    # there are no more results to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListScheduledReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next page of results. Use the value returned in the
    # previous response.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in a single call. Valid range
    # is 1 to 100. The default value is 50.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListScheduledReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of scheduled report summaries, containing basic information
    # about each scheduled report.
    member scheduled_reports : ::Array(AWS::BCMDashboards::ScheduledReportSummary), "scheduledReports", required: true

    # The token to use to retrieve the next page of results. Not returned if
    # there are no more results to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the resource.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with the specified dashboard resource.
    member resource_tags : ::Array(AWS::BCMDashboards::ResourceTag), "resourceTags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::MatchOption, MatchOption,
    {Equals, "EQUALS", ""},
    {Absent, "ABSENT", ""},
    {StartsWith, "STARTS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {Contains, "CONTAINS", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
    {CaseSensitive, "CASE_SENSITIVE", ""},
    {CaseInsensitive, "CASE_INSENSITIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::MetricName, MetricName,
    {AmortizedCost, "AmortizedCost", ""},
    {BlendedCost, "BlendedCost", ""},
    {NetAmortizedCost, "NetAmortizedCost", ""},
    {NetUnblendedCost, "NetUnblendedCost", ""},
    {NormalizedUsageAmount, "NormalizedUsageAmount", ""},
    {UnblendedCost, "UnblendedCost", ""},
    {UsageQuantity, "UsageQuantity", ""},
    {SpendCoveredBySavingsPlans, "SpendCoveredBySavingsPlans", ""},
    {Hour, "Hour", ""},
    {Unit, "Unit", ""},
    {Cost, "Cost", ""},
  )

  # Defines the data retrieval parameters for a widget.
  module QueryParameters
    module Readers
      define_variant_readers(
        {as_cost_and_usage, Variants::CostAndUsage, AWS::BCMDashboards::CostAndUsageQuery},
        {as_savings_plans_coverage, Variants::SavingsPlansCoverage, AWS::BCMDashboards::SavingsPlansCoverageQuery},
        {as_savings_plans_utilization, Variants::SavingsPlansUtilization, AWS::BCMDashboards::SavingsPlansUtilizationQuery},
        {as_reservation_coverage, Variants::ReservationCoverage, AWS::BCMDashboards::ReservationCoverageQuery},
        {as_reservation_utilization, Variants::ReservationUtilization, AWS::BCMDashboards::ReservationUtilizationQuery},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The parameters for querying cost and usage data, including metrics,
      # time range, granularity, grouping dimensions, and filters.
      class CostAndUsage
        getter value : AWS::BCMDashboards::CostAndUsageQuery

        def initialize(@value : AWS::BCMDashboards::CostAndUsageQuery)
        end

        include Readers
        override_variant_reader(as_cost_and_usage, AWS::BCMDashboards::CostAndUsageQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BCMDashboards::CostAndUsageQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The parameters for querying Savings Plans coverage data, showing how
      # much of your eligible compute usage is covered by Savings Plans.
      class SavingsPlansCoverage
        getter value : AWS::BCMDashboards::SavingsPlansCoverageQuery

        def initialize(@value : AWS::BCMDashboards::SavingsPlansCoverageQuery)
        end

        include Readers
        override_variant_reader(as_savings_plans_coverage, AWS::BCMDashboards::SavingsPlansCoverageQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BCMDashboards::SavingsPlansCoverageQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The parameters for querying Savings Plans utilization data, showing
      # how effectively your Savings Plans are being used.
      class SavingsPlansUtilization
        getter value : AWS::BCMDashboards::SavingsPlansUtilizationQuery

        def initialize(@value : AWS::BCMDashboards::SavingsPlansUtilizationQuery)
        end

        include Readers
        override_variant_reader(as_savings_plans_utilization, AWS::BCMDashboards::SavingsPlansUtilizationQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BCMDashboards::SavingsPlansUtilizationQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The parameters for querying Reserved Instance coverage data, showing
      # how much of your eligible instance usage is covered by Reserved
      # Instances.
      class ReservationCoverage
        getter value : AWS::BCMDashboards::ReservationCoverageQuery

        def initialize(@value : AWS::BCMDashboards::ReservationCoverageQuery)
        end

        include Readers
        override_variant_reader(as_reservation_coverage, AWS::BCMDashboards::ReservationCoverageQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BCMDashboards::ReservationCoverageQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The parameters for querying Reserved Instance utilization data,
      # showing how effectively your Reserved Instances are being used.
      class ReservationUtilization
        getter value : AWS::BCMDashboards::ReservationUtilizationQuery

        def initialize(@value : AWS::BCMDashboards::ReservationUtilizationQuery)
        end

        include Readers
        override_variant_reader(as_reservation_utilization, AWS::BCMDashboards::ReservationUtilizationQuery)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BCMDashboards::ReservationUtilizationQuery.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CostAndUsage | Variants::SavingsPlansCoverage | Variants::SavingsPlansUtilization | Variants::ReservationCoverage | Variants::ReservationUtilization | Unknown

    define_variant_factories(
      {cost_and_usage, CostAndUsage, AWS::BCMDashboards::CostAndUsageQuery},
      {savings_plans_coverage, SavingsPlansCoverage, AWS::BCMDashboards::SavingsPlansCoverageQuery},
      {savings_plans_utilization, SavingsPlansUtilization, AWS::BCMDashboards::SavingsPlansUtilizationQuery},
      {reservation_coverage, ReservationCoverage, AWS::BCMDashboards::ReservationCoverageQuery},
      {reservation_utilization, ReservationUtilization, AWS::BCMDashboards::ReservationUtilizationQuery},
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
                 when "costAndUsage"            then Variants::CostAndUsage.new(pull)
                 when "savingsPlansCoverage"    then Variants::SavingsPlansCoverage.new(pull)
                 when "savingsPlansUtilization" then Variants::SavingsPlansUtilization.new(pull)
                 when "reservationCoverage"     then Variants::ReservationCoverage.new(pull)
                 when "reservationUtilization"  then Variants::ReservationUtilization.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "QueryParameters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "QueryParameters",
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
              in Variants::CostAndUsage            then "costAndUsage"
              in Variants::SavingsPlansCoverage    then "savingsPlansCoverage"
              in Variants::SavingsPlansUtilization then "savingsPlansUtilization"
              in Variants::ReservationCoverage     then "reservationCoverage"
              in Variants::ReservationUtilization  then "reservationUtilization"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BCMDashboards::QueryParameters::Unknown"))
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
        pull.read_array { arr << ::AWS::BCMDashboards::QueryParameters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BCMDashboards::QueryParameters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BCMDashboards::QueryParameters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BCMDashboards::QueryParameters.to_json(__v, json) } }
        end
      end
    end
  end

  # Defines the parameters for querying Reserved Instance coverage data,
  # including grouping options, metrics, and sorting preferences.
  class ReservationCoverageQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member time_range : AWS::BCMDashboards::DateTimeRange, "timeRange", required: true

    # Specifies how to group the Reserved Instance coverage data, such as by
    # service, Region, or instance type.
    member group_by : ::Array(AWS::BCMDashboards::GroupDefinition), "groupBy"

    # The time granularity of the retrieved data: `HOURLY`, `DAILY`, or
    # `MONTHLY`.
    member granularity : (AWS::BCMDashboards::Granularity | ::String), "granularity", converter: AWS::BCMDashboards::Converters::Granularity

    member filter : AWS::BCMDashboards::Expression, "filter"

    # The coverage metrics to include in the results.
    #
    # **Note:**
    #
    # Valid values for ReservationCoverageQuery metrics are `Hour`, `Unit`,
    # and `Cost`.
    member metrics : ::Array((AWS::BCMDashboards::MetricName | ::String)), "metrics", converter: ::JSON::ArrayConverter(AWS::BCMDashboards::Converters::MetricName)

    define_shape_methods
  end

  # Defines the parameters for querying Reserved Instance utilization data,
  # including grouping options and time granularity.
  class ReservationUtilizationQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member time_range : AWS::BCMDashboards::DateTimeRange, "timeRange", required: true

    # Specifies how to group the Reserved Instance utilization data, such as
    # by service, Region, or instance type.
    member group_by : ::Array(AWS::BCMDashboards::GroupDefinition), "groupBy"

    # The time granularity of the retrieved data: `HOURLY`, `DAILY`, or
    # `MONTHLY`.
    member granularity : (AWS::BCMDashboards::Granularity | ::String), "granularity", converter: AWS::BCMDashboards::Converters::Granularity

    member filter : AWS::BCMDashboards::Expression, "filter"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource (dashboard, policy, or widget) was not found.
  # Verify the ARN and try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A key-value pair that can be attached to a dashboard for organization
  # and management purposes.
  class ResourceTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag to be attached to the dashboard resource.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the tag to be attached to the dashboard resource.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Defines the parameters for querying Savings Plans coverage data,
  # including metrics, grouping options, and time granularity.
  class SavingsPlansCoverageQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member time_range : AWS::BCMDashboards::DateTimeRange, "timeRange", required: true

    # The coverage metrics to include in the results.
    #
    # **Note:**
    #
    # Valid value for SavingsPlansCoverageQuery metrics is
    # `SpendCoveredBySavingsPlans`.
    member metrics : ::Array((AWS::BCMDashboards::MetricName | ::String)), "metrics", converter: ::JSON::ArrayConverter(AWS::BCMDashboards::Converters::MetricName)

    # The time granularity of the retrieved data: `HOURLY`, `DAILY`, or
    # `MONTHLY`.
    member granularity : (AWS::BCMDashboards::Granularity | ::String), "granularity", converter: AWS::BCMDashboards::Converters::Granularity

    # Specifies how to group the Savings Plans coverage data, such as by
    # service or instance family.
    member group_by : ::Array(AWS::BCMDashboards::GroupDefinition), "groupBy"

    member filter : AWS::BCMDashboards::Expression, "filter"

    define_shape_methods
  end

  # Defines the parameters for querying Savings Plans utilization data,
  # including time granularity and sorting preferences.
  class SavingsPlansUtilizationQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member time_range : AWS::BCMDashboards::DateTimeRange, "timeRange", required: true

    # The time granularity of the retrieved data: `HOURLY`, `DAILY`, or
    # `MONTHLY`.
    member granularity : (AWS::BCMDashboards::Granularity | ::String), "granularity", converter: AWS::BCMDashboards::Converters::Granularity

    member filter : AWS::BCMDashboards::Expression, "filter"

    define_shape_methods
  end

  # Defines the schedule for a scheduled report, including the cron
  # expression, time zone, active period, and the schedule state.
  class ScheduleConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schedule expression that specifies when to trigger the scheduled
    # report run. This value must be a cron expression consisting of six
    # fields separated by white spaces: `cron(minutes hours day_of_month
    # month day_of_week year)`.
    member schedule_expression : ::String, "scheduleExpression"

    # The time zone for the schedule expression, for example, `UTC`.
    member schedule_expression_time_zone : ::String, "scheduleExpressionTimeZone"

    # The time period during which the schedule is active.
    member schedule_period : AWS::BCMDashboards::SchedulePeriod, "schedulePeriod"

    # The state of the schedule. `ENABLED` means the scheduled report runs
    # according to its schedule expression. `DISABLED` means the scheduled
    # report is paused and will not run until re-enabled.
    member state : (AWS::BCMDashboards::ScheduleState | ::String), "state", converter: AWS::BCMDashboards::Converters::ScheduleState

    define_shape_methods
  end

  # Defines the active time period for execution of the scheduled report.
  class SchedulePeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time of the schedule period. If not specified, defaults to
    # the time of the create or update request. The start time cannot be
    # more than 5 minutes before the time of the request.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the schedule period. If not specified, defaults to 3
    # years from the time of the create or update request. The maximum
    # allowed value is 3 years from the current time. Setting an end time
    # beyond this limit returns a `ValidationException`.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::ScheduleState, ScheduleState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains the full configuration and metadata of a scheduled report.
  class ScheduledReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scheduled report.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the dashboard associated with the scheduled report.
    member dashboard_arn : ::String, "dashboardArn", required: true

    # **Required.**
    # The ARN of the IAM role that the scheduled report uses to execute.
    # Amazon Web Services Billing and Cost Management Dashboards will assume
    # this IAM role while executing the scheduled report.
    member scheduled_report_execution_role_arn : ::String, "scheduledReportExecutionRoleArn", required: true

    # **Required.**
    # The schedule configuration that defines when and how often the report
    # is generated.
    member schedule_config : AWS::BCMDashboards::ScheduleConfig, "scheduleConfig", required: true

    # The ARN of the scheduled report.
    member arn : ::String, "arn"

    # A description of the scheduled report's purpose or contents.
    member description : ::String, "description"

    # The list of widget identifiers included in the scheduled report.
    member widget_ids : ::Array(::String), "widgetIds"

    # The date range override applied to widgets in the scheduled report.
    member widget_date_range_override : AWS::BCMDashboards::DateTimeRange, "widgetDateRangeOverride"

    # The timestamp when the scheduled report was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the scheduled report was last modified.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the most recent execution of the scheduled report.
    member last_execution_at : ::Time, "lastExecutionAt", converter: AWS::JSON::EpochSecondsConverter

    # The health status of the scheduled report at last refresh time.
    member health_status : AWS::BCMDashboards::HealthStatus, "healthStatus"

    define_shape_methods
  end

  # Defines the configuration for creating a new scheduled report, including
  # the dashboard, schedule, execution role, and optional widget settings.
  class ScheduledReportInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scheduled report.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the dashboard to generate the scheduled report from.
    member dashboard_arn : ::String, "dashboardArn", required: true

    # **Required.**
    # The ARN of the IAM role that the scheduled report uses to execute.
    # Amazon Web Services Billing and Cost Management Dashboards will assume
    # this IAM role while executing the scheduled report.
    member scheduled_report_execution_role_arn : ::String, "scheduledReportExecutionRoleArn", required: true

    # **Required.**
    # The schedule configuration that defines when and how often the report
    # is generated. If the schedule state is not specified, it defaults to
    # `ENABLED`.
    member schedule_config : AWS::BCMDashboards::ScheduleConfig, "scheduleConfig", required: true

    # A description of the scheduled report's purpose or contents.
    member description : ::String, "description"

    # The list of widget identifiers to include in the scheduled report. If
    # not specified, all widgets in the dashboard are included.
    member widget_ids : ::Array(::String), "widgetIds"

    # The date range override to apply to widgets in the scheduled report.
    member widget_date_range_override : AWS::BCMDashboards::DateTimeRange, "widgetDateRangeOverride"

    define_shape_methods
  end

  # Contains summary information for a scheduled report.
  class ScheduledReportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the scheduled report.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the scheduled report.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the dashboard associated with the scheduled report.
    member dashboard_arn : ::String, "dashboardArn", required: true

    # **Required.**
    # The schedule expression that defines when the report runs.
    member schedule_expression : ::String, "scheduleExpression", required: true

    # **Required.**
    # The state of the schedule: `ENABLED` or `DISABLED`.
    member state : (AWS::BCMDashboards::ScheduleState | ::String), "state", converter: AWS::BCMDashboards::Converters::ScheduleState, required: true

    # **Required.**
    # The health status of the scheduled report as of its last refresh time.
    member health_status : AWS::BCMDashboards::HealthStatus, "healthStatus", required: true

    # The time zone for the schedule expression, for example, `UTC`.
    member schedule_expression_time_zone : ::String, "scheduleExpressionTimeZone"

    # The list of widget identifiers included in the scheduled report.
    member widget_ids : ::Array(::String), "widgetIds"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request would exceed a service quota. Review the service quotas for
  # Amazon Web Services Billing and Cost Management Dashboards and retry
  # your request.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::StatusReason, StatusReason,
    {DataSourceAccessDenied, "DATA_SOURCE_ACCESS_DENIED", ""},
    {ExecutionRoleAssumeFailed, "EXECUTION_ROLE_ASSUME_FAILED", ""},
    {ExecutionRoleInsufficientPermissions, "EXECUTION_ROLE_INSUFFICIENT_PERMISSIONS", ""},
    {DashboardNotFound, "DASHBOARD_NOT_FOUND", ""},
    {DashboardAccessDenied, "DASHBOARD_ACCESS_DENIED", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {WidgetIdNotFound, "WIDGET_ID_NOT_FOUND", ""},
  )

  # Configuration structure for customizing the tabular display of widget
  # data.
  class TableDisplayConfigStruct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to add to the dashboard resource.
    member resource_tags : ::Array(AWS::BCMDashboards::ResourceTag), "resourceTags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies tag-based filtering options for cost and usage queries.
  class TagValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of the tag to filter on.
    member key : ::String, "key"

    # The values to match for the specified tag key.
    member values : ::Array(::String), "values"

    # The match options for tag values, such as `EQUALS`, `CONTAINS`,
    # `STARTS_WITH`, or `ENDS_WITH`.
    member match_options : ::Array((AWS::BCMDashboards::MatchOption | ::String)), "matchOptions", converter: ::JSON::ArrayConverter(AWS::BCMDashboards::Converters::MatchOption)

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling. Reduce the frequency
  # of requests and use exponential backoff.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys of the tags to remove from the dashboard resource.
    member resource_tag_keys : ::Array(::String), "resourceTagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the dashboard to update.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The new name for the dashboard.
    member name : ::String, "name", required: true

    # The new description for the dashboard.
    member description : ::String, "description"

    # The updated array of widget configurations for the dashboard. Replaces
    # all existing widgets.
    member widgets : ::Array(AWS::BCMDashboards::Widget), "widgets"

    define_shape_methods
  end

  class UpdateDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the updated dashboard.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class UpdateScheduledReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the scheduled report to update.
    member arn : ::String, "arn", required: true

    # The new name for the scheduled report.
    member name : ::String, "name"

    # The new description for the scheduled report.
    member description : ::String, "description"

    # The ARN of the dashboard to associate with the scheduled report.
    member dashboard_arn : ::String, "dashboardArn"

    # The ARN of the IAM role that the scheduled report uses to execute.
    # Amazon Web Services Billing and Cost Management Dashboards will assume
    # this IAM role while executing the scheduled report.
    member scheduled_report_execution_role_arn : ::String, "scheduledReportExecutionRoleArn"

    # The updated schedule configuration for the report.
    member schedule_config : AWS::BCMDashboards::ScheduleConfig, "scheduleConfig"

    # The list of widget identifiers to include in the scheduled report. If
    # not specified, all widgets in the dashboard are included.
    member widget_ids : ::Array(::String), "widgetIds"

    # The date range override to apply to widgets in the scheduled report.
    member widget_date_range_override : AWS::BCMDashboards::DateTimeRange, "widgetDateRangeOverride"

    # Set to true to clear existing widgetIds.
    member clear_widget_ids : ::Bool, "clearWidgetIds"

    # Set to true to clear existing widgetDateRangeOverride.
    member clear_widget_date_range_override : ::Bool, "clearWidgetDateRangeOverride"

    define_shape_methods
  end

  class UpdateScheduledReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the updated scheduled report.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input parameters do not satisfy the requirements. Check the error
  # message for specific validation details.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDashboards::VisualType, VisualType,
    {Line, "LINE", ""},
    {Bar, "BAR", ""},
    {Stack, "STACK", ""},
  )

  # A configurable visualization component within a dashboard that displays
  # specific cost and usage metrics. Each widget can show data as charts or
  # tables and includes settings for data querying, filtering, and visual
  # presentation.
  class Widget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the widget.
    member title : ::String, "title", required: true

    # **Required.**
    # An array of configurations that define the data queries and display
    # settings for the widget.
    member configs : ::Array(AWS::BCMDashboards::WidgetConfig), "configs", required: true

    # The unique identifier for the widget.
    member id : ::String, "id"

    # A description of the widget's purpose or the data it displays.
    member description : ::String, "description"

    # The width of the widget in column spans. The dashboard layout consists
    # of a grid system.
    member width : ::Int32, "width", default: 4

    # The height of the widget in row spans. The dashboard layout consists
    # of a grid system.
    member height : ::Int32, "height", default: 7

    # Specifies the starting column position of the widget in the
    # dashboard's grid layout. Used to control widget placement.
    member horizontal_offset : ::Int32, "horizontalOffset", default: 0

    define_shape_methods
  end

  # Defines the complete configuration for a widget, including data
  # retrieval settings and visualization preferences.
  class WidgetConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The parameters that define what data the widget should retrieve and
    # how it should be filtered or grouped.
    member query_parameters : AWS::BCMDashboards::QueryParameters::Type, "queryParameters", converter: AWS::BCMDashboards::QueryParameters, required: true

    # **Required.**
    # The configuration that determines how the retrieved data should be
    # visualized in the widget.
    member display_config : AWS::BCMDashboards::DisplayConfig::Type, "displayConfig", converter: AWS::BCMDashboards::DisplayConfig, required: true

    define_shape_methods
  end
end
