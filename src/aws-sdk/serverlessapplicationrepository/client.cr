require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ServerlessApplicationRepository
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("serverlessrepo", config, sdk_id: "ServerlessApplicationRepository")
    end

    # Creates an application, optionally including an AWS SAM file to create
    # the first application version in the same call.
    rest_operation create_application, "CreateApplication", ::AWS::ServerlessApplicationRepository::CreateApplicationRequest, ::AWS::ServerlessApplicationRepository::CreateApplicationResponse, "POST", "/applications",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, TooManyRequestsException]

    # Creates an application version.
    rest_operation create_application_version, "CreateApplicationVersion", ::AWS::ServerlessApplicationRepository::CreateApplicationVersionRequest, ::AWS::ServerlessApplicationRepository::CreateApplicationVersionResponse, "PUT", "/applications/{ApplicationId}/versions/{SemanticVersion}", path_shape: "CreateApplicationVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, TooManyRequestsException]

    # Creates an AWS CloudFormation change set for the given application.
    rest_operation create_cloud_formation_change_set, "CreateCloudFormationChangeSet", ::AWS::ServerlessApplicationRepository::CreateCloudFormationChangeSetRequest, ::AWS::ServerlessApplicationRepository::CreateCloudFormationChangeSetResponse, "POST", "/applications/{ApplicationId}/changesets", path_shape: "CreateCloudFormationChangeSetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, TooManyRequestsException]

    # Creates an AWS CloudFormation template.
    rest_operation create_cloud_formation_template, "CreateCloudFormationTemplate", ::AWS::ServerlessApplicationRepository::CreateCloudFormationTemplateRequest, ::AWS::ServerlessApplicationRepository::CreateCloudFormationTemplateResponse, "POST", "/applications/{ApplicationId}/templates", path_shape: "CreateCloudFormationTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Deletes the specified application.
    rest_operation delete_application, "DeleteApplication", ::AWS::ServerlessApplicationRepository::DeleteApplicationRequest, nil, "DELETE", "/applications/{ApplicationId}", return_type: Nil, path_shape: "DeleteApplicationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the specified application.
    rest_operation get_application, "GetApplication", ::AWS::ServerlessApplicationRepository::GetApplicationRequest, ::AWS::ServerlessApplicationRepository::GetApplicationResponse, "GET", "/applications/{ApplicationId}", path_shape: "GetApplicationRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the policy for the application.
    rest_operation get_application_policy, "GetApplicationPolicy", ::AWS::ServerlessApplicationRepository::GetApplicationPolicyRequest, ::AWS::ServerlessApplicationRepository::GetApplicationPolicyResponse, "GET", "/applications/{ApplicationId}/policy", path_shape: "GetApplicationPolicyRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Gets the specified AWS CloudFormation template.
    rest_operation get_cloud_formation_template, "GetCloudFormationTemplate", ::AWS::ServerlessApplicationRepository::GetCloudFormationTemplateRequest, ::AWS::ServerlessApplicationRepository::GetCloudFormationTemplateResponse, "GET", "/applications/{ApplicationId}/templates/{TemplateId}", path_shape: "GetCloudFormationTemplateRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Retrieves the list of applications nested in the containing
    # application.
    rest_operation list_application_dependencies, "ListApplicationDependencies", ::AWS::ServerlessApplicationRepository::ListApplicationDependenciesRequest, ::AWS::ServerlessApplicationRepository::ListApplicationDependenciesResponse, "GET", "/applications/{ApplicationId}/dependencies", path_shape: "ListApplicationDependenciesRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Lists applications owned by the requester.
    rest_operation list_applications, "ListApplications", ::AWS::ServerlessApplicationRepository::ListApplicationsRequest, ::AWS::ServerlessApplicationRepository::ListApplicationsResponse, "GET", "/applications",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Lists versions for the specified application.
    rest_operation list_application_versions, "ListApplicationVersions", ::AWS::ServerlessApplicationRepository::ListApplicationVersionsRequest, ::AWS::ServerlessApplicationRepository::ListApplicationVersionsResponse, "GET", "/applications/{ApplicationId}/versions", path_shape: "ListApplicationVersionsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Sets the permission policy for an application. For the list of actions
    # supported for this operation, see [Application
    # Permissions](https://docs.aws.amazon.com/serverlessrepo/latest/devguide/access-control-resource-based.html#application-permissions)
    # .
    rest_operation put_application_policy, "PutApplicationPolicy", ::AWS::ServerlessApplicationRepository::PutApplicationPolicyRequest, ::AWS::ServerlessApplicationRepository::PutApplicationPolicyResponse, "PUT", "/applications/{ApplicationId}/policy", path_shape: "PutApplicationPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Unshares an application from an AWS Organization.
    #
    # This operation can be called only from the organization's master
    # account.
    rest_operation unshare_application, "UnshareApplication", ::AWS::ServerlessApplicationRepository::UnshareApplicationRequest, nil, "POST", "/applications/{ApplicationId}/unshare", return_type: Nil, path_shape: "UnshareApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    # Updates the specified application.
    rest_operation update_application, "UpdateApplication", ::AWS::ServerlessApplicationRepository::UpdateApplicationRequest, ::AWS::ServerlessApplicationRepository::UpdateApplicationResponse, "PATCH", "/applications/{ApplicationId}", path_shape: "UpdateApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException]

    def list_application_dependencies_pages(input : ListApplicationDependenciesRequest) : ::Iterator(ListApplicationDependenciesResponse)
      Paginators::ListApplicationDependencies.new(self, input)
    end

    define_kwargs_overload(:list_application_dependencies_pages, ListApplicationDependenciesRequest, ::Iterator(ListApplicationDependenciesResponse))

    def list_application_dependencies_each_item(input : ListApplicationDependenciesRequest) : ::Iterator(ApplicationDependencySummary)
      list_application_dependencies_pages(input).flat_map do |page|
        page.dependencies || ::Array(ApplicationDependencySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_dependencies_each_item, ListApplicationDependenciesRequest, ::Iterator(ApplicationDependencySummary))

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.applications || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_application_versions_pages(input : ListApplicationVersionsRequest) : ::Iterator(ListApplicationVersionsResponse)
      Paginators::ListApplicationVersions.new(self, input)
    end

    define_kwargs_overload(:list_application_versions_pages, ListApplicationVersionsRequest, ::Iterator(ListApplicationVersionsResponse))

    def list_application_versions_each_item(input : ListApplicationVersionsRequest) : ::Iterator(VersionSummary)
      list_application_versions_pages(input).flat_map do |page|
        page.versions || ::Array(VersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_versions_each_item, ListApplicationVersionsRequest, ::Iterator(VersionSummary))
    OPERATIONS = {
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_application_version, input: CreateApplicationVersionRequest, output: CreateApplicationVersionResponse, kind: :request},
      {name: :create_cloud_formation_change_set, input: CreateCloudFormationChangeSetRequest, output: CreateCloudFormationChangeSetResponse, kind: :request},
      {name: :create_cloud_formation_template, input: CreateCloudFormationTemplateRequest, output: CreateCloudFormationTemplateResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: Nil, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :get_application_policy, input: GetApplicationPolicyRequest, output: GetApplicationPolicyResponse, kind: :request},
      {name: :get_cloud_formation_template, input: GetCloudFormationTemplateRequest, output: GetCloudFormationTemplateResponse, kind: :request},
      {name: :list_application_dependencies, input: ListApplicationDependenciesRequest, output: ListApplicationDependenciesResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_application_versions, input: ListApplicationVersionsRequest, output: ListApplicationVersionsResponse, kind: :request},
      {name: :put_application_policy, input: PutApplicationPolicyRequest, output: PutApplicationPolicyResponse, kind: :request},
      {name: :unshare_application, input: UnshareApplicationRequest, output: Nil, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
    }
  end
end
