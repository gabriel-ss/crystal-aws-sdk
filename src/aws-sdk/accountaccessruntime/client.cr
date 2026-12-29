require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AccountAccessRuntime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("account-access-runtime", config, sdk_id: "Account Access Runtime", bearer_only: true)
    end

    # Returns temporary Amazon Web Services credentials for a role that you
    # are entitled to assume within a tenant. You can use these credentials
    # for programmatic access with the CLI or an Amazon Web Services SDK. If
    # you aren't entitled to the role, the request fails with an
    # `AccessDeniedException` error.
    rest_operation get_role_credentials, "GetRoleCredentials", ::AWS::AccountAccessRuntime::GetRoleCredentialsRequest, ::AWS::AccountAccessRuntime::GetRoleCredentialsResponse, "GET", "/access/credentials",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns the roles that you are entitled to access within a tenant. The
    # results are paginated. Use a returned role with `GetRoleCredentials`
    # to obtain temporary credentials.
    rest_operation list_roles, "ListRoles", ::AWS::AccountAccessRuntime::ListRolesRequest, ::AWS::AccountAccessRuntime::ListRolesResponse, "GET", "/access",
      errors: [InternalServerException, ThrottlingException, UnauthorizedException, ValidationException]

    def list_roles_pages(input : ListRolesRequest) : ::Iterator(ListRolesResponse)
      Paginators::ListRoles.new(self, input)
    end

    define_kwargs_overload(:list_roles_pages, ListRolesRequest, ::Iterator(ListRolesResponse))

    def list_roles_each_item(input : ListRolesRequest) : ::Iterator(AccessDetails)
      list_roles_pages(input).flat_map do |page|
        page.roles || ::Array(AccessDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_roles_each_item, ListRolesRequest, ::Iterator(AccessDetails))
    OPERATIONS = {
      {name: :get_role_credentials, input: GetRoleCredentialsRequest, output: GetRoleCredentialsResponse, kind: :request},
      {name: :list_roles, input: ListRolesRequest, output: ListRolesResponse, kind: :request},
    }
  end
end
