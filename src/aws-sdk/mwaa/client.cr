require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MWAA
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "airflow", sdk_id: "MWAA")
    end

    # Creates a CLI token for the Airflow CLI. To learn more, see [Creating
    # an Apache Airflow CLI
    # token](https://docs.aws.amazon.com/mwaa/latest/userguide/call-mwaa-apis-cli.html).
    rest_operation create_cli_token, "CreateCliToken", ::AWS::MWAA::CreateCliTokenRequest, ::AWS::MWAA::CreateCliTokenResponse, "POST", "/clitoken/{Name}", path_shape: "CreateCliTokenRequest",
      errors: [ResourceNotFoundException],
      traits: {response_contains_sensitive: true},
      host_prefix: "env."

    # Creates an Amazon Managed Workflows for Apache Airflow (Amazon MWAA)
    # environment.
    rest_operation create_environment, "CreateEnvironment", ::AWS::MWAA::CreateEnvironmentRequest, ::AWS::MWAA::CreateEnvironmentResponse, "PUT", "/environments/{Name}", path_shape: "CreateEnvironmentInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ServiceUnavailableException, ValidationException],
      host_prefix: "api."

    # Creates a web login token for the Airflow Web UI. To learn more, see
    # [Creating an Apache Airflow web login
    # token](https://docs.aws.amazon.com/mwaa/latest/userguide/call-mwaa-apis-web.html).
    rest_operation create_web_login_token, "CreateWebLoginToken", ::AWS::MWAA::CreateWebLoginTokenRequest, ::AWS::MWAA::CreateWebLoginTokenResponse, "POST", "/webtoken/{Name}", path_shape: "CreateWebLoginTokenRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "env."

    # Deletes an Amazon Managed Workflows for Apache Airflow (Amazon MWAA)
    # environment.
    rest_operation delete_environment, "DeleteEnvironment", ::AWS::MWAA::DeleteEnvironmentRequest, ::AWS::MWAA::DeleteEnvironmentResponse, "DELETE", "/environments/{Name}", path_shape: "DeleteEnvironmentInput",
      errors: [InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      host_prefix: "api."

    # Describes an Amazon Managed Workflows for Apache Airflow (MWAA)
    # environment.
    rest_operation get_environment, "GetEnvironment", ::AWS::MWAA::GetEnvironmentRequest, ::AWS::MWAA::GetEnvironmentResponse, "GET", "/environments/{Name}", path_shape: "GetEnvironmentInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api."

    # Invokes the Apache Airflow REST API on the webserver with the
    # specified inputs. To learn more, see [Using the Apache Airflow REST
    # API](https://docs.aws.amazon.com/mwaa/latest/userguide/access-mwaa-apache-airflow-rest-api.html)
    rest_operation invoke_rest_api, "InvokeRestApi", ::AWS::MWAA::InvokeRestApiRequest, ::AWS::MWAA::InvokeRestApiResponse, "POST", "/restapi/{Name}", path_shape: "InvokeRestApiRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, RestApiClientException, RestApiServerException, ValidationException],
      traits: {response_contains_sensitive: true},
      host_prefix: "env."

    # Lists the Amazon Managed Workflows for Apache Airflow (MWAA)
    # environments.
    rest_operation list_environments, "ListEnvironments", ::AWS::MWAA::ListEnvironmentsRequest, ::AWS::MWAA::ListEnvironmentsResponse, "GET", "/environments",
      errors: [InternalServerException, ValidationException],
      host_prefix: "api."

    # Lists the key-value tag pairs associated to the Amazon Managed
    # Workflows for Apache Airflow (MWAA) environment. For example,
    # `"Environment": "Staging"`.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MWAA::ListTagsForResourceRequest, ::AWS::MWAA::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      host_prefix: "api."

    # **Deprecated.** This API is for internal use and not meant for public
    # use, and is no longer available.
    #
    # **Internal only**. Publishes environment health metrics to Amazon
    # CloudWatch.
    @[Deprecated("This API is for internal use and not meant for public use, and is no longer available.")]
    rest_operation publish_metrics, "PublishMetrics", ::AWS::MWAA::PublishMetricsRequest, ::AWS::MWAA::PublishMetricsResponse, "POST", "/metrics/environments/{EnvironmentName}", path_shape: "PublishMetricsInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException],
      host_prefix: "ops."

    # Associates key-value tag pairs to your Amazon Managed Workflows for
    # Apache Airflow (MWAA) environment.
    rest_operation tag_resource, "TagResource", ::AWS::MWAA::TagResourceRequest, ::AWS::MWAA::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      host_prefix: "api."

    # Removes key-value tag pairs associated to your Amazon Managed
    # Workflows for Apache Airflow (MWAA) environment. For example,
    # `"Environment": "Staging"`.
    rest_operation untag_resource, "UntagResource", ::AWS::MWAA::UntagResourceRequest, ::AWS::MWAA::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      host_prefix: "api."

    # Updates an Amazon Managed Workflows for Apache Airflow (MWAA)
    # environment.
    rest_operation update_environment, "UpdateEnvironment", ::AWS::MWAA::UpdateEnvironmentRequest, ::AWS::MWAA::UpdateEnvironmentResponse, "PATCH", "/environments/{Name}", path_shape: "UpdateEnvironmentInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ValidationException],
      host_prefix: "api."

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(ListEnvironmentsResponse)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(ListEnvironmentsResponse))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(::String)
      list_environments_pages(input).flat_map do |page|
        page.environments || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :create_cli_token, input: CreateCliTokenRequest, output: CreateCliTokenResponse, kind: :request},
      {name: :create_environment, input: CreateEnvironmentRequest, output: CreateEnvironmentResponse, kind: :request},
      {name: :create_web_login_token, input: CreateWebLoginTokenRequest, output: CreateWebLoginTokenResponse, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: DeleteEnvironmentResponse, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: GetEnvironmentResponse, kind: :request},
      {name: :invoke_rest_api, input: InvokeRestApiRequest, output: InvokeRestApiResponse, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: ListEnvironmentsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :publish_metrics, input: PublishMetricsRequest, output: PublishMetricsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentRequest, output: UpdateEnvironmentResponse, kind: :request},
    }
  end
end
