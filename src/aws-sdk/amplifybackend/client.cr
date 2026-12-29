require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AmplifyBackend
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("amplifybackend", config, sdk_id: "AmplifyBackend")
    end

    # This operation clones an existing backend.
    rest_operation clone_backend, "CloneBackend", ::AWS::AmplifyBackend::CloneBackendRequest, ::AWS::AmplifyBackend::CloneBackendResponse, "POST", "/backend/{AppId}/environments/{BackendEnvironmentName}/clone", path_shape: "CloneBackendRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # This operation creates a backend for an Amplify app. Backends are
    # automatically created at the time of app creation.
    rest_operation create_backend, "CreateBackend", ::AWS::AmplifyBackend::CreateBackendRequest, ::AWS::AmplifyBackend::CreateBackendResponse, "POST", "/backend",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Creates a new backend API resource.
    rest_operation create_backend_api, "CreateBackendAPI", ::AWS::AmplifyBackend::CreateBackendAPIRequest, ::AWS::AmplifyBackend::CreateBackendAPIResponse, "POST", "/backend/{AppId}/api", path_shape: "CreateBackendAPIRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Creates a new backend authentication resource.
    rest_operation create_backend_auth, "CreateBackendAuth", ::AWS::AmplifyBackend::CreateBackendAuthRequest, ::AWS::AmplifyBackend::CreateBackendAuthResponse, "POST", "/backend/{AppId}/auth", path_shape: "CreateBackendAuthRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Creates a config object for a backend.
    rest_operation create_backend_config, "CreateBackendConfig", ::AWS::AmplifyBackend::CreateBackendConfigRequest, ::AWS::AmplifyBackend::CreateBackendConfigResponse, "POST", "/backend/{AppId}/config", path_shape: "CreateBackendConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Creates a backend storage resource.
    rest_operation create_backend_storage, "CreateBackendStorage", ::AWS::AmplifyBackend::CreateBackendStorageRequest, ::AWS::AmplifyBackend::CreateBackendStorageResponse, "POST", "/backend/{AppId}/storage", path_shape: "CreateBackendStorageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Generates a one-time challenge code to authenticate a user into your
    # Amplify Admin UI.
    rest_operation create_token, "CreateToken", ::AWS::AmplifyBackend::CreateTokenRequest, ::AWS::AmplifyBackend::CreateTokenResponse, "POST", "/backend/{AppId}/challenge", path_shape: "CreateTokenRequest",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Removes an existing environment from your Amplify project.
    rest_operation delete_backend, "DeleteBackend", ::AWS::AmplifyBackend::DeleteBackendRequest, ::AWS::AmplifyBackend::DeleteBackendResponse, "POST", "/backend/{AppId}/environments/{BackendEnvironmentName}/remove", path_shape: "DeleteBackendRequest",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Deletes an existing backend API resource.
    rest_operation delete_backend_api, "DeleteBackendAPI", ::AWS::AmplifyBackend::DeleteBackendAPIRequest, ::AWS::AmplifyBackend::DeleteBackendAPIResponse, "POST", "/backend/{AppId}/api/{BackendEnvironmentName}/remove", path_shape: "DeleteBackendAPIRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Deletes an existing backend authentication resource.
    rest_operation delete_backend_auth, "DeleteBackendAuth", ::AWS::AmplifyBackend::DeleteBackendAuthRequest, ::AWS::AmplifyBackend::DeleteBackendAuthResponse, "POST", "/backend/{AppId}/auth/{BackendEnvironmentName}/remove", path_shape: "DeleteBackendAuthRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Removes the specified backend storage resource.
    rest_operation delete_backend_storage, "DeleteBackendStorage", ::AWS::AmplifyBackend::DeleteBackendStorageRequest, ::AWS::AmplifyBackend::DeleteBackendStorageResponse, "POST", "/backend/{AppId}/storage/{BackendEnvironmentName}/remove", path_shape: "DeleteBackendStorageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Deletes the challenge token based on the given appId and sessionId.
    rest_operation delete_token, "DeleteToken", ::AWS::AmplifyBackend::DeleteTokenRequest, ::AWS::AmplifyBackend::DeleteTokenResponse, "POST", "/backend/{AppId}/challenge/{SessionId}/remove", path_shape: "DeleteTokenRequest",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Generates a model schema for an existing backend API resource.
    rest_operation generate_backend_api_models, "GenerateBackendAPIModels", ::AWS::AmplifyBackend::GenerateBackendAPIModelsRequest, ::AWS::AmplifyBackend::GenerateBackendAPIModelsResponse, "POST", "/backend/{AppId}/api/{BackendEnvironmentName}/generateModels", path_shape: "GenerateBackendAPIModelsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Provides project-level details for your Amplify UI project.
    rest_operation get_backend, "GetBackend", ::AWS::AmplifyBackend::GetBackendRequest, ::AWS::AmplifyBackend::GetBackendResponse, "POST", "/backend/{AppId}/details", path_shape: "GetBackendRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Gets the details for a backend API.
    rest_operation get_backend_api, "GetBackendAPI", ::AWS::AmplifyBackend::GetBackendAPIRequest, ::AWS::AmplifyBackend::GetBackendAPIResponse, "POST", "/backend/{AppId}/api/{BackendEnvironmentName}/details", path_shape: "GetBackendAPIRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Gets a model introspection schema for an existing backend API
    # resource.
    rest_operation get_backend_api_models, "GetBackendAPIModels", ::AWS::AmplifyBackend::GetBackendAPIModelsRequest, ::AWS::AmplifyBackend::GetBackendAPIModelsResponse, "POST", "/backend/{AppId}/api/{BackendEnvironmentName}/getModels", path_shape: "GetBackendAPIModelsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Gets a backend auth details.
    rest_operation get_backend_auth, "GetBackendAuth", ::AWS::AmplifyBackend::GetBackendAuthRequest, ::AWS::AmplifyBackend::GetBackendAuthResponse, "POST", "/backend/{AppId}/auth/{BackendEnvironmentName}/details", path_shape: "GetBackendAuthRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Returns information about a specific job.
    rest_operation get_backend_job, "GetBackendJob", ::AWS::AmplifyBackend::GetBackendJobRequest, ::AWS::AmplifyBackend::GetBackendJobResponse, "GET", "/backend/{AppId}/job/{BackendEnvironmentName}/{JobId}", path_shape: "GetBackendJobRequest",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Gets details for a backend storage resource.
    rest_operation get_backend_storage, "GetBackendStorage", ::AWS::AmplifyBackend::GetBackendStorageRequest, ::AWS::AmplifyBackend::GetBackendStorageResponse, "POST", "/backend/{AppId}/storage/{BackendEnvironmentName}/details", path_shape: "GetBackendStorageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Gets the challenge token based on the given appId and sessionId.
    rest_operation get_token, "GetToken", ::AWS::AmplifyBackend::GetTokenRequest, ::AWS::AmplifyBackend::GetTokenResponse, "GET", "/backend/{AppId}/challenge/{SessionId}", path_shape: "GetTokenRequest",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Imports an existing backend authentication resource.
    rest_operation import_backend_auth, "ImportBackendAuth", ::AWS::AmplifyBackend::ImportBackendAuthRequest, ::AWS::AmplifyBackend::ImportBackendAuthResponse, "POST", "/backend/{AppId}/auth/{BackendEnvironmentName}/import", path_shape: "ImportBackendAuthRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Imports an existing backend storage resource.
    rest_operation import_backend_storage, "ImportBackendStorage", ::AWS::AmplifyBackend::ImportBackendStorageRequest, ::AWS::AmplifyBackend::ImportBackendStorageResponse, "POST", "/backend/{AppId}/storage/{BackendEnvironmentName}/import", path_shape: "ImportBackendStorageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Lists the jobs for the backend of an Amplify app.
    rest_operation list_backend_jobs, "ListBackendJobs", ::AWS::AmplifyBackend::ListBackendJobsRequest, ::AWS::AmplifyBackend::ListBackendJobsResponse, "POST", "/backend/{AppId}/job/{BackendEnvironmentName}", path_shape: "ListBackendJobsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # The list of S3 buckets in your account.
    rest_operation list_s3_buckets, "ListS3Buckets", ::AWS::AmplifyBackend::ListS3BucketsRequest, ::AWS::AmplifyBackend::ListS3BucketsResponse, "POST", "/s3Buckets",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Removes all backend environments from your Amplify project.
    rest_operation remove_all_backends, "RemoveAllBackends", ::AWS::AmplifyBackend::RemoveAllBackendsRequest, ::AWS::AmplifyBackend::RemoveAllBackendsResponse, "POST", "/backend/{AppId}/remove", path_shape: "RemoveAllBackendsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Removes the AWS resources required to access the Amplify Admin UI.
    rest_operation remove_backend_config, "RemoveBackendConfig", ::AWS::AmplifyBackend::RemoveBackendConfigRequest, ::AWS::AmplifyBackend::RemoveBackendConfigResponse, "POST", "/backend/{AppId}/config/remove", path_shape: "RemoveBackendConfigRequest",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Updates an existing backend API resource.
    rest_operation update_backend_api, "UpdateBackendAPI", ::AWS::AmplifyBackend::UpdateBackendAPIRequest, ::AWS::AmplifyBackend::UpdateBackendAPIResponse, "POST", "/backend/{AppId}/api/{BackendEnvironmentName}", path_shape: "UpdateBackendAPIRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Updates an existing backend authentication resource.
    rest_operation update_backend_auth, "UpdateBackendAuth", ::AWS::AmplifyBackend::UpdateBackendAuthRequest, ::AWS::AmplifyBackend::UpdateBackendAuthResponse, "POST", "/backend/{AppId}/auth/{BackendEnvironmentName}", path_shape: "UpdateBackendAuthRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Updates the AWS resources required to access the Amplify Admin UI.
    rest_operation update_backend_config, "UpdateBackendConfig", ::AWS::AmplifyBackend::UpdateBackendConfigRequest, ::AWS::AmplifyBackend::UpdateBackendConfigResponse, "POST", "/backend/{AppId}/config/update", path_shape: "UpdateBackendConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Updates a specific job.
    rest_operation update_backend_job, "UpdateBackendJob", ::AWS::AmplifyBackend::UpdateBackendJobRequest, ::AWS::AmplifyBackend::UpdateBackendJobResponse, "POST", "/backend/{AppId}/job/{BackendEnvironmentName}/{JobId}", path_shape: "UpdateBackendJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    # Updates an existing backend storage resource.
    rest_operation update_backend_storage, "UpdateBackendStorage", ::AWS::AmplifyBackend::UpdateBackendStorageRequest, ::AWS::AmplifyBackend::UpdateBackendStorageResponse, "POST", "/backend/{AppId}/storage/{BackendEnvironmentName}", path_shape: "UpdateBackendStorageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, GatewayTimeoutException, NotFoundException, TooManyRequestsException]

    OPERATIONS = {
      {name: :clone_backend, input: CloneBackendRequest, output: CloneBackendResponse, kind: :request},
      {name: :create_backend, input: CreateBackendRequest, output: CreateBackendResponse, kind: :request},
      {name: :create_backend_api, input: CreateBackendAPIRequest, output: CreateBackendAPIResponse, kind: :request},
      {name: :create_backend_auth, input: CreateBackendAuthRequest, output: CreateBackendAuthResponse, kind: :request},
      {name: :create_backend_config, input: CreateBackendConfigRequest, output: CreateBackendConfigResponse, kind: :request},
      {name: :create_backend_storage, input: CreateBackendStorageRequest, output: CreateBackendStorageResponse, kind: :request},
      {name: :create_token, input: CreateTokenRequest, output: CreateTokenResponse, kind: :request},
      {name: :delete_backend, input: DeleteBackendRequest, output: DeleteBackendResponse, kind: :request},
      {name: :delete_backend_api, input: DeleteBackendAPIRequest, output: DeleteBackendAPIResponse, kind: :request},
      {name: :delete_backend_auth, input: DeleteBackendAuthRequest, output: DeleteBackendAuthResponse, kind: :request},
      {name: :delete_backend_storage, input: DeleteBackendStorageRequest, output: DeleteBackendStorageResponse, kind: :request},
      {name: :delete_token, input: DeleteTokenRequest, output: DeleteTokenResponse, kind: :request},
      {name: :generate_backend_api_models, input: GenerateBackendAPIModelsRequest, output: GenerateBackendAPIModelsResponse, kind: :request},
      {name: :get_backend, input: GetBackendRequest, output: GetBackendResponse, kind: :request},
      {name: :get_backend_api, input: GetBackendAPIRequest, output: GetBackendAPIResponse, kind: :request},
      {name: :get_backend_api_models, input: GetBackendAPIModelsRequest, output: GetBackendAPIModelsResponse, kind: :request},
      {name: :get_backend_auth, input: GetBackendAuthRequest, output: GetBackendAuthResponse, kind: :request},
      {name: :get_backend_job, input: GetBackendJobRequest, output: GetBackendJobResponse, kind: :request},
      {name: :get_backend_storage, input: GetBackendStorageRequest, output: GetBackendStorageResponse, kind: :request},
      {name: :get_token, input: GetTokenRequest, output: GetTokenResponse, kind: :request},
      {name: :import_backend_auth, input: ImportBackendAuthRequest, output: ImportBackendAuthResponse, kind: :request},
      {name: :import_backend_storage, input: ImportBackendStorageRequest, output: ImportBackendStorageResponse, kind: :request},
      {name: :list_backend_jobs, input: ListBackendJobsRequest, output: ListBackendJobsResponse, kind: :request},
      {name: :list_s3_buckets, input: ListS3BucketsRequest, output: ListS3BucketsResponse, kind: :request},
      {name: :remove_all_backends, input: RemoveAllBackendsRequest, output: RemoveAllBackendsResponse, kind: :request},
      {name: :remove_backend_config, input: RemoveBackendConfigRequest, output: RemoveBackendConfigResponse, kind: :request},
      {name: :update_backend_api, input: UpdateBackendAPIRequest, output: UpdateBackendAPIResponse, kind: :request},
      {name: :update_backend_auth, input: UpdateBackendAuthRequest, output: UpdateBackendAuthResponse, kind: :request},
      {name: :update_backend_config, input: UpdateBackendConfigRequest, output: UpdateBackendConfigResponse, kind: :request},
      {name: :update_backend_job, input: UpdateBackendJobRequest, output: UpdateBackendJobResponse, kind: :request},
      {name: :update_backend_storage, input: UpdateBackendStorageRequest, output: UpdateBackendStorageResponse, kind: :request},
    }
  end
end
