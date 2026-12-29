require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DataBrew
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("databrew", config, sdk_id: "DataBrew")
    end

    # Deletes one or more versions of a recipe at a time.
    #
    # The entire request will be rejected if:
    #
    # - The recipe does not exist.
    # - There is an invalid version identifier in the list of versions.
    # - The version list is empty.
    # - The version list size exceeds 50.
    # - The version list contains duplicate entries.
    #
    # The request will complete successfully, but with partial failures, if:
    #
    # - A version does not exist.
    # - A version is being used by a job.
    # - You specify `LATEST_WORKING`, but it's being used by a project.
    # - The version fails to be deleted.
    #
    # The `LATEST_WORKING` version will only be deleted if the recipe has no
    # other versions. If you try to delete `LATEST_WORKING` while other
    # versions exist (or if they can't be deleted), then `LATEST_WORKING`
    # will be listed as partial failure in the response.
    rest_operation batch_delete_recipe_version, "BatchDeleteRecipeVersion", ::AWS::DataBrew::BatchDeleteRecipeVersionRequest, ::AWS::DataBrew::BatchDeleteRecipeVersionResponse, "POST", "/recipes/{Name}/batchDeleteRecipeVersion", path_shape: "BatchDeleteRecipeVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Creates a new DataBrew dataset.
    rest_operation create_dataset, "CreateDataset", ::AWS::DataBrew::CreateDatasetRequest, ::AWS::DataBrew::CreateDatasetResponse, "POST", "/datasets",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, ValidationException]

    # Creates a new job to analyze a dataset and create its data profile.
    rest_operation create_profile_job, "CreateProfileJob", ::AWS::DataBrew::CreateProfileJobRequest, ::AWS::DataBrew::CreateProfileJobResponse, "POST", "/profileJobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Creates a new DataBrew project.
    rest_operation create_project, "CreateProject", ::AWS::DataBrew::CreateProjectRequest, ::AWS::DataBrew::CreateProjectResponse, "POST", "/projects",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException]

    # Creates a new DataBrew recipe.
    rest_operation create_recipe, "CreateRecipe", ::AWS::DataBrew::CreateRecipeRequest, ::AWS::DataBrew::CreateRecipeResponse, "POST", "/recipes",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ServiceQuotaExceededException, ValidationException]

    # Creates a new job to transform input data, using steps defined in an
    # existing Glue DataBrew recipe
    rest_operation create_recipe_job, "CreateRecipeJob", ::AWS::DataBrew::CreateRecipeJobRequest, ::AWS::DataBrew::CreateRecipeJobResponse, "POST", "/recipeJobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Creates a new ruleset that can be used in a profile job to validate
    # the data quality of a dataset.
    rest_operation create_ruleset, "CreateRuleset", ::AWS::DataBrew::CreateRulesetRequest, ::AWS::DataBrew::CreateRulesetResponse, "POST", "/rulesets",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ServiceQuotaExceededException, ValidationException]

    # Creates a new schedule for one or more DataBrew jobs. Jobs can be run
    # at a specific date and time, or at regular intervals.
    rest_operation create_schedule, "CreateSchedule", ::AWS::DataBrew::CreateScheduleRequest, ::AWS::DataBrew::CreateScheduleResponse, "POST", "/schedules",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ServiceQuotaExceededException, ValidationException]

    # Deletes a dataset from DataBrew.
    rest_operation delete_dataset, "DeleteDataset", ::AWS::DataBrew::DeleteDatasetRequest, ::AWS::DataBrew::DeleteDatasetResponse, "DELETE", "/datasets/{Name}", path_shape: "DeleteDatasetRequest",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Deletes the specified DataBrew job.
    rest_operation delete_job, "DeleteJob", ::AWS::DataBrew::DeleteJobRequest, ::AWS::DataBrew::DeleteJobResponse, "DELETE", "/jobs/{Name}", path_shape: "DeleteJobRequest",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Deletes an existing DataBrew project.
    rest_operation delete_project, "DeleteProject", ::AWS::DataBrew::DeleteProjectRequest, ::AWS::DataBrew::DeleteProjectResponse, "DELETE", "/projects/{Name}", path_shape: "DeleteProjectRequest",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Deletes a single version of a DataBrew recipe.
    rest_operation delete_recipe_version, "DeleteRecipeVersion", ::AWS::DataBrew::DeleteRecipeVersionRequest, ::AWS::DataBrew::DeleteRecipeVersionResponse, "DELETE", "/recipes/{Name}/recipeVersion/{RecipeVersion}", path_shape: "DeleteRecipeVersionRequest",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Deletes a ruleset.
    rest_operation delete_ruleset, "DeleteRuleset", ::AWS::DataBrew::DeleteRulesetRequest, ::AWS::DataBrew::DeleteRulesetResponse, "DELETE", "/rulesets/{Name}", path_shape: "DeleteRulesetRequest",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Deletes the specified DataBrew schedule.
    rest_operation delete_schedule, "DeleteSchedule", ::AWS::DataBrew::DeleteScheduleRequest, ::AWS::DataBrew::DeleteScheduleResponse, "DELETE", "/schedules/{Name}", path_shape: "DeleteScheduleRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Returns the definition of a specific DataBrew dataset.
    rest_operation describe_dataset, "DescribeDataset", ::AWS::DataBrew::DescribeDatasetRequest, ::AWS::DataBrew::DescribeDatasetResponse, "GET", "/datasets/{Name}", path_shape: "DescribeDatasetRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Returns the definition of a specific DataBrew job.
    rest_operation describe_job, "DescribeJob", ::AWS::DataBrew::DescribeJobRequest, ::AWS::DataBrew::DescribeJobResponse, "GET", "/jobs/{Name}", path_shape: "DescribeJobRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Represents one run of a DataBrew job.
    rest_operation describe_job_run, "DescribeJobRun", ::AWS::DataBrew::DescribeJobRunRequest, ::AWS::DataBrew::DescribeJobRunResponse, "GET", "/jobs/{Name}/jobRun/{RunId}", path_shape: "DescribeJobRunRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Returns the definition of a specific DataBrew project.
    rest_operation describe_project, "DescribeProject", ::AWS::DataBrew::DescribeProjectRequest, ::AWS::DataBrew::DescribeProjectResponse, "GET", "/projects/{Name}", path_shape: "DescribeProjectRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Returns the definition of a specific DataBrew recipe corresponding to
    # a particular version.
    rest_operation describe_recipe, "DescribeRecipe", ::AWS::DataBrew::DescribeRecipeRequest, ::AWS::DataBrew::DescribeRecipeResponse, "GET", "/recipes/{Name}", path_shape: "DescribeRecipeRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Retrieves detailed information about the ruleset.
    rest_operation describe_ruleset, "DescribeRuleset", ::AWS::DataBrew::DescribeRulesetRequest, ::AWS::DataBrew::DescribeRulesetResponse, "GET", "/rulesets/{Name}", path_shape: "DescribeRulesetRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Returns the definition of a specific DataBrew schedule.
    rest_operation describe_schedule, "DescribeSchedule", ::AWS::DataBrew::DescribeScheduleRequest, ::AWS::DataBrew::DescribeScheduleResponse, "GET", "/schedules/{Name}", path_shape: "DescribeScheduleRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Lists all of the DataBrew datasets.
    rest_operation list_datasets, "ListDatasets", ::AWS::DataBrew::ListDatasetsRequest, ::AWS::DataBrew::ListDatasetsResponse, "GET", "/datasets",
      errors: [ValidationException]

    # Lists all of the previous runs of a particular DataBrew job.
    rest_operation list_job_runs, "ListJobRuns", ::AWS::DataBrew::ListJobRunsRequest, ::AWS::DataBrew::ListJobRunsResponse, "GET", "/jobs/{Name}/jobRuns", path_shape: "ListJobRunsRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Lists all of the DataBrew jobs that are defined.
    rest_operation list_jobs, "ListJobs", ::AWS::DataBrew::ListJobsRequest, ::AWS::DataBrew::ListJobsResponse, "GET", "/jobs",
      errors: [ValidationException]

    # Lists all of the DataBrew projects that are defined.
    rest_operation list_projects, "ListProjects", ::AWS::DataBrew::ListProjectsRequest, ::AWS::DataBrew::ListProjectsResponse, "GET", "/projects",
      errors: [ValidationException]

    # Lists all of the DataBrew recipes that are defined.
    rest_operation list_recipes, "ListRecipes", ::AWS::DataBrew::ListRecipesRequest, ::AWS::DataBrew::ListRecipesResponse, "GET", "/recipes",
      errors: [ValidationException]

    # Lists the versions of a particular DataBrew recipe, except for
    # `LATEST_WORKING`.
    rest_operation list_recipe_versions, "ListRecipeVersions", ::AWS::DataBrew::ListRecipeVersionsRequest, ::AWS::DataBrew::ListRecipeVersionsResponse, "GET", "/recipeVersions",
      errors: [ValidationException]

    # List all rulesets available in the current account or rulesets
    # associated with a specific resource (dataset).
    rest_operation list_rulesets, "ListRulesets", ::AWS::DataBrew::ListRulesetsRequest, ::AWS::DataBrew::ListRulesetsResponse, "GET", "/rulesets",
      errors: [ResourceNotFoundException, ValidationException]

    # Lists the DataBrew schedules that are defined.
    rest_operation list_schedules, "ListSchedules", ::AWS::DataBrew::ListSchedulesRequest, ::AWS::DataBrew::ListSchedulesResponse, "GET", "/schedules",
      errors: [ValidationException]

    # Lists all the tags for a DataBrew resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DataBrew::ListTagsForResourceRequest, ::AWS::DataBrew::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Publishes a new version of a DataBrew recipe.
    rest_operation publish_recipe, "PublishRecipe", ::AWS::DataBrew::PublishRecipeRequest, ::AWS::DataBrew::PublishRecipeResponse, "POST", "/recipes/{Name}/publishRecipe", path_shape: "PublishRecipeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Performs a recipe step within an interactive DataBrew session that's
    # currently open.
    rest_operation send_project_session_action, "SendProjectSessionAction", ::AWS::DataBrew::SendProjectSessionActionRequest, ::AWS::DataBrew::SendProjectSessionActionResponse, "PUT", "/projects/{Name}/sendProjectSessionAction", path_shape: "SendProjectSessionActionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Runs a DataBrew job.
    rest_operation start_job_run, "StartJobRun", ::AWS::DataBrew::StartJobRunRequest, ::AWS::DataBrew::StartJobRunResponse, "POST", "/jobs/{Name}/startJobRun", path_shape: "StartJobRunRequest",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Creates an interactive session, enabling you to manipulate data in a
    # DataBrew project.
    rest_operation start_project_session, "StartProjectSession", ::AWS::DataBrew::StartProjectSessionRequest, ::AWS::DataBrew::StartProjectSessionResponse, "PUT", "/projects/{Name}/startProjectSession", path_shape: "StartProjectSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Stops a particular run of a job.
    rest_operation stop_job_run, "StopJobRun", ::AWS::DataBrew::StopJobRunRequest, ::AWS::DataBrew::StopJobRunResponse, "POST", "/jobs/{Name}/jobRun/{RunId}/stopJobRun", path_shape: "StopJobRunRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Adds metadata tags to a DataBrew resource, such as a dataset, project,
    # recipe, job, or schedule.
    rest_operation tag_resource, "TagResource", ::AWS::DataBrew::TagResourceRequest, ::AWS::DataBrew::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes metadata tags from a DataBrew resource.
    rest_operation untag_resource, "UntagResource", ::AWS::DataBrew::UntagResourceRequest, ::AWS::DataBrew::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Modifies the definition of an existing DataBrew dataset.
    rest_operation update_dataset, "UpdateDataset", ::AWS::DataBrew::UpdateDatasetRequest, ::AWS::DataBrew::UpdateDatasetResponse, "PUT", "/datasets/{Name}", path_shape: "UpdateDatasetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Modifies the definition of an existing profile job.
    rest_operation update_profile_job, "UpdateProfileJob", ::AWS::DataBrew::UpdateProfileJobRequest, ::AWS::DataBrew::UpdateProfileJobResponse, "PUT", "/profileJobs/{Name}", path_shape: "UpdateProfileJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Modifies the definition of an existing DataBrew project.
    rest_operation update_project, "UpdateProject", ::AWS::DataBrew::UpdateProjectRequest, ::AWS::DataBrew::UpdateProjectResponse, "PUT", "/projects/{Name}", path_shape: "UpdateProjectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ValidationException]

    # Modifies the definition of the `LATEST_WORKING` version of a DataBrew
    # recipe.
    rest_operation update_recipe, "UpdateRecipe", ::AWS::DataBrew::UpdateRecipeRequest, ::AWS::DataBrew::UpdateRecipeResponse, "PUT", "/recipes/{Name}", path_shape: "UpdateRecipeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ValidationException]

    # Modifies the definition of an existing DataBrew recipe job.
    rest_operation update_recipe_job, "UpdateRecipeJob", ::AWS::DataBrew::UpdateRecipeJobRequest, ::AWS::DataBrew::UpdateRecipeJobResponse, "PUT", "/recipeJobs/{Name}", path_shape: "UpdateRecipeJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Updates specified ruleset.
    rest_operation update_ruleset, "UpdateRuleset", ::AWS::DataBrew::UpdateRulesetRequest, ::AWS::DataBrew::UpdateRulesetResponse, "PUT", "/rulesets/{Name}", path_shape: "UpdateRulesetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ValidationException]

    # Modifies the definition of an existing DataBrew schedule.
    rest_operation update_schedule, "UpdateSchedule", ::AWS::DataBrew::UpdateScheduleRequest, ::AWS::DataBrew::UpdateScheduleResponse, "PUT", "/schedules/{Name}", path_shape: "UpdateScheduleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    def list_datasets_pages(input : ListDatasetsRequest) : ::Iterator(ListDatasetsResponse)
      Paginators::ListDatasets.new(self, input)
    end

    define_kwargs_overload(:list_datasets_pages, ListDatasetsRequest, ::Iterator(ListDatasetsResponse))

    def list_datasets_each_item(input : ListDatasetsRequest) : ::Iterator(Dataset)
      list_datasets_pages(input).flat_map do |page|
        page.datasets || ::Array(Dataset?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_datasets_each_item, ListDatasetsRequest, ::Iterator(Dataset))

    def list_job_runs_pages(input : ListJobRunsRequest) : ::Iterator(ListJobRunsResponse)
      Paginators::ListJobRuns.new(self, input)
    end

    define_kwargs_overload(:list_job_runs_pages, ListJobRunsRequest, ::Iterator(ListJobRunsResponse))

    def list_job_runs_each_item(input : ListJobRunsRequest) : ::Iterator(JobRun)
      list_job_runs_pages(input).flat_map do |page|
        page.job_runs || ::Array(JobRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_job_runs_each_item, ListJobRunsRequest, ::Iterator(JobRun))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(Job)
      list_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(Job?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(Job))

    def list_projects_pages(input : ListProjectsRequest) : ::Iterator(ListProjectsResponse)
      Paginators::ListProjects.new(self, input)
    end

    define_kwargs_overload(:list_projects_pages, ListProjectsRequest, ::Iterator(ListProjectsResponse))

    def list_projects_each_item(input : ListProjectsRequest) : ::Iterator(Project)
      list_projects_pages(input).flat_map do |page|
        page.projects || ::Array(Project?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_projects_each_item, ListProjectsRequest, ::Iterator(Project))

    def list_recipes_pages(input : ListRecipesRequest) : ::Iterator(ListRecipesResponse)
      Paginators::ListRecipes.new(self, input)
    end

    define_kwargs_overload(:list_recipes_pages, ListRecipesRequest, ::Iterator(ListRecipesResponse))

    def list_recipes_each_item(input : ListRecipesRequest) : ::Iterator(Recipe)
      list_recipes_pages(input).flat_map do |page|
        page.recipes || ::Array(Recipe?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recipes_each_item, ListRecipesRequest, ::Iterator(Recipe))

    def list_recipe_versions_pages(input : ListRecipeVersionsRequest) : ::Iterator(ListRecipeVersionsResponse)
      Paginators::ListRecipeVersions.new(self, input)
    end

    define_kwargs_overload(:list_recipe_versions_pages, ListRecipeVersionsRequest, ::Iterator(ListRecipeVersionsResponse))

    def list_recipe_versions_each_item(input : ListRecipeVersionsRequest) : ::Iterator(Recipe)
      list_recipe_versions_pages(input).flat_map do |page|
        page.recipes || ::Array(Recipe?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recipe_versions_each_item, ListRecipeVersionsRequest, ::Iterator(Recipe))

    def list_rulesets_pages(input : ListRulesetsRequest) : ::Iterator(ListRulesetsResponse)
      Paginators::ListRulesets.new(self, input)
    end

    define_kwargs_overload(:list_rulesets_pages, ListRulesetsRequest, ::Iterator(ListRulesetsResponse))

    def list_rulesets_each_item(input : ListRulesetsRequest) : ::Iterator(RulesetItem)
      list_rulesets_pages(input).flat_map do |page|
        page.rulesets || ::Array(RulesetItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rulesets_each_item, ListRulesetsRequest, ::Iterator(RulesetItem))

    def list_schedules_pages(input : ListSchedulesRequest) : ::Iterator(ListSchedulesResponse)
      Paginators::ListSchedules.new(self, input)
    end

    define_kwargs_overload(:list_schedules_pages, ListSchedulesRequest, ::Iterator(ListSchedulesResponse))

    def list_schedules_each_item(input : ListSchedulesRequest) : ::Iterator(Schedule)
      list_schedules_pages(input).flat_map do |page|
        page.schedules || ::Array(Schedule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schedules_each_item, ListSchedulesRequest, ::Iterator(Schedule))
    OPERATIONS = {
      {name: :batch_delete_recipe_version, input: BatchDeleteRecipeVersionRequest, output: BatchDeleteRecipeVersionResponse, kind: :request},
      {name: :create_dataset, input: CreateDatasetRequest, output: CreateDatasetResponse, kind: :request},
      {name: :create_profile_job, input: CreateProfileJobRequest, output: CreateProfileJobResponse, kind: :request},
      {name: :create_project, input: CreateProjectRequest, output: CreateProjectResponse, kind: :request},
      {name: :create_recipe, input: CreateRecipeRequest, output: CreateRecipeResponse, kind: :request},
      {name: :create_recipe_job, input: CreateRecipeJobRequest, output: CreateRecipeJobResponse, kind: :request},
      {name: :create_ruleset, input: CreateRulesetRequest, output: CreateRulesetResponse, kind: :request},
      {name: :create_schedule, input: CreateScheduleRequest, output: CreateScheduleResponse, kind: :request},
      {name: :delete_dataset, input: DeleteDatasetRequest, output: DeleteDatasetResponse, kind: :request},
      {name: :delete_job, input: DeleteJobRequest, output: DeleteJobResponse, kind: :request},
      {name: :delete_project, input: DeleteProjectRequest, output: DeleteProjectResponse, kind: :request},
      {name: :delete_recipe_version, input: DeleteRecipeVersionRequest, output: DeleteRecipeVersionResponse, kind: :request},
      {name: :delete_ruleset, input: DeleteRulesetRequest, output: DeleteRulesetResponse, kind: :request},
      {name: :delete_schedule, input: DeleteScheduleRequest, output: DeleteScheduleResponse, kind: :request},
      {name: :describe_dataset, input: DescribeDatasetRequest, output: DescribeDatasetResponse, kind: :request},
      {name: :describe_job, input: DescribeJobRequest, output: DescribeJobResponse, kind: :request},
      {name: :describe_job_run, input: DescribeJobRunRequest, output: DescribeJobRunResponse, kind: :request},
      {name: :describe_project, input: DescribeProjectRequest, output: DescribeProjectResponse, kind: :request},
      {name: :describe_recipe, input: DescribeRecipeRequest, output: DescribeRecipeResponse, kind: :request},
      {name: :describe_ruleset, input: DescribeRulesetRequest, output: DescribeRulesetResponse, kind: :request},
      {name: :describe_schedule, input: DescribeScheduleRequest, output: DescribeScheduleResponse, kind: :request},
      {name: :list_datasets, input: ListDatasetsRequest, output: ListDatasetsResponse, kind: :request},
      {name: :list_job_runs, input: ListJobRunsRequest, output: ListJobRunsResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_projects, input: ListProjectsRequest, output: ListProjectsResponse, kind: :request},
      {name: :list_recipes, input: ListRecipesRequest, output: ListRecipesResponse, kind: :request},
      {name: :list_recipe_versions, input: ListRecipeVersionsRequest, output: ListRecipeVersionsResponse, kind: :request},
      {name: :list_rulesets, input: ListRulesetsRequest, output: ListRulesetsResponse, kind: :request},
      {name: :list_schedules, input: ListSchedulesRequest, output: ListSchedulesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :publish_recipe, input: PublishRecipeRequest, output: PublishRecipeResponse, kind: :request},
      {name: :send_project_session_action, input: SendProjectSessionActionRequest, output: SendProjectSessionActionResponse, kind: :request},
      {name: :start_job_run, input: StartJobRunRequest, output: StartJobRunResponse, kind: :request},
      {name: :start_project_session, input: StartProjectSessionRequest, output: StartProjectSessionResponse, kind: :request},
      {name: :stop_job_run, input: StopJobRunRequest, output: StopJobRunResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_dataset, input: UpdateDatasetRequest, output: UpdateDatasetResponse, kind: :request},
      {name: :update_profile_job, input: UpdateProfileJobRequest, output: UpdateProfileJobResponse, kind: :request},
      {name: :update_project, input: UpdateProjectRequest, output: UpdateProjectResponse, kind: :request},
      {name: :update_recipe, input: UpdateRecipeRequest, output: UpdateRecipeResponse, kind: :request},
      {name: :update_recipe_job, input: UpdateRecipeJobRequest, output: UpdateRecipeJobResponse, kind: :request},
      {name: :update_ruleset, input: UpdateRulesetRequest, output: UpdateRulesetResponse, kind: :request},
      {name: :update_schedule, input: UpdateScheduleRequest, output: UpdateScheduleResponse, kind: :request},
    }
  end
end
