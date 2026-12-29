require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::CodeBuild
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("CodeBuild_20161006", "codebuild", config, sdk_id: "CodeBuild")
    end

    # Deletes one or more builds.
    cbor_operation batch_delete_builds, "BatchDeleteBuilds", ::AWS::CodeBuild::BatchDeleteBuildsRequest, ::AWS::CodeBuild::BatchDeleteBuildsResponse,
      errors: [InvalidInputException]

    # Retrieves information about one or more batch builds.
    cbor_operation batch_get_build_batches, "BatchGetBuildBatches", ::AWS::CodeBuild::BatchGetBuildBatchesRequest, ::AWS::CodeBuild::BatchGetBuildBatchesResponse,
      errors: [InvalidInputException]

    # Gets information about one or more builds.
    cbor_operation batch_get_builds, "BatchGetBuilds", ::AWS::CodeBuild::BatchGetBuildsRequest, ::AWS::CodeBuild::BatchGetBuildsResponse,
      errors: [InvalidInputException]

    # Gets information about the command executions.
    cbor_operation batch_get_command_executions, "BatchGetCommandExecutions", ::AWS::CodeBuild::BatchGetCommandExecutionsRequest, ::AWS::CodeBuild::BatchGetCommandExecutionsResponse,
      errors: [InvalidInputException],
      traits: {response_contains_sensitive: true}

    # Gets information about one or more compute fleets.
    cbor_operation batch_get_fleets, "BatchGetFleets", ::AWS::CodeBuild::BatchGetFleetsRequest, ::AWS::CodeBuild::BatchGetFleetsResponse,
      errors: [InvalidInputException]

    # Gets information about one or more build projects.
    cbor_operation batch_get_projects, "BatchGetProjects", ::AWS::CodeBuild::BatchGetProjectsRequest, ::AWS::CodeBuild::BatchGetProjectsResponse,
      errors: [InvalidInputException]

    # Returns an array of report groups.
    cbor_operation batch_get_report_groups, "BatchGetReportGroups", ::AWS::CodeBuild::BatchGetReportGroupsRequest, ::AWS::CodeBuild::BatchGetReportGroupsResponse,
      errors: [InvalidInputException]

    # Returns an array of reports.
    cbor_operation batch_get_reports, "BatchGetReports", ::AWS::CodeBuild::BatchGetReportsRequest, ::AWS::CodeBuild::BatchGetReportsResponse,
      errors: [InvalidInputException]

    # Gets information about the sandbox status.
    cbor_operation batch_get_sandboxes, "BatchGetSandboxes", ::AWS::CodeBuild::BatchGetSandboxesRequest, ::AWS::CodeBuild::BatchGetSandboxesResponse,
      errors: [InvalidInputException]

    # Creates a compute fleet.
    cbor_operation create_fleet, "CreateFleet", ::AWS::CodeBuild::CreateFleetRequest, ::AWS::CodeBuild::CreateFleetResponse,
      errors: [AccountLimitExceededException, InvalidInputException, ResourceAlreadyExistsException]

    # Creates a build project.
    cbor_operation create_project, "CreateProject", ::AWS::CodeBuild::CreateProjectRequest, ::AWS::CodeBuild::CreateProjectResponse,
      errors: [AccountLimitExceededException, InvalidInputException, ResourceAlreadyExistsException]

    # Creates a report group. A report group contains a collection of
    # reports.
    cbor_operation create_report_group, "CreateReportGroup", ::AWS::CodeBuild::CreateReportGroupRequest, ::AWS::CodeBuild::CreateReportGroupResponse,
      errors: [AccountLimitExceededException, InvalidInputException, ResourceAlreadyExistsException]

    # For an existing CodeBuild build project that has its source code
    # stored in a GitHub or Bitbucket repository, enables CodeBuild to start
    # rebuilding the source code every time a code change is pushed to the
    # repository.
    #
    # **Important:**
    #
    # If you enable webhooks for an CodeBuild project, and the project is
    # used as a build step in CodePipeline, then two identical builds are
    # created for each commit. One build is triggered through webhooks, and
    # one through CodePipeline. Because billing is on a per-build basis, you
    # are billed for both builds. Therefore, if you are using CodePipeline,
    # we recommend that you disable webhooks in CodeBuild. In the CodeBuild
    # console, clear the Webhook box. For more information, see step 5 in
    # [Change a Build Project's
    # Settings](https://docs.aws.amazon.com/codebuild/latest/userguide/change-project.html#change-project-console).
    cbor_operation create_webhook, "CreateWebhook", ::AWS::CodeBuild::CreateWebhookRequest, ::AWS::CodeBuild::CreateWebhookResponse,
      errors: [InvalidInputException, OAuthProviderException, ResourceAlreadyExistsException, ResourceNotFoundException]

    # Deletes a batch build.
    cbor_operation delete_build_batch, "DeleteBuildBatch", ::AWS::CodeBuild::DeleteBuildBatchRequest, ::AWS::CodeBuild::DeleteBuildBatchResponse,
      errors: [InvalidInputException]

    # Deletes a compute fleet. When you delete a compute fleet, its builds
    # are not deleted.
    cbor_operation delete_fleet, "DeleteFleet", ::AWS::CodeBuild::DeleteFleetRequest, ::AWS::CodeBuild::DeleteFleetResponse,
      errors: [InvalidInputException]

    # Deletes a build project. When you delete a project, its builds are not
    # deleted.
    cbor_operation delete_project, "DeleteProject", ::AWS::CodeBuild::DeleteProjectRequest, ::AWS::CodeBuild::DeleteProjectResponse,
      errors: [InvalidInputException]

    # Deletes a report.
    cbor_operation delete_report, "DeleteReport", ::AWS::CodeBuild::DeleteReportRequest, ::AWS::CodeBuild::DeleteReportResponse,
      errors: [InvalidInputException]

    # Deletes a report group. Before you delete a report group, you must
    # delete its reports.
    cbor_operation delete_report_group, "DeleteReportGroup", ::AWS::CodeBuild::DeleteReportGroupRequest, ::AWS::CodeBuild::DeleteReportGroupResponse,
      errors: [InvalidInputException]

    # Deletes a resource policy that is identified by its resource ARN.
    cbor_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::CodeBuild::DeleteResourcePolicyRequest, ::AWS::CodeBuild::DeleteResourcePolicyResponse,
      errors: [InvalidInputException]

    # Deletes a set of GitHub, GitHub Enterprise, or Bitbucket source
    # credentials.
    cbor_operation delete_source_credentials, "DeleteSourceCredentials", ::AWS::CodeBuild::DeleteSourceCredentialsRequest, ::AWS::CodeBuild::DeleteSourceCredentialsResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # For an existing CodeBuild build project that has its source code
    # stored in a GitHub or Bitbucket repository, stops CodeBuild from
    # rebuilding the source code every time a code change is pushed to the
    # repository.
    cbor_operation delete_webhook, "DeleteWebhook", ::AWS::CodeBuild::DeleteWebhookRequest, ::AWS::CodeBuild::DeleteWebhookResponse,
      errors: [InvalidInputException, OAuthProviderException, ResourceNotFoundException]

    # Retrieves one or more code coverage reports.
    cbor_operation describe_code_coverages, "DescribeCodeCoverages", ::AWS::CodeBuild::DescribeCodeCoveragesRequest, ::AWS::CodeBuild::DescribeCodeCoveragesResponse,
      errors: [InvalidInputException]

    # Returns a list of details about test cases for a report.
    cbor_operation describe_test_cases, "DescribeTestCases", ::AWS::CodeBuild::DescribeTestCasesRequest, ::AWS::CodeBuild::DescribeTestCasesResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Analyzes and accumulates test report values for the specified test
    # reports.
    cbor_operation get_report_group_trend, "GetReportGroupTrend", ::AWS::CodeBuild::GetReportGroupTrendRequest, ::AWS::CodeBuild::GetReportGroupTrendResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Gets a resource policy that is identified by its resource ARN.
    cbor_operation get_resource_policy, "GetResourcePolicy", ::AWS::CodeBuild::GetResourcePolicyRequest, ::AWS::CodeBuild::GetResourcePolicyResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Imports the source repository credentials for an CodeBuild project
    # that has its source code stored in a GitHub, GitHub Enterprise,
    # GitLab, GitLab Self Managed, or Bitbucket repository.
    cbor_operation import_source_credentials, "ImportSourceCredentials", ::AWS::CodeBuild::ImportSourceCredentialsRequest, ::AWS::CodeBuild::ImportSourceCredentialsResponse,
      errors: [AccountLimitExceededException, InvalidInputException, ResourceAlreadyExistsException]

    # Resets the cache for a project.
    cbor_operation invalidate_project_cache, "InvalidateProjectCache", ::AWS::CodeBuild::InvalidateProjectCacheRequest, ::AWS::CodeBuild::InvalidateProjectCacheResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Retrieves the identifiers of your build batches in the current region.
    cbor_operation list_build_batches, "ListBuildBatches", ::AWS::CodeBuild::ListBuildBatchesRequest, ::AWS::CodeBuild::ListBuildBatchesResponse,
      errors: [InvalidInputException]

    # Retrieves the identifiers of the build batches for a specific project.
    cbor_operation list_build_batches_for_project, "ListBuildBatchesForProject", ::AWS::CodeBuild::ListBuildBatchesForProjectRequest, ::AWS::CodeBuild::ListBuildBatchesForProjectResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Gets a list of build IDs, with each build ID representing a single
    # build.
    cbor_operation list_builds, "ListBuilds", ::AWS::CodeBuild::ListBuildsRequest, ::AWS::CodeBuild::ListBuildsResponse,
      errors: [InvalidInputException]

    # Gets a list of build identifiers for the specified build project, with
    # each build identifier representing a single build.
    cbor_operation list_builds_for_project, "ListBuildsForProject", ::AWS::CodeBuild::ListBuildsForProjectRequest, ::AWS::CodeBuild::ListBuildsForProjectResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Gets a list of command executions for a sandbox.
    cbor_operation list_command_executions_for_sandbox, "ListCommandExecutionsForSandbox", ::AWS::CodeBuild::ListCommandExecutionsForSandboxRequest, ::AWS::CodeBuild::ListCommandExecutionsForSandboxResponse,
      errors: [InvalidInputException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Gets information about Docker images that are managed by CodeBuild.
    cbor_operation list_curated_environment_images, "ListCuratedEnvironmentImages", ::AWS::CodeBuild::ListCuratedEnvironmentImagesRequest, ::AWS::CodeBuild::ListCuratedEnvironmentImagesResponse

    # Gets a list of compute fleet names with each compute fleet name
    # representing a single compute fleet.
    cbor_operation list_fleets, "ListFleets", ::AWS::CodeBuild::ListFleetsRequest, ::AWS::CodeBuild::ListFleetsResponse,
      errors: [InvalidInputException]

    # Gets a list of build project names, with each build project name
    # representing a single build project.
    cbor_operation list_projects, "ListProjects", ::AWS::CodeBuild::ListProjectsRequest, ::AWS::CodeBuild::ListProjectsResponse,
      errors: [InvalidInputException]

    # Gets a list ARNs for the report groups in the current Amazon Web
    # Services account.
    cbor_operation list_report_groups, "ListReportGroups", ::AWS::CodeBuild::ListReportGroupsRequest, ::AWS::CodeBuild::ListReportGroupsResponse,
      errors: [InvalidInputException]

    # Returns a list of ARNs for the reports in the current Amazon Web
    # Services account.
    cbor_operation list_reports, "ListReports", ::AWS::CodeBuild::ListReportsRequest, ::AWS::CodeBuild::ListReportsResponse,
      errors: [InvalidInputException]

    # Returns a list of ARNs for the reports that belong to a `ReportGroup`.
    cbor_operation list_reports_for_report_group, "ListReportsForReportGroup", ::AWS::CodeBuild::ListReportsForReportGroupRequest, ::AWS::CodeBuild::ListReportsForReportGroupResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Gets a list of sandboxes.
    cbor_operation list_sandboxes, "ListSandboxes", ::AWS::CodeBuild::ListSandboxesRequest, ::AWS::CodeBuild::ListSandboxesResponse,
      errors: [InvalidInputException]

    # Gets a list of sandboxes for a given project.
    cbor_operation list_sandboxes_for_project, "ListSandboxesForProject", ::AWS::CodeBuild::ListSandboxesForProjectRequest, ::AWS::CodeBuild::ListSandboxesForProjectResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Gets a list of projects that are shared with other Amazon Web Services
    # accounts or users.
    cbor_operation list_shared_projects, "ListSharedProjects", ::AWS::CodeBuild::ListSharedProjectsRequest, ::AWS::CodeBuild::ListSharedProjectsResponse,
      errors: [InvalidInputException]

    # Gets a list of report groups that are shared with other Amazon Web
    # Services accounts or users.
    cbor_operation list_shared_report_groups, "ListSharedReportGroups", ::AWS::CodeBuild::ListSharedReportGroupsRequest, ::AWS::CodeBuild::ListSharedReportGroupsResponse,
      errors: [InvalidInputException]

    # Returns a list of `SourceCredentialsInfo` objects.
    cbor_operation list_source_credentials, "ListSourceCredentials", ::AWS::CodeBuild::ListSourceCredentialsRequest, ::AWS::CodeBuild::ListSourceCredentialsResponse,
      errors: [InvalidInputException]

    # Stores a resource policy for the ARN of a `Project` or `ReportGroup`
    # object.
    cbor_operation put_resource_policy, "PutResourcePolicy", ::AWS::CodeBuild::PutResourcePolicyRequest, ::AWS::CodeBuild::PutResourcePolicyResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Restarts a build.
    cbor_operation retry_build, "RetryBuild", ::AWS::CodeBuild::RetryBuildRequest, ::AWS::CodeBuild::RetryBuildResponse,
      errors: [AccountLimitExceededException, InvalidInputException, ResourceNotFoundException]

    # Restarts a failed batch build. Only batch builds that have failed can
    # be retried.
    cbor_operation retry_build_batch, "RetryBuildBatch", ::AWS::CodeBuild::RetryBuildBatchRequest, ::AWS::CodeBuild::RetryBuildBatchResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Starts running a build with the settings defined in the project. These
    # setting include: how to run a build, where to get the source code,
    # which build environment to use, which build commands to run, and where
    # to store the build output.
    #
    # You can also start a build run by overriding some of the build
    # settings in the project. The overrides only apply for that specific
    # start build request. The settings in the project are unaltered.
    cbor_operation start_build, "StartBuild", ::AWS::CodeBuild::StartBuildRequest, ::AWS::CodeBuild::StartBuildResponse,
      errors: [AccountLimitExceededException, InvalidInputException, ResourceNotFoundException]

    # Starts a batch build for a project.
    cbor_operation start_build_batch, "StartBuildBatch", ::AWS::CodeBuild::StartBuildBatchRequest, ::AWS::CodeBuild::StartBuildBatchResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Starts a command execution.
    cbor_operation start_command_execution, "StartCommandExecution", ::AWS::CodeBuild::StartCommandExecutionRequest, ::AWS::CodeBuild::StartCommandExecutionResponse,
      errors: [InvalidInputException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Starts a sandbox.
    cbor_operation start_sandbox, "StartSandbox", ::AWS::CodeBuild::StartSandboxRequest, ::AWS::CodeBuild::StartSandboxResponse,
      errors: [AccountSuspendedException, InvalidInputException, ResourceNotFoundException]

    # Starts a sandbox connection.
    cbor_operation start_sandbox_connection, "StartSandboxConnection", ::AWS::CodeBuild::StartSandboxConnectionRequest, ::AWS::CodeBuild::StartSandboxConnectionResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Attempts to stop running a build.
    cbor_operation stop_build, "StopBuild", ::AWS::CodeBuild::StopBuildRequest, ::AWS::CodeBuild::StopBuildResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Stops a running batch build.
    cbor_operation stop_build_batch, "StopBuildBatch", ::AWS::CodeBuild::StopBuildBatchRequest, ::AWS::CodeBuild::StopBuildBatchResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Stops a sandbox.
    cbor_operation stop_sandbox, "StopSandbox", ::AWS::CodeBuild::StopSandboxRequest, ::AWS::CodeBuild::StopSandboxResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Updates a compute fleet.
    cbor_operation update_fleet, "UpdateFleet", ::AWS::CodeBuild::UpdateFleetRequest, ::AWS::CodeBuild::UpdateFleetResponse,
      errors: [AccountLimitExceededException, InvalidInputException, ResourceNotFoundException]

    # Changes the settings of a build project.
    cbor_operation update_project, "UpdateProject", ::AWS::CodeBuild::UpdateProjectRequest, ::AWS::CodeBuild::UpdateProjectResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Changes the public visibility for a project. The project's build
    # results, logs, and artifacts are available to the general public. For
    # more information, see [Public build
    # projects](https://docs.aws.amazon.com/codebuild/latest/userguide/public-builds.html)
    # in the *CodeBuild User Guide*.
    #
    # **Important:**
    #
    # The following should be kept in mind when making your projects public:
    #
    # - All of a project's build results, logs, and artifacts, including
    #   builds that were run when the project was private, are available to
    #   the general public.
    # - All build logs and artifacts are available to the public.
    #   Environment variables, source code, and other sensitive information
    #   may have been output to the build logs and artifacts. You must be
    #   careful about what information is output to the build logs. Some
    #   best practice are: Do not store sensitive values in environment
    #   variables. We recommend that you use an Amazon EC2 Systems Manager
    #   Parameter Store or Secrets Manager to store sensitive values.
    # - Follow [Best practices for using
    #   webhooks](https://docs.aws.amazon.com/codebuild/latest/userguide/webhooks.html#webhook-best-practices)
    #   in the *CodeBuild User Guide* to limit which entities can trigger a
    #   build, and do not store the buildspec in the project itself, to
    #   ensure that your webhooks are as secure as possible.
    #
    # A malicious user can use public builds to distribute malicious
    # artifacts. We recommend that you review all pull requests to verify
    # that the pull request is a legitimate change. We also recommend that
    # you validate any artifacts with their checksums to make sure that the
    # correct artifacts are being downloaded.
    cbor_operation update_project_visibility, "UpdateProjectVisibility", ::AWS::CodeBuild::UpdateProjectVisibilityRequest, ::AWS::CodeBuild::UpdateProjectVisibilityResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Updates a report group.
    cbor_operation update_report_group, "UpdateReportGroup", ::AWS::CodeBuild::UpdateReportGroupRequest, ::AWS::CodeBuild::UpdateReportGroupResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Updates the webhook associated with an CodeBuild build project.
    #
    # **Note:**
    #
    # If you use Bitbucket for your repository, `rotateSecret` is ignored.
    cbor_operation update_webhook, "UpdateWebhook", ::AWS::CodeBuild::UpdateWebhookRequest, ::AWS::CodeBuild::UpdateWebhookResponse,
      errors: [InvalidInputException, OAuthProviderException, ResourceNotFoundException]

    def describe_code_coverages_pages(input : DescribeCodeCoveragesRequest) : ::Iterator(DescribeCodeCoveragesResponse)
      Paginators::DescribeCodeCoverages.new(self, input)
    end

    define_kwargs_overload(:describe_code_coverages_pages, DescribeCodeCoveragesRequest, ::Iterator(DescribeCodeCoveragesResponse))

    def describe_code_coverages_each_item(input : DescribeCodeCoveragesRequest) : ::Iterator(CodeCoverage)
      describe_code_coverages_pages(input).flat_map do |page|
        page.code_coverages || ::Array(CodeCoverage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_code_coverages_each_item, DescribeCodeCoveragesRequest, ::Iterator(CodeCoverage))

    def describe_test_cases_pages(input : DescribeTestCasesRequest) : ::Iterator(DescribeTestCasesResponse)
      Paginators::DescribeTestCases.new(self, input)
    end

    define_kwargs_overload(:describe_test_cases_pages, DescribeTestCasesRequest, ::Iterator(DescribeTestCasesResponse))

    def describe_test_cases_each_item(input : DescribeTestCasesRequest) : ::Iterator(TestCase)
      describe_test_cases_pages(input).flat_map do |page|
        page.test_cases || ::Array(TestCase?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_test_cases_each_item, DescribeTestCasesRequest, ::Iterator(TestCase))

    def list_build_batches_pages(input : ListBuildBatchesRequest) : ::Iterator(ListBuildBatchesResponse)
      Paginators::ListBuildBatches.new(self, input)
    end

    define_kwargs_overload(:list_build_batches_pages, ListBuildBatchesRequest, ::Iterator(ListBuildBatchesResponse))

    def list_build_batches_each_item(input : ListBuildBatchesRequest) : ::Iterator(::String)
      list_build_batches_pages(input).flat_map do |page|
        page.ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_build_batches_each_item, ListBuildBatchesRequest, ::Iterator(::String))

    def list_build_batches_for_project_pages(input : ListBuildBatchesForProjectRequest) : ::Iterator(ListBuildBatchesForProjectResponse)
      Paginators::ListBuildBatchesForProject.new(self, input)
    end

    define_kwargs_overload(:list_build_batches_for_project_pages, ListBuildBatchesForProjectRequest, ::Iterator(ListBuildBatchesForProjectResponse))

    def list_build_batches_for_project_each_item(input : ListBuildBatchesForProjectRequest) : ::Iterator(::String)
      list_build_batches_for_project_pages(input).flat_map do |page|
        page.ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_build_batches_for_project_each_item, ListBuildBatchesForProjectRequest, ::Iterator(::String))

    def list_builds_pages(input : ListBuildsRequest) : ::Iterator(ListBuildsResponse)
      Paginators::ListBuilds.new(self, input)
    end

    define_kwargs_overload(:list_builds_pages, ListBuildsRequest, ::Iterator(ListBuildsResponse))

    def list_builds_each_item(input : ListBuildsRequest) : ::Iterator(::String)
      list_builds_pages(input).flat_map do |page|
        page.ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_builds_each_item, ListBuildsRequest, ::Iterator(::String))

    def list_builds_for_project_pages(input : ListBuildsForProjectRequest) : ::Iterator(ListBuildsForProjectResponse)
      Paginators::ListBuildsForProject.new(self, input)
    end

    define_kwargs_overload(:list_builds_for_project_pages, ListBuildsForProjectRequest, ::Iterator(ListBuildsForProjectResponse))

    def list_builds_for_project_each_item(input : ListBuildsForProjectRequest) : ::Iterator(::String)
      list_builds_for_project_pages(input).flat_map do |page|
        page.ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_builds_for_project_each_item, ListBuildsForProjectRequest, ::Iterator(::String))

    def list_command_executions_for_sandbox_pages(input : ListCommandExecutionsForSandboxRequest) : ::Iterator(ListCommandExecutionsForSandboxResponse)
      Paginators::ListCommandExecutionsForSandbox.new(self, input)
    end

    define_kwargs_overload(:list_command_executions_for_sandbox_pages, ListCommandExecutionsForSandboxRequest, ::Iterator(ListCommandExecutionsForSandboxResponse))

    def list_command_executions_for_sandbox_each_item(input : ListCommandExecutionsForSandboxRequest) : ::Iterator(CommandExecution)
      list_command_executions_for_sandbox_pages(input).flat_map do |page|
        page.command_executions || ::Array(CommandExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_command_executions_for_sandbox_each_item, ListCommandExecutionsForSandboxRequest, ::Iterator(CommandExecution))

    def list_fleets_pages(input : ListFleetsRequest) : ::Iterator(ListFleetsResponse)
      Paginators::ListFleets.new(self, input)
    end

    define_kwargs_overload(:list_fleets_pages, ListFleetsRequest, ::Iterator(ListFleetsResponse))

    def list_fleets_each_item(input : ListFleetsRequest) : ::Iterator(::String)
      list_fleets_pages(input).flat_map do |page|
        page.fleets || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fleets_each_item, ListFleetsRequest, ::Iterator(::String))

    def list_projects_pages(input : ListProjectsRequest) : ::Iterator(ListProjectsResponse)
      Paginators::ListProjects.new(self, input)
    end

    define_kwargs_overload(:list_projects_pages, ListProjectsRequest, ::Iterator(ListProjectsResponse))

    def list_projects_each_item(input : ListProjectsRequest) : ::Iterator(::String)
      list_projects_pages(input).flat_map do |page|
        page.projects || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_projects_each_item, ListProjectsRequest, ::Iterator(::String))

    def list_report_groups_pages(input : ListReportGroupsRequest) : ::Iterator(ListReportGroupsResponse)
      Paginators::ListReportGroups.new(self, input)
    end

    define_kwargs_overload(:list_report_groups_pages, ListReportGroupsRequest, ::Iterator(ListReportGroupsResponse))

    def list_report_groups_each_item(input : ListReportGroupsRequest) : ::Iterator(::String)
      list_report_groups_pages(input).flat_map do |page|
        page.report_groups || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_report_groups_each_item, ListReportGroupsRequest, ::Iterator(::String))

    def list_reports_pages(input : ListReportsRequest) : ::Iterator(ListReportsResponse)
      Paginators::ListReports.new(self, input)
    end

    define_kwargs_overload(:list_reports_pages, ListReportsRequest, ::Iterator(ListReportsResponse))

    def list_reports_each_item(input : ListReportsRequest) : ::Iterator(::String)
      list_reports_pages(input).flat_map do |page|
        page.reports || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reports_each_item, ListReportsRequest, ::Iterator(::String))

    def list_reports_for_report_group_pages(input : ListReportsForReportGroupRequest) : ::Iterator(ListReportsForReportGroupResponse)
      Paginators::ListReportsForReportGroup.new(self, input)
    end

    define_kwargs_overload(:list_reports_for_report_group_pages, ListReportsForReportGroupRequest, ::Iterator(ListReportsForReportGroupResponse))

    def list_reports_for_report_group_each_item(input : ListReportsForReportGroupRequest) : ::Iterator(::String)
      list_reports_for_report_group_pages(input).flat_map do |page|
        page.reports || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reports_for_report_group_each_item, ListReportsForReportGroupRequest, ::Iterator(::String))

    def list_sandboxes_pages(input : ListSandboxesRequest) : ::Iterator(ListSandboxesResponse)
      Paginators::ListSandboxes.new(self, input)
    end

    define_kwargs_overload(:list_sandboxes_pages, ListSandboxesRequest, ::Iterator(ListSandboxesResponse))

    def list_sandboxes_each_item(input : ListSandboxesRequest) : ::Iterator(::String)
      list_sandboxes_pages(input).flat_map do |page|
        page.ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sandboxes_each_item, ListSandboxesRequest, ::Iterator(::String))

    def list_sandboxes_for_project_pages(input : ListSandboxesForProjectRequest) : ::Iterator(ListSandboxesForProjectResponse)
      Paginators::ListSandboxesForProject.new(self, input)
    end

    define_kwargs_overload(:list_sandboxes_for_project_pages, ListSandboxesForProjectRequest, ::Iterator(ListSandboxesForProjectResponse))

    def list_sandboxes_for_project_each_item(input : ListSandboxesForProjectRequest) : ::Iterator(::String)
      list_sandboxes_for_project_pages(input).flat_map do |page|
        page.ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sandboxes_for_project_each_item, ListSandboxesForProjectRequest, ::Iterator(::String))

    def list_shared_projects_pages(input : ListSharedProjectsRequest) : ::Iterator(ListSharedProjectsResponse)
      Paginators::ListSharedProjects.new(self, input)
    end

    define_kwargs_overload(:list_shared_projects_pages, ListSharedProjectsRequest, ::Iterator(ListSharedProjectsResponse))

    def list_shared_projects_each_item(input : ListSharedProjectsRequest) : ::Iterator(::String)
      list_shared_projects_pages(input).flat_map do |page|
        page.projects || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_shared_projects_each_item, ListSharedProjectsRequest, ::Iterator(::String))

    def list_shared_report_groups_pages(input : ListSharedReportGroupsRequest) : ::Iterator(ListSharedReportGroupsResponse)
      Paginators::ListSharedReportGroups.new(self, input)
    end

    define_kwargs_overload(:list_shared_report_groups_pages, ListSharedReportGroupsRequest, ::Iterator(ListSharedReportGroupsResponse))

    def list_shared_report_groups_each_item(input : ListSharedReportGroupsRequest) : ::Iterator(::String)
      list_shared_report_groups_pages(input).flat_map do |page|
        page.report_groups || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_shared_report_groups_each_item, ListSharedReportGroupsRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :batch_delete_builds, input: BatchDeleteBuildsRequest, output: BatchDeleteBuildsResponse, kind: :request},
      {name: :batch_get_build_batches, input: BatchGetBuildBatchesRequest, output: BatchGetBuildBatchesResponse, kind: :request},
      {name: :batch_get_builds, input: BatchGetBuildsRequest, output: BatchGetBuildsResponse, kind: :request},
      {name: :batch_get_command_executions, input: BatchGetCommandExecutionsRequest, output: BatchGetCommandExecutionsResponse, kind: :request},
      {name: :batch_get_fleets, input: BatchGetFleetsRequest, output: BatchGetFleetsResponse, kind: :request},
      {name: :batch_get_projects, input: BatchGetProjectsRequest, output: BatchGetProjectsResponse, kind: :request},
      {name: :batch_get_report_groups, input: BatchGetReportGroupsRequest, output: BatchGetReportGroupsResponse, kind: :request},
      {name: :batch_get_reports, input: BatchGetReportsRequest, output: BatchGetReportsResponse, kind: :request},
      {name: :batch_get_sandboxes, input: BatchGetSandboxesRequest, output: BatchGetSandboxesResponse, kind: :request},
      {name: :create_fleet, input: CreateFleetRequest, output: CreateFleetResponse, kind: :request},
      {name: :create_project, input: CreateProjectRequest, output: CreateProjectResponse, kind: :request},
      {name: :create_report_group, input: CreateReportGroupRequest, output: CreateReportGroupResponse, kind: :request},
      {name: :create_webhook, input: CreateWebhookRequest, output: CreateWebhookResponse, kind: :request},
      {name: :delete_build_batch, input: DeleteBuildBatchRequest, output: DeleteBuildBatchResponse, kind: :request},
      {name: :delete_fleet, input: DeleteFleetRequest, output: DeleteFleetResponse, kind: :request},
      {name: :delete_project, input: DeleteProjectRequest, output: DeleteProjectResponse, kind: :request},
      {name: :delete_report, input: DeleteReportRequest, output: DeleteReportResponse, kind: :request},
      {name: :delete_report_group, input: DeleteReportGroupRequest, output: DeleteReportGroupResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_source_credentials, input: DeleteSourceCredentialsRequest, output: DeleteSourceCredentialsResponse, kind: :request},
      {name: :delete_webhook, input: DeleteWebhookRequest, output: DeleteWebhookResponse, kind: :request},
      {name: :describe_code_coverages, input: DescribeCodeCoveragesRequest, output: DescribeCodeCoveragesResponse, kind: :request},
      {name: :describe_test_cases, input: DescribeTestCasesRequest, output: DescribeTestCasesResponse, kind: :request},
      {name: :get_report_group_trend, input: GetReportGroupTrendRequest, output: GetReportGroupTrendResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :import_source_credentials, input: ImportSourceCredentialsRequest, output: ImportSourceCredentialsResponse, kind: :request},
      {name: :invalidate_project_cache, input: InvalidateProjectCacheRequest, output: InvalidateProjectCacheResponse, kind: :request},
      {name: :list_build_batches, input: ListBuildBatchesRequest, output: ListBuildBatchesResponse, kind: :request},
      {name: :list_build_batches_for_project, input: ListBuildBatchesForProjectRequest, output: ListBuildBatchesForProjectResponse, kind: :request},
      {name: :list_builds, input: ListBuildsRequest, output: ListBuildsResponse, kind: :request},
      {name: :list_builds_for_project, input: ListBuildsForProjectRequest, output: ListBuildsForProjectResponse, kind: :request},
      {name: :list_command_executions_for_sandbox, input: ListCommandExecutionsForSandboxRequest, output: ListCommandExecutionsForSandboxResponse, kind: :request},
      {name: :list_curated_environment_images, input: ListCuratedEnvironmentImagesRequest, output: ListCuratedEnvironmentImagesResponse, kind: :request},
      {name: :list_fleets, input: ListFleetsRequest, output: ListFleetsResponse, kind: :request},
      {name: :list_projects, input: ListProjectsRequest, output: ListProjectsResponse, kind: :request},
      {name: :list_report_groups, input: ListReportGroupsRequest, output: ListReportGroupsResponse, kind: :request},
      {name: :list_reports, input: ListReportsRequest, output: ListReportsResponse, kind: :request},
      {name: :list_reports_for_report_group, input: ListReportsForReportGroupRequest, output: ListReportsForReportGroupResponse, kind: :request},
      {name: :list_sandboxes, input: ListSandboxesRequest, output: ListSandboxesResponse, kind: :request},
      {name: :list_sandboxes_for_project, input: ListSandboxesForProjectRequest, output: ListSandboxesForProjectResponse, kind: :request},
      {name: :list_shared_projects, input: ListSharedProjectsRequest, output: ListSharedProjectsResponse, kind: :request},
      {name: :list_shared_report_groups, input: ListSharedReportGroupsRequest, output: ListSharedReportGroupsResponse, kind: :request},
      {name: :list_source_credentials, input: ListSourceCredentialsRequest, output: ListSourceCredentialsResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :retry_build, input: RetryBuildRequest, output: RetryBuildResponse, kind: :request},
      {name: :retry_build_batch, input: RetryBuildBatchRequest, output: RetryBuildBatchResponse, kind: :request},
      {name: :start_build, input: StartBuildRequest, output: StartBuildResponse, kind: :request},
      {name: :start_build_batch, input: StartBuildBatchRequest, output: StartBuildBatchResponse, kind: :request},
      {name: :start_command_execution, input: StartCommandExecutionRequest, output: StartCommandExecutionResponse, kind: :request},
      {name: :start_sandbox, input: StartSandboxRequest, output: StartSandboxResponse, kind: :request},
      {name: :start_sandbox_connection, input: StartSandboxConnectionRequest, output: StartSandboxConnectionResponse, kind: :request},
      {name: :stop_build, input: StopBuildRequest, output: StopBuildResponse, kind: :request},
      {name: :stop_build_batch, input: StopBuildBatchRequest, output: StopBuildBatchResponse, kind: :request},
      {name: :stop_sandbox, input: StopSandboxRequest, output: StopSandboxResponse, kind: :request},
      {name: :update_fleet, input: UpdateFleetRequest, output: UpdateFleetResponse, kind: :request},
      {name: :update_project, input: UpdateProjectRequest, output: UpdateProjectResponse, kind: :request},
      {name: :update_project_visibility, input: UpdateProjectVisibilityRequest, output: UpdateProjectVisibilityResponse, kind: :request},
      {name: :update_report_group, input: UpdateReportGroupRequest, output: UpdateReportGroupResponse, kind: :request},
      {name: :update_webhook, input: UpdateWebhookRequest, output: UpdateWebhookResponse, kind: :request},
    }
  end
end
