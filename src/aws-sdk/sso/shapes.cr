require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SSO
  # Provides information about your AWS account.
  class AccountInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the AWS account that is assigned to the user.
    member account_id : ::String, "accountId"

    # The display name of the AWS account that is assigned to the user.
    member account_name : ::String, "accountName"

    # The email address of the AWS account that is assigned to the user.
    member email_address : ::String, "emailAddress"

    define_shape_methods
  end

  class GetRoleCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The friendly name of the role that is assigned to the user.
    member role_name : ::String, "roleName", ignore_serialize: true, required: true, http: {location: :query, wire: "role_name"}

    # **Required.**
    # The identifier for the AWS account that is assigned to the user.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :query, wire: "account_id"}

    # **Required.**
    # The token issued by the `CreateToken` API call. For more information,
    # see
    # [CreateToken](https://docs.aws.amazon.com/singlesignon/latest/OIDCAPIReference/API_CreateToken.html)
    # in the *IAM Identity Center OIDC API Reference Guide*.
    member access_token : ::String, "accessToken", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-sso_bearer_token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_name="
      @role_name.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRoleCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The credentials for the role that is assigned to the user.
    member role_credentials : AWS::SSO::RoleCredentials, "roleCredentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Indicates that a problem occurred with the input to the request. For
  # example, a required parameter might be missing or out of range.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  class ListAccountRolesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The page token from the previous response output when you request
    # subsequent pages.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # The number of items that clients can request per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_result"}

    # **Required.**
    # The token issued by the `CreateToken` API call. For more information,
    # see
    # [CreateToken](https://docs.aws.amazon.com/singlesignon/latest/OIDCAPIReference/API_CreateToken.html)
    # in the *IAM Identity Center OIDC API Reference Guide*.
    member access_token : ::String, "accessToken", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-sso_bearer_token"}

    # **Required.**
    # The identifier for the AWS account that is assigned to the user.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :query, wire: "account_id"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", access_token="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  class ListAccountRolesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The page token client that is used to retrieve the list of accounts.
    member next_token : ::String, "nextToken"

    # A paginated response with the list of roles and the next token if more
    # results are available.
    member role_list : ::Array(AWS::SSO::RoleInfo), "roleList"

    define_shape_methods
  end

  class ListAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (Optional) When requesting subsequent pages, this is the page token
    # from the previous response output.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # This is the number of items clients can request per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "max_result"}

    # **Required.**
    # The token issued by the `CreateToken` API call. For more information,
    # see
    # [CreateToken](https://docs.aws.amazon.com/singlesignon/latest/OIDCAPIReference/API_CreateToken.html)
    # in the *IAM Identity Center OIDC API Reference Guide*.
    member access_token : ::String, "accessToken", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-sso_bearer_token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The page token client that is used to retrieve the list of accounts.
    member next_token : ::String, "nextToken"

    # A paginated response with the list of account information and the next
    # token if more results are available.
    member account_list : ::Array(AWS::SSO::AccountInfo), "accountList"

    define_shape_methods
  end

  class LogoutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The token issued by the `CreateToken` API call. For more information,
    # see
    # [CreateToken](https://docs.aws.amazon.com/singlesignon/latest/OIDCAPIReference/API_CreateToken.html)
    # in the *IAM Identity Center OIDC API Reference Guide*.
    member access_token : ::String, "accessToken", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-sso_bearer_token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Provides information about the role credentials that are assigned to the
  # user.
  class RoleCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier used for the temporary security credentials. For more
    # information, see [Using Temporary Security Credentials to Request
    # Access to AWS
    # Resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_use-resources.html)
    # in the *AWS IAM User Guide*.
    member access_key_id : ::String, "accessKeyId"

    # The key that is used to sign the request. For more information, see
    # [Using Temporary Security Credentials to Request Access to AWS
    # Resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_use-resources.html)
    # in the *AWS IAM User Guide*.
    member secret_access_key : ::String, "secretAccessKey"

    # The token used for temporary credentials. For more information, see
    # [Using Temporary Security Credentials to Request Access to AWS
    # Resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_use-resources.html)
    # in the *AWS IAM User Guide*.
    member session_token : ::String, "sessionToken"

    # The date on which temporary security credentials expire.
    member expiration : ::Int64, "expiration", default: 0_i64

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      @access_key_id.inspect(io)
      io << ", secret_access_key="
      io << "[REDACTED]"
      io << ", session_token="
      io << "[REDACTED]"
      io << ", expiration="
      @expiration.inspect(io)
      io << ">"
    end
  end

  # Provides information about the role that is assigned to the user.
  class RoleInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The friendly name of the role that is assigned to the user.
    member role_name : ::String, "roleName"

    # The identifier of the AWS account assigned to the user.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Indicates that the request is being made too frequently and is more than
  # what the server can handle.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Indicates that the request is not authorized. This can happen due to an
  # invalid access token in the request.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end
end
