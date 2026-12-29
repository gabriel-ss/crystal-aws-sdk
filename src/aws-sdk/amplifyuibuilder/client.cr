require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AmplifyUIBuilder
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "amplifyuibuilder", sdk_id: "AmplifyUIBuilder")
    end

    # **Note:**
    #
    # This is for internal use.
    #
    # Amplify uses this action to exchange an access code for a token.
    rest_operation exchange_code_for_token, "ExchangeCodeForToken", ::AWS::AmplifyUIBuilder::ExchangeCodeForTokenRequest, ::AWS::AmplifyUIBuilder::ExchangeCodeForTokenResponse, "POST", "/tokens/{provider}", path_shape: "ExchangeCodeForTokenRequest",
      body: (input.request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InvalidParameterException],
      traits: {response_contains_sensitive: true}

    # Returns existing metadata for an Amplify app.
    rest_operation get_metadata, "GetMetadata", ::AWS::AmplifyUIBuilder::GetMetadataRequest, ::AWS::AmplifyUIBuilder::GetMetadataResponse, "GET", "/app/{appId}/environment/{environmentName}/metadata", path_shape: "GetMetadataRequest",
      errors: [InvalidParameterException, UnauthorizedException]

    # Returns a list of tags for a specified Amazon Resource Name (ARN).
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AmplifyUIBuilder::ListTagsForResourceRequest, ::AWS::AmplifyUIBuilder::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Stores the metadata information about a feature on a form.
    rest_operation put_metadata_flag, "PutMetadataFlag", ::AWS::AmplifyUIBuilder::PutMetadataFlagRequest, nil, "PUT", "/app/{appId}/environment/{environmentName}/metadata/features/{featureName}", return_type: Nil, path_shape: "PutMetadataFlagRequest",
      body: (input.body.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InvalidParameterException, UnauthorizedException]

    # **Note:**
    #
    # This is for internal use.
    #
    # Amplify uses this action to refresh a previously issued access token
    # that might have expired.
    rest_operation refresh_token, "RefreshToken", ::AWS::AmplifyUIBuilder::RefreshTokenRequest, ::AWS::AmplifyUIBuilder::RefreshTokenResponse, "POST", "/tokens/{provider}/refresh", path_shape: "RefreshTokenRequest",
      body: (input.refresh_token_body.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InvalidParameterException],
      traits: {response_contains_sensitive: true}

    # Tags the resource with a tag key and value.
    rest_operation tag_resource, "TagResource", ::AWS::AmplifyUIBuilder::TagResourceRequest, ::AWS::AmplifyUIBuilder::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Untags a resource with a specified Amazon Resource Name (ARN).
    rest_operation untag_resource, "UntagResource", ::AWS::AmplifyUIBuilder::UntagResourceRequest, ::AWS::AmplifyUIBuilder::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Starts a code generation job for a specified Amplify app and backend
    # environment.
    rest_operation start_codegen_job, "StartCodegenJob", ::AWS::AmplifyUIBuilder::StartCodegenJobRequest, ::AWS::AmplifyUIBuilder::StartCodegenJobResponse, "POST", "/app/{appId}/environment/{environmentName}/codegen-jobs", path_shape: "StartCodegenJobRequest", decode: :response,
      body: (input.codegen_job_to_create.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InternalServerException, InvalidParameterException, ThrottlingException],
      idempotency_token: true

    # Returns an existing code generation job.
    rest_operation get_codegen_job, "GetCodegenJob", ::AWS::AmplifyUIBuilder::GetCodegenJobRequest, ::AWS::AmplifyUIBuilder::GetCodegenJobResponse, "GET", "/app/{appId}/environment/{environmentName}/codegen-jobs/{id}", path_shape: "GetCodegenJobRequest", decode: :response,
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException, ThrottlingException]

    # Retrieves a list of code generation jobs for a specified Amplify app
    # and backend environment.
    rest_operation list_codegen_jobs, "ListCodegenJobs", ::AWS::AmplifyUIBuilder::ListCodegenJobsRequest, ::AWS::AmplifyUIBuilder::ListCodegenJobsResponse, "GET", "/app/{appId}/environment/{environmentName}/codegen-jobs", path_shape: "ListCodegenJobsRequest",
      errors: [InternalServerException, InvalidParameterException, ThrottlingException]

    # Creates a new component for an Amplify app.
    rest_operation create_component, "CreateComponent", ::AWS::AmplifyUIBuilder::CreateComponentRequest, ::AWS::AmplifyUIBuilder::CreateComponentResponse, "POST", "/app/{appId}/environment/{environmentName}/components", path_shape: "CreateComponentRequest", decode: :response,
      body: (input.component_to_create.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InternalServerException, InvalidParameterException, ResourceConflictException, ServiceQuotaExceededException],
      idempotency_token: true

    # Returns an existing component for an Amplify app.
    rest_operation get_component, "GetComponent", ::AWS::AmplifyUIBuilder::GetComponentRequest, ::AWS::AmplifyUIBuilder::GetComponentResponse, "GET", "/app/{appId}/environment/{environmentName}/components/{id}", path_shape: "GetComponentRequest", decode: :response,
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException]

    # Updates an existing component.
    rest_operation update_component, "UpdateComponent", ::AWS::AmplifyUIBuilder::UpdateComponentRequest, ::AWS::AmplifyUIBuilder::UpdateComponentResponse, "PATCH", "/app/{appId}/environment/{environmentName}/components/{id}", path_shape: "UpdateComponentRequest", decode: :response,
      body: (input.updated_component.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InternalServerException, InvalidParameterException, ResourceConflictException],
      idempotency_token: true

    # Deletes a component from an Amplify app.
    rest_operation delete_component, "DeleteComponent", ::AWS::AmplifyUIBuilder::DeleteComponentRequest, nil, "DELETE", "/app/{appId}/environment/{environmentName}/components/{id}", return_type: Nil, path_shape: "DeleteComponentRequest",
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException]

    # Retrieves a list of components for a specified Amplify app and backend
    # environment.
    rest_operation list_components, "ListComponents", ::AWS::AmplifyUIBuilder::ListComponentsRequest, ::AWS::AmplifyUIBuilder::ListComponentsResponse, "GET", "/app/{appId}/environment/{environmentName}/components", path_shape: "ListComponentsRequest",
      errors: [InternalServerException, InvalidParameterException]

    # Exports component configurations to code that is ready to integrate
    # into an Amplify app.
    rest_operation export_components, "ExportComponents", ::AWS::AmplifyUIBuilder::ExportComponentsRequest, ::AWS::AmplifyUIBuilder::ExportComponentsResponse, "GET", "/export/app/{appId}/environment/{environmentName}/components", path_shape: "ExportComponentsRequest",
      errors: [InternalServerException, InvalidParameterException]

    # Creates a new form for an Amplify app.
    rest_operation create_form, "CreateForm", ::AWS::AmplifyUIBuilder::CreateFormRequest, ::AWS::AmplifyUIBuilder::CreateFormResponse, "POST", "/app/{appId}/environment/{environmentName}/forms", path_shape: "CreateFormRequest", decode: :response,
      body: (input.form_to_create.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InternalServerException, InvalidParameterException, ResourceConflictException, ServiceQuotaExceededException],
      idempotency_token: true

    # Returns an existing form for an Amplify app.
    rest_operation get_form, "GetForm", ::AWS::AmplifyUIBuilder::GetFormRequest, ::AWS::AmplifyUIBuilder::GetFormResponse, "GET", "/app/{appId}/environment/{environmentName}/forms/{id}", path_shape: "GetFormRequest", decode: :response,
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException]

    # Updates an existing form.
    rest_operation update_form, "UpdateForm", ::AWS::AmplifyUIBuilder::UpdateFormRequest, ::AWS::AmplifyUIBuilder::UpdateFormResponse, "PATCH", "/app/{appId}/environment/{environmentName}/forms/{id}", path_shape: "UpdateFormRequest", decode: :response,
      body: (input.updated_form.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InternalServerException, InvalidParameterException, ResourceConflictException],
      idempotency_token: true

    # Deletes a form from an Amplify app.
    rest_operation delete_form, "DeleteForm", ::AWS::AmplifyUIBuilder::DeleteFormRequest, nil, "DELETE", "/app/{appId}/environment/{environmentName}/forms/{id}", return_type: Nil, path_shape: "DeleteFormRequest",
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException]

    # Retrieves a list of forms for a specified Amplify app and backend
    # environment.
    rest_operation list_forms, "ListForms", ::AWS::AmplifyUIBuilder::ListFormsRequest, ::AWS::AmplifyUIBuilder::ListFormsResponse, "GET", "/app/{appId}/environment/{environmentName}/forms", path_shape: "ListFormsRequest",
      errors: [InternalServerException, InvalidParameterException]

    # Exports form configurations to code that is ready to integrate into an
    # Amplify app.
    rest_operation export_forms, "ExportForms", ::AWS::AmplifyUIBuilder::ExportFormsRequest, ::AWS::AmplifyUIBuilder::ExportFormsResponse, "GET", "/export/app/{appId}/environment/{environmentName}/forms", path_shape: "ExportFormsRequest",
      errors: [InternalServerException, InvalidParameterException]

    # Creates a theme to apply to the components in an Amplify app.
    rest_operation create_theme, "CreateTheme", ::AWS::AmplifyUIBuilder::CreateThemeRequest, ::AWS::AmplifyUIBuilder::CreateThemeResponse, "POST", "/app/{appId}/environment/{environmentName}/themes", path_shape: "CreateThemeRequest", decode: :response,
      body: (input.theme_to_create.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InternalServerException, InvalidParameterException, ResourceConflictException, ServiceQuotaExceededException],
      idempotency_token: true

    # Returns an existing theme for an Amplify app.
    rest_operation get_theme, "GetTheme", ::AWS::AmplifyUIBuilder::GetThemeRequest, ::AWS::AmplifyUIBuilder::GetThemeResponse, "GET", "/app/{appId}/environment/{environmentName}/themes/{id}", path_shape: "GetThemeRequest", decode: :response,
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException]

    # Updates an existing theme.
    rest_operation update_theme, "UpdateTheme", ::AWS::AmplifyUIBuilder::UpdateThemeRequest, ::AWS::AmplifyUIBuilder::UpdateThemeResponse, "PATCH", "/app/{appId}/environment/{environmentName}/themes/{id}", path_shape: "UpdateThemeRequest", decode: :response,
      body: (input.updated_theme.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [InternalServerException, InvalidParameterException, ResourceConflictException],
      idempotency_token: true

    # Deletes a theme from an Amplify app.
    rest_operation delete_theme, "DeleteTheme", ::AWS::AmplifyUIBuilder::DeleteThemeRequest, nil, "DELETE", "/app/{appId}/environment/{environmentName}/themes/{id}", return_type: Nil, path_shape: "DeleteThemeRequest",
      errors: [InternalServerException, InvalidParameterException, ResourceNotFoundException]

    # Retrieves a list of themes for a specified Amplify app and backend
    # environment.
    rest_operation list_themes, "ListThemes", ::AWS::AmplifyUIBuilder::ListThemesRequest, ::AWS::AmplifyUIBuilder::ListThemesResponse, "GET", "/app/{appId}/environment/{environmentName}/themes", path_shape: "ListThemesRequest",
      errors: [InternalServerException, InvalidParameterException]

    # Exports theme configurations to code that is ready to integrate into
    # an Amplify app.
    rest_operation export_themes, "ExportThemes", ::AWS::AmplifyUIBuilder::ExportThemesRequest, ::AWS::AmplifyUIBuilder::ExportThemesResponse, "GET", "/export/app/{appId}/environment/{environmentName}/themes", path_shape: "ExportThemesRequest",
      errors: [InternalServerException, InvalidParameterException]

    def list_codegen_jobs_pages(input : ListCodegenJobsRequest) : ::Iterator(ListCodegenJobsResponse)
      Paginators::ListCodegenJobs.new(self, input)
    end

    define_kwargs_overload(:list_codegen_jobs_pages, ListCodegenJobsRequest, ::Iterator(ListCodegenJobsResponse))

    def list_codegen_jobs_each_item(input : ListCodegenJobsRequest) : ::Iterator(CodegenJobSummary)
      list_codegen_jobs_pages(input).flat_map do |page|
        page.entities || ::Array(CodegenJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_codegen_jobs_each_item, ListCodegenJobsRequest, ::Iterator(CodegenJobSummary))

    def list_components_pages(input : ListComponentsRequest) : ::Iterator(ListComponentsResponse)
      Paginators::ListComponents.new(self, input)
    end

    define_kwargs_overload(:list_components_pages, ListComponentsRequest, ::Iterator(ListComponentsResponse))

    def list_components_each_item(input : ListComponentsRequest) : ::Iterator(ComponentSummary)
      list_components_pages(input).flat_map do |page|
        page.entities || ::Array(ComponentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_components_each_item, ListComponentsRequest, ::Iterator(ComponentSummary))

    def export_components_pages(input : ExportComponentsRequest) : ::Iterator(ExportComponentsResponse)
      Paginators::ExportComponents.new(self, input)
    end

    define_kwargs_overload(:export_components_pages, ExportComponentsRequest, ::Iterator(ExportComponentsResponse))

    def export_components_each_item(input : ExportComponentsRequest) : ::Iterator(Component)
      export_components_pages(input).flat_map do |page|
        page.entities || ::Array(Component?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:export_components_each_item, ExportComponentsRequest, ::Iterator(Component))

    def list_forms_pages(input : ListFormsRequest) : ::Iterator(ListFormsResponse)
      Paginators::ListForms.new(self, input)
    end

    define_kwargs_overload(:list_forms_pages, ListFormsRequest, ::Iterator(ListFormsResponse))

    def list_forms_each_item(input : ListFormsRequest) : ::Iterator(FormSummary)
      list_forms_pages(input).flat_map do |page|
        page.entities || ::Array(FormSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_forms_each_item, ListFormsRequest, ::Iterator(FormSummary))

    def export_forms_pages(input : ExportFormsRequest) : ::Iterator(ExportFormsResponse)
      Paginators::ExportForms.new(self, input)
    end

    define_kwargs_overload(:export_forms_pages, ExportFormsRequest, ::Iterator(ExportFormsResponse))

    def export_forms_each_item(input : ExportFormsRequest) : ::Iterator(Form)
      export_forms_pages(input).flat_map do |page|
        page.entities || ::Array(Form?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:export_forms_each_item, ExportFormsRequest, ::Iterator(Form))

    def list_themes_pages(input : ListThemesRequest) : ::Iterator(ListThemesResponse)
      Paginators::ListThemes.new(self, input)
    end

    define_kwargs_overload(:list_themes_pages, ListThemesRequest, ::Iterator(ListThemesResponse))

    def list_themes_each_item(input : ListThemesRequest) : ::Iterator(ThemeSummary)
      list_themes_pages(input).flat_map do |page|
        page.entities || ::Array(ThemeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_themes_each_item, ListThemesRequest, ::Iterator(ThemeSummary))

    def export_themes_pages(input : ExportThemesRequest) : ::Iterator(ExportThemesResponse)
      Paginators::ExportThemes.new(self, input)
    end

    define_kwargs_overload(:export_themes_pages, ExportThemesRequest, ::Iterator(ExportThemesResponse))

    def export_themes_each_item(input : ExportThemesRequest) : ::Iterator(Theme)
      export_themes_pages(input).flat_map do |page|
        page.entities || ::Array(Theme?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:export_themes_each_item, ExportThemesRequest, ::Iterator(Theme))
    OPERATIONS = {
      {name: :exchange_code_for_token, input: ExchangeCodeForTokenRequest, output: ExchangeCodeForTokenResponse, kind: :request},
      {name: :get_metadata, input: GetMetadataRequest, output: GetMetadataResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_metadata_flag, input: PutMetadataFlagRequest, output: Nil, kind: :request},
      {name: :refresh_token, input: RefreshTokenRequest, output: RefreshTokenResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :start_codegen_job, input: StartCodegenJobRequest, output: StartCodegenJobResponse, kind: :request},
      {name: :get_codegen_job, input: GetCodegenJobRequest, output: GetCodegenJobResponse, kind: :request},
      {name: :list_codegen_jobs, input: ListCodegenJobsRequest, output: ListCodegenJobsResponse, kind: :request},
      {name: :create_component, input: CreateComponentRequest, output: CreateComponentResponse, kind: :request},
      {name: :get_component, input: GetComponentRequest, output: GetComponentResponse, kind: :request},
      {name: :update_component, input: UpdateComponentRequest, output: UpdateComponentResponse, kind: :request},
      {name: :delete_component, input: DeleteComponentRequest, output: Nil, kind: :request},
      {name: :list_components, input: ListComponentsRequest, output: ListComponentsResponse, kind: :request},
      {name: :export_components, input: ExportComponentsRequest, output: ExportComponentsResponse, kind: :request},
      {name: :create_form, input: CreateFormRequest, output: CreateFormResponse, kind: :request},
      {name: :get_form, input: GetFormRequest, output: GetFormResponse, kind: :request},
      {name: :update_form, input: UpdateFormRequest, output: UpdateFormResponse, kind: :request},
      {name: :delete_form, input: DeleteFormRequest, output: Nil, kind: :request},
      {name: :list_forms, input: ListFormsRequest, output: ListFormsResponse, kind: :request},
      {name: :export_forms, input: ExportFormsRequest, output: ExportFormsResponse, kind: :request},
      {name: :create_theme, input: CreateThemeRequest, output: CreateThemeResponse, kind: :request},
      {name: :get_theme, input: GetThemeRequest, output: GetThemeResponse, kind: :request},
      {name: :update_theme, input: UpdateThemeRequest, output: UpdateThemeResponse, kind: :request},
      {name: :delete_theme, input: DeleteThemeRequest, output: Nil, kind: :request},
      {name: :list_themes, input: ListThemesRequest, output: ListThemesResponse, kind: :request},
      {name: :export_themes, input: ExportThemesRequest, output: ExportThemesResponse, kind: :request},
    }
  end
end
