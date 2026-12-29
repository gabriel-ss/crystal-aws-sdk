require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::PI
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("PerformanceInsightsv20180227", "pi", config, sdk_id: "PI")
    end

    # Creates a new performance analysis report for a specific time period
    # for the DB instance.
    cbor_operation create_performance_analysis_report, "CreatePerformanceAnalysisReport", ::AWS::PI::CreatePerformanceAnalysisReportRequest, ::AWS::PI::CreatePerformanceAnalysisReportResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # Deletes a performance analysis report.
    cbor_operation delete_performance_analysis_report, "DeletePerformanceAnalysisReport", ::AWS::PI::DeletePerformanceAnalysisReportRequest, ::AWS::PI::DeletePerformanceAnalysisReportResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # For a specific time period, retrieve the top `N` dimension keys for a
    # metric.
    #
    # **Note:**
    #
    # Each response element returns a maximum of 500 bytes. For larger
    # elements, such as SQL statements, only the first 500 bytes are
    # returned.
    cbor_operation describe_dimension_keys, "DescribeDimensionKeys", ::AWS::PI::DescribeDimensionKeysRequest, ::AWS::PI::DescribeDimensionKeysResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # Get the attributes of the specified dimension group for a DB instance
    # or data source. For example, if you specify a SQL ID,
    # `GetDimensionKeyDetails` retrieves the full text of the dimension
    # `db.sql.statement` associated with this ID. This operation is useful
    # because `GetResourceMetrics` and `DescribeDimensionKeys` don't support
    # retrieval of large SQL statement text, lock snapshots, and execution
    # plans.
    cbor_operation get_dimension_key_details, "GetDimensionKeyDetails", ::AWS::PI::GetDimensionKeyDetailsRequest, ::AWS::PI::GetDimensionKeyDetailsResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # Retrieves the report including the report ID, status, time details,
    # and the insights with recommendations. The report status can be
    # `RUNNING`, `SUCCEEDED`, or `FAILED`. The insights include the
    # `description` and `recommendation` fields.
    cbor_operation get_performance_analysis_report, "GetPerformanceAnalysisReport", ::AWS::PI::GetPerformanceAnalysisReportRequest, ::AWS::PI::GetPerformanceAnalysisReportResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException],
      traits: {response_contains_sensitive: true}

    # Retrieve the metadata for different features. For example, the
    # metadata might indicate that a feature is turned on or off on a
    # specific DB instance.
    cbor_operation get_resource_metadata, "GetResourceMetadata", ::AWS::PI::GetResourceMetadataRequest, ::AWS::PI::GetResourceMetadataResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # Retrieve Performance Insights metrics for a set of data sources over a
    # time period. You can provide specific dimension groups and dimensions,
    # and provide filtering criteria for each group. You must specify an
    # aggregate function for each metric.
    #
    # **Note:**
    #
    # Each response element returns a maximum of 500 bytes. For larger
    # elements, such as SQL statements, only the first 500 bytes are
    # returned.
    cbor_operation get_resource_metrics, "GetResourceMetrics", ::AWS::PI::GetResourceMetricsRequest, ::AWS::PI::GetResourceMetricsResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # Retrieve the dimensions that can be queried for each specified metric
    # type on a specified DB instance.
    cbor_operation list_available_resource_dimensions, "ListAvailableResourceDimensions", ::AWS::PI::ListAvailableResourceDimensionsRequest, ::AWS::PI::ListAvailableResourceDimensionsResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # Retrieve metrics of the specified types that can be queried for a
    # specified DB instance.
    cbor_operation list_available_resource_metrics, "ListAvailableResourceMetrics", ::AWS::PI::ListAvailableResourceMetricsRequest, ::AWS::PI::ListAvailableResourceMetricsResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # Retrieves recommendations for a performance analysis report.
    cbor_operation list_performance_analysis_report_recommendations, "ListPerformanceAnalysisReportRecommendations", ::AWS::PI::ListPerformanceAnalysisReportRecommendationsRequest, ::AWS::PI::ListPerformanceAnalysisReportRecommendationsResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException],
      traits: {response_contains_sensitive: true}

    # Lists all the analysis reports created for the DB instance. The
    # reports are sorted based on the start time of each report.
    cbor_operation list_performance_analysis_reports, "ListPerformanceAnalysisReports", ::AWS::PI::ListPerformanceAnalysisReportsRequest, ::AWS::PI::ListPerformanceAnalysisReportsResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # Retrieves all the metadata tags associated with Amazon RDS Performance
    # Insights resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PI::ListTagsForResourceRequest, ::AWS::PI::ListTagsForResourceResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # Adds metadata tags to the Amazon RDS Performance Insights resource.
    cbor_operation tag_resource, "TagResource", ::AWS::PI::TagResourceRequest, ::AWS::PI::TagResourceResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    # Deletes the metadata tags from the Amazon RDS Performance Insights
    # resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::PI::UntagResourceRequest, ::AWS::PI::UntagResourceResponse,
      errors: [InternalServiceError, InvalidArgumentException, NotAuthorizedException]

    def describe_dimension_keys_pages(input : DescribeDimensionKeysRequest) : ::Iterator(DescribeDimensionKeysResponse)
      Paginators::DescribeDimensionKeys.new(self, input)
    end

    define_kwargs_overload(:describe_dimension_keys_pages, DescribeDimensionKeysRequest, ::Iterator(DescribeDimensionKeysResponse))

    def get_resource_metrics_pages(input : GetResourceMetricsRequest) : ::Iterator(GetResourceMetricsResponse)
      Paginators::GetResourceMetrics.new(self, input)
    end

    define_kwargs_overload(:get_resource_metrics_pages, GetResourceMetricsRequest, ::Iterator(GetResourceMetricsResponse))

    def get_resource_metrics_each_item(input : GetResourceMetricsRequest) : ::Iterator(MetricKeyDataPoints)
      get_resource_metrics_pages(input).flat_map do |page|
        page.metric_list || ::Array(MetricKeyDataPoints?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_metrics_each_item, GetResourceMetricsRequest, ::Iterator(MetricKeyDataPoints))

    def list_available_resource_dimensions_pages(input : ListAvailableResourceDimensionsRequest) : ::Iterator(ListAvailableResourceDimensionsResponse)
      Paginators::ListAvailableResourceDimensions.new(self, input)
    end

    define_kwargs_overload(:list_available_resource_dimensions_pages, ListAvailableResourceDimensionsRequest, ::Iterator(ListAvailableResourceDimensionsResponse))

    def list_available_resource_dimensions_each_item(input : ListAvailableResourceDimensionsRequest) : ::Iterator(MetricDimensionGroups)
      list_available_resource_dimensions_pages(input).flat_map do |page|
        page.metric_dimensions || ::Array(MetricDimensionGroups?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_available_resource_dimensions_each_item, ListAvailableResourceDimensionsRequest, ::Iterator(MetricDimensionGroups))

    def list_available_resource_metrics_pages(input : ListAvailableResourceMetricsRequest) : ::Iterator(ListAvailableResourceMetricsResponse)
      Paginators::ListAvailableResourceMetrics.new(self, input)
    end

    define_kwargs_overload(:list_available_resource_metrics_pages, ListAvailableResourceMetricsRequest, ::Iterator(ListAvailableResourceMetricsResponse))

    def list_available_resource_metrics_each_item(input : ListAvailableResourceMetricsRequest) : ::Iterator(ResponseResourceMetric)
      list_available_resource_metrics_pages(input).flat_map do |page|
        page.metrics || ::Array(ResponseResourceMetric?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_available_resource_metrics_each_item, ListAvailableResourceMetricsRequest, ::Iterator(ResponseResourceMetric))

    def list_performance_analysis_report_recommendations_pages(input : ListPerformanceAnalysisReportRecommendationsRequest) : ::Iterator(ListPerformanceAnalysisReportRecommendationsResponse)
      Paginators::ListPerformanceAnalysisReportRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_performance_analysis_report_recommendations_pages, ListPerformanceAnalysisReportRecommendationsRequest, ::Iterator(ListPerformanceAnalysisReportRecommendationsResponse))

    def list_performance_analysis_report_recommendations_each_item(input : ListPerformanceAnalysisReportRecommendationsRequest) : ::Iterator(Recommendation)
      list_performance_analysis_report_recommendations_pages(input).flat_map do |page|
        page.recommendations || ::Array(Recommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_performance_analysis_report_recommendations_each_item, ListPerformanceAnalysisReportRecommendationsRequest, ::Iterator(Recommendation))

    def list_performance_analysis_reports_pages(input : ListPerformanceAnalysisReportsRequest) : ::Iterator(ListPerformanceAnalysisReportsResponse)
      Paginators::ListPerformanceAnalysisReports.new(self, input)
    end

    define_kwargs_overload(:list_performance_analysis_reports_pages, ListPerformanceAnalysisReportsRequest, ::Iterator(ListPerformanceAnalysisReportsResponse))

    def list_performance_analysis_reports_each_item(input : ListPerformanceAnalysisReportsRequest) : ::Iterator(AnalysisReportSummary)
      list_performance_analysis_reports_pages(input).flat_map do |page|
        page.analysis_reports || ::Array(AnalysisReportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_performance_analysis_reports_each_item, ListPerformanceAnalysisReportsRequest, ::Iterator(AnalysisReportSummary))
    OPERATIONS = {
      {name: :create_performance_analysis_report, input: CreatePerformanceAnalysisReportRequest, output: CreatePerformanceAnalysisReportResponse, kind: :request},
      {name: :delete_performance_analysis_report, input: DeletePerformanceAnalysisReportRequest, output: DeletePerformanceAnalysisReportResponse, kind: :request},
      {name: :describe_dimension_keys, input: DescribeDimensionKeysRequest, output: DescribeDimensionKeysResponse, kind: :request},
      {name: :get_dimension_key_details, input: GetDimensionKeyDetailsRequest, output: GetDimensionKeyDetailsResponse, kind: :request},
      {name: :get_performance_analysis_report, input: GetPerformanceAnalysisReportRequest, output: GetPerformanceAnalysisReportResponse, kind: :request},
      {name: :get_resource_metadata, input: GetResourceMetadataRequest, output: GetResourceMetadataResponse, kind: :request},
      {name: :get_resource_metrics, input: GetResourceMetricsRequest, output: GetResourceMetricsResponse, kind: :request},
      {name: :list_available_resource_dimensions, input: ListAvailableResourceDimensionsRequest, output: ListAvailableResourceDimensionsResponse, kind: :request},
      {name: :list_available_resource_metrics, input: ListAvailableResourceMetricsRequest, output: ListAvailableResourceMetricsResponse, kind: :request},
      {name: :list_performance_analysis_report_recommendations, input: ListPerformanceAnalysisReportRecommendationsRequest, output: ListPerformanceAnalysisReportRecommendationsResponse, kind: :request},
      {name: :list_performance_analysis_reports, input: ListPerformanceAnalysisReportsRequest, output: ListPerformanceAnalysisReportsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
