require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SSO
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("portal.sso", config, signing_name: "awsssoportal", sdk_id: "SSO")
    end

    # Returns the STS short-term credentials for a given role name that is
    # assigned to the user.
    rest_operation get_role_credentials, "GetRoleCredentials", ::AWS::SSO::GetRoleCredentialsRequest, ::AWS::SSO::GetRoleCredentialsResponse, "GET", "/federation/credentials",
      errors: [InvalidRequestException, ResourceNotFoundException, TooManyRequestsException, UnauthorizedException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Lists all roles that are assigned to the user for a given AWS account.
    rest_operation list_account_roles, "ListAccountRoles", ::AWS::SSO::ListAccountRolesRequest, ::AWS::SSO::ListAccountRolesResponse, "GET", "/assignment/roles",
      errors: [InvalidRequestException, ResourceNotFoundException, TooManyRequestsException, UnauthorizedException],
      traits: {unsigned: true}

    # Lists all AWS accounts assigned to the user. These AWS accounts are
    # assigned by the administrator of the account. For more information,
    # see [Assign User
    # Access](https://docs.aws.amazon.com/singlesignon/latest/userguide/useraccess.html#assignusers)
    # in the *IAM Identity Center User Guide*. This operation returns a
    # paginated response.
    rest_operation list_accounts, "ListAccounts", ::AWS::SSO::ListAccountsRequest, ::AWS::SSO::ListAccountsResponse, "GET", "/assignment/accounts",
      errors: [InvalidRequestException, ResourceNotFoundException, TooManyRequestsException, UnauthorizedException],
      traits: {unsigned: true}

    # Removes the locally stored SSO tokens from the client-side cache and
    # sends an API call to the IAM Identity Center service to invalidate the
    # corresponding server-side IAM Identity Center sign in session.
    #
    # **Note:**
    #
    # If a user uses IAM Identity Center to access the AWS CLI, the user’s
    # IAM Identity Center sign in session is used to obtain an IAM session,
    # as specified in the corresponding IAM Identity Center permission set.
    # More specifically, IAM Identity Center assumes an IAM role in the
    # target account on behalf of the user, and the corresponding temporary
    # AWS credentials are returned to the client.
    #
    # After user logout, any existing IAM role sessions that were created by
    # using IAM Identity Center permission sets continue based on the
    # duration configured in the permission set. For more information, see
    # [User
    # authentications](https://docs.aws.amazon.com/singlesignon/latest/userguide/authconcept.html)
    # in the *IAM Identity Center User Guide*.
    rest_operation logout, "Logout", ::AWS::SSO::LogoutRequest, nil, "POST", "/logout", return_type: Nil,
      errors: [InvalidRequestException, TooManyRequestsException, UnauthorizedException],
      traits: {unsigned: true}

    def list_account_roles_pages(input : ListAccountRolesRequest) : ::Iterator(ListAccountRolesResponse)
      Paginators::ListAccountRoles.new(self, input)
    end

    define_kwargs_overload(:list_account_roles_pages, ListAccountRolesRequest, ::Iterator(ListAccountRolesResponse))

    def list_account_roles_each_item(input : ListAccountRolesRequest) : ::Iterator(RoleInfo)
      list_account_roles_pages(input).flat_map do |page|
        page.role_list || ::Array(RoleInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_roles_each_item, ListAccountRolesRequest, ::Iterator(RoleInfo))

    def list_accounts_pages(input : ListAccountsRequest) : ::Iterator(ListAccountsResponse)
      Paginators::ListAccounts.new(self, input)
    end

    define_kwargs_overload(:list_accounts_pages, ListAccountsRequest, ::Iterator(ListAccountsResponse))

    def list_accounts_each_item(input : ListAccountsRequest) : ::Iterator(AccountInfo)
      list_accounts_pages(input).flat_map do |page|
        page.account_list || ::Array(AccountInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accounts_each_item, ListAccountsRequest, ::Iterator(AccountInfo))
    OPERATIONS = {
      {name: :get_role_credentials, input: GetRoleCredentialsRequest, output: GetRoleCredentialsResponse, kind: :request},
      {name: :list_account_roles, input: ListAccountRolesRequest, output: ListAccountRolesResponse, kind: :request},
      {name: :list_accounts, input: ListAccountsRequest, output: ListAccountsResponse, kind: :request},
      {name: :logout, input: LogoutRequest, output: Nil, kind: :request},
    }
  end
end
