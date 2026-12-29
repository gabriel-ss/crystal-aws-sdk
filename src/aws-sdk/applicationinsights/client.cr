require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::ApplicationInsights
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("EC2WindowsBarleyService", "applicationinsights", config, sdk_id: "Application Insights")
    end

    # Adds a workload to a component. Each component can have at most five
    # workloads.
    cbor_operation add_workload, "AddWorkload", ::AWS::ApplicationInsights::AddWorkloadRequest, ::AWS::ApplicationInsights::AddWorkloadResponse,
      errors: [InternalServerException, ResourceInUseException, ResourceNotFoundException, ValidationException]

    # Adds an application that is created from a resource group.
    cbor_operation create_application, "CreateApplication", ::AWS::ApplicationInsights::CreateApplicationRequest, ::AWS::ApplicationInsights::CreateApplicationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceInUseException, ResourceNotFoundException, TagsAlreadyExistException, ValidationException]

    # Creates a custom component by grouping similar standalone instances to
    # monitor.
    cbor_operation create_component, "CreateComponent", ::AWS::ApplicationInsights::CreateComponentRequest, ::AWS::ApplicationInsights::CreateComponentResponse,
      errors: [InternalServerException, ResourceInUseException, ResourceNotFoundException, ValidationException]

    # Adds an log pattern to a `LogPatternSet`.
    cbor_operation create_log_pattern, "CreateLogPattern", ::AWS::ApplicationInsights::CreateLogPatternRequest, ::AWS::ApplicationInsights::CreateLogPatternResponse,
      errors: [InternalServerException, ResourceInUseException, ResourceNotFoundException, ValidationException]

    # Removes the specified application from monitoring. Does not delete the
    # application.
    cbor_operation delete_application, "DeleteApplication", ::AWS::ApplicationInsights::DeleteApplicationRequest, ::AWS::ApplicationInsights::DeleteApplicationResponse,
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Ungroups a custom component. When you ungroup custom components, all
    # applicable monitors that are set up for the component are removed and
    # the instances revert to their standalone status.
    cbor_operation delete_component, "DeleteComponent", ::AWS::ApplicationInsights::DeleteComponentRequest, ::AWS::ApplicationInsights::DeleteComponentResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes the specified log pattern from a `LogPatternSet`.
    cbor_operation delete_log_pattern, "DeleteLogPattern", ::AWS::ApplicationInsights::DeleteLogPatternRequest, ::AWS::ApplicationInsights::DeleteLogPatternResponse,
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes the application.
    cbor_operation describe_application, "DescribeApplication", ::AWS::ApplicationInsights::DescribeApplicationRequest, ::AWS::ApplicationInsights::DescribeApplicationResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes a component and lists the resources that are grouped
    # together in a component.
    cbor_operation describe_component, "DescribeComponent", ::AWS::ApplicationInsights::DescribeComponentRequest, ::AWS::ApplicationInsights::DescribeComponentResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes the monitoring configuration of the component.
    cbor_operation describe_component_configuration, "DescribeComponentConfiguration", ::AWS::ApplicationInsights::DescribeComponentConfigurationRequest, ::AWS::ApplicationInsights::DescribeComponentConfigurationResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes the recommended monitoring configuration of the component.
    cbor_operation describe_component_configuration_recommendation, "DescribeComponentConfigurationRecommendation", ::AWS::ApplicationInsights::DescribeComponentConfigurationRecommendationRequest, ::AWS::ApplicationInsights::DescribeComponentConfigurationRecommendationResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Describe a specific log pattern from a `LogPatternSet`.
    cbor_operation describe_log_pattern, "DescribeLogPattern", ::AWS::ApplicationInsights::DescribeLogPatternRequest, ::AWS::ApplicationInsights::DescribeLogPatternResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes an anomaly or error with the application.
    cbor_operation describe_observation, "DescribeObservation", ::AWS::ApplicationInsights::DescribeObservationRequest, ::AWS::ApplicationInsights::DescribeObservationResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes an application problem.
    cbor_operation describe_problem, "DescribeProblem", ::AWS::ApplicationInsights::DescribeProblemRequest, ::AWS::ApplicationInsights::DescribeProblemResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes the anomalies or errors associated with the problem.
    cbor_operation describe_problem_observations, "DescribeProblemObservations", ::AWS::ApplicationInsights::DescribeProblemObservationsRequest, ::AWS::ApplicationInsights::DescribeProblemObservationsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes a workload and its configuration.
    cbor_operation describe_workload, "DescribeWorkload", ::AWS::ApplicationInsights::DescribeWorkloadRequest, ::AWS::ApplicationInsights::DescribeWorkloadResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the IDs of the applications that you are monitoring.
    cbor_operation list_applications, "ListApplications", ::AWS::ApplicationInsights::ListApplicationsRequest, ::AWS::ApplicationInsights::ListApplicationsResponse,
      errors: [InternalServerException, ValidationException]

    # Lists the auto-grouped, standalone, and custom components of the
    # application.
    cbor_operation list_components, "ListComponents", ::AWS::ApplicationInsights::ListComponentsRequest, ::AWS::ApplicationInsights::ListComponentsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the INFO, WARN, and ERROR events for periodic configuration
    # updates performed by Application Insights. Examples of events
    # represented are:
    #
    # - INFO: creating a new alarm or updating an alarm threshold.
    # - WARN: alarm not created due to insufficient data points used to
    #   predict thresholds.
    # - ERROR: alarm not created due to permission errors or exceeding
    #   quotas.
    cbor_operation list_configuration_history, "ListConfigurationHistory", ::AWS::ApplicationInsights::ListConfigurationHistoryRequest, ::AWS::ApplicationInsights::ListConfigurationHistoryResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the log patterns in the specific log `LogPatternSet`.
    cbor_operation list_log_patterns, "ListLogPatterns", ::AWS::ApplicationInsights::ListLogPatternsRequest, ::AWS::ApplicationInsights::ListLogPatternsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the log pattern sets in the specific application.
    cbor_operation list_log_pattern_sets, "ListLogPatternSets", ::AWS::ApplicationInsights::ListLogPatternSetsRequest, ::AWS::ApplicationInsights::ListLogPatternSetsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the problems with your application.
    cbor_operation list_problems, "ListProblems", ::AWS::ApplicationInsights::ListProblemsRequest, ::AWS::ApplicationInsights::ListProblemsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Retrieve a list of the tags (keys and values) that are associated with
    # a specified application. A *tag* is a label that you optionally define
    # and associate with an application. Each tag consists of a required
    # *tag key* and an optional associated *tag value*. A tag key is a
    # general label that acts as a category for more specific tag values. A
    # tag value acts as a descriptor within a tag key.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ApplicationInsights::ListTagsForResourceRequest, ::AWS::ApplicationInsights::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Lists the workloads that are configured on a given component.
    cbor_operation list_workloads, "ListWorkloads", ::AWS::ApplicationInsights::ListWorkloadsRequest, ::AWS::ApplicationInsights::ListWorkloadsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Remove workload from a component.
    cbor_operation remove_workload, "RemoveWorkload", ::AWS::ApplicationInsights::RemoveWorkloadRequest, ::AWS::ApplicationInsights::RemoveWorkloadResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Add one or more tags (keys and values) to a specified application. A
    # *tag* is a label that you optionally define and associate with an
    # application. Tags can help you categorize and manage application in
    # different ways, such as by purpose, owner, environment, or other
    # criteria.
    #
    # Each tag consists of a required *tag key* and an associated *tag
    # value*, both of which you define. A tag key is a general label that
    # acts as a category for more specific tag values. A tag value acts as a
    # descriptor within a tag key.
    cbor_operation tag_resource, "TagResource", ::AWS::ApplicationInsights::TagResourceRequest, ::AWS::ApplicationInsights::TagResourceResponse,
      errors: [ResourceNotFoundException, TooManyTagsException, ValidationException]

    # Remove one or more tags (keys and values) from a specified
    # application.
    cbor_operation untag_resource, "UntagResource", ::AWS::ApplicationInsights::UntagResourceRequest, ::AWS::ApplicationInsights::UntagResourceResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Updates the application.
    cbor_operation update_application, "UpdateApplication", ::AWS::ApplicationInsights::UpdateApplicationRequest, ::AWS::ApplicationInsights::UpdateApplicationResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates the custom component name and/or the list of resources that
    # make up the component.
    cbor_operation update_component, "UpdateComponent", ::AWS::ApplicationInsights::UpdateComponentRequest, ::AWS::ApplicationInsights::UpdateComponentResponse,
      errors: [InternalServerException, ResourceInUseException, ResourceNotFoundException, ValidationException]

    # Updates the monitoring configurations for the component. The
    # configuration input parameter is an escaped JSON of the configuration
    # and should match the schema of what is returned by
    # `DescribeComponentConfigurationRecommendation`.
    cbor_operation update_component_configuration, "UpdateComponentConfiguration", ::AWS::ApplicationInsights::UpdateComponentConfigurationRequest, ::AWS::ApplicationInsights::UpdateComponentConfigurationResponse,
      errors: [InternalServerException, ResourceInUseException, ResourceNotFoundException, ValidationException]

    # Adds a log pattern to a `LogPatternSet`.
    cbor_operation update_log_pattern, "UpdateLogPattern", ::AWS::ApplicationInsights::UpdateLogPatternRequest, ::AWS::ApplicationInsights::UpdateLogPatternResponse,
      errors: [InternalServerException, ResourceInUseException, ResourceNotFoundException, ValidationException]

    # Updates the visibility of the problem or specifies the problem as
    # `RESOLVED`.
    cbor_operation update_problem, "UpdateProblem", ::AWS::ApplicationInsights::UpdateProblemRequest, ::AWS::ApplicationInsights::UpdateProblemResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Adds a workload to a component. Each component can have at most five
    # workloads.
    cbor_operation update_workload, "UpdateWorkload", ::AWS::ApplicationInsights::UpdateWorkloadRequest, ::AWS::ApplicationInsights::UpdateWorkloadResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationInfo)
      list_applications_pages(input).flat_map do |page|
        page.application_info_list || ::Array(ApplicationInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationInfo))

    def list_components_pages(input : ListComponentsRequest) : ::Iterator(ListComponentsResponse)
      Paginators::ListComponents.new(self, input)
    end

    define_kwargs_overload(:list_components_pages, ListComponentsRequest, ::Iterator(ListComponentsResponse))

    def list_components_each_item(input : ListComponentsRequest) : ::Iterator(ApplicationComponent)
      list_components_pages(input).flat_map do |page|
        page.application_component_list || ::Array(ApplicationComponent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_components_each_item, ListComponentsRequest, ::Iterator(ApplicationComponent))

    def list_configuration_history_pages(input : ListConfigurationHistoryRequest) : ::Iterator(ListConfigurationHistoryResponse)
      Paginators::ListConfigurationHistory.new(self, input)
    end

    define_kwargs_overload(:list_configuration_history_pages, ListConfigurationHistoryRequest, ::Iterator(ListConfigurationHistoryResponse))

    def list_configuration_history_each_item(input : ListConfigurationHistoryRequest) : ::Iterator(ConfigurationEvent)
      list_configuration_history_pages(input).flat_map do |page|
        page.event_list || ::Array(ConfigurationEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_history_each_item, ListConfigurationHistoryRequest, ::Iterator(ConfigurationEvent))

    def list_log_patterns_pages(input : ListLogPatternsRequest) : ::Iterator(ListLogPatternsResponse)
      Paginators::ListLogPatterns.new(self, input)
    end

    define_kwargs_overload(:list_log_patterns_pages, ListLogPatternsRequest, ::Iterator(ListLogPatternsResponse))

    def list_log_patterns_each_item(input : ListLogPatternsRequest) : ::Iterator(LogPattern)
      list_log_patterns_pages(input).flat_map do |page|
        page.log_patterns || ::Array(LogPattern?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_log_patterns_each_item, ListLogPatternsRequest, ::Iterator(LogPattern))

    def list_log_pattern_sets_pages(input : ListLogPatternSetsRequest) : ::Iterator(ListLogPatternSetsResponse)
      Paginators::ListLogPatternSets.new(self, input)
    end

    define_kwargs_overload(:list_log_pattern_sets_pages, ListLogPatternSetsRequest, ::Iterator(ListLogPatternSetsResponse))

    def list_log_pattern_sets_each_item(input : ListLogPatternSetsRequest) : ::Iterator(::String)
      list_log_pattern_sets_pages(input).flat_map do |page|
        page.log_pattern_sets || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_log_pattern_sets_each_item, ListLogPatternSetsRequest, ::Iterator(::String))

    def list_problems_pages(input : ListProblemsRequest) : ::Iterator(ListProblemsResponse)
      Paginators::ListProblems.new(self, input)
    end

    define_kwargs_overload(:list_problems_pages, ListProblemsRequest, ::Iterator(ListProblemsResponse))

    def list_problems_each_item(input : ListProblemsRequest) : ::Iterator(Problem)
      list_problems_pages(input).flat_map do |page|
        page.problem_list || ::Array(Problem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_problems_each_item, ListProblemsRequest, ::Iterator(Problem))

    def list_workloads_pages(input : ListWorkloadsRequest) : ::Iterator(ListWorkloadsResponse)
      Paginators::ListWorkloads.new(self, input)
    end

    define_kwargs_overload(:list_workloads_pages, ListWorkloadsRequest, ::Iterator(ListWorkloadsResponse))

    def list_workloads_each_item(input : ListWorkloadsRequest) : ::Iterator(Workload)
      list_workloads_pages(input).flat_map do |page|
        page.workload_list || ::Array(Workload?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workloads_each_item, ListWorkloadsRequest, ::Iterator(Workload))
    OPERATIONS = {
      {name: :add_workload, input: AddWorkloadRequest, output: AddWorkloadResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_component, input: CreateComponentRequest, output: CreateComponentResponse, kind: :request},
      {name: :create_log_pattern, input: CreateLogPatternRequest, output: CreateLogPatternResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :delete_component, input: DeleteComponentRequest, output: DeleteComponentResponse, kind: :request},
      {name: :delete_log_pattern, input: DeleteLogPatternRequest, output: DeleteLogPatternResponse, kind: :request},
      {name: :describe_application, input: DescribeApplicationRequest, output: DescribeApplicationResponse, kind: :request},
      {name: :describe_component, input: DescribeComponentRequest, output: DescribeComponentResponse, kind: :request},
      {name: :describe_component_configuration, input: DescribeComponentConfigurationRequest, output: DescribeComponentConfigurationResponse, kind: :request},
      {name: :describe_component_configuration_recommendation, input: DescribeComponentConfigurationRecommendationRequest, output: DescribeComponentConfigurationRecommendationResponse, kind: :request},
      {name: :describe_log_pattern, input: DescribeLogPatternRequest, output: DescribeLogPatternResponse, kind: :request},
      {name: :describe_observation, input: DescribeObservationRequest, output: DescribeObservationResponse, kind: :request},
      {name: :describe_problem, input: DescribeProblemRequest, output: DescribeProblemResponse, kind: :request},
      {name: :describe_problem_observations, input: DescribeProblemObservationsRequest, output: DescribeProblemObservationsResponse, kind: :request},
      {name: :describe_workload, input: DescribeWorkloadRequest, output: DescribeWorkloadResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_components, input: ListComponentsRequest, output: ListComponentsResponse, kind: :request},
      {name: :list_configuration_history, input: ListConfigurationHistoryRequest, output: ListConfigurationHistoryResponse, kind: :request},
      {name: :list_log_patterns, input: ListLogPatternsRequest, output: ListLogPatternsResponse, kind: :request},
      {name: :list_log_pattern_sets, input: ListLogPatternSetsRequest, output: ListLogPatternSetsResponse, kind: :request},
      {name: :list_problems, input: ListProblemsRequest, output: ListProblemsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_workloads, input: ListWorkloadsRequest, output: ListWorkloadsResponse, kind: :request},
      {name: :remove_workload, input: RemoveWorkloadRequest, output: RemoveWorkloadResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :update_component, input: UpdateComponentRequest, output: UpdateComponentResponse, kind: :request},
      {name: :update_component_configuration, input: UpdateComponentConfigurationRequest, output: UpdateComponentConfigurationResponse, kind: :request},
      {name: :update_log_pattern, input: UpdateLogPatternRequest, output: UpdateLogPatternResponse, kind: :request},
      {name: :update_problem, input: UpdateProblemRequest, output: UpdateProblemResponse, kind: :request},
      {name: :update_workload, input: UpdateWorkloadRequest, output: UpdateWorkloadResponse, kind: :request},
    }
  end
end
