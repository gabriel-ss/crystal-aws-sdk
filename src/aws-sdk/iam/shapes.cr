require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IAM
  class AcceptDelegationRequestRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the delegation request to accept.
    member delegation_request_id : ::String, "DelegationRequestId", required: true,
      query: {key: "DelegationRequestId", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::AccessAdvisorUsageGranularityType, AccessAdvisorUsageGranularityType,
    {ServiceLevel, "SERVICE_LEVEL", ""},
    {ActionLevel, "ACTION_LEVEL", ""},
  )

  # An object that contains details about when a principal in the reported
  # Organizations entity last attempted to access an Amazon Web Services
  # service. A principal can be an IAM user, an IAM role, or the Amazon Web
  # Services account root user within the reported Organizations entity.
  #
  # This data type is a response element in the
  # [GetOrganizationsAccessReport](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetOrganizationsAccessReport.html)
  # operation.
  class AccessDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the service in which access was attempted.
    member service_name : ::String, "ServiceName", required: true,
      xml_read: {name: "ServiceName", kind: :read_text}

    # **Required.**
    # The namespace of the service in which access was attempted.
    #
    # To learn the service namespace of a service, see [Actions, resources,
    # and condition keys for Amazon Web Services
    # services](https://docs.aws.amazon.com/service-authorization/latest/reference/reference_policies_actions-resources-contextkeys.html)
    # in the *Service Authorization Reference*. Choose the name of the
    # service to view details for that service. In the first paragraph, find
    # the service prefix. For example, `(service prefix: a4b)`. For more
    # information about service namespaces, see [Amazon Web Services service
    # namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#genref-aws-service-namespaces)
    # in the *Amazon Web Services General Reference*.
    member service_namespace : ::String, "ServiceNamespace", required: true,
      xml_read: {name: "ServiceNamespace", kind: :read_text}

    # The Region where the last service access attempt occurred.
    #
    # This field is null if no principals in the reported Organizations
    # entity attempted to access the service within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    member region : ::String, "Region",
      xml_read: {name: "Region", kind: :read_text}

    # The path of the Organizations entity (root, organizational unit, or
    # account) from which an authenticated principal last attempted to
    # access the service. Amazon Web Services does not report
    # unauthenticated requests.
    #
    # This field is null if no principals (IAM users, IAM roles, or root
    # user) in the reported Organizations entity attempted to access the
    # service within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    member entity_path : ::String, "EntityPath",
      xml_read: {name: "EntityPath", kind: :read_text}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when an authenticated
    # principal most recently attempted to access the service. Amazon Web
    # Services does not report unauthenticated requests.
    #
    # This field is null if no principals in the reported Organizations
    # entity attempted to access the service within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    member last_authenticated_time : ::Time, "LastAuthenticatedTime",
      xml_read: {name: "LastAuthenticatedTime", kind: :read_time}

    # The number of accounts with authenticated principals (root user, IAM
    # users, and IAM roles) that attempted to access the service in the
    # tracking period.
    member total_authenticated_entities : ::Int32, "TotalAuthenticatedEntities",
      xml_read: {name: "TotalAuthenticatedEntities", kind: :read_i32}

    define_shape_methods
  end

  # Contains information about an Amazon Web Services access key.
  #
  # This data type is used as a response element in the
  # [CreateAccessKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateAccessKey.html)
  # and
  # [ListAccessKeys](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAccessKeys.html)
  # operations.
  #
  # **Note:**
  #
  # The `SecretAccessKey` value is returned only in response to
  # [CreateAccessKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateAccessKey.html).
  # You can get a secret access key only when you first create an access
  # key; you cannot recover the secret access key later. If you lose a
  # secret access key, you must create a new access key.
  class AccessKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the IAM user that the access key is associated with.
    member user_name : ::String, "UserName", required: true,
      xml_read: {name: "UserName", kind: :read_text}

    # **Required.**
    # The ID for this access key.
    member access_key_id : ::String, "AccessKeyId", required: true,
      xml_read: {name: "AccessKeyId", kind: :read_text}

    # **Required.**
    # The status of the access key. `Active` means that the key is valid for
    # API calls, while `Inactive` means it is not.
    member status : (AWS::IAM::StatusType | ::String), "Status", required: true,
      xml_read: {name: "Status", kind: :enum}

    # **Required.**
    # The secret key used to sign requests.
    member secret_access_key : ::String, "SecretAccessKey", required: true,
      xml_read: {name: "SecretAccessKey", kind: :read_text}

    # The date when the access key was created.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      @user_name.inspect(io)
      io << ", access_key_id="
      @access_key_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", secret_access_key="
      io << "[REDACTED]"
      io << ", create_date="
      @create_date.inspect(io)
      io << ">"
    end
  end

  # Contains information about the last time an Amazon Web Services access
  # key was used since IAM began tracking this information on April 22,
  # 2015.
  #
  # This data type is used as a response element in the
  # [GetAccessKeyLastUsed](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccessKeyLastUsed.html)
  # operation.
  class AccessKeyLastUsed
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the Amazon Web Services service with which this access key
    # was most recently used. The value of this field is "N/A" in the
    # following situations:
    #
    # - The user does not have an access key.
    # - An access key exists but has not been used since IAM started
    #   tracking this information.
    # - There is no sign-in data associated with the user.
    member service_name : ::String, "ServiceName", required: true,
      xml_read: {name: "ServiceName", kind: :read_text}

    # **Required.**
    # The Amazon Web Services Region where this access key was most recently
    # used. The value for this field is "N/A" in the following situations:
    #
    # - The user does not have an access key.
    # - An access key exists but has not been used since IAM began tracking
    #   this information.
    # - There is no sign-in data associated with the user.
    #
    # For more information about Amazon Web Services Regions, see [Regions
    # and
    # endpoints](https://docs.aws.amazon.com/general/latest/gr/rande.html)
    # in the Amazon Web Services General Reference.
    member region : ::String, "Region", required: true,
      xml_read: {name: "Region", kind: :read_text}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the access key was most
    # recently used. This field is null in the following situations:
    #
    # - The user does not have an access key.
    # - An access key exists but has not been used since IAM began tracking
    #   this information.
    # - There is no sign-in data associated with the user.
    member last_used_date : ::Time, "LastUsedDate",
      xml_read: {name: "LastUsedDate", kind: :read_time}

    define_shape_methods
  end

  # Contains information about an Amazon Web Services access key, without
  # its secret key.
  #
  # This data type is used as a response element in the
  # [ListAccessKeys](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAccessKeys.html)
  # operation.
  class AccessKeyMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the IAM user that the key is associated with.
    member user_name : ::String, "UserName",
      xml_read: {name: "UserName", kind: :read_text}

    # The ID for this access key.
    member access_key_id : ::String, "AccessKeyId",
      xml_read: {name: "AccessKeyId", kind: :read_text}

    # The status of the access key. `Active` means that the key is valid for
    # API calls; `Inactive` means it is not.
    member status : (AWS::IAM::StatusType | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The date when the access key was created.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    define_shape_methods
  end

  # The request was rejected because the account making the request is not
  # the management account or delegated administrator account for
  # [centralized root
  # access](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_root-user.html#id_root-user-access-management).
  class AccountNotManagementOrDelegatedAdministratorException < ServiceError
    query_error
  end

  class AcquireRoleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the role template to create the role
    # from.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member template_arn : ::String, "TemplateArn", required: true,
      query: {key: "TemplateArn", kind: :scalar}

    # The minor version of the role template to use. If you do not specify a
    # minor version, the service uses the template's default minor version.
    member template_minor_version : ::Int32, "TemplateMinorVersion",
      query: {key: "TemplateMinorVersion", kind: :scalar}

    # A map of values to substitute for the parameters that are defined in
    # the role template version. Each key is a parameter name from the
    # template, and each value is a structure that contains the replacement
    # values for that parameter.
    member replacement_values : ::Hash(::String, AWS::IAM::ReplacementValueEntry), "ReplacementValues",
      query: {key: "ReplacementValues", kind: :map}

    define_shape_methods
  end

  class AcquireRoleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure that contains details about the IAM role that
    # `AcquireRole` created or returned.
    member role : AWS::IAM::Role, "Role", required: true,
      xml_read: {name: "Role", kind: :struct}

    define_shape_methods
  end

  class AddClientIDToOpenIDConnectProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM OpenID Connect (OIDC)
    # provider resource to add the client ID to. You can get a list of OIDC
    # provider ARNs by using the
    # [ListOpenIDConnectProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListOpenIDConnectProviders.html)
    # operation.
    member open_id_connect_provider_arn : ::String, "OpenIDConnectProviderArn", required: true,
      query: {key: "OpenIDConnectProviderArn", kind: :scalar}

    # **Required.**
    # The client ID (also known as audience) to add to the IAM OpenID
    # Connect provider resource.
    member client_id : ::String, "ClientID", required: true,
      query: {key: "ClientID", kind: :scalar}

    define_shape_methods
  end

  class AddRoleToInstanceProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the instance profile to update.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member instance_profile_name : ::String, "InstanceProfileName", required: true,
      query: {key: "InstanceProfileName", kind: :scalar}

    # **Required.**
    # The name of the role to add.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    define_shape_methods
  end

  class AddUserToGroupRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the group to update.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # **Required.**
    # The name of the user to add.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    define_shape_methods
  end

  class AssociateDelegationRequestRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the delegation request to associate.
    member delegation_request_id : ::String, "DelegationRequestId", required: true,
      query: {key: "DelegationRequestId", kind: :scalar}

    define_shape_methods
  end

  class AttachGroupPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the group to attach the policy
    # to.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy you want to attach.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    define_shape_methods
  end

  class AttachRolePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the role to attach the policy to.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy you want to attach.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    define_shape_methods
  end

  class AttachUserPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the IAM user to attach the policy
    # to.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy you want to attach.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    define_shape_methods
  end

  # Contains information about an attached permissions boundary.
  #
  # An attached permissions boundary is a managed policy that has been
  # attached to a user or role to set the permissions boundary.
  #
  # For more information about permissions boundaries, see [Permissions
  # boundaries for IAM
  # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
  # in the *IAM User Guide*.
  class AttachedPermissionsBoundary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The permissions boundary usage type that indicates what type of IAM
    # resource is used as the permissions boundary for an entity. This data
    # type can only have a value of `Policy`.
    member permissions_boundary_type : (AWS::IAM::PermissionsBoundaryAttachmentType | ::String), "PermissionsBoundaryType",
      xml_read: {name: "PermissionsBoundaryType", kind: :enum}

    # The ARN of the policy used to set the permissions boundary for the
    # user or role.
    member permissions_boundary_arn : ::String, "PermissionsBoundaryArn",
      xml_read: {name: "PermissionsBoundaryArn", kind: :read_text}

    define_shape_methods
  end

  # Contains information about an attached policy.
  #
  # An attached policy is a managed policy that has been attached to a user,
  # group, or role. This data type is used as a response element in the
  # [ListAttachedGroupPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAttachedGroupPolicies.html),
  # [ListAttachedRolePolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAttachedRolePolicies.html),
  # [ListAttachedUserPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAttachedUserPolicies.html),
  # and
  # [GetAccountAuthorizationDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountAuthorizationDetails.html)
  # operations.
  #
  # For more information about managed policies, refer to [Managed policies
  # and inline
  # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
  # in the *IAM User Guide*.
  class AttachedPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The friendly name of the attached policy.
    member policy_name : ::String, "PolicyName",
      xml_read: {name: "PolicyName", kind: :read_text}

    member policy_arn : ::String, "PolicyArn",
      xml_read: {name: "PolicyArn", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::AttachmentType, AttachmentType,
    {User, "user", ""},
    {Group, "group", ""},
    {Role, "role", ""},
  )

  # The request was rejected because the account making the request is not
  # the management account for the organization.
  class CallerIsNotManagementAccountException < ServiceError
    query_error
  end

  class ChangePasswordRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The IAM user's current password.
    member old_password : ::String, "OldPassword", required: true,
      query: {key: "OldPassword", kind: :scalar}

    # **Required.**
    # The new password. The new password must conform to the Amazon Web
    # Services account's password policy, if one exists.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter is a string of characters. That string can
    # include almost any printable ASCII character from the space (`\u0020`)
    # through the end of the ASCII character range (`\u00FF`). You can also
    # include the tab (`\u0009`), line feed (`\u000A`), and carriage return
    # (`\u000D`) characters. Any of these characters are valid in a
    # password. However, many tools, such as the Amazon Web Services
    # Management Console, might restrict the ability to type certain
    # characters because they have special meaning within that tool.
    member new_password : ::String, "NewPassword", required: true,
      query: {key: "NewPassword", kind: :scalar}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " old_password="
      io << "[REDACTED]"
      io << ", new_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request was rejected because multiple requests to change this object
  # were submitted simultaneously. Wait a few minutes and submit your
  # request again.
  class ConcurrentModificationException < ServiceError
    query_error
  end

  # Contains information about a condition context key. It includes the name
  # of the key and specifies the value (or values, if the context key
  # supports multiple values) to use in the simulation. This information is
  # used when evaluating the `Condition` elements of the input policies.
  #
  # This data type is used as an input parameter to
  # [SimulateCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SimulateCustomPolicy.html)
  # and
  # [SimulatePrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SimulatePrincipalPolicy.html).
  class ContextEntry
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The full name of a condition context key, including the service
    # prefix. For example, `aws:SourceIp` or `s3:VersionId`.
    member context_key_name : ::String, "ContextKeyName",
      query: {key: "ContextKeyName", kind: :scalar}

    # The value (or values, if the condition context key supports multiple
    # values) to provide to the simulation when the key is referenced by a
    # `Condition` element in an input policy.
    member context_key_values : ::Array(::String), "ContextKeyValues",
      query: {key: "ContextKeyValues", kind: :list}

    # The data type of the value (or values) specified in the
    # `ContextKeyValues` parameter.
    member context_key_type : (AWS::IAM::ContextKeyTypeEnum | ::String), "ContextKeyType",
      query: {key: "ContextKeyType", kind: :scalar}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::ContextKeyTypeEnum, ContextKeyTypeEnum,
    {String, "string", ""},
    {StringList, "stringList", ""},
    {Numeric, "numeric", ""},
    {NumericList, "numericList", ""},
    {Boolean, "boolean", ""},
    {BooleanList, "booleanList", ""},
    {Ip, "ip", ""},
    {IpList, "ipList", ""},
    {Binary, "binary", ""},
    {BinaryList, "binaryList", ""},
    {Date, "date", ""},
    {DateList, "dateList", ""},
  )

  # Contains the trusted identity propagation context provider configuration
  # for a SAML or OpenID Connect (OIDC) identity provider. The context
  # provider defines how the subject is derived and how keys from the
  # external identity provider's assertion or token are mapped into trusted
  # context keys.
  #
  # This data type is used as a request parameter in the
  # [CreateOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateOpenIDConnectProvider.html),
  # [UpdateOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateOpenIDConnectProvider.html),
  # [CreateSAMLProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateSAMLProvider.html),
  # and
  # [UpdateSAMLProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateSAMLProvider.html)
  # operations, and as a response element in the
  # [GetOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetOpenIDConnectProvider.html)
  # and
  # [GetSAMLProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetSAMLProvider.html)
  # operations.
  class ContextProvider
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The source key that is used to derive the subject for the injected
    # trusted context. This value identifies the claim or attribute in the
    # external identity provider's assertion or token that supplies the
    # subject.
    #
    # The key can contain only ASCII letters (A-Z, a-z), numbers (0-9),
    # single spaces, and the following characters: `_ . : / = + - @ #`. It
    # can't start or end with a space or contain two spaces in a row.
    member subject_source_key : ::String, "SubjectSourceKey", required: true,
      query: {key: "SubjectSourceKey", kind: :scalar},
      xml_read: {name: "SubjectSourceKey", kind: :read_text}

    # A list of source-to-target key mappings that define how keys from the
    # external identity provider's assertion or token are mapped into
    # trusted context keys. You can specify from 0 to 10 mappings.
    member key_definition_list : ::Array(AWS::IAM::ContextProviderKeyDefinition), "KeyDefinitionList",
      query: {key: "KeyDefinitionList", kind: :list},
      xml_read: {name: "KeyDefinitionList", kind: :list, elem: :struct}

    # A static value for the subject type, such as `user` or `workload`.
    #
    # This parameter is optional and is mutually exclusive with
    # `SubjectTypeSourceKey`. Specify either `SubjectTypeValue` or
    # `SubjectTypeSourceKey`, but not both.
    member subject_type_value : ::String, "SubjectTypeValue",
      query: {key: "SubjectTypeValue", kind: :scalar},
      xml_read: {name: "SubjectTypeValue", kind: :read_text}

    # The source key that supplies the subject type from the external
    # identity provider's assertion or token.
    #
    # The key can contain only ASCII letters (A-Z, a-z), numbers (0-9),
    # single spaces, and the following characters: `_ . : / = + - @ #`. It
    # can't start or end with a space or contain two spaces in a row.
    #
    # This parameter is mutually exclusive with `SubjectTypeValue`. Specify
    # either `SubjectTypeSourceKey` or `SubjectTypeValue`, but not both.
    member subject_type_source_key : ::String, "SubjectTypeSourceKey",
      query: {key: "SubjectTypeSourceKey", kind: :scalar},
      xml_read: {name: "SubjectTypeSourceKey", kind: :read_text}

    define_shape_methods
  end

  # Defines a single mapping from a source key in the external identity
  # provider's assertion or token to a target trusted context key.
  #
  # This data type is used as a member of the
  # [ContextProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ContextProvider.html)
  # data type.
  class ContextProviderKeyDefinition
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The key in the external identity provider's assertion or token to read
    # the value from.
    #
    # The key can contain only ASCII letters (A-Z, a-z), numbers (0-9),
    # single spaces, and the following characters: `_ . : / = + - @ #`. It
    # can't start or end with a space or contain two spaces in a row.
    member source_key : ::String, "SourceKey", required: true,
      query: {key: "SourceKey", kind: :scalar},
      xml_read: {name: "SourceKey", kind: :read_text}

    # The trusted context key to map the source value into.
    #
    # The key can contain only ASCII letters (A-Z, a-z), numbers (0-9),
    # single spaces, and the following characters: `_ . : / = + - @ #`. It
    # can't start or end with a space or contain two spaces in a row.
    member target_key : ::String, "TargetKey",
      query: {key: "TargetKey", kind: :scalar},
      xml_read: {name: "TargetKey", kind: :read_text}

    define_shape_methods
  end

  class CreateAccessKeyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the IAM user that the new key will belong to.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreateAccessKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateAccessKey.html)
  # request.
  class CreateAccessKeyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure with details about the access key.
    member access_key : AWS::IAM::AccessKey, "AccessKey", required: true,
      xml_read: {name: "AccessKey", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAccountAliasRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The account alias to create.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of lowercase letters, digits, and dashes. You cannot start
    # or finish with a dash, nor can you have two dashes in a row.
    member account_alias : ::String, "AccountAlias", required: true,
      query: {key: "AccountAlias", kind: :scalar}

    define_shape_methods
  end

  class CreateDelegationRequestRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The Amazon Web Services account ID this delegation request is targeted
    # to.
    #
    # If the account ID is not known, this parameter can be omitted,
    # resulting in a request that can be associated by any account. If the
    # account ID passed, then the created delegation request can only be
    # associated with an identity of that target account.
    member owner_account_id : ::String, "OwnerAccountId",
      query: {key: "OwnerAccountId", kind: :scalar}

    # **Required.**
    # A description of the delegation request.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    # **Required.**
    # The permissions to be delegated in this delegation request.
    member permissions : AWS::IAM::DelegationPermission, "Permissions", required: true,
      query: {key: "Permissions", kind: :nested}

    # A message explaining the reason for the delegation request.
    #
    # Requesters can utilize this field to add a custom note to the
    # delegation request. This field is different from the description such
    # that this is to be utilized for a custom messaging on a case-by-case
    # basis.
    #
    # For example, if the current delegation request is in response to a
    # previous request being rejected, this explanation can be added to the
    # request via this field.
    member request_message : ::String, "RequestMessage",
      query: {key: "RequestMessage", kind: :scalar}

    # **Required.**
    # The workflow ID associated with the requestor.
    #
    # This is the unique identifier on the partner side that can be used to
    # track the progress of the request.
    #
    # IAM maintains a uniqueness check on this workflow id for each request
    # - if a workflow id for an existing request is passed, this API call
    # will fail.
    member requestor_workflow_id : ::String, "RequestorWorkflowId", required: true,
      query: {key: "RequestorWorkflowId", kind: :scalar}

    # The URL to redirect to after the delegation request is processed.
    #
    # This URL is used by the IAM console to show a link to the customer to
    # re-load the partner workflow.
    member redirect_url : ::String, "RedirectUrl",
      query: {key: "RedirectUrl", kind: :scalar}

    # **Required.**
    # The notification channel for updates about the delegation request.
    #
    # At this time,only SNS topic ARNs are accepted for notification. This
    # topic ARN must have a resource policy granting `SNS:Publish`
    # permission to the IAM service principal (`iam.amazonaws.com`). See
    # [partner onboarding
    # documentation](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies-temporary-delegation-partner-guide.html)
    # for more details.
    member notification_channel : ::String, "NotificationChannel", required: true,
      query: {key: "NotificationChannel", kind: :scalar}

    # **Required.**
    # The duration for which the delegated session should remain active, in
    # seconds.
    #
    # The active time window for the session starts when the customer calls
    # the
    # [SendDelegationToken](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SendDelegationToken.html)
    # API.
    member session_duration : ::Int32, "SessionDuration", required: true,
      query: {key: "SessionDuration", kind: :scalar}

    # Specifies whether the delegation token should only be sent by the
    # owner.
    #
    # This flag prevents any party other than the owner from calling
    # `SendDelegationToken` API for this delegation request. This behavior
    # becomes useful when the delegation request owner needs to be present
    # for subsequent partner interactions, but the delegation request was
    # sent to a more privileged user for approval due to the owner lacking
    # sufficient delegation permissions.
    member only_send_by_owner : ::Bool, "OnlySendByOwner",
      query: {key: "OnlySendByOwner", kind: :scalar}

    define_shape_methods
  end

  class CreateDelegationRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A deep link URL to the Amazon Web Services Management Console for
    # managing the delegation request.
    #
    # For a console based workflow, partners should redirect the customer to
    # this URL. If the customer is not logged in to any Amazon Web Services
    # account, the Amazon Web Services workflow will automatically direct
    # the customer to log in and then display the delegation request
    # approval page.
    member console_deep_link : ::String, "ConsoleDeepLink",
      xml_read: {name: "ConsoleDeepLink", kind: :read_text}

    # The unique identifier for the created delegation request.
    member delegation_request_id : ::String, "DelegationRequestId",
      xml_read: {name: "DelegationRequestId", kind: :read_text}

    define_shape_methods
  end

  class CreateGroupRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The path to the group. For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/).
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member path : ::String, "Path",
      query: {key: "Path", kind: :scalar}

    # **Required.**
    # The name of the group to create. Do not include the path in this
    # value.
    #
    # IAM user, group, role, and policy names must be unique within the
    # account. Names are not distinguished by case. For example, you cannot
    # create resources named both "MyResource" and "myresource".
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreateGroup](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateGroup.html)
  # request.
  class CreateGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure containing details about the new group.
    member group : AWS::IAM::Group, "Group", required: true,
      xml_read: {name: "Group", kind: :struct}

    define_shape_methods
  end

  class CreateInstanceProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the instance profile to create.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member instance_profile_name : ::String, "InstanceProfileName", required: true,
      query: {key: "InstanceProfileName", kind: :scalar}

    # The path to the instance profile. For more information about paths,
    # see [IAM
    # Identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/).
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member path : ::String, "Path",
      query: {key: "Path", kind: :scalar}

    # A list of tags that you want to attach to the newly created IAM
    # instance profile. Each tag consists of a key name and an associated
    # value. For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the resource is not
    # created.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreateInstanceProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateInstanceProfile.html)
  # request.
  class CreateInstanceProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure containing details about the new instance profile.
    member instance_profile : AWS::IAM::InstanceProfile, "InstanceProfile", required: true,
      xml_read: {name: "InstanceProfile", kind: :struct}

    define_shape_methods
  end

  class CreateLoginProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the IAM user to create a password for. The user must
    # already exist.
    #
    # This parameter is optional. If no user name is included, it defaults
    # to the principal making the request. When you make this request with
    # root user credentials, you must use an
    # [AssumeRoot](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRoot.html)
    # session to omit the user name.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # The new password for the user.
    #
    # This parameter must be omitted when you make the request with an
    # [AssumeRoot](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRoot.html)
    # session. It is required in all other cases.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) that is used to
    # validate this parameter is a string of characters. That string can
    # include almost any printable ASCII character from the space (`\u0020`)
    # through the end of the ASCII character range (`\u00FF`). You can also
    # include the tab (`\u0009`), line feed (`\u000A`), and carriage return
    # (`\u000D`) characters. Any of these characters are valid in a
    # password. However, many tools, such as the Amazon Web Services
    # Management Console, might restrict the ability to type certain
    # characters because they have special meaning within that tool.
    member password : ::String, "Password",
      query: {key: "Password", kind: :scalar}

    # Specifies whether the user is required to set a new password on next
    # sign-in.
    member password_reset_required : ::Bool, "PasswordResetRequired",
      query: {key: "PasswordResetRequired", kind: :scalar}

    # The maximum duration (in seconds) of an Amazon Web Services Sign-In
    # session that uses this login profile, which is the IAM user's user
    # name and password. This setting can have a value from 1 hour (3600
    # seconds) to 90 days (7776000 seconds), inclusive. If you do not
    # specify a value, the setting remains unset and the existing sign-in
    # session behavior applies.
    #
    # This setting applies only to sessions created through OAuth-based
    # flows (`signin:CreateOAuth2Token`). It does not affect Amazon Web
    # Services Management Console browser sessions or traditional STS
    # sessions.
    #
    # **Note:**
    #
    # This setting is not supported for the root user.
    member max_signin_session_duration : ::Int32, "MaxSigninSessionDuration",
      query: {key: "MaxSigninSessionDuration", kind: :scalar}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      @user_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", password_reset_required="
      @password_reset_required.inspect(io)
      io << ", max_signin_session_duration="
      @max_signin_session_duration.inspect(io)
      io << ">"
    end
  end

  # Contains the response to a successful
  # [CreateLoginProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateLoginProfile.html)
  # request.
  class CreateLoginProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure containing the user name and password create date.
    member login_profile : AWS::IAM::LoginProfile, "LoginProfile", required: true,
      xml_read: {name: "LoginProfile", kind: :struct}

    define_shape_methods
  end

  class CreateOpenIDConnectProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The URL of the identity provider. The URL must begin with `https://`
    # and should correspond to the `iss` claim in the provider's OpenID
    # Connect ID tokens. Per the OIDC standard, path components are allowed
    # but query parameters are not. Typically the URL consists of only a
    # hostname, like `https://server.example.org` or `https://example.com`.
    # The URL should not contain a port number.
    #
    # You cannot register the same provider multiple times in a single
    # Amazon Web Services account. If you try to submit a URL that has
    # already been used for an OpenID Connect provider in the Amazon Web
    # Services account, you will get an error.
    member url : ::String, "Url", required: true,
      query: {key: "Url", kind: :scalar}

    # Provides a list of client IDs, also known as audiences. When a mobile
    # or web app registers with an OpenID Connect provider, they establish a
    # value that identifies the application. This is the value that's sent
    # as the `client_id` parameter on OAuth requests.
    #
    # You can register multiple client IDs with the same provider. For
    # example, you might have multiple applications that use the same OIDC
    # provider. You cannot register more than 100 client IDs with a single
    # IAM OIDC provider.
    #
    # There is no defined format for a client ID. The
    # `CreateOpenIDConnectProviderRequest` operation accepts client IDs up
    # to 255 characters long.
    member client_id_list : ::Array(::String), "ClientIDList",
      query: {key: "ClientIDList", kind: :list}

    # A list of server certificate thumbprints for the OpenID Connect (OIDC)
    # identity provider's server certificates. Typically this list includes
    # only one entry. However, IAM lets you have up to five thumbprints for
    # an OIDC provider. This lets you maintain multiple thumbprints if the
    # identity provider is rotating certificates.
    #
    # This parameter is optional. If it is not included, IAM will retrieve
    # and use the top intermediate certificate authority (CA) thumbprint of
    # the OpenID Connect identity provider server certificate.
    #
    # The server certificate thumbprint is the hex-encoded SHA-1 hash value
    # of the X.509 certificate used by the domain where the OpenID Connect
    # provider makes its keys available. It is always a 40-character string.
    #
    # For example, assume that the OIDC provider is `server.example.com` and
    # the provider stores its keys at
    # https://keys.server.example.com/openid-connect. In that case, the
    # thumbprint string would be the hex-encoded SHA-1 hash value of the
    # certificate used by `https://keys.server.example.com.`
    #
    # For more information about obtaining the OIDC provider thumbprint, see
    # [Obtaining the thumbprint for an OpenID Connect
    # provider](https://docs.aws.amazon.com/IAM/latest/UserGuide/identity-providers-oidc-obtain-thumbprint.html)
    # in the *IAM user Guide*.
    #
    # **Note:**
    #
    # If your OIDC provider's discovery endpoint and JWKS endpoint
    # (`jwks_uri`) use different certificates or hosts, include the
    # thumbprints for both endpoints in this list.
    member thumbprint_list : ::Array(::String), "ThumbprintList",
      query: {key: "ThumbprintList", kind: :list}

    # A list of tags that you want to attach to the new IAM OpenID Connect
    # (OIDC) provider. Each tag consists of a key name and an associated
    # value. For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the resource is not
    # created.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # The trusted identity propagation context provider configuration to
    # associate with the OpenID Connect (OIDC) provider. The context
    # provider defines how the subject is derived and how keys from the
    # provider's token are mapped into trusted context keys. Specifying a
    # context provider enables trusted identity propagation for the
    # provider. For more information, see
    # [ContextProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ContextProvider.html).
    member context_provider : AWS::IAM::ContextProvider, "ContextProvider",
      query: {key: "ContextProvider", kind: :nested}

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance to
    # associate with the OpenID Connect (OIDC) provider. If you specify this
    # parameter, you must also specify `ContextProvider`.
    #
    # For the format, see
    # [InstanceMetadata](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_InstanceMetadata.html)
    # in the *IAM Identity Center API Reference*.
    member identity_center_instance_arn : ::String, "IdentityCenterInstanceArn",
      query: {key: "IdentityCenterInstanceArn", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreateOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateOpenIDConnectProvider.html)
  # request.
  class CreateOpenIDConnectProviderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the new IAM OpenID Connect provider
    # that is created. For more information, see
    # [OpenIDConnectProviderListEntry](https://docs.aws.amazon.com/IAM/latest/APIReference/API_OpenIDConnectProviderListEntry.html).
    member open_id_connect_provider_arn : ::String, "OpenIDConnectProviderArn",
      xml_read: {name: "OpenIDConnectProviderArn", kind: :read_text}

    # A list of tags that are attached to the new IAM OIDC provider. The
    # returned list of tags is sorted by tag key. For more information about
    # tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  class CreatePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The friendly name of the policy.
    #
    # IAM user, group, role, and policy names must be unique within the
    # account. Names are not distinguished by case. For example, you cannot
    # create resources named both "MyResource" and "myresource".
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # The path for the policy.
    #
    # For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/).
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    #
    # **Note:**
    #
    # You cannot use an asterisk (*) in the path name.
    member path : ::String, "Path",
      query: {key: "Path", kind: :scalar}

    # **Required.**
    # The JSON policy document that you want to use as the content for the
    # new policy.
    #
    # You must provide policies in JSON format in IAM. However, for
    # CloudFormation templates formatted in YAML, you can provide the policy
    # in JSON or YAML format. CloudFormation always converts a YAML policy
    # to JSON format before submitting it to IAM.
    #
    # The maximum length of the policy document that you can pass in this
    # operation, including whitespace, is listed below. To view the maximum
    # character counts of a managed policy with no whitespaces, see [IAM and
    # STS character
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html#reference_iam-quotas-entity-length).
    #
    # To learn more about JSON policy grammar, see [Grammar of the IAM JSON
    # policy
    # language](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_grammar.html)
    # in the *IAM User Guide*.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member policy_document : ::String, "PolicyDocument", required: true,
      query: {key: "PolicyDocument", kind: :scalar}

    # A friendly description of the policy.
    #
    # Typically used to store information about the permissions defined in
    # the policy. For example, "Grants access to production DynamoDB
    # tables."
    #
    # The policy description is immutable. After a value is assigned, it
    # cannot be changed.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # A list of tags that you want to attach to the new IAM customer managed
    # policy. Each tag consists of a key name and an associated value. For
    # more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the resource is not
    # created.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreatePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreatePolicy.html)
  # request.
  class CreatePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A structure containing details about the new policy.
    member policy : AWS::IAM::Policy, "Policy",
      xml_read: {name: "Policy", kind: :struct}

    define_shape_methods
  end

  class CreatePolicyVersionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy to which you want to
    # add a new version.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    # **Required.**
    # The JSON policy document that you want to use as the content for this
    # new version of the policy.
    #
    # You must provide policies in JSON format in IAM. However, for
    # CloudFormation templates formatted in YAML, you can provide the policy
    # in JSON or YAML format. CloudFormation always converts a YAML policy
    # to JSON format before submitting it to IAM.
    #
    # The maximum length of the policy document that you can pass in this
    # operation, including whitespace, is listed below. To view the maximum
    # character counts of a managed policy with no whitespaces, see [IAM and
    # STS character
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html#reference_iam-quotas-entity-length).
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member policy_document : ::String, "PolicyDocument", required: true,
      query: {key: "PolicyDocument", kind: :scalar}

    # Specifies whether to set this version as the policy's default version.
    #
    # When this parameter is `true`, the new policy version becomes the
    # operative version. That is, it becomes the version that is in effect
    # for the IAM users, groups, and roles that the policy is attached to.
    #
    # For more information about managed policy versions, see [Versioning
    # for managed
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-versions.html)
    # in the *IAM User Guide*.
    member set_as_default : ::Bool, "SetAsDefault",
      query: {key: "SetAsDefault", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreatePolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreatePolicyVersion.html)
  # request.
  class CreatePolicyVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A structure containing details about the new policy version.
    member policy_version : AWS::IAM::PolicyVersion, "PolicyVersion",
      xml_read: {name: "PolicyVersion", kind: :struct}

    define_shape_methods
  end

  class CreateRoleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The path to the role. For more information about paths, see [IAM
    # Identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/).
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member path : ::String, "Path",
      query: {key: "Path", kind: :scalar}

    # **Required.**
    # The name of the role to create.
    #
    # IAM user, group, role, and policy names must be unique within the
    # account. Names are not distinguished by case. For example, you cannot
    # create resources named both "MyResource" and "myresource".
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # The trust relationship policy document that grants an entity
    # permission to assume the role.
    #
    # In IAM, you must provide a JSON policy that has been converted to a
    # string. However, for CloudFormation templates formatted in YAML, you
    # can provide the policy in JSON or YAML format. CloudFormation always
    # converts a YAML policy to JSON format before submitting it to IAM.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    #
    # Upon success, the response includes the same trust policy in JSON
    # format.
    member assume_role_policy_document : ::String, "AssumeRolePolicyDocument", required: true,
      query: {key: "AssumeRolePolicyDocument", kind: :scalar}

    # A description of the role.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # The maximum session duration (in seconds) that you want to set for the
    # specified role. If you do not specify a value for this setting, the
    # default value of one hour is applied. This setting can have a value
    # from 1 hour to 12 hours.
    #
    # Anyone who assumes the role from the CLI or API can use the
    # `DurationSeconds` API parameter or the `duration-seconds` CLI
    # parameter to request a longer session. The `MaxSessionDuration`
    # setting determines the maximum duration that can be requested using
    # the `DurationSeconds` parameter. If users don't specify a value for
    # the `DurationSeconds` parameter, their security credentials are valid
    # for one hour by default. This applies when you use the `AssumeRole*`
    # API operations or the `assume-role*` CLI operations but does not apply
    # when you use those operations to create a console URL. For more
    # information, see [Using IAM
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use.html)
    # in the *IAM User Guide*.
    member max_session_duration : ::Int32, "MaxSessionDuration",
      query: {key: "MaxSessionDuration", kind: :scalar}

    # The maximum Amazon Web Services Sign-In duration (in seconds) for
    # users who authenticate with the specified role through OAuth-based
    # flows (`signin:CreateOAuth2Token`), such as the AWS CLI (`aws login`),
    # Amazon Web Services SDKs, and MCP clients. This setting does not
    # affect Amazon Web Services Management Console browser sessions or
    # traditional STS sessions. This setting can have a value from 1 hour
    # (3600 seconds) to 90 days (7776000 seconds), inclusive. This setting
    # is independent of `MaxSessionDuration`. If this parameter is not set,
    # the default session duration equals the role's `MaxSessionDuration`.
    member max_signin_session_duration : ::Int32, "MaxSigninSessionDuration",
      query: {key: "MaxSigninSessionDuration", kind: :scalar}

    # The ARN of the managed policy that is used to set the permissions
    # boundary for the role.
    #
    # A permissions boundary policy defines the maximum permissions that
    # identity-based policies can grant to an entity, but does not grant
    # permissions. Permissions boundaries do not define the maximum
    # permissions that a resource-based policy can grant to an entity. To
    # learn more, see [Permissions boundaries for IAM
    # entities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*.
    #
    # For more information about policy types, see [Policy
    # types](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#access_policy-types)
    # in the *IAM User Guide*.
    member permissions_boundary : ::String, "PermissionsBoundary",
      query: {key: "PermissionsBoundary", kind: :scalar}

    # A list of tags that you want to attach to the new role. Each tag
    # consists of a key name and an associated value. For more information
    # about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the resource is not
    # created.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreateRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateRole.html)
  # request.
  class CreateRoleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure containing details about the new role.
    member role : AWS::IAM::Role, "Role", required: true,
      xml_read: {name: "Role", kind: :struct}

    define_shape_methods
  end

  class CreateSAMLProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # An XML document generated by an identity provider (IdP) that supports
    # SAML 2.0. The document includes the issuer's name, expiration
    # information, and keys that can be used to validate the SAML
    # authentication response (assertions) that are received from the IdP.
    # You must generate the metadata document using the identity management
    # software that is used as your organization's IdP.
    #
    # For more information, see [About SAML 2.0-based
    # federation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_providers_saml.html)
    # in the *IAM User Guide*
    member saml_metadata_document : ::String, "SAMLMetadataDocument", required: true,
      query: {key: "SAMLMetadataDocument", kind: :scalar}

    # **Required.**
    # The name of the provider to create.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # A list of tags that you want to attach to the new IAM SAML provider.
    # Each tag consists of a key name and an associated value. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the resource is not
    # created.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # Specifies the encryption setting for the SAML provider.
    member assertion_encryption_mode : (AWS::IAM::AssertionEncryptionModeType | ::String), "AssertionEncryptionMode",
      query: {key: "AssertionEncryptionMode", kind: :scalar}

    # The private key generated from your external identity provider. The
    # private key must be a .pem file that uses AES-GCM or AES-CBC
    # encryption algorithm to decrypt SAML assertions.
    member add_private_key : ::String, "AddPrivateKey",
      query: {key: "AddPrivateKey", kind: :scalar}

    # The trusted identity propagation context provider configuration to
    # associate with the SAML provider. The context provider defines how the
    # subject is derived and how keys from the provider's SAML assertion are
    # mapped into trusted context keys. Specifying a context provider
    # enables trusted identity propagation for the provider. For more
    # information, see
    # [ContextProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ContextProvider.html).
    member context_provider : AWS::IAM::ContextProvider, "ContextProvider",
      query: {key: "ContextProvider", kind: :nested}

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance to
    # associate with the SAML provider. If you specify this parameter, you
    # must also specify `ContextProvider`.
    #
    # For the format, see
    # [InstanceMetadata](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_InstanceMetadata.html)
    # in the *IAM Identity Center API Reference*.
    member identity_center_instance_arn : ::String, "IdentityCenterInstanceArn",
      query: {key: "IdentityCenterInstanceArn", kind: :scalar}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " saml_metadata_document="
      @saml_metadata_document.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", assertion_encryption_mode="
      @assertion_encryption_mode.inspect(io)
      io << ", add_private_key="
      io << "[REDACTED]"
      io << ", context_provider="
      @context_provider.inspect(io)
      io << ", identity_center_instance_arn="
      @identity_center_instance_arn.inspect(io)
      io << ">"
    end
  end

  # Contains the response to a successful
  # [CreateSAMLProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateSAMLProvider.html)
  # request.
  class CreateSAMLProviderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the new SAML provider resource in
    # IAM.
    member saml_provider_arn : ::String, "SAMLProviderArn",
      xml_read: {name: "SAMLProviderArn", kind: :read_text}

    # A list of tags that are attached to the new IAM SAML provider. The
    # returned list of tags is sorted by tag key. For more information about
    # tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  class CreateServiceLinkedRoleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The service principal for the Amazon Web Services service to which
    # this role is attached. You use a string similar to a URL but without
    # the http:// in front. For example: `elasticbeanstalk.amazonaws.com`.
    #
    # Service principals are unique and case-sensitive. To find the exact
    # service principal for your service-linked role, see [Amazon Web
    # Services services that work with
    # IAM](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-services-that-work-with-iam.html)
    # in the *IAM User Guide*. Look for the services that have **Yes**in the
    # **Service-Linked Role** column. Choose the **Yes** link to view the
    # service-linked role documentation for that service.
    member aws_service_name : ::String, "AWSServiceName", required: true,
      query: {key: "AWSServiceName", kind: :scalar}

    # The description of the role.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # A string that you provide, which is combined with the service-provided
    # prefix to form the complete role name. If you make multiple requests
    # for the same service, then you must supply a different `CustomSuffix`
    # for each request. Otherwise the request fails with a duplicate role
    # name error. For example, you could add `-1` or `-debug` to the suffix.
    #
    # Some services do not support the `CustomSuffix` parameter. If you
    # provide an optional suffix and the operation fails, try the operation
    # again without the suffix.
    member custom_suffix : ::String, "CustomSuffix",
      query: {key: "CustomSuffix", kind: :scalar}

    define_shape_methods
  end

  class CreateServiceLinkedRoleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A
    # [Role](https://docs.aws.amazon.com/IAM/latest/APIReference/API_Role.html)
    # object that contains details about the newly created role.
    member role : AWS::IAM::Role, "Role",
      xml_read: {name: "Role", kind: :struct}

    define_shape_methods
  end

  class CreateServiceSpecificCredentialRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM user that is to be associated with the
    # credentials. The new service-specific credentials have the same
    # permissions as the associated user except that they can be used only
    # to access the specified service.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The name of the Amazon Web Services service that is to be associated
    # with the credentials. The service you specify here is the only service
    # that can be accessed using these credentials.
    member service_name : ::String, "ServiceName", required: true,
      query: {key: "ServiceName", kind: :scalar}

    # The number of days until the service specific credential expires. This
    # field is only valid for services that support long-term API keys and
    # must be a positive integer. When not specified, the credential will
    # not expire.
    #
    # To see which services support long-term API keys, refer to [API keys
    # for Amazon Web Services
    # services](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_api_keys_for_aws_services.html)
    # in the *IAM User Guide*.
    member credential_age_days : ::Int32, "CredentialAgeDays",
      query: {key: "CredentialAgeDays", kind: :scalar}

    define_shape_methods
  end

  class CreateServiceSpecificCredentialResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A structure that contains information about the newly created
    # service-specific credential.
    #
    # **Important:**
    #
    # This is the only time that the password for this credential set is
    # available. It cannot be recovered later. Instead, you must reset the
    # password with
    # [ResetServiceSpecificCredential](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ResetServiceSpecificCredential.html).
    member service_specific_credential : AWS::IAM::ServiceSpecificCredential, "ServiceSpecificCredential",
      xml_read: {name: "ServiceSpecificCredential", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_specific_credential="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateUserRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The path for the user name. For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/).
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member path : ::String, "Path",
      query: {key: "Path", kind: :scalar}

    # **Required.**
    # The name of the user to create.
    #
    # IAM user, group, role, and policy names must be unique within the
    # account. Names are not distinguished by case. For example, you cannot
    # create resources named both "MyResource" and "myresource".
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # The ARN of the managed policy that is used to set the permissions
    # boundary for the user.
    #
    # A permissions boundary policy defines the maximum permissions that
    # identity-based policies can grant to an entity, but does not grant
    # permissions. Permissions boundaries do not define the maximum
    # permissions that a resource-based policy can grant to an entity. To
    # learn more, see [Permissions boundaries for IAM
    # entities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*.
    #
    # For more information about policy types, see [Policy
    # types](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#access_policy-types)
    # in the *IAM User Guide*.
    member permissions_boundary : ::String, "PermissionsBoundary",
      query: {key: "PermissionsBoundary", kind: :scalar}

    # A list of tags that you want to attach to the new user. Each tag
    # consists of a key name and an associated value. For more information
    # about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the resource is not
    # created.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreateUser](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateUser.html)
  # request.
  class CreateUserResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A structure with details about the new IAM user.
    member user : AWS::IAM::User, "User",
      xml_read: {name: "User", kind: :struct}

    define_shape_methods
  end

  class CreateVirtualMFADeviceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The path for the virtual MFA device. For more information about paths,
    # see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/).
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member path : ::String, "Path",
      query: {key: "Path", kind: :scalar}

    # **Required.**
    # The name of the virtual MFA device, which must be unique. Use with
    # path to uniquely identify a virtual MFA device.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member virtual_mfa_device_name : ::String, "VirtualMFADeviceName", required: true,
      query: {key: "VirtualMFADeviceName", kind: :scalar}

    # A list of tags that you want to attach to the new IAM virtual MFA
    # device. Each tag consists of a key name and an associated value. For
    # more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the resource is not
    # created.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreateVirtualMFADevice](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateVirtualMFADevice.html)
  # request.
  class CreateVirtualMFADeviceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure containing details about the new virtual MFA device.
    member virtual_mfa_device : AWS::IAM::VirtualMFADevice, "VirtualMFADevice", required: true,
      xml_read: {name: "VirtualMFADevice", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " virtual_mfa_device="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateWorkloadIdentityProviderOutboundSignerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity provider.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # **Required.**
    # The certificate authority to attach. Specify the `X509` member.
    member outbound_signer : AWS::IAM::WorkloadIdentityOutboundSignerConfiguration::Type, "OutboundSigner", required: true,
      query: {key: "OutboundSigner", kind: :nested}

    # The number of hours before the new signer starts signing. During that
    # time IAM publishes the signer's trust material, so verifiers can
    # obtain it before the signer starts signing.
    #
    # Default: 1.
    member signing_delay_in_hours : ::Int32, "SigningDelayInHours",
      query: {key: "SigningDelayInHours", kind: :scalar}

    define_shape_methods
  end

  class CreateWorkloadIdentityProviderOutboundSignerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class CreateWorkloadIdentityProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The friendly name of the provider to create. The name must be unique
    # within the collection the provider is created in, and it becomes the
    # resource name segment of the provider's ARN.
    member provider_name : ::String, "ProviderName", required: true,
      query: {key: "ProviderName", kind: :scalar}

    # A description of the provider. If you omit it, the provider carries no
    # description and responses omit the `Description` element.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # **Required.**
    # The naming scheme of the identifiers minted under the provider.
    #
    # - `SPIFFE` – Renders the identifier in the form defined by SPIFFE
    #   (Secure Production Identity Framework For Everyone), an open
    #   standard for workload identity, rooted at the provider's
    #   `WorkloadIdentityDomain`.
    # - `NONE` – Renders the path alone, with neither the `spiffe://`
    #   prefix nor the domain.
    member scheme : (AWS::IAM::WorkloadIdentityProviderSchemeType | ::String), "Scheme", required: true,
      query: {key: "Scheme", kind: :scalar}

    # The domain that roots the identifiers minted under the provider. Use
    # lowercase characters only.
    #
    # This parameter is required when `Scheme` is `SPIFFE`, because the
    # domain is the naming root rendered into every identifier. Do not
    # include it when `Scheme` is `NONE`.
    member workload_identity_domain : ::String, "WorkloadIdentityDomain",
      query: {key: "WorkloadIdentityDomain", kind: :scalar}

    # The scope the provider is created at, which is fixed at creation.
    # `ACCOUNT` creates the provider in your account and `ORGANIZATION`
    # creates it in your organization. If you do not include this parameter,
    # it defaults to `ACCOUNT`.
    member resource_scope : (AWS::IAM::WorkloadIdentityProviderScopeType | ::String), "ResourceScope",
      query: {key: "ResourceScope", kind: :scalar}

    # A list of tags that you want to attach to the new provider. Each tag
    # consists of a key name and an associated value. Both members of a tag
    # are required. Tag keys are case sensitive, and two tag keys that
    # differ only in case are rejected with `InvalidInputException`. For
    # more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the resource is not
    # created.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreateWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityProvider.html)
  # request.
  class CreateWorkloadIdentityProviderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) specifying the provider, for example
    # `arn:aws:iam::111122223333:workload-identity-provider/PaymentsProd`.
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The resolved scope of the provider, so `ACCOUNT` is reported when the
    # request omitted it.
    member resource_scope : (AWS::IAM::WorkloadIdentityProviderScopeType | ::String), "ResourceScope", required: true,
      xml_read: {name: "ResourceScope", kind: :enum}

    # **Required.**
    # The friendly name of the provider, as supplied on the request.
    member provider_name : ::String, "ProviderName", required: true,
      xml_read: {name: "ProviderName", kind: :read_text}

    # **Required.**
    # The unique identifier of the provider, which does not change for the
    # life of the provider. IAM prefixes it with `AWPA` for an
    # account-scoped provider and `AWPO` for an organization-scoped
    # provider.
    member provider_id : ::String, "ProviderId", required: true,
      xml_read: {name: "ProviderId", kind: :read_text}

    # **Required.**
    # The naming scheme of the provider. `SPIFFE` roots every identifier at
    # the provider's domain, and `NONE` renders the path alone.
    member scheme : (AWS::IAM::WorkloadIdentityProviderSchemeType | ::String), "Scheme", required: true,
      xml_read: {name: "Scheme", kind: :enum}

    # **Required.**
    # The date and time, in ISO 8601 date-time format, when the provider was
    # created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # The description of the provider. Present only when the provider
    # carries one.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The domain that roots the identifiers minted under the provider.
    # Present only when a domain is claimed.
    member workload_identity_domain : ::String, "WorkloadIdentityDomain",
      xml_read: {name: "WorkloadIdentityDomain", kind: :read_text}

    # The provider's outbound signing material. On a create this carries the
    # JWT signers only, one for each supported signing algorithm, plus the
    # publishing endpoints. The `X509` list is empty, because you attach a
    # certificate authority after the provider exists. Present only when the
    # provider holds signing material.
    member outbound_signers : AWS::IAM::WorkloadIdentityOutboundSigners, "OutboundSigners",
      xml_read: {name: "OutboundSigners", kind: :struct}

    # The tags attached to the provider. Present only when the provider
    # carries tags. For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  class CreateWorkloadIdentityTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the template. It is the leaf of the template's own
    # resource ARN and it does not appear in any rendered identifier.
    #
    # Required in direct authoring mode, and forbidden in template
    # definition mode.
    member name : ::String, "Name",
      query: {key: "Name", kind: :scalar}

    # A description of the template. If you omit it, the template carries no
    # description and responses omit the `Description` element.
    #
    # Forbidden in template definition mode.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # The scope the template is created at. An `ORGANIZATION`-scoped
    # template belongs to your organization. If you do not include this
    # parameter, it defaults to `ACCOUNT`.
    #
    # An `ORGANIZATION`-scoped template must reference an
    # organization-scoped provider. An `ACCOUNT`-scoped template can
    # reference an account-scoped provider in your account or an
    # organization-scoped provider in your organization.
    #
    # Forbidden in template definition mode.
    member resource_scope : (AWS::IAM::WorkloadIdentityResourceScopeType | ::String), "ResourceScope",
      query: {key: "ResourceScope", kind: :scalar}

    # The Amazon Resource Name (ARN) of the workload identity provider to
    # create the template under.
    #
    # Required in direct authoring mode, and forbidden in template
    # definition mode, where the service renders it from the definition.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn",
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # The namespace between the provider's naming root and the rendered
    # pattern. Segments only, with no leading slash, no trailing slash and
    # no empty segment.
    #
    # Forbidden in template definition mode.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # The pattern that workload identifiers are rendered from. For the
    # pattern grammar, and for the checks the regular expression cannot
    # express, see
    # [WorkloadIdentityTemplatePathPatternType](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityTemplatePathPatternType.html).
    #
    # Required in direct authoring mode, and forbidden in template
    # definition mode, where the service renders it from the definition.
    member path_pattern : ::String, "PathPattern",
      query: {key: "PathPattern", kind: :scalar}

    # The attestation policy that decides which workloads can be attested
    # through the template. A policy supplied here is equivalent to one
    # supplied later by
    # [PutWorkloadIdentityTemplateAttestationPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_PutWorkloadIdentityTemplateAttestationPolicy.html).
    #
    # Forbidden in template definition mode, where the service renders the
    # policy from the definition.
    member attestation_policy : ::String, "AttestationPolicy",
      query: {key: "AttestationPolicy", kind: :scalar}

    # A list of tags that you want to attach to the new template. Each tag
    # consists of a key name and an associated value. Tag keys are case
    # sensitive, and two tag keys that differ only in case are rejected with
    # `InvalidInputException`. For more information about tagging, see
    # [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # `Tags` is accepted in both modes. A template definition never carries
    # tags of its own.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the resource is not
    # created.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    # The service-owned definition to render the template from, carrying
    # only the values that definition leaves open. For the values a
    # definition leaves open and the name of each, see
    # [WorkloadIdentityTemplateDefinitionType](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityTemplateDefinitionType.html).
    #
    # Supplying this parameter selects template definition mode. It is
    # forbidden in direct authoring mode.
    member template_definition : AWS::IAM::WorkloadIdentityTemplateDefinitionType, "TemplateDefinition",
      query: {key: "TemplateDefinition", kind: :nested}

    define_shape_methods
  end

  # Contains the response to a successful
  # [CreateWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityTemplate.html)
  # request.
  class CreateWorkloadIdentityTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the template. In template definition mode, the service
    # renders it from the definition.
    member name : ::String, "Name", required: true,
      xml_read: {name: "Name", kind: :read_text}

    # **Required.**
    # The template's immutable identifier, which is distinct from its ARN.
    # IAM prefixes it with `AWTA` for an account-scoped template and `AWTO`
    # for an organization-scoped template. A template that is deleted and
    # recreated under the same name keeps the ARN but gets a new identifier.
    member template_id : ::String, "TemplateId", required: true,
      xml_read: {name: "TemplateId", kind: :read_text}

    # **Required.**
    # The resolved scope, so you learn which scope applied even when you
    # omitted the parameter.
    member resource_scope : (AWS::IAM::WorkloadIdentityResourceScopeType | ::String), "ResourceScope", required: true,
      xml_read: {name: "ResourceScope", kind: :enum}

    # **Required.**
    # The template's own Amazon Resource Name (ARN). `Name` is its leaf. For
    # more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    #
    # For an `ORGANIZATION`-scoped template, the account segment of the ARN
    # is the organization ID, for example
    # `arn:aws:iam::o-abc123def4:workload-identity-template/PaymentsFleet`.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) of the provider the template was
    # created under. In template definition mode, the service renders it
    # from the definition.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      xml_read: {name: "WorkloadIdentityProviderArn", kind: :read_text}

    # **Required.**
    # The pattern that workload identifiers are rendered from.
    member path_pattern : ::String, "PathPattern", required: true,
      xml_read: {name: "PathPattern", kind: :read_text}

    # **Required.**
    # The date and time, in ISO 8601 date-time format, when the template was
    # created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # The description of the template. Omitted when none was supplied.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The namespace the pattern sits under. Omitted when none was supplied.
    member path_prefix : ::String, "PathPrefix",
      xml_read: {name: "PathPrefix", kind: :read_text}

    # The attestation policy set by this call. Echoed when a policy was set
    # by this call, and omitted otherwise.
    member attestation_policy : ::String, "AttestationPolicy",
      xml_read: {name: "AttestationPolicy", kind: :read_text}

    # The tags attached to the template. Omitted when no tags were supplied.
    # For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The request was rejected because the most recent credential report has
  # expired. To generate a new credential report, use
  # [GenerateCredentialReport](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GenerateCredentialReport.html).
  # For more information about credential report expiration, see [Getting
  # credential
  # reports](https://docs.aws.amazon.com/IAM/latest/UserGuide/credential-reports.html)
  # in the *IAM User Guide*.
  class CredentialReportExpiredException < ServiceError
    query_error
  end

  # The request was rejected because the credential report does not exist.
  # To generate a credential report, use
  # [GenerateCredentialReport](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GenerateCredentialReport.html).
  class CredentialReportNotPresentException < ServiceError
    query_error
  end

  # The request was rejected because the credential report is still being
  # generated.
  class CredentialReportNotReadyException < ServiceError
    query_error
  end

  class DeactivateMFADeviceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user whose MFA device you want to deactivate.
    #
    # This parameter is optional. If no user name is included, it defaults
    # to the principal making the request. When you make this request with
    # root user credentials, you must use an
    # [AssumeRoot](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRoot.html)
    # session to omit the user name.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The serial number that uniquely identifies the MFA device. For virtual
    # MFA devices, the serial number is the device ARN.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: =,.@:/-
    member serial_number : ::String, "SerialNumber", required: true,
      query: {key: "SerialNumber", kind: :scalar}

    define_shape_methods
  end

  # Contains information about the permissions being delegated in a
  # delegation request.
  class DelegationPermission
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # This ARN maps to a pre-registered policy content for this partner. See
    # the [partner onboarding documentation]() to understand how to create a
    # delegation template.
    member policy_template_arn : ::String, "PolicyTemplateArn",
      query: {key: "PolicyTemplateArn", kind: :scalar},
      xml_read: {name: "PolicyTemplateArn", kind: :read_text}

    # A list of policy parameters that define the scope and constraints of
    # the delegated permissions.
    member parameters : ::Array(AWS::IAM::PolicyParameter), "Parameters",
      query: {key: "Parameters", kind: :list},
      xml_read: {name: "Parameters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains information about a delegation request, including its status,
  # permissions, and associated metadata.
  class DelegationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for the delegation request.
    member delegation_request_id : ::String, "DelegationRequestId",
      xml_read: {name: "DelegationRequestId", kind: :read_text}

    # Amazon Web Services account ID of the owner of the delegation request.
    member owner_account_id : ::String, "OwnerAccountId",
      xml_read: {name: "OwnerAccountId", kind: :read_text}

    # Description of the delegation request. This is a message that is
    # provided by the Amazon Web Services partner that filed the delegation
    # request.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # A custom message that is added to the delegation request by the
    # partner.
    #
    # This element is different from the `Description` element such that
    # this is a request specific message injected by the partner. The
    # `Description` is typically a generic explanation of what the
    # delegation request is targeted to do.
    member request_message : ::String, "RequestMessage",
      xml_read: {name: "RequestMessage", kind: :read_text}

    member permissions : AWS::IAM::DelegationPermission, "Permissions",
      xml_read: {name: "Permissions", kind: :struct}

    # JSON content of the associated permission policy of this delegation
    # request.
    member permission_policy : ::String, "PermissionPolicy",
      xml_read: {name: "PermissionPolicy", kind: :read_text}

    # If the `PermissionPolicy` includes role creation permissions, this
    # element will include the list of permissions boundary policies
    # associated with the role creation. See [Permissions boundaries for IAM
    # entities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # for more details about IAM permission boundaries.
    member role_permission_restriction_arns : ::Array(::String), "RolePermissionRestrictionArns",
      xml_read: {name: "RolePermissionRestrictionArns", kind: :list, elem: :read_text}

    # ARN of the owner of this delegation request.
    member owner_id : ::String, "OwnerId",
      xml_read: {name: "OwnerId", kind: :read_text}

    member approver_id : ::String, "ApproverId",
      xml_read: {name: "ApproverId", kind: :read_text}

    # The state of this delegation request.
    #
    # See the [Understanding the Request
    # Lifecycle](https://docs.aws.amazon.com/IAM/latest/UserGuide/temporary-delegation-building-integration.html#temporary-delegation-request-lifecycle)
    # for an explanation of how these states are transitioned.
    member state : (AWS::IAM::StateType | ::String), "State",
      xml_read: {name: "State", kind: :enum}

    # The expiry time of this delegation request
    #
    # See the [Understanding the Request
    # Lifecycle](https://docs.aws.amazon.com/IAM/latest/UserGuide/temporary-delegation-building-integration.html#temporary-delegation-request-lifecycle)
    # for details on the life time of a delegation request at each state.
    member expiration_time : ::Time, "ExpirationTime",
      xml_read: {name: "ExpirationTime", kind: :read_time}

    # Identity of the requestor of this delegation request. This will be an
    # Amazon Web Services account ID.
    member requestor_id : ::String, "RequestorId",
      xml_read: {name: "RequestorId", kind: :read_text}

    # A friendly name of the requestor.
    member requestor_name : ::String, "RequestorName",
      xml_read: {name: "RequestorName", kind: :read_text}

    # Creation date (timestamp) of this delegation request.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    # The life-time of the requested session credential.
    member session_duration : ::Int32, "SessionDuration",
      xml_read: {name: "SessionDuration", kind: :read_i32}

    # A URL to be redirected to once the delegation request is approved.
    # Partners provide this URL when creating the delegation request.
    member redirect_url : ::String, "RedirectUrl",
      xml_read: {name: "RedirectUrl", kind: :read_text}

    # Notes added to this delegation request, if this request was updated
    # via the
    # [UpdateDelegationRequest](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateDelegationRequest.html)
    # API.
    member notes : ::String, "Notes",
      xml_read: {name: "Notes", kind: :read_text}

    # Reasons for rejecting this delegation request, if this request was
    # rejected. See also
    # [RejectDelegationRequest](https://docs.aws.amazon.com/IAM/latest/APIReference/API_RejectDelegationRequest.html)
    # API documentation.
    member rejection_reason : ::String, "RejectionReason",
      xml_read: {name: "RejectionReason", kind: :read_text}

    # A flag indicating whether the
    # [SendDelegationToken](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SendDelegationToken.html)
    # must be called by the owner of this delegation request. This is set by
    # the requesting partner.
    member only_send_by_owner : ::Bool, "OnlySendByOwner", default: false,
      xml_read: {name: "OnlySendByOwner", kind: :read_bool}

    # Last updated timestamp of the request.
    member updated_time : ::Time, "UpdatedTime",
      xml_read: {name: "UpdatedTime", kind: :read_time}

    define_shape_methods
  end

  class DeleteAccessKeyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user whose access key pair you want to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The access key ID for the access key ID and secret access key you want
    # to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # can consist of any upper or lowercased letter or digit.
    member access_key_id : ::String, "AccessKeyId", required: true,
      query: {key: "AccessKeyId", kind: :scalar}

    define_shape_methods
  end

  class DeleteAccountAliasRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the account alias to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of lowercase letters, digits, and dashes. You cannot start
    # or finish with a dash, nor can you have two dashes in a row.
    member account_alias : ::String, "AccountAlias", required: true,
      query: {key: "AccountAlias", kind: :scalar}

    define_shape_methods
  end

  # The request was rejected because it attempted to delete a resource that
  # has attached subordinate entities. The error message describes these
  # entities.
  class DeleteConflictException < ServiceError
    query_error
  end

  class DeleteGroupPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) identifying the group that the
    # policy is embedded in.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # **Required.**
    # The name identifying the policy document to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    define_shape_methods
  end

  class DeleteGroupRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM group to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    define_shape_methods
  end

  class DeleteInstanceProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the instance profile to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member instance_profile_name : ::String, "InstanceProfileName", required: true,
      query: {key: "InstanceProfileName", kind: :scalar}

    define_shape_methods
  end

  class DeleteLoginProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user whose password you want to delete.
    #
    # This parameter is optional. If no user name is included, it defaults
    # to the principal making the request. When you make this request with
    # root user credentials, you must use an
    # [AssumeRoot](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRoot.html)
    # session to omit the user name.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    define_shape_methods
  end

  class DeleteOpenIDConnectProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM OpenID Connect provider
    # resource object to delete. You can get a list of OpenID Connect
    # provider resource ARNs by using the
    # [ListOpenIDConnectProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListOpenIDConnectProviders.html)
    # operation.
    member open_id_connect_provider_arn : ::String, "OpenIDConnectProviderArn", required: true,
      query: {key: "OpenIDConnectProviderArn", kind: :scalar}

    define_shape_methods
  end

  class DeletePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy you want to delete.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    define_shape_methods
  end

  class DeletePolicyVersionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy from which you want
    # to delete a version.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    # **Required.**
    # The policy version to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # consists of the lowercase letter 'v' followed by one or two digits,
    # and optionally followed by a period '.' and a string of letters and
    # digits.
    #
    # For more information about managed policy versions, see [Versioning
    # for managed
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-versions.html)
    # in the *IAM User Guide*.
    member version_id : ::String, "VersionId", required: true,
      query: {key: "VersionId", kind: :scalar}

    define_shape_methods
  end

  class DeleteRolePermissionsBoundaryRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the IAM role from which you want
    # to remove the permissions boundary.
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    define_shape_methods
  end

  class DeleteRolePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) identifying the role that the policy
    # is embedded in.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # The name of the inline policy to delete from the specified IAM role.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    define_shape_methods
  end

  class DeleteRoleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the role to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    define_shape_methods
  end

  class DeleteSAMLProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the SAML provider to delete.
    member saml_provider_arn : ::String, "SAMLProviderArn", required: true,
      query: {key: "SAMLProviderArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteSSHPublicKeyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM user associated with the SSH public key.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The unique identifier for the SSH public key.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # can consist of any upper or lowercased letter or digit.
    member ssh_public_key_id : ::String, "SSHPublicKeyId", required: true,
      query: {key: "SSHPublicKeyId", kind: :scalar}

    define_shape_methods
  end

  class DeleteServerCertificateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the server certificate you want to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member server_certificate_name : ::String, "ServerCertificateName", required: true,
      query: {key: "ServerCertificateName", kind: :scalar}

    define_shape_methods
  end

  class DeleteServiceLinkedRoleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the service-linked role to be deleted.
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    define_shape_methods
  end

  class DeleteServiceLinkedRoleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The deletion task identifier that you can use to check the status of
    # the deletion. This identifier is returned in the format
    # `task/aws-service-role///`.
    member deletion_task_id : ::String, "DeletionTaskId", required: true,
      xml_read: {name: "DeletionTaskId", kind: :read_text}

    define_shape_methods
  end

  class DeleteServiceSpecificCredentialRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the IAM user associated with the service-specific
    # credential. If this value is not specified, then the operation assumes
    # the user whose credentials are used to call the operation.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The unique identifier of the service-specific credential. You can get
    # this value by calling
    # [ListServiceSpecificCredentials](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListServiceSpecificCredentials.html).
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # can consist of any upper or lowercased letter or digit.
    member service_specific_credential_id : ::String, "ServiceSpecificCredentialId", required: true,
      query: {key: "ServiceSpecificCredentialId", kind: :scalar}

    define_shape_methods
  end

  class DeleteSigningCertificateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user the signing certificate belongs to.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The ID of the signing certificate to delete.
    #
    # The format of this parameter, as described by its
    # [regex](http://wikipedia.org/wiki/regex) pattern, is a string of
    # characters that can be upper- or lower-cased letters or digits.
    member certificate_id : ::String, "CertificateId", required: true,
      query: {key: "CertificateId", kind: :scalar}

    define_shape_methods
  end

  class DeleteUserPermissionsBoundaryRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the IAM user from which you want
    # to remove the permissions boundary.
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    define_shape_methods
  end

  class DeleteUserPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) identifying the user that the policy
    # is embedded in.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The name identifying the policy document to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    define_shape_methods
  end

  class DeleteUserRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the user to delete.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    define_shape_methods
  end

  class DeleteVirtualMFADeviceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The serial number that uniquely identifies the MFA device. For virtual
    # MFA devices, the serial number is the same as the ARN.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: =,.@:/-
    member serial_number : ::String, "SerialNumber", required: true,
      query: {key: "SerialNumber", kind: :scalar}

    define_shape_methods
  end

  class DeleteWorkloadIdentityProviderOutboundSignerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity provider.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # **Required.**
    # The certificate authority of the signer to delete. Specify the `X509`
    # member. `AccountId` must match the account recorded for the signer.
    member outbound_signer : AWS::IAM::WorkloadIdentityOutboundSignerConfiguration::Type, "OutboundSigner", required: true,
      query: {key: "OutboundSigner", kind: :nested}

    define_shape_methods
  end

  # Contains the response to a successful
  # [DeleteWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProviderOutboundSigner.html)
  # request.
  class DeleteWorkloadIdentityProviderOutboundSignerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The provider's Amazon Resource Name (ARN), exactly as specified in the
    # request.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      xml_read: {name: "WorkloadIdentityProviderArn", kind: :read_text}

    # **Required.**
    # The certificate authority whose signer was removed, exactly as
    # specified in the request.
    member outbound_signer : AWS::IAM::WorkloadIdentityOutboundSignerConfiguration::Type, "OutboundSigner", required: true,
      xml_read: {name: "OutboundSigner", kind: :expr, expr: WorkloadIdentityOutboundSignerConfiguration.from_xml(reader)}

    # **Required.**
    # The status of the deletion. The value is `SUCCEEDED`.
    member status : (AWS::IAM::WorkloadIdentityOutboundSignerDeletionStatusType | ::String), "Status", required: true,
      xml_read: {name: "Status", kind: :enum}

    define_shape_methods
  end

  class DeleteWorkloadIdentityProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the provider to delete.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteWorkloadIdentityProviderResourcePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the provider whose resource policy
    # you want to remove.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteWorkloadIdentityProviderResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains the response to a successful
  # [DeleteWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProvider.html)
  # request.
  class DeleteWorkloadIdentityProviderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the deletion. Pass it to
    # [GetWorkloadIdentityProviderDeletionStatus](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProviderDeletionStatus.html)
    # to read the deletion's status.
    member deletion_task_id : ::String, "DeletionTaskId",
      xml_read: {name: "DeletionTaskId", kind: :read_text}

    define_shape_methods
  end

  class DeleteWorkloadIdentityTemplateAttestationPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the template whose policy is
    # removed.
    member workload_identity_template_arn : ::String, "WorkloadIdentityTemplateArn", required: true,
      query: {key: "WorkloadIdentityTemplateArn", kind: :scalar}

    define_shape_methods
  end

  class DeleteWorkloadIdentityTemplateAttestationPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class DeleteWorkloadIdentityTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the template to delete.
    member workload_identity_template_arn : ::String, "WorkloadIdentityTemplateArn", required: true,
      query: {key: "WorkloadIdentityTemplateArn", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [DeleteWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityTemplate.html)
  # request.
  class DeleteWorkloadIdentityTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted template.
    member workload_identity_template_arn : ::String, "WorkloadIdentityTemplateArn", required: true,
      xml_read: {name: "WorkloadIdentityTemplateArn", kind: :read_text}

    # **Required.**
    # The status of the deletion.
    member status : (AWS::IAM::WorkloadIdentityTemplateDeletionStatusType | ::String), "Status", required: true,
      xml_read: {name: "Status", kind: :enum}

    define_shape_methods
  end

  # The reason that the service-linked role deletion failed.
  #
  # This data type is used as a response element in the
  # [GetServiceLinkedRoleDeletionStatus](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLinkedRoleDeletionStatus.html)
  # operation.
  class DeletionTaskFailureReasonType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A short description of the reason that the service-linked role
    # deletion failed.
    member reason : ::String, "Reason",
      xml_read: {name: "Reason", kind: :read_text}

    # A list of objects that contains details about the service-linked role
    # deletion failure, if that information is returned by the service. If
    # the service-linked role has active sessions or if any resources that
    # were used by the role have not been deleted from the linked service,
    # the role can't be deleted. This parameter includes a list of the
    # resources that are associated with the role and the Region in which
    # the resources are being used.
    member role_usage_list : ::Array(AWS::IAM::RoleUsageType), "RoleUsageList",
      xml_read: {name: "RoleUsageList", kind: :list, elem: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::DeletionTaskStatusType, DeletionTaskStatusType,
    {Succeeded, "SUCCEEDED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {NotStarted, "NOT_STARTED", ""},
  )

  class DetachGroupPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the IAM group to detach the
    # policy from.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy you want to detach.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    define_shape_methods
  end

  class DetachRolePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the IAM role to detach the policy
    # from.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy you want to detach.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    define_shape_methods
  end

  class DetachUserPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the IAM user to detach the policy
    # from.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy you want to detach.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    define_shape_methods
  end

  class DisableOrganizationLevelResourcesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class DisableOrganizationLevelResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier (ID) of the organization that the calling
    # account belongs to.
    member organization_id : ::String, "OrganizationId",
      xml_read: {name: "OrganizationId", kind: :read_text}

    # The features that are enabled for your organization after this call.
    # This is the organization's complete set of enabled features, so the
    # feature that you disabled is no longer in the list.
    member enabled_features : ::Array((AWS::IAM::FeatureType | ::String)), "EnabledFeatures",
      xml_read: {name: "EnabledFeatures", kind: :list, elem: :enum}

    define_shape_methods
  end

  class DisableOrganizationsRootCredentialsManagementRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class DisableOrganizationsRootCredentialsManagementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier (ID) of an organization.
    member organization_id : ::String, "OrganizationId",
      xml_read: {name: "OrganizationId", kind: :read_text}

    # The features enabled for centralized root access for member accounts
    # in your organization.
    member enabled_features : ::Array((AWS::IAM::FeatureType | ::String)), "EnabledFeatures",
      xml_read: {name: "EnabledFeatures", kind: :list, elem: :enum}

    define_shape_methods
  end

  class DisableOrganizationsRootSessionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class DisableOrganizationsRootSessionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier (ID) of an organization.
    member organization_id : ::String, "OrganizationId",
      xml_read: {name: "OrganizationId", kind: :read_text}

    # The features you have enabled for centralized root access of member
    # accounts in your organization.
    member enabled_features : ::Array((AWS::IAM::FeatureType | ::String)), "EnabledFeatures",
      xml_read: {name: "EnabledFeatures", kind: :list, elem: :enum}

    define_shape_methods
  end

  class DisableWorkloadIdentityProviderOutboundSignerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity provider.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # **Required.**
    # The credential format to disable. The value must be `X509`. IAM
    # rejects `JWT`, because IAM manages the outbound signers for JWT
    # credentials, and you cannot disable, enable or delete them.
    member signer_type : (AWS::IAM::WorkloadIdentityOutboundSignerTypeType | ::String), "SignerType", required: true,
      query: {key: "SignerType", kind: :scalar}

    define_shape_methods
  end

  class DisableWorkloadIdentityProviderOutboundSignerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # The request was rejected because the same certificate is associated with
  # an IAM user in the account.
  class DuplicateCertificateException < ServiceError
    query_error
  end

  # The request was rejected because the SSH public key is already
  # associated with the specified IAM user.
  class DuplicateSSHPublicKeyException < ServiceError
    query_error
  end

  class EnableMFADeviceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM user for whom you want to enable the MFA device.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The serial number that uniquely identifies the MFA device. For virtual
    # MFA devices, the serial number is the device ARN.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: =,.@:/-
    member serial_number : ::String, "SerialNumber", required: true,
      query: {key: "SerialNumber", kind: :scalar}

    # **Required.**
    # An authentication code emitted by the device.
    #
    # The format for this parameter is a string of six digits.
    #
    # **Important:**
    #
    # Submit your request immediately after generating the authentication
    # codes. If you generate the codes and then wait too long to submit the
    # request, the MFA device successfully associates with the user but the
    # MFA device becomes out of sync. This happens because time-based
    # one-time passwords (TOTP) expire after a short period of time. If this
    # happens, you can [resync the
    # device](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_mfa_sync.html).
    member authentication_code1 : ::String, "AuthenticationCode1", required: true,
      query: {key: "AuthenticationCode1", kind: :scalar}

    # **Required.**
    # A subsequent authentication code emitted by the device.
    #
    # The format for this parameter is a string of six digits.
    #
    # **Important:**
    #
    # Submit your request immediately after generating the authentication
    # codes. If you generate the codes and then wait too long to submit the
    # request, the MFA device successfully associates with the user but the
    # MFA device becomes out of sync. This happens because time-based
    # one-time passwords (TOTP) expire after a short period of time. If this
    # happens, you can [resync the
    # device](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_mfa_sync.html).
    member authentication_code2 : ::String, "AuthenticationCode2", required: true,
      query: {key: "AuthenticationCode2", kind: :scalar}

    define_shape_methods
  end

  class EnableOrganizationLevelResourcesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class EnableOrganizationLevelResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier (ID) of the organization that the calling
    # account belongs to.
    member organization_id : ::String, "OrganizationId",
      xml_read: {name: "OrganizationId", kind: :read_text}

    # The features that are enabled for your organization after this call.
    # This is the organization's complete set of enabled features, not only
    # the feature that you enabled.
    member enabled_features : ::Array((AWS::IAM::FeatureType | ::String)), "EnabledFeatures",
      xml_read: {name: "EnabledFeatures", kind: :list, elem: :enum}

    define_shape_methods
  end

  class EnableOrganizationsRootCredentialsManagementRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class EnableOrganizationsRootCredentialsManagementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier (ID) of an organization.
    member organization_id : ::String, "OrganizationId",
      xml_read: {name: "OrganizationId", kind: :read_text}

    # The features you have enabled for centralized root access.
    member enabled_features : ::Array((AWS::IAM::FeatureType | ::String)), "EnabledFeatures",
      xml_read: {name: "EnabledFeatures", kind: :list, elem: :enum}

    define_shape_methods
  end

  class EnableOrganizationsRootSessionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class EnableOrganizationsRootSessionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier (ID) of an organization.
    member organization_id : ::String, "OrganizationId",
      xml_read: {name: "OrganizationId", kind: :read_text}

    # The features you have enabled for centralized root access.
    member enabled_features : ::Array((AWS::IAM::FeatureType | ::String)), "EnabledFeatures",
      xml_read: {name: "EnabledFeatures", kind: :list, elem: :enum}

    define_shape_methods
  end

  class EnableOutboundWebIdentityFederationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique issuer URL for your Amazon Web Services account that hosts
    # the OpenID Connect (OIDC) discovery endpoints at
    # `/.well-known/openid-configuration and /.well-known/jwks.json`. The
    # OpenID Connect (OIDC) discovery endpoints contain verification keys
    # and metadata necessary for token verification.
    member issuer_identifier : ::String, "IssuerIdentifier",
      xml_read: {name: "IssuerIdentifier", kind: :read_text}

    define_shape_methods
  end

  class EnableWorkloadIdentityProviderOutboundSignerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity provider.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # **Required.**
    # The credential format to resume. The value must be `X509`. IAM rejects
    # `JWT`, because IAM manages the outbound signers for JWT credentials,
    # and you cannot disable, enable or delete them.
    member signer_type : (AWS::IAM::WorkloadIdentityOutboundSignerTypeType | ::String), "SignerType", required: true,
      query: {key: "SignerType", kind: :scalar}

    # The number of hours before each resumed signer starts signing.
    #
    # Default: 1.
    member signing_delay_in_hours : ::Int32, "SigningDelayInHours",
      query: {key: "SigningDelayInHours", kind: :scalar}

    define_shape_methods
  end

  class EnableWorkloadIdentityProviderOutboundSignerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # The request was rejected because it attempted to create a resource that
  # already exists.
  class EntityAlreadyExistsException < ServiceError
    query_error
  end

  # An object that contains details about when the IAM entities (users or
  # roles) were last used in an attempt to access the specified Amazon Web
  # Services service.
  #
  # This data type is a response element in the
  # [GetServiceLastAccessedDetailsWithEntities](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLastAccessedDetailsWithEntities.html)
  # operation.
  class EntityDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The `EntityInfo` object that contains details about the entity (user
    # or role).
    member entity_info : AWS::IAM::EntityInfo, "EntityInfo", required: true,
      xml_read: {name: "EntityInfo", kind: :struct}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the authenticated entity
    # last attempted to access Amazon Web Services. Amazon Web Services does
    # not report unauthenticated requests.
    #
    # This field is null if no IAM entities attempted to access the service
    # within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    member last_authenticated : ::Time, "LastAuthenticated",
      xml_read: {name: "LastAuthenticated", kind: :read_time}

    define_shape_methods
  end

  # Contains details about the specified entity (user or role).
  #
  # This data type is an element of the
  # [EntityDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_EntityDetails.html)
  # object.
  class EntityInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The name of the entity (user or role).
    member name : ::String, "Name", required: true,
      xml_read: {name: "Name", kind: :read_text}

    # **Required.**
    # The type of entity (user or role).
    member type_ : (AWS::IAM::PolicyOwnerEntityType | ::String), "Type", required: true,
      xml_read: {name: "Type", kind: :enum}

    # **Required.**
    # The identifier of the entity (user or role).
    member id : ::String, "Id", required: true,
      xml_read: {name: "Id", kind: :read_text}

    # The path to the entity (user or role). For more information about
    # paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member path : ::String, "Path",
      xml_read: {name: "Path", kind: :read_text}

    define_shape_methods
  end

  # The request was rejected because it referenced an entity that is
  # temporarily unmodifiable, such as a user name that was deleted and then
  # recreated. The error indicates that the request is likely to succeed if
  # you try again after waiting several minutes. The error message describes
  # the entity.
  class EntityTemporarilyUnmodifiableException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::EntityType, EntityType,
    {User, "User", ""},
    {Role, "Role", ""},
    {Group, "Group", ""},
    {LocalManagedPolicy, "LocalManagedPolicy", ""},
    {AwsManagedPolicy, "AWSManagedPolicy", ""},
  )

  # Contains information about the reason that the operation failed.
  #
  # This data type is used as a response element in the
  # [GetOrganizationsAccessReport](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetOrganizationsAccessReport.html),
  # [GetServiceLastAccessedDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLastAccessedDetails.html),
  # and
  # [GetServiceLastAccessedDetailsWithEntities](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLastAccessedDetailsWithEntities.html)
  # operations.
  class ErrorDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Detailed information about the reason that the operation failed.
    member message : ::String, "Message", required: true,
      xml_read: {name: "Message", kind: :read_text}

    # **Required.**
    # The error code associated with the operation failure.
    member code : ::String, "Code", required: true,
      xml_read: {name: "Code", kind: :read_text}

    define_shape_methods
  end

  # Contains the results of a simulation.
  #
  # This data type is used by the return parameter of `SimulateCustomPolicy`
  # and `SimulatePrincipalPolicy`.
  #
  # **Important:**
  #
  # The simulator now returns a single `EvaluationResult` per action,
  # regardless of how many resource ARNs are provided. Previously,
  # simulating one action against N resources returned N evaluation results,
  # each containing the same aggregate decision. The top-level fields
  # (`EvalDecision`, `MatchedStatements`, `MissingContextValues`,
  # `EvalDecisionDetails`) now represent the *aggregate* decision across all
  # requested resources. The top-level `EvalDecision` reflects the most
  # restrictive decision across all resources (for example, if any resource
  # produces `explicitDeny`, the top-level decision is `explicitDeny`).
  #
  # To see the decision for each individual resource, use
  # `ResourceSpecificResults`. If your application parses evaluation results
  # per resource ARN, update your code to read per-resource decisions from
  # `ResourceSpecificResults` rather than from the top-level result.
  class EvaluationResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the API operation tested on the indicated resource.
    member eval_action_name : ::String, "EvalActionName", required: true,
      xml_read: {name: "EvalActionName", kind: :read_text}

    # **Required.**
    # The result of the simulation.
    member eval_decision : (AWS::IAM::PolicyEvaluationDecisionType | ::String), "EvalDecision", required: true,
      xml_read: {name: "EvalDecision", kind: :enum}

    # The ARN template for the simulated resource type (for example,
    # `arn:${Partition}:s3:::${BucketName}/${KeyName}`), or `*` if no ARN
    # format is defined for the action. This is not a specific
    # customer-provided resource ARN. To find the decision for a specific
    # resource, use `ResourceSpecificResults`.
    #
    # **Note:**
    #
    # If you previously relied on `EvalResourceName` to identify which
    # specific resource a result applies to, you must now use the
    # `EvalResourceName` field within individual entries in
    # `ResourceSpecificResults` instead.
    member eval_resource_name : ::String, "EvalResourceName",
      xml_read: {name: "EvalResourceName", kind: :read_text}

    # A list of the statements in the input policies that determine the
    # result for this scenario. Remember that even if multiple statements
    # allow the operation on the resource, if only one statement denies that
    # operation, then the explicit deny overrides any allow. In addition,
    # the deny statement is the only entry included in the result.
    #
    # In the top-level result, this field contains the union of matched
    # statements across all requested resources. Only statements that
    # contributed to the reported decision are included. For per-resource
    # matched statements, see `ResourceSpecificResults`. This field doesn't
    # include statements from service control policies (SCPs). Only
    # statements from identity-based and resource-based policies appear
    # here.
    member matched_statements : ::Array(AWS::IAM::Statement), "MatchedStatements",
      xml_read: {name: "MatchedStatements", kind: :list, elem: :struct}

    # A list of context keys that are required by the included input
    # policies but that were not provided by one of the input parameters.
    # This list is used when the resource in a simulation is "*", either
    # explicitly, or when the `ResourceArns` parameter blank. If you include
    # a list of resources, then any missing context values are instead
    # included under the `ResourceSpecificResults` section. To discover the
    # context keys used by a set of policies, you can call
    # [GetContextKeysForCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForCustomPolicy.html)
    # or
    # [GetContextKeysForPrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForPrincipalPolicy.html).
    #
    # In the top-level result, this field contains the deduplicated set of
    # missing context values across all requested resources. This field
    # doesn't include context keys referenced by service control policies
    # (SCPs). Only context keys referenced by identity-based and
    # resource-based policies appear here.
    member missing_context_values : ::Array(::String), "MissingContextValues",
      xml_read: {name: "MissingContextValues", kind: :list, elem: :read_text}

    # A structure that details how Organizations and its service control
    # policies affect the results of the simulation. Only applies if the
    # simulated user's account is part of an organization.
    #
    # For resources that don't support organization-level evaluation, this
    # field is omitted from the top-level result. For per-resource details,
    # see `ResourceSpecificResults`.
    member organizations_decision_detail : AWS::IAM::OrganizationsDecisionDetail, "OrganizationsDecisionDetail",
      xml_read: {name: "OrganizationsDecisionDetail", kind: :struct}

    # Contains information about the effect that a permissions boundary has
    # on a policy simulation when the boundary is applied to an IAM entity.
    member permissions_boundary_decision_detail : AWS::IAM::PermissionsBoundaryDecisionDetail, "PermissionsBoundaryDecisionDetail",
      xml_read: {name: "PermissionsBoundaryDecisionDetail", kind: :struct}

    # Additional details about the results of the cross-account evaluation
    # decision. This parameter is populated for only cross-account
    # simulations. It contains a brief summary of how each policy type
    # contributes to the final evaluation decision.
    #
    # In the top-level result, this map reports the most restrictive
    # decision per policy type across all requested resources.
    #
    # If the simulation evaluates policies within the same account and
    # includes a resource ARN, then the parameter is present but the
    # response is empty. If the simulation evaluates policies within the
    # same account and specifies all resources (`*`), then the parameter is
    # not returned.
    #
    # When you make a cross-account request, Amazon Web Services evaluates
    # the request in the trusting account and the trusted account. The
    # request is allowed only if both evaluations return `true`. For more
    # information about how policies are evaluated, see [Evaluating policies
    # within a single
    # account](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html#policy-eval-basics).
    #
    # If an Organizations SCP included in the evaluation denies access, the
    # simulation ends. In this case, policy evaluation does not proceed any
    # further and this parameter is not returned.
    member eval_decision_details : ::Hash(::String, (AWS::IAM::PolicyEvaluationDecisionType | ::String)), "EvalDecisionDetails",
      xml_read: {name: "EvalDecisionDetails", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { (__enum_v = AWS::Core::XML.read_text(reader); PolicyEvaluationDecisionType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(PolicyEvaluationDecisionType, __enum_v)) })}

    # The individual results of the simulation of the API operation
    # specified in EvalActionName on each resource.
    member resource_specific_results : ::Array(AWS::IAM::ResourceSpecificResult), "ResourceSpecificResults",
      xml_read: {name: "ResourceSpecificResults", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The request failed because outbound identity federation is already
  # disabled for your Amazon Web Services account. You cannot disable the
  # feature multiple times
  class FeatureDisabledException < ServiceError
    query_error
  end

  # The request failed because outbound identity federation is already
  # enabled for your Amazon Web Services account. You cannot enable the
  # feature multiple times. To fetch the current configuration (including
  # the unique issuer URL), use the `GetOutboundWebIdentityFederationInfo`
  # operation.
  class FeatureEnabledException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::FeatureType, FeatureType,
    {RootCredentialsManagement, "RootCredentialsManagement", ""},
    {RootSessions, "RootSessions", ""},
    {OrganizationIamResources, "OrganizationIamResources", ""},
  )

  # Contains the response to a successful
  # [GenerateCredentialReport](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GenerateCredentialReport.html)
  # request.
  class GenerateCredentialReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Information about the state of the credential report.
    member state : (AWS::IAM::ReportStateType | ::String), "State",
      xml_read: {name: "State", kind: :enum}

    # Information about the credential report.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    define_shape_methods
  end

  class GenerateOrganizationsAccessReportRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The path of the Organizations entity (root, OU, or account). You can
    # build an entity path using the known structure of your organization.
    # For example, assume that your account ID is `123456789012` and its
    # parent OU ID is `ou-rge0-awsabcde`. The organization root ID is
    # `r-f6g7h8i9j0example` and your organization ID is `o-a1b2c3d4e5`. Your
    # entity path is
    # `o-a1b2c3d4e5/r-f6g7h8i9j0example/ou-rge0-awsabcde/123456789012`.
    member entity_path : ::String, "EntityPath", required: true,
      query: {key: "EntityPath", kind: :scalar}

    # The identifier of the Organizations service control policy (SCP). This
    # parameter is optional.
    #
    # This ID is used to generate information about when an account
    # principal that is limited by the SCP attempted to access an Amazon Web
    # Services service.
    member organizations_policy_id : ::String, "OrganizationsPolicyId",
      query: {key: "OrganizationsPolicyId", kind: :scalar}

    define_shape_methods
  end

  class GenerateOrganizationsAccessReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The job identifier that you can use in the
    # [GetOrganizationsAccessReport](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetOrganizationsAccessReport.html)
    # operation.
    member job_id : ::String, "JobId",
      xml_read: {name: "JobId", kind: :read_text}

    define_shape_methods
  end

  class GenerateServiceLastAccessedDetailsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of the IAM resource (user, group, role, or managed policy)
    # used to generate information about when the resource was last used in
    # an attempt to access an Amazon Web Services service.
    member arn : ::String, "Arn", required: true,
      query: {key: "Arn", kind: :scalar}

    # The level of detail that you want to generate. You can specify whether
    # you want to generate information about the last attempt to access
    # services or actions. If you specify service-level granularity, this
    # operation generates only service data. If you specify action-level
    # granularity, it generates service and action data. If you don't
    # include this optional parameter, the operation generates service data.
    member granularity : (AWS::IAM::AccessAdvisorUsageGranularityType | ::String), "Granularity",
      query: {key: "Granularity", kind: :scalar}

    define_shape_methods
  end

  class GenerateServiceLastAccessedDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The `JobId` that you can use in the
    # [GetServiceLastAccessedDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLastAccessedDetails.html)
    # or
    # [GetServiceLastAccessedDetailsWithEntities](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLastAccessedDetailsWithEntities.html)
    # operations. The `JobId` returned by
    # `GenerateServiceLastAccessedDetail` must be used by the same role
    # within a session, or by the same user when used to call
    # `GetServiceLastAccessedDetail`.
    member job_id : ::String, "JobId",
      xml_read: {name: "JobId", kind: :read_text}

    define_shape_methods
  end

  class GetAccessKeyLastUsedRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of an access key.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # can consist of any upper or lowercased letter or digit.
    member access_key_id : ::String, "AccessKeyId", required: true,
      query: {key: "AccessKeyId", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetAccessKeyLastUsed](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccessKeyLastUsed.html)
  # request. It is also returned as a member of the
  # [AccessKeyMetaData](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AccessKeyMetaData.html)
  # structure returned by the
  # [ListAccessKeys](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAccessKeys.html)
  # action.
  class GetAccessKeyLastUsedResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the IAM user that owns this access key.
    member user_name : ::String, "UserName",
      xml_read: {name: "UserName", kind: :read_text}

    # Contains information about the last time the access key was used.
    member access_key_last_used : AWS::IAM::AccessKeyLastUsed, "AccessKeyLastUsed",
      xml_read: {name: "AccessKeyLastUsed", kind: :struct}

    define_shape_methods
  end

  class GetAccountAuthorizationDetailsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A list of entity types used to filter the results. Only the entities
    # that match the types you specify are included in the output. Use the
    # value `LocalManagedPolicy` to include customer managed policies.
    #
    # The format for this parameter is a comma-separated (if more than one)
    # list of strings. Each string value in the list must be one of the
    # valid values listed below.
    member filter : ::Array((AWS::IAM::EntityType | ::String)), "Filter",
      query: {key: "Filter", kind: :list}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetAccountAuthorizationDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountAuthorizationDetails.html)
  # request.
  class GetAccountAuthorizationDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list containing information about IAM users.
    member user_detail_list : ::Array(AWS::IAM::UserDetail), "UserDetailList",
      xml_read: {name: "UserDetailList", kind: :list, elem: :struct}

    # A list containing information about IAM groups.
    member group_detail_list : ::Array(AWS::IAM::GroupDetail), "GroupDetailList",
      xml_read: {name: "GroupDetailList", kind: :list, elem: :struct}

    # A list containing information about IAM roles.
    member role_detail_list : ::Array(AWS::IAM::RoleDetail), "RoleDetailList",
      xml_read: {name: "RoleDetailList", kind: :list, elem: :struct}

    # A list containing information about managed policies.
    member policies : ::Array(AWS::IAM::ManagedPolicyDetail), "Policies",
      xml_read: {name: "Policies", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetAccountPasswordPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountPasswordPolicy.html)
  # request.
  class GetAccountPasswordPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure that contains details about the account's password policy.
    member password_policy : AWS::IAM::PasswordPolicy, "PasswordPolicy", required: true,
      xml_read: {name: "PasswordPolicy", kind: :struct}

    define_shape_methods
  end

  class GetAccountPropertiesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class GetAccountPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A map of account property key-value pairs. Keys are in the format
    # `Namespace/PropertyName`.
    member properties : ::Hash(::String, ::String), "Properties",
      xml_read: {name: "Properties", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetAccountSummary](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountSummary.html)
  # request.
  class GetAccountSummaryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A set of key–value pairs containing information about IAM entity
    # usage and IAM quotas.
    member summary_map : ::Hash((AWS::IAM::SummaryKeyType | ::String), ::Int32), "SummaryMap",
      xml_read: {name: "SummaryMap", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { (__enum_v = AWS::Core::XML.read_text(reader); SummaryKeyType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(SummaryKeyType, __enum_v)) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_i32(reader) })}

    define_shape_methods
  end

  class GetContextKeysForCustomPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A list of policies for which you want the list of context keys
    # referenced in those policies. Each document is specified as a string
    # containing the complete, valid JSON text of an IAM policy.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member policy_input_list : ::Array(::String), "PolicyInputList", required: true,
      query: {key: "PolicyInputList", kind: :list}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetContextKeysForPrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForPrincipalPolicy.html)
  # or
  # [GetContextKeysForCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForCustomPolicy.html)
  # request.
  class GetContextKeysForPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The list of context keys that are referenced in the input policies.
    member context_key_names : ::Array(::String), "ContextKeyNames",
      xml_read: {name: "ContextKeyNames", kind: :list, elem: :read_text}

    define_shape_methods
  end

  class GetContextKeysForPrincipalPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of a user, group, or role whose policies contain the context
    # keys that you want listed. If you specify a user, the list includes
    # context keys that are found in all policies that are attached to the
    # user. The list also includes all groups that the user is a member of.
    # If you pick a group or a role, then it includes only those context
    # keys that are found in policies attached to that entity. Note that all
    # parameters are shown in unencoded form here for clarity, but must be
    # URL encoded to be included as a part of a real HTML request.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_source_arn : ::String, "PolicySourceArn", required: true,
      query: {key: "PolicySourceArn", kind: :scalar}

    # An optional list of additional policies for which you want the list of
    # context keys that are referenced.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member policy_input_list : ::Array(::String), "PolicyInputList",
      query: {key: "PolicyInputList", kind: :list}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetCredentialReport](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetCredentialReport.html)
  # request.
  class GetCredentialReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Contains the credential report. The report is Base64-encoded.
    member content : ::Bytes, "Content",
      xml_read: {name: "Content", kind: :read_bytes}

    # The format (MIME type) of the credential report.
    member report_format : (AWS::IAM::ReportFormatType | ::String), "ReportFormat",
      xml_read: {name: "ReportFormat", kind: :enum}

    # The date and time when the credential report was created, in [ISO 8601
    # date-time format](http://www.iso.org/iso/iso8601).
    member generated_time : ::Time, "GeneratedTime",
      xml_read: {name: "GeneratedTime", kind: :read_time}

    define_shape_methods
  end

  class GetDelegationRequestRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the delegation request to retrieve.
    member delegation_request_id : ::String, "DelegationRequestId", required: true,
      query: {key: "DelegationRequestId", kind: :scalar}

    # Specifies whether to perform a permission check for the delegation
    # request.
    #
    # If set to true, the `GetDelegationRequest` API call will start a
    # permission check process. This process calculates whether the caller
    # has sufficient permissions to cover the asks from this delegation
    # request.
    #
    # Setting this parameter to true does not guarantee an answer in the
    # response. See the `PermissionCheckStatus` and the
    # `PermissionCheckResult` response attributes for further details.
    member delegation_permission_check : ::Bool, "DelegationPermissionCheck",
      query: {key: "DelegationPermissionCheck", kind: :scalar}

    define_shape_methods
  end

  class GetDelegationRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The delegation request object containing all details about the
    # request.
    member delegation_request : AWS::IAM::DelegationRequest, "DelegationRequest",
      xml_read: {name: "DelegationRequest", kind: :struct}

    # The status of the permission check for the delegation request.
    #
    # This value indicates the status of the process to check whether the
    # caller has sufficient permissions to cover the requested actions in
    # the delegation request. Since this is an asynchronous process, there
    # are three potential values:
    #
    # - `IN_PROGRESS` : The permission check process has started.
    # - `COMPLETED` : The permission check process has completed. The
    #   `PermissionCheckResult` will include the result.
    # - `FAILED` : The permission check process has failed.
    member permission_check_status : (AWS::IAM::PermissionCheckStatusType | ::String), "PermissionCheckStatus",
      xml_read: {name: "PermissionCheckStatus", kind: :enum}

    # The result of the permission check, indicating whether the caller has
    # sufficient permissions to cover the requested permissions. This is an
    # approximate result.
    #
    # - `ALLOWED` : The caller has sufficient permissions cover all the
    #   requested permissions.
    # - `DENIED` : The caller does not have sufficient permissions to cover
    #   all the requested permissions.
    # - `UNSURE` : It is not possible to determine whether the caller has
    #   all the permissions needed. This output is most likely for cases
    #   when the caller has permissions with conditions.
    member permission_check_result : (AWS::IAM::PermissionCheckResultType | ::String), "PermissionCheckResult",
      xml_read: {name: "PermissionCheckResult", kind: :enum}

    define_shape_methods
  end

  class GetGroupPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the group the policy is associated with.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # **Required.**
    # The name of the policy document to get.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetGroupPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetGroupPolicy.html)
  # request.
  class GetGroupPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The group the policy is associated with.
    member group_name : ::String, "GroupName", required: true,
      xml_read: {name: "GroupName", kind: :read_text}

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "PolicyName", required: true,
      xml_read: {name: "PolicyName", kind: :read_text}

    # **Required.**
    # The policy document.
    #
    # IAM stores policies in JSON format. However, resources that were
    # created using CloudFormation templates can be formatted in YAML.
    # CloudFormation always converts a YAML policy to JSON format before
    # submitting it to IAM.
    member policy_document : ::String, "PolicyDocument", required: true,
      xml_read: {name: "PolicyDocument", kind: :read_text}

    define_shape_methods
  end

  class GetGroupRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the group.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetGroup](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetGroup.html)
  # request.
  class GetGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure that contains details about the group.
    member group : AWS::IAM::Group, "Group", required: true,
      xml_read: {name: "Group", kind: :struct}

    # **Required.**
    # A list of users in the group.
    member users : ::Array(AWS::IAM::User), "Users", required: true,
      xml_read: {name: "Users", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class GetHumanReadableSummaryRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # Arn of the entity to be summarized. At this time, the only supported
    # entity type is `delegation-request`
    member entity_arn : ::String, "EntityArn", required: true,
      query: {key: "EntityArn", kind: :scalar}

    # A string representing the locale to use for the summary generation.
    # The supported locale strings are based on the [Supported languages of
    # the Amazon Web Services Management
    # Console](/awsconsolehelpdocs/latest/gsg/change-language.html#supported-languages).
    member locale : ::String, "Locale",
      query: {key: "Locale", kind: :scalar}

    define_shape_methods
  end

  class GetHumanReadableSummaryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Summary content in the specified locale. Summary content is non-empty
    # only if the `SummaryState` is `AVAILABLE`.
    member summary_content : ::String, "SummaryContent",
      xml_read: {name: "SummaryContent", kind: :read_text}

    # The locale that this response was generated for. This maps to the
    # input locale.
    member locale : ::String, "Locale",
      xml_read: {name: "Locale", kind: :read_text}

    # State of summary generation. This generation process is asynchronous
    # and this attribute indicates the state of the generation process.
    member summary_state : (AWS::IAM::SummaryStateType | ::String), "SummaryState",
      xml_read: {name: "SummaryState", kind: :enum}

    define_shape_methods
  end

  class GetInstanceProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the instance profile to get information about.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member instance_profile_name : ::String, "InstanceProfileName", required: true,
      query: {key: "InstanceProfileName", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetInstanceProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetInstanceProfile.html)
  # request.
  class GetInstanceProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure containing details about the instance profile.
    member instance_profile : AWS::IAM::InstanceProfile, "InstanceProfile", required: true,
      xml_read: {name: "InstanceProfile", kind: :struct}

    define_shape_methods
  end

  class GetLoginProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user whose login profile you want to retrieve.
    #
    # This parameter is optional. If no user name is included, it defaults
    # to the principal making the request. When you make this request with
    # root user credentials, you must use an
    # [AssumeRoot](https://docs.aws.amazon.com/STS/latest/APIReference/API_AssumeRoot.html)
    # session to omit the user name.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetLoginProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetLoginProfile.html)
  # request.
  class GetLoginProfileResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure containing the user name and the profile creation date for
    # the user.
    member login_profile : AWS::IAM::LoginProfile, "LoginProfile", required: true,
      xml_read: {name: "LoginProfile", kind: :struct}

    define_shape_methods
  end

  class GetMFADeviceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # Serial number that uniquely identifies the MFA device. For this API,
    # we only accept FIDO security key
    # [ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html).
    member serial_number : ::String, "SerialNumber", required: true,
      query: {key: "SerialNumber", kind: :scalar}

    # The friendly name identifying the user.
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    define_shape_methods
  end

  class GetMFADeviceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Serial number that uniquely identifies the MFA device. For this API,
    # we only accept FIDO security key
    # [ARNs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference-arns.html).
    member serial_number : ::String, "SerialNumber", required: true,
      xml_read: {name: "SerialNumber", kind: :read_text}

    # The friendly name identifying the user.
    member user_name : ::String, "UserName",
      xml_read: {name: "UserName", kind: :read_text}

    # The date that a specified user's MFA device was first enabled.
    member enable_date : ::Time, "EnableDate",
      xml_read: {name: "EnableDate", kind: :read_time}

    # The certifications of a specified user's MFA device. We currently
    # provide FIPS-140-2, FIPS-140-3, and FIDO certification levels obtained
    # from [FIDO Alliance Metadata Service
    # (MDS)](https://fidoalliance.org/metadata/).
    member certifications : ::Hash(::String, ::String), "Certifications",
      xml_read: {name: "Certifications", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })}

    define_shape_methods
  end

  class GetOpenIDConnectProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the OIDC provider resource object in
    # IAM to get information for. You can get a list of OIDC provider
    # resource ARNs by using the
    # [ListOpenIDConnectProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListOpenIDConnectProviders.html)
    # operation.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member open_id_connect_provider_arn : ::String, "OpenIDConnectProviderArn", required: true,
      query: {key: "OpenIDConnectProviderArn", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetOpenIDConnectProvider.html)
  # request.
  class GetOpenIDConnectProviderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The URL that the IAM OIDC provider resource object is associated with.
    # For more information, see
    # [CreateOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateOpenIDConnectProvider.html).
    member url : ::String, "Url",
      xml_read: {name: "Url", kind: :read_text}

    # A list of client IDs (also known as audiences) that are associated
    # with the specified IAM OIDC provider resource object. For more
    # information, see
    # [CreateOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateOpenIDConnectProvider.html).
    member client_id_list : ::Array(::String), "ClientIDList",
      xml_read: {name: "ClientIDList", kind: :list, elem: :read_text}

    # A list of certificate thumbprints that are associated with the
    # specified IAM OIDC provider resource object. For more information, see
    # [CreateOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateOpenIDConnectProvider.html).
    member thumbprint_list : ::Array(::String), "ThumbprintList",
      xml_read: {name: "ThumbprintList", kind: :list, elem: :read_text}

    # The date and time when the IAM OIDC provider resource object was
    # created in the Amazon Web Services account.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    # A list of tags that are attached to the specified IAM OIDC provider.
    # The returned list of tags is sorted by tag key. For more information
    # about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # The trusted identity propagation context provider configuration
    # associated with the IAM OIDC provider resource object. For more
    # information, see
    # [ContextProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ContextProvider.html).
    #
    # This element is returned only when a trusted identity propagation
    # context provider is configured for the OIDC provider.
    member context_provider : AWS::IAM::ContextProvider, "ContextProvider",
      xml_read: {name: "ContextProvider", kind: :struct}

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance
    # associated with the IAM OIDC provider resource object.
    #
    # For the format, see
    # [InstanceMetadata](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_InstanceMetadata.html)
    # in the *IAM Identity Center API Reference*.
    #
    # This element is returned only when an IAM Identity Center instance is
    # associated with the OIDC provider.
    member identity_center_instance_arn : ::String, "IdentityCenterInstanceArn",
      xml_read: {name: "IdentityCenterInstanceArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the identity store that is resolved
    # from the associated IAM Identity Center instance.
    #
    # For the format, see
    # [InstanceMetadata](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_InstanceMetadata.html)
    # in the *IAM Identity Center API Reference*.
    #
    # This element is returned only when an IAM Identity Center instance is
    # associated with the OIDC provider.
    member identity_store_arn : ::String, "IdentityStoreArn",
      xml_read: {name: "IdentityStoreArn", kind: :read_text}

    define_shape_methods
  end

  class GetOrganizationsAccessReportRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the request generated by the
    # [GenerateOrganizationsAccessReport](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GenerateOrganizationsAccessReport.html)
    # operation.
    member job_id : ::String, "JobId", required: true,
      query: {key: "JobId", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # The key that is used to sort the results. If you choose the namespace
    # key, the results are returned in alphabetical order. If you choose the
    # time key, the results are sorted numerically by the date and time.
    member sort_key : (AWS::IAM::SortKeyType | ::String), "SortKey",
      query: {key: "SortKey", kind: :scalar}

    define_shape_methods
  end

  class GetOrganizationsAccessReportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The status of the job.
    member job_status : (AWS::IAM::JobStatusType | ::String), "JobStatus", required: true,
      xml_read: {name: "JobStatus", kind: :enum}

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the report job was
    # created.
    member job_creation_date : ::Time, "JobCreationDate", required: true,
      xml_read: {name: "JobCreationDate", kind: :read_time}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the generated report job
    # was completed or failed.
    #
    # This field is null if the job is still in progress, as indicated by a
    # job status value of `IN_PROGRESS`.
    member job_completion_date : ::Time, "JobCompletionDate",
      xml_read: {name: "JobCompletionDate", kind: :read_time}

    # The number of services that the applicable SCPs allow account
    # principals to access.
    member number_of_services_accessible : ::Int32, "NumberOfServicesAccessible",
      xml_read: {name: "NumberOfServicesAccessible", kind: :read_i32}

    # The number of services that account principals are allowed but did not
    # attempt to access.
    member number_of_services_not_accessed : ::Int32, "NumberOfServicesNotAccessed",
      xml_read: {name: "NumberOfServicesNotAccessed", kind: :read_i32}

    # An object that contains details about the most recent attempt to
    # access the service.
    member access_details : ::Array(AWS::IAM::AccessDetail), "AccessDetails",
      xml_read: {name: "AccessDetails", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    member error_details : AWS::IAM::ErrorDetails, "ErrorDetails",
      xml_read: {name: "ErrorDetails", kind: :struct}

    define_shape_methods
  end

  class GetOutboundWebIdentityFederationInfoResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A unique issuer URL for your Amazon Web Services account that hosts
    # the OpenID Connect (OIDC) discovery endpoints at
    # `/.well-known/openid-configuration and /.well-known/jwks.json`. The
    # OpenID Connect (OIDC) discovery endpoints contain verification keys
    # and metadata necessary for token verification.
    member issuer_identifier : ::String, "IssuerIdentifier",
      xml_read: {name: "IssuerIdentifier", kind: :read_text}

    # Indicates whether outbound identity federation is currently enabled
    # for your Amazon Web Services account. When true, IAM principals in the
    # account can call the `GetWebIdentityToken` API to obtain JSON Web
    # Tokens (JWTs) for authentication with external services.
    member jwt_vending_enabled : ::Bool, "JwtVendingEnabled", default: false,
      xml_read: {name: "JwtVendingEnabled", kind: :read_bool}

    define_shape_methods
  end

  class GetPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the managed policy that you want
    # information about.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicy.html)
  # request.
  class GetPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A structure containing details about the policy.
    member policy : AWS::IAM::Policy, "Policy",
      xml_read: {name: "Policy", kind: :struct}

    define_shape_methods
  end

  class GetPolicyVersionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the managed policy that you want
    # information about.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    # **Required.**
    # Identifies the policy version to retrieve.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # consists of the lowercase letter 'v' followed by one or two digits,
    # and optionally followed by a period '.' and a string of letters and
    # digits.
    member version_id : ::String, "VersionId", required: true,
      query: {key: "VersionId", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetPolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicyVersion.html)
  # request.
  class GetPolicyVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A structure containing details about the policy version.
    member policy_version : AWS::IAM::PolicyVersion, "PolicyVersion",
      xml_read: {name: "PolicyVersion", kind: :struct}

    define_shape_methods
  end

  class GetRolePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the role associated with the policy.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # The name of the policy document to get.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetRolePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetRolePolicy.html)
  # request.
  class GetRolePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The role the policy is associated with.
    member role_name : ::String, "RoleName", required: true,
      xml_read: {name: "RoleName", kind: :read_text}

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "PolicyName", required: true,
      xml_read: {name: "PolicyName", kind: :read_text}

    # **Required.**
    # The policy document.
    #
    # IAM stores policies in JSON format. However, resources that were
    # created using CloudFormation templates can be formatted in YAML.
    # CloudFormation always converts a YAML policy to JSON format before
    # submitting it to IAM.
    member policy_document : ::String, "PolicyDocument", required: true,
      xml_read: {name: "PolicyDocument", kind: :read_text}

    define_shape_methods
  end

  class GetRoleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM role to get information about.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetRole.html)
  # request.
  class GetRoleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure containing details about the IAM role.
    member role : AWS::IAM::Role, "Role", required: true,
      xml_read: {name: "Role", kind: :struct}

    define_shape_methods
  end

  class GetRoleTemplateVersionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the role template whose version you
    # want to retrieve.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member template_arn : ::String, "TemplateArn", required: true,
      query: {key: "TemplateArn", kind: :scalar}

    # The minor version of the role template to retrieve. If you do not
    # specify a minor version, the service returns the template's default
    # minor version.
    member minor_version : ::Int32, "MinorVersion",
      query: {key: "MinorVersion", kind: :scalar}

    define_shape_methods
  end

  class GetRoleTemplateVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure that contains details about the requested role template
    # version.
    member role_template_version : AWS::IAM::RoleTemplateVersion, "RoleTemplateVersion", required: true,
      xml_read: {name: "RoleTemplateVersion", kind: :struct}

    define_shape_methods
  end

  class GetSAMLProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the SAML provider resource object in
    # IAM to get information about.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member saml_provider_arn : ::String, "SAMLProviderArn", required: true,
      query: {key: "SAMLProviderArn", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetSAMLProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetSAMLProvider.html)
  # request.
  class GetSAMLProviderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier assigned to the SAML provider.
    member saml_provider_uuid : ::String, "SAMLProviderUUID",
      xml_read: {name: "SAMLProviderUUID", kind: :read_text}

    # The XML metadata document that includes information about an identity
    # provider.
    member saml_metadata_document : ::String, "SAMLMetadataDocument",
      xml_read: {name: "SAMLMetadataDocument", kind: :read_text}

    # The trusted identity propagation context provider configuration
    # associated with the SAML provider. For more information, see
    # [ContextProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ContextProvider.html).
    #
    # This element is returned only when a trusted identity propagation
    # context provider is configured for the SAML provider.
    member context_provider : AWS::IAM::ContextProvider, "ContextProvider",
      xml_read: {name: "ContextProvider", kind: :struct}

    # The key hashes associated with the SAML provider, grouped by identity
    # provider issuer. For more information, see
    # [SAMLKeyHashEntry](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SAMLKeyHashEntry.html).
    member saml_key_hashes : ::Array(AWS::IAM::SAMLKeyHashEntry), "SAMLKeyHashes",
      xml_read: {name: "SAMLKeyHashes", kind: :list, elem: :struct}

    # The date and time when the SAML provider was created.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    # The expiration date and time for the SAML provider.
    member valid_until : ::Time, "ValidUntil",
      xml_read: {name: "ValidUntil", kind: :read_time}

    # A list of tags that are attached to the specified IAM SAML provider.
    # The returned list of tags is sorted by tag key. For more information
    # about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # Specifies the encryption setting for the SAML provider.
    member assertion_encryption_mode : (AWS::IAM::AssertionEncryptionModeType | ::String), "AssertionEncryptionMode",
      xml_read: {name: "AssertionEncryptionMode", kind: :enum}

    # The private key metadata for the SAML provider.
    member private_key_list : ::Array(AWS::IAM::SAMLPrivateKey), "PrivateKeyList",
      xml_read: {name: "PrivateKeyList", kind: :list, elem: :struct}

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance
    # associated with the SAML provider.
    #
    # For the format, see
    # [InstanceMetadata](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_InstanceMetadata.html)
    # in the *IAM Identity Center API Reference*.
    #
    # This element is returned only when an IAM Identity Center instance is
    # associated with the SAML provider.
    member identity_center_instance_arn : ::String, "IdentityCenterInstanceArn",
      xml_read: {name: "IdentityCenterInstanceArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the identity store that is resolved
    # from the associated IAM Identity Center instance.
    #
    # For the format, see
    # [InstanceMetadata](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_InstanceMetadata.html)
    # in the *IAM Identity Center API Reference*.
    #
    # This element is returned only when an IAM Identity Center instance is
    # associated with the SAML provider.
    member identity_store_arn : ::String, "IdentityStoreArn",
      xml_read: {name: "IdentityStoreArn", kind: :read_text}

    define_shape_methods
  end

  class GetSSHPublicKeyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM user associated with the SSH public key.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The unique identifier for the SSH public key.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # can consist of any upper or lowercased letter or digit.
    member ssh_public_key_id : ::String, "SSHPublicKeyId", required: true,
      query: {key: "SSHPublicKeyId", kind: :scalar}

    # **Required.**
    # Specifies the public key encoding format to use in the response. To
    # retrieve the public key in ssh-rsa format, use `SSH`. To retrieve the
    # public key in PEM format, use `PEM`.
    member encoding : (AWS::IAM::EncodingType | ::String), "Encoding", required: true,
      query: {key: "Encoding", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetSSHPublicKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetSSHPublicKey.html)
  # request.
  class GetSSHPublicKeyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A structure containing details about the SSH public key.
    member ssh_public_key : AWS::IAM::SSHPublicKey, "SSHPublicKey",
      xml_read: {name: "SSHPublicKey", kind: :struct}

    define_shape_methods
  end

  class GetServerCertificateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the server certificate you want to retrieve information
    # about.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member server_certificate_name : ::String, "ServerCertificateName", required: true,
      query: {key: "ServerCertificateName", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetServerCertificate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServerCertificate.html)
  # request.
  class GetServerCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure containing details about the server certificate.
    member server_certificate : AWS::IAM::ServerCertificate, "ServerCertificate", required: true,
      xml_read: {name: "ServerCertificate", kind: :struct}

    define_shape_methods
  end

  class GetServiceLastAccessedDetailsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the request generated by the
    # [GenerateServiceLastAccessedDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GenerateServiceLastAccessedDetails.html)
    # operation. The `JobId` returned by `GenerateServiceLastAccessedDetail`
    # must be used by the same role within a session, or by the same user
    # when used to call `GetServiceLastAccessedDetail`.
    member job_id : ::String, "JobId", required: true,
      query: {key: "JobId", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class GetServiceLastAccessedDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The status of the job.
    member job_status : (AWS::IAM::JobStatusType | ::String), "JobStatus", required: true,
      xml_read: {name: "JobStatus", kind: :enum}

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the report job was
    # created.
    member job_creation_date : ::Time, "JobCreationDate", required: true,
      xml_read: {name: "JobCreationDate", kind: :read_time}

    # **Required.**
    # A `ServiceLastAccessed` object that contains details about the most
    # recent attempt to access the service.
    member services_last_accessed : ::Array(AWS::IAM::ServiceLastAccessed), "ServicesLastAccessed", required: true,
      xml_read: {name: "ServicesLastAccessed", kind: :list, elem: :struct}

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the generated report job
    # was completed or failed.
    #
    # This field is null if the job is still in progress, as indicated by a
    # job status value of `IN_PROGRESS`.
    member job_completion_date : ::Time, "JobCompletionDate", required: true,
      xml_read: {name: "JobCompletionDate", kind: :read_time}

    # The type of job. Service jobs return information about when each
    # service was last accessed. Action jobs also include information about
    # when tracked actions within the service were last accessed.
    member job_type : (AWS::IAM::AccessAdvisorUsageGranularityType | ::String), "JobType",
      xml_read: {name: "JobType", kind: :enum}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # An object that contains details about the reason the operation failed.
    member error : AWS::IAM::ErrorDetails, "Error",
      xml_read: {name: "Error", kind: :struct}

    define_shape_methods
  end

  class GetServiceLastAccessedDetailsWithEntitiesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ID of the request generated by the
    # `GenerateServiceLastAccessedDetails` operation.
    member job_id : ::String, "JobId", required: true,
      query: {key: "JobId", kind: :scalar}

    # **Required.**
    # The service namespace for an Amazon Web Services service. Provide the
    # service namespace to learn when the IAM entity last attempted to
    # access the specified service.
    #
    # To learn the service namespace for a service, see [Actions, resources,
    # and condition keys for Amazon Web Services
    # services](https://docs.aws.amazon.com/service-authorization/latest/reference/reference_policies_actions-resources-contextkeys.html)
    # in the *IAM User Guide*. Choose the name of the service to view
    # details for that service. In the first paragraph, find the service
    # prefix. For example, `(service prefix: a4b)`. For more information
    # about service namespaces, see [Amazon Web Services service
    # namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#genref-aws-service-namespaces)
    # in the *Amazon Web Services General Reference*.
    member service_namespace : ::String, "ServiceNamespace", required: true,
      query: {key: "ServiceNamespace", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  class GetServiceLastAccessedDetailsWithEntitiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The status of the job.
    member job_status : (AWS::IAM::JobStatusType | ::String), "JobStatus", required: true,
      xml_read: {name: "JobStatus", kind: :enum}

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the report job was
    # created.
    member job_creation_date : ::Time, "JobCreationDate", required: true,
      xml_read: {name: "JobCreationDate", kind: :read_time}

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the generated report job
    # was completed or failed.
    #
    # This field is null if the job is still in progress, as indicated by a
    # job status value of `IN_PROGRESS`.
    member job_completion_date : ::Time, "JobCompletionDate", required: true,
      xml_read: {name: "JobCompletionDate", kind: :read_time}

    # **Required.**
    # An `EntityDetailsList` object that contains details about when an IAM
    # entity (user or role) used group or policy permissions in an attempt
    # to access the specified Amazon Web Services service.
    member entity_details_list : ::Array(AWS::IAM::EntityDetails), "EntityDetailsList", required: true,
      xml_read: {name: "EntityDetailsList", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # An object that contains details about the reason the operation failed.
    member error : AWS::IAM::ErrorDetails, "Error",
      xml_read: {name: "Error", kind: :struct}

    define_shape_methods
  end

  class GetServiceLinkedRoleDeletionStatusRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The deletion task identifier. This identifier is returned by the
    # [DeleteServiceLinkedRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteServiceLinkedRole.html)
    # operation in the format `task/aws-service-role///`.
    member deletion_task_id : ::String, "DeletionTaskId", required: true,
      query: {key: "DeletionTaskId", kind: :scalar}

    define_shape_methods
  end

  class GetServiceLinkedRoleDeletionStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The status of the deletion.
    member status : (AWS::IAM::DeletionTaskStatusType | ::String), "Status", required: true,
      xml_read: {name: "Status", kind: :enum}

    # An object that contains details about the reason the deletion failed.
    member reason : AWS::IAM::DeletionTaskFailureReasonType, "Reason",
      xml_read: {name: "Reason", kind: :struct}

    define_shape_methods
  end

  class GetUserPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the user who the policy is associated with.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The name of the policy document to get.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetUserPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetUserPolicy.html)
  # request.
  class GetUserPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The user the policy is associated with.
    member user_name : ::String, "UserName", required: true,
      xml_read: {name: "UserName", kind: :read_text}

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "PolicyName", required: true,
      xml_read: {name: "PolicyName", kind: :read_text}

    # **Required.**
    # The policy document.
    #
    # IAM stores policies in JSON format. However, resources that were
    # created using CloudFormation templates can be formatted in YAML.
    # CloudFormation always converts a YAML policy to JSON format before
    # submitting it to IAM.
    member policy_document : ::String, "PolicyDocument", required: true,
      xml_read: {name: "PolicyDocument", kind: :read_text}

    define_shape_methods
  end

  class GetUserRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user to get information about.
    #
    # This parameter is optional. If it is not included, it defaults to the
    # user making the request. This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetUser](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetUser.html)
  # request.
  class GetUserResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A structure containing details about the IAM user.
    #
    # **Important:**
    #
    # Due to a service issue, password last used data does not include
    # password use from May 3, 2018 22:50 PDT to May 23, 2018 14:08 PDT.
    # This affects [last
    # sign-in](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_finding-unused.html)
    # dates shown in the IAM console and password last used dates in the
    # [IAM credential
    # report](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_getting-report.html),
    # and returned by this operation. If users signed in during the affected
    # time, the password last used date that is returned is the date the
    # user last signed in before May 3, 2018. For users that signed in after
    # May 23, 2018 14:08 PDT, the returned password last used date is
    # accurate.
    #
    # You can use password last used information to identify unused
    # credentials for deletion. For example, you might delete users who did
    # not sign in to Amazon Web Services in the last 90 days. In cases like
    # this, we recommend that you adjust your evaluation window to include
    # dates after May 23, 2018. Alternatively, if your users use access keys
    # to access Amazon Web Services programmatically you can refer to access
    # key last used information because it is accurate for all dates.
    member user : AWS::IAM::User, "User", required: true,
      xml_read: {name: "User", kind: :struct}

    define_shape_methods
  end

  class GetWorkloadIdentityProviderDeletionStatusRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identifier of the deletion to read, which is the value returned by
    # [DeleteWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProvider.html).
    member deletion_task_id : ::String, "DeletionTaskId", required: true,
      query: {key: "DeletionTaskId", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetWorkloadIdentityProviderDeletionStatus](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProviderDeletionStatus.html)
  # request.
  class GetWorkloadIdentityProviderDeletionStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the provider the deletion applied
    # to.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      xml_read: {name: "WorkloadIdentityProviderArn", kind: :read_text}

    # **Required.**
    # The state of the deletion. `SUCCEEDED` means the deletion completed.
    member status : (AWS::IAM::DeletionTaskStatusType | ::String), "Status", required: true,
      xml_read: {name: "Status", kind: :enum}

    define_shape_methods
  end

  class GetWorkloadIdentityProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the provider to read.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    define_shape_methods
  end

  class GetWorkloadIdentityProviderResourcePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the provider whose resource policy
    # you want to read.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetWorkloadIdentityProviderResourcePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProviderResourcePolicy.html)
  # request.
  class GetWorkloadIdentityProviderResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The provider's Amazon Resource Name (ARN). Note that this element is
    # named `Arn`, not `WorkloadIdentityProviderArn` as on the request.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The resource policy attached to the provider, returned exactly as
    # stored.
    member policy_document : ::String, "PolicyDocument", required: true,
      xml_read: {name: "PolicyDocument", kind: :read_text}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProvider.html)
  # request.
  class GetWorkloadIdentityProviderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) specifying the provider. For more
    # information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The scope the provider was created at.
    member resource_scope : (AWS::IAM::WorkloadIdentityProviderScopeType | ::String), "ResourceScope", required: true,
      xml_read: {name: "ResourceScope", kind: :enum}

    # **Required.**
    # The friendly name of the provider.
    member provider_name : ::String, "ProviderName", required: true,
      xml_read: {name: "ProviderName", kind: :read_text}

    # **Required.**
    # The unique identifier of the provider, which does not change for the
    # life of the provider. IAM prefixes it with `AWPA` for an
    # account-scoped provider and `AWPO` for an organization-scoped
    # provider.
    member provider_id : ::String, "ProviderId", required: true,
      xml_read: {name: "ProviderId", kind: :read_text}

    # **Required.**
    # The naming scheme of the provider. `SPIFFE` roots every identifier at
    # the provider's domain, and `NONE` renders the path alone.
    member scheme : (AWS::IAM::WorkloadIdentityProviderSchemeType | ::String), "Scheme", required: true,
      xml_read: {name: "Scheme", kind: :enum}

    # **Required.**
    # The date and time, in ISO 8601 date-time format, when the provider was
    # created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # The description of the provider. Present only when the provider
    # carries one.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The domain that roots the identifiers minted under the provider.
    # Present only when a domain is claimed.
    member workload_identity_domain : ::String, "WorkloadIdentityDomain",
      xml_read: {name: "WorkloadIdentityDomain", kind: :read_text}

    # The provider's outbound signing material. Present only when the
    # provider holds signing material.
    #
    # This element reports at most ten signers per credential format and
    # omits retired entries. To see every entry, including retired ones,
    # call
    # [ListWorkloadIdentityProviderOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviderOutboundSigners.html).
    member outbound_signers : AWS::IAM::WorkloadIdentityOutboundSigners, "OutboundSigners",
      xml_read: {name: "OutboundSigners", kind: :struct}

    # The tags attached to the provider. Present only when the provider
    # carries tags. For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  class GetWorkloadIdentityTemplateAttestationPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the template whose policy is
    # retrieved.
    member workload_identity_template_arn : ::String, "WorkloadIdentityTemplateArn", required: true,
      query: {key: "WorkloadIdentityTemplateArn", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetWorkloadIdentityTemplateAttestationPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityTemplateAttestationPolicy.html)
  # request.
  class GetWorkloadIdentityTemplateAttestationPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the template, echoed from the
    # request.
    member workload_identity_template_arn : ::String, "WorkloadIdentityTemplateArn", required: true,
      xml_read: {name: "WorkloadIdentityTemplateArn", kind: :read_text}

    # **Required.**
    # The template's attestation policy. A success always carries a policy.
    member attestation_policy : ::String, "AttestationPolicy", required: true,
      xml_read: {name: "AttestationPolicy", kind: :read_text}

    define_shape_methods
  end

  class GetWorkloadIdentityTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the template to retrieve.
    member workload_identity_template_arn : ::String, "WorkloadIdentityTemplateArn", required: true,
      query: {key: "WorkloadIdentityTemplateArn", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [GetWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityTemplate.html)
  # request.
  class GetWorkloadIdentityTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the template.
    member name : ::String, "Name", required: true,
      xml_read: {name: "Name", kind: :read_text}

    # **Required.**
    # The template's immutable identifier, which is distinct from its ARN.
    # IAM prefixes it with `AWTA` for an account-scoped template and `AWTO`
    # for an organization-scoped template. A template that is deleted and
    # recreated under the same name keeps the ARN but gets a new identifier.
    member template_id : ::String, "TemplateId", required: true,
      xml_read: {name: "TemplateId", kind: :read_text}

    # **Required.**
    # The scope the template is stored at.
    member resource_scope : (AWS::IAM::WorkloadIdentityResourceScopeType | ::String), "ResourceScope", required: true,
      xml_read: {name: "ResourceScope", kind: :enum}

    # **Required.**
    # The template's own Amazon Resource Name (ARN). For more information
    # about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    #
    # For an `ORGANIZATION`-scoped template, the account segment of the ARN
    # is the organization ID, for example
    # `arn:aws:iam::o-abc123def4:workload-identity-template/PaymentsFleet`.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) of the provider the template was
    # created under.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      xml_read: {name: "WorkloadIdentityProviderArn", kind: :read_text}

    # **Required.**
    # The pattern that workload identifiers are rendered from.
    member path_pattern : ::String, "PathPattern", required: true,
      xml_read: {name: "PathPattern", kind: :read_text}

    # **Required.**
    # The date and time, in ISO 8601 date-time format, when the template was
    # created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # The description of the template. Omitted when the template carries
    # none.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The namespace the pattern sits under. Omitted when the template
    # carries none.
    member path_prefix : ::String, "PathPrefix",
      xml_read: {name: "PathPrefix", kind: :read_text}

    # The tags attached to the template. Omitted when the template carries
    # none. For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains information about an IAM group entity.
  #
  # This data type is used as a response element in the following
  # operations:
  #
  # - [CreateGroup](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateGroup.html)
  # - [GetGroup](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetGroup.html)
  # - [ListGroups](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListGroups.html)
  class Group
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The path to the group. For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member path : ::String, "Path", required: true,
      xml_read: {name: "Path", kind: :read_text}

    # **Required.**
    # The friendly name that identifies the group.
    member group_name : ::String, "GroupName", required: true,
      xml_read: {name: "GroupName", kind: :read_text}

    # **Required.**
    # The stable and unique string identifying the group. For more
    # information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member group_id : ::String, "GroupId", required: true,
      xml_read: {name: "GroupId", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) specifying the group. For more
    # information about ARNs and how to use them in policies, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the group was created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    define_shape_methods
  end

  # Contains information about an IAM group, including all of the group's
  # policies.
  #
  # This data type is used as a response element in the
  # [GetAccountAuthorizationDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountAuthorizationDetails.html)
  # operation.
  class GroupDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The path to the group. For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member path : ::String, "Path",
      xml_read: {name: "Path", kind: :read_text}

    # The friendly name that identifies the group.
    member group_name : ::String, "GroupName",
      xml_read: {name: "GroupName", kind: :read_text}

    # The stable and unique string identifying the group. For more
    # information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member group_id : ::String, "GroupId",
      xml_read: {name: "GroupId", kind: :read_text}

    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the group was created.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    # A list of the inline policies embedded in the group.
    member group_policy_list : ::Array(AWS::IAM::PolicyDetail), "GroupPolicyList",
      xml_read: {name: "GroupPolicyList", kind: :list, elem: :struct}

    # A list of the managed policies attached to the group.
    member attached_managed_policies : ::Array(AWS::IAM::AttachedPolicy), "AttachedManagedPolicies",
      xml_read: {name: "AttachedManagedPolicies", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains an inline policy template that the service embeds in roles that
  # you create from a role template.
  class InlinePolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the inline policy.
    member policy_name : ::String, "PolicyName", required: true,
      xml_read: {name: "PolicyName", kind: :read_text}

    # **Required.**
    # The inline policy document.
    member policy_document : ::String, "PolicyDocument", required: true,
      xml_read: {name: "PolicyDocument", kind: :read_text}

    define_shape_methods
  end

  # Identifies one or more inline policies that are embedded in IAM users,
  # groups, or roles, by the name of the policy together with the type and
  # name of the entity that it is attached to. Wildcard characters in the
  # entity name can match multiple entities, so a single identifier can
  # select more than one attached inline policy.
  class InlinePolicyIdentifierType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the inline policy.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # **Required.**
    # The type of IAM entity that the inline policy is attached to.
    member attachment_type : (AWS::IAM::AttachmentType | ::String), "AttachmentType", required: true,
      query: {key: "AttachmentType", kind: :scalar}

    # **Required.**
    # The name of the IAM user, group, or role that the inline policy is
    # attached to. Wildcard characters are supported to match multiple
    # entities: use at most one `*` (matches any sequence of characters,
    # including none), and any number of `?` (each matches exactly one
    # character).
    member attachment_name : ::String, "AttachmentName", required: true,
      query: {key: "AttachmentName", kind: :scalar}

    define_shape_methods
  end

  # Contains information about an instance profile.
  #
  # This data type is used as a response element in the following
  # operations:
  #
  # - [CreateInstanceProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateInstanceProfile.html)
  # - [GetInstanceProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetInstanceProfile.html)
  # - [ListInstanceProfiles](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListInstanceProfiles.html)
  # - [ListInstanceProfilesForRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListInstanceProfilesForRole.html)
  class InstanceProfile
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The path to the instance profile. For more information about paths,
    # see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member path : ::String, "Path", required: true,
      xml_read: {name: "Path", kind: :read_text}

    # **Required.**
    # The name identifying the instance profile.
    member instance_profile_name : ::String, "InstanceProfileName", required: true,
      xml_read: {name: "InstanceProfileName", kind: :read_text}

    # **Required.**
    # The stable and unique string identifying the instance profile. For
    # more information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member instance_profile_id : ::String, "InstanceProfileId", required: true,
      xml_read: {name: "InstanceProfileId", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) specifying the instance profile. For
    # more information about ARNs and how to use them in policies, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The date when the instance profile was created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # **Required.**
    # The role associated with the instance profile.
    member roles : ::Array(AWS::IAM::Role), "Roles", required: true,
      xml_read: {name: "Roles", kind: :list, elem: :struct}

    # A list of tags that are attached to the instance profile. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The request was rejected because the authentication code was not
  # recognized. The error message describes the specific error.
  class InvalidAuthenticationCodeException < ServiceError
    query_error
  end

  # The request was rejected because the certificate is invalid.
  class InvalidCertificateException < ServiceError
    query_error
  end

  # The request was rejected because an invalid or out-of-range value was
  # supplied for an input parameter.
  class InvalidInputException < ServiceError
    query_error
  end

  # The request was rejected because the public key is malformed or
  # otherwise invalid.
  class InvalidPublicKeyException < ServiceError
    query_error
  end

  # The request was rejected because the type of user for the transaction
  # was incorrect.
  class InvalidUserTypeException < ServiceError
    query_error
  end

  # The request was rejected because the public key certificate and the
  # private key do not match.
  class KeyPairMismatchException < ServiceError
    query_error
  end

  # The request was rejected because it attempted to create resources beyond
  # the current Amazon Web Services account limits. The error message
  # describes the limit exceeded.
  class LimitExceededException < ServiceError
    query_error
  end

  class ListAccessKeysRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListAccessKeys](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAccessKeys.html)
  # request.
  class ListAccessKeysResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of objects containing metadata about the access keys.
    member access_key_metadata : ::Array(AWS::IAM::AccessKeyMetadata), "AccessKeyMetadata", required: true,
      xml_read: {name: "AccessKeyMetadata", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListAccountAliasesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListAccountAliases](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAccountAliases.html)
  # request.
  class ListAccountAliasesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of aliases associated with the account. Amazon Web Services
    # supports only one alias per account.
    member account_aliases : ::Array(::String), "AccountAliases", required: true,
      xml_read: {name: "AccountAliases", kind: :list, elem: :read_text}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListAttachedGroupPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the group to list attached
    # policies for.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # The path prefix for filtering the results. This parameter is optional.
    # If it is not included, it defaults to a slash (/), listing all
    # policies.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListAttachedGroupPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAttachedGroupPolicies.html)
  # request.
  class ListAttachedGroupPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of the attached policies.
    member attached_policies : ::Array(AWS::IAM::AttachedPolicy), "AttachedPolicies",
      xml_read: {name: "AttachedPolicies", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListAttachedRolePoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the role to list attached
    # policies for.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # The path prefix for filtering the results. This parameter is optional.
    # If it is not included, it defaults to a slash (/), listing all
    # policies.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListAttachedRolePolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAttachedRolePolicies.html)
  # request.
  class ListAttachedRolePoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of the attached policies.
    member attached_policies : ::Array(AWS::IAM::AttachedPolicy), "AttachedPolicies",
      xml_read: {name: "AttachedPolicies", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListAttachedUserPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the user to list attached
    # policies for.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # The path prefix for filtering the results. This parameter is optional.
    # If it is not included, it defaults to a slash (/), listing all
    # policies.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListAttachedUserPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListAttachedUserPolicies.html)
  # request.
  class ListAttachedUserPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of the attached policies.
    member attached_policies : ::Array(AWS::IAM::AttachedPolicy), "AttachedPolicies",
      xml_read: {name: "AttachedPolicies", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListDelegationRequestsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The owner ID to filter delegation requests by.
    member owner_id : ::String, "OwnerId",
      query: {key: "OwnerId", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM may return fewer results, even when there are more
    # results available. In that case, the `IsTruncated` response element
    # returns `true`, and `Marker` contains a value to include in the
    # subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListDelegationRequestsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of delegation requests that match the specified criteria.
    member delegation_requests : ::Array(AWS::IAM::DelegationRequest), "DelegationRequests",
      xml_read: {name: "DelegationRequests", kind: :list, elem: :struct}

    # When `isTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items.
    member is_truncated : ::Bool, "isTruncated", default: false,
      xml_read: {name: "isTruncated", kind: :read_bool}

    define_shape_methods
  end

  class ListEntitiesForPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy for which you want
    # the versions.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    # The entity type to use for filtering the results.
    #
    # For example, when `EntityFilter` is `Role`, only the roles that are
    # attached to the specified policy are returned. This parameter is
    # optional. If it is not included, all attached entities (users, groups,
    # and roles) are returned. The argument for this parameter must be one
    # of the valid values listed below.
    member entity_filter : (AWS::IAM::EntityType | ::String), "EntityFilter",
      query: {key: "EntityFilter", kind: :scalar}

    # The path prefix for filtering the results. This parameter is optional.
    # If it is not included, it defaults to a slash (/), listing all
    # entities.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # The policy usage method to use for filtering the results.
    #
    # To list only permissions policies, set `PolicyUsageFilter` to
    # `PermissionsPolicy`. To list only the policies used to set permissions
    # boundaries, set the value to `PermissionsBoundary`.
    #
    # This parameter is optional. If it is not included, all policies are
    # returned.
    member policy_usage_filter : (AWS::IAM::PolicyUsageType | ::String), "PolicyUsageFilter",
      query: {key: "PolicyUsageFilter", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListEntitiesForPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListEntitiesForPolicy.html)
  # request.
  class ListEntitiesForPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of IAM groups that the policy is attached to.
    member policy_groups : ::Array(AWS::IAM::PolicyGroup), "PolicyGroups",
      xml_read: {name: "PolicyGroups", kind: :list, elem: :struct}

    # A list of IAM users that the policy is attached to.
    member policy_users : ::Array(AWS::IAM::PolicyUser), "PolicyUsers",
      xml_read: {name: "PolicyUsers", kind: :list, elem: :struct}

    # A list of IAM roles that the policy is attached to.
    member policy_roles : ::Array(AWS::IAM::PolicyRole), "PolicyRoles",
      xml_read: {name: "PolicyRoles", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListGroupPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the group to list policies for.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListGroupPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListGroupPolicies.html)
  # request.
  class ListGroupPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of policy names.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_names : ::Array(::String), "PolicyNames", required: true,
      xml_read: {name: "PolicyNames", kind: :list, elem: :read_text}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListGroupsForUserRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the user to list groups for.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListGroupsForUser](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListGroupsForUser.html)
  # request.
  class ListGroupsForUserResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of groups.
    member groups : ::Array(AWS::IAM::Group), "Groups", required: true,
      xml_read: {name: "Groups", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListGroupsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The path prefix for filtering the results. For example, the prefix
    # `/division_abc/subdivision_xyz/` gets all groups whose path starts
    # with `/division_abc/subdivision_xyz/`.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/), listing all groups. This parameter allows (through its
    # [regex pattern](http://wikipedia.org/wiki/regex)) a string of
    # characters consisting of either a forward slash (/) by itself or a
    # string that must begin and end with forward slashes. In addition, it
    # can contain any ASCII character from the ! (`\u0021`) through the DEL
    # character (`\u007F`), including most punctuation characters, digits,
    # and upper and lowercased letters.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListGroups](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListGroups.html)
  # request.
  class ListGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of groups.
    member groups : ::Array(AWS::IAM::Group), "Groups", required: true,
      xml_read: {name: "Groups", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListInstanceProfileTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM instance profile whose tags you want to see.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member instance_profile_name : ::String, "InstanceProfileName", required: true,
      query: {key: "InstanceProfileName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListInstanceProfileTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The list of tags that are currently attached to the IAM instance
    # profile. Each tag consists of a key name and an associated value. If
    # no tags are attached to the specified resource, the response contains
    # an empty list.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListInstanceProfilesForRoleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the role to list instance profiles for.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListInstanceProfilesForRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListInstanceProfilesForRole.html)
  # request.
  class ListInstanceProfilesForRoleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of instance profiles.
    member instance_profiles : ::Array(AWS::IAM::InstanceProfile), "InstanceProfiles", required: true,
      xml_read: {name: "InstanceProfiles", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListInstanceProfilesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The path prefix for filtering the results. For example, the prefix
    # `/application_abc/component_xyz/` gets all instance profiles whose
    # path starts with `/application_abc/component_xyz/`.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/), listing all instance profiles. This parameter allows
    # (through its [regex pattern](http://wikipedia.org/wiki/regex)) a
    # string of characters consisting of either a forward slash (/) by
    # itself or a string that must begin and end with forward slashes. In
    # addition, it can contain any ASCII character from the ! (`\u0021`)
    # through the DEL character (`\u007F`), including most punctuation
    # characters, digits, and upper and lowercased letters.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListInstanceProfiles](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListInstanceProfiles.html)
  # request.
  class ListInstanceProfilesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of instance profiles.
    member instance_profiles : ::Array(AWS::IAM::InstanceProfile), "InstanceProfiles", required: true,
      xml_read: {name: "InstanceProfiles", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListMFADeviceTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier for the IAM virtual MFA device whose tags you
    # want to see. For virtual MFA devices, the serial number is the same as
    # the ARN.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member serial_number : ::String, "SerialNumber", required: true,
      query: {key: "SerialNumber", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListMFADeviceTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The list of tags that are currently attached to the virtual MFA
    # device. Each tag consists of a key name and an associated value. If no
    # tags are attached to the specified resource, the response contains an
    # empty list.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListMFADevicesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user whose MFA devices you want to list.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListMFADevices](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListMFADevices.html)
  # request.
  class ListMFADevicesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of MFA devices.
    member mfa_devices : ::Array(AWS::IAM::MFADevice), "MFADevices", required: true,
      xml_read: {name: "MFADevices", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListOpenIDConnectProviderTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of the OpenID Connect (OIDC) identity provider whose tags you
    # want to see.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member open_id_connect_provider_arn : ::String, "OpenIDConnectProviderArn", required: true,
      query: {key: "OpenIDConnectProviderArn", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListOpenIDConnectProviderTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The list of tags that are currently attached to the OpenID Connect
    # (OIDC) identity provider. Each tag consists of a key name and an
    # associated value. If no tags are attached to the specified resource,
    # the response contains an empty list.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListOpenIDConnectProvidersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListOpenIDConnectProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListOpenIDConnectProviders.html)
  # request.
  class ListOpenIDConnectProvidersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The list of IAM OIDC provider resource objects defined in the Amazon
    # Web Services account.
    member open_id_connect_provider_list : ::Array(AWS::IAM::OpenIDConnectProviderListEntry), "OpenIDConnectProviderList",
      xml_read: {name: "OpenIDConnectProviderList", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ListOrganizationsFeaturesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class ListOrganizationsFeaturesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier (ID) of an organization.
    member organization_id : ::String, "OrganizationId",
      xml_read: {name: "OrganizationId", kind: :read_text}

    # Specifies the features that are currently available in your
    # organization.
    member enabled_features : ::Array((AWS::IAM::FeatureType | ::String)), "EnabledFeatures",
      xml_read: {name: "EnabledFeatures", kind: :list, elem: :enum}

    define_shape_methods
  end

  # Contains details about the permissions policies that are attached to the
  # specified identity (user, group, or role).
  #
  # This data type is used as a response element in the
  # [ListPoliciesGrantingServiceAccess](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPoliciesGrantingServiceAccess.html)
  # operation.
  class ListPoliciesGrantingServiceAccessEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The namespace of the service that was accessed.
    #
    # To learn the service namespace of a service, see [Actions, resources,
    # and condition keys for Amazon Web Services
    # services](https://docs.aws.amazon.com/service-authorization/latest/reference/reference_policies_actions-resources-contextkeys.html)
    # in the *Service Authorization Reference*. Choose the name of the
    # service to view details for that service. In the first paragraph, find
    # the service prefix. For example, `(service prefix: a4b)`. For more
    # information about service namespaces, see [Amazon Web Services service
    # namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#genref-aws-service-namespaces)
    # in the *Amazon Web Services General Reference*.
    member service_namespace : ::String, "ServiceNamespace",
      xml_read: {name: "ServiceNamespace", kind: :read_text}

    # The `PoliciesGrantingServiceAccess` object that contains details
    # about the policy.
    member policies : ::Array(AWS::IAM::PolicyGrantingServiceAccess), "Policies",
      xml_read: {name: "Policies", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ListPoliciesGrantingServiceAccessRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # **Required.**
    # The ARN of the IAM identity (user, group, or role) whose policies you
    # want to list.
    member arn : ::String, "Arn", required: true,
      query: {key: "Arn", kind: :scalar}

    # **Required.**
    # The service namespace for the Amazon Web Services services whose
    # policies you want to list.
    #
    # To learn the service namespace for a service, see [Actions, resources,
    # and condition keys for Amazon Web Services
    # services](https://docs.aws.amazon.com/service-authorization/latest/reference/reference_policies_actions-resources-contextkeys.html)
    # in the *IAM User Guide*. Choose the name of the service to view
    # details for that service. In the first paragraph, find the service
    # prefix. For example, `(service prefix: a4b)`. For more information
    # about service namespaces, see [Amazon Web Services service
    # namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#genref-aws-service-namespaces)
    # in the *Amazon Web Services General Reference*.
    member service_namespaces : ::Array(::String), "ServiceNamespaces", required: true,
      query: {key: "ServiceNamespaces", kind: :list}

    define_shape_methods
  end

  class ListPoliciesGrantingServiceAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A `ListPoliciesGrantingServiceAccess` object that contains details
    # about the permissions policies attached to the specified identity
    # (user, group, or role).
    member policies_granting_service_access : ::Array(AWS::IAM::ListPoliciesGrantingServiceAccessEntry), "PoliciesGrantingServiceAccess", required: true,
      xml_read: {name: "PoliciesGrantingServiceAccess", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. We
    # recommend that you check `IsTruncated` after every call to ensure that
    # you receive all your results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The scope to use for filtering the results.
    #
    # To list only Amazon Web Services managed policies, set `Scope` to
    # `AWS`. To list only the customer managed policies in your Amazon Web
    # Services account, set `Scope` to `Local`.
    #
    # This parameter is optional. If it is not included, or if it is set to
    # `All`, all policies are returned.
    member scope : (AWS::IAM::PolicyScopeType | ::String), "Scope",
      query: {key: "Scope", kind: :scalar}

    # A flag to filter the results to only the attached policies.
    #
    # When `OnlyAttached` is `true`, the returned list contains only the
    # policies that are attached to an IAM user, group, or role. When
    # `OnlyAttached` is `false`, or when the parameter is not included, all
    # policies are returned.
    member only_attached : ::Bool, "OnlyAttached",
      query: {key: "OnlyAttached", kind: :scalar}

    # The path prefix for filtering the results. This parameter is optional.
    # If it is not included, it defaults to a slash (/), listing all
    # policies. This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # The policy usage method to use for filtering the results.
    #
    # To list only permissions policies, set `PolicyUsageFilter` to
    # `PermissionsPolicy`. To list only the policies used to set permissions
    # boundaries, set the value to `PermissionsBoundary`.
    #
    # This parameter is optional. If it is not included, all policies are
    # returned.
    member policy_usage_filter : (AWS::IAM::PolicyUsageType | ::String), "PolicyUsageFilter",
      query: {key: "PolicyUsageFilter", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPolicies.html)
  # request.
  class ListPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of policies.
    member policies : ::Array(AWS::IAM::Policy), "Policies",
      xml_read: {name: "Policies", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListPolicyTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of the IAM customer managed policy whose tags you want to see.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListPolicyTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The list of tags that are currently attached to the IAM customer
    # managed policy. Each tag consists of a key name and an associated
    # value. If no tags are attached to the specified resource, the response
    # contains an empty list.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListPolicyVersionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy for which you want
    # the versions.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListPolicyVersions](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPolicyVersions.html)
  # request.
  class ListPolicyVersionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of policy versions.
    #
    # For more information about managed policy versions, see [Versioning
    # for managed
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-versions.html)
    # in the *IAM User Guide*.
    member versions : ::Array(AWS::IAM::PolicyVersion), "Versions",
      xml_read: {name: "Versions", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListRolePoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the role to list policies for.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListRolePolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListRolePolicies.html)
  # request.
  class ListRolePoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of policy names.
    member policy_names : ::Array(::String), "PolicyNames", required: true,
      xml_read: {name: "PolicyNames", kind: :list, elem: :read_text}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListRoleTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM role for which you want to see the list of tags.
    #
    # This parameter accepts (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # consist of upper and lowercase alphanumeric characters with no spaces.
    # You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListRoleTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The list of tags that are currently attached to the role. Each tag
    # consists of a key name and an associated value. If no tags are
    # attached to the specified resource, the response contains an empty
    # list.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListRolesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The path prefix for filtering the results. For example, the prefix
    # `/application_abc/component_xyz/` gets all roles whose path starts
    # with `/application_abc/component_xyz/`.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/), listing all roles. This parameter allows (through its
    # [regex pattern](http://wikipedia.org/wiki/regex)) a string of
    # characters consisting of either a forward slash (/) by itself or a
    # string that must begin and end with forward slashes. In addition, it
    # can contain any ASCII character from the ! (`\u0021`) through the DEL
    # character (`\u007F`), including most punctuation characters, digits,
    # and upper and lowercased letters.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListRoles](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListRoles.html)
  # request.
  class ListRolesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of roles.
    member roles : ::Array(AWS::IAM::Role), "Roles", required: true,
      xml_read: {name: "Roles", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListSAMLProviderTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of the Security Assertion Markup Language (SAML) identity
    # provider whose tags you want to see.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member saml_provider_arn : ::String, "SAMLProviderArn", required: true,
      query: {key: "SAMLProviderArn", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListSAMLProviderTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The list of tags that are currently attached to the Security Assertion
    # Markup Language (SAML) identity provider. Each tag consists of a key
    # name and an associated value. If no tags are attached to the specified
    # resource, the response contains an empty list.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListSAMLProvidersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListSAMLProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListSAMLProviders.html)
  # request.
  class ListSAMLProvidersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The list of SAML provider resource objects defined in IAM for this
    # Amazon Web Services account.
    member saml_provider_list : ::Array(AWS::IAM::SAMLProviderListEntry), "SAMLProviderList",
      xml_read: {name: "SAMLProviderList", kind: :list, elem: :struct}

    define_shape_methods
  end

  class ListSSHPublicKeysRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the IAM user to list SSH public keys for. If none is
    # specified, the `UserName` field is determined implicitly based on the
    # Amazon Web Services access key used to sign the request.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListSSHPublicKeys](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListSSHPublicKeys.html)
  # request.
  class ListSSHPublicKeysResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of the SSH public keys assigned to IAM user.
    member ssh_public_keys : ::Array(AWS::IAM::SSHPublicKeyMetadata), "SSHPublicKeys",
      xml_read: {name: "SSHPublicKeys", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListServerCertificateTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM server certificate whose tags you want to see.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member server_certificate_name : ::String, "ServerCertificateName", required: true,
      query: {key: "ServerCertificateName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListServerCertificateTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The list of tags that are currently attached to the IAM server
    # certificate. Each tag consists of a key name and an associated value.
    # If no tags are attached to the specified resource, the response
    # contains an empty list.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListServerCertificatesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The path prefix for filtering the results. For example:
    # `/company/servercerts` would get all server certificates for which the
    # path starts with `/company/servercerts`.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/), listing all server certificates. This parameter allows
    # (through its [regex pattern](http://wikipedia.org/wiki/regex)) a
    # string of characters consisting of either a forward slash (/) by
    # itself or a string that must begin and end with forward slashes. In
    # addition, it can contain any ASCII character from the ! (`\u0021`)
    # through the DEL character (`\u007F`), including most punctuation
    # characters, digits, and upper and lowercased letters.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListServerCertificates](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListServerCertificates.html)
  # request.
  class ListServerCertificatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of server certificates.
    member server_certificate_metadata_list : ::Array(AWS::IAM::ServerCertificateMetadata), "ServerCertificateMetadataList", required: true,
      xml_read: {name: "ServerCertificateMetadataList", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListServiceSpecificCredentialsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user whose service-specific credentials you want
    # information about. If this value is not specified, then the operation
    # assumes the user whose credentials are used to call the operation.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # Filters the returned results to only those for the specified Amazon
    # Web Services service. If not specified, then Amazon Web Services
    # returns service-specific credentials for all services.
    member service_name : ::String, "ServiceName",
      query: {key: "ServiceName", kind: :scalar}

    # A flag indicating whether to list service specific credentials for all
    # users. This parameter cannot be specified together with UserName. When
    # true, returns all credentials associated with the specified service.
    member all_users : ::Bool, "AllUsers",
      query: {key: "AllUsers", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the Marker from the response that you received to
    # indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the IsTruncated response element is true.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListServiceSpecificCredentialsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of structures that each contain details about a
    # service-specific credential.
    member service_specific_credentials : ::Array(AWS::IAM::ServiceSpecificCredentialMetadata), "ServiceSpecificCredentials",
      xml_read: {name: "ServiceSpecificCredentials", kind: :list, elem: :struct}

    # When IsTruncated is true, this element is present and contains the
    # value to use for the Marker parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the Marker request parameter to retrieve more items.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    define_shape_methods
  end

  class ListSigningCertificatesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the IAM user whose signing certificates you want to
    # examine.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListSigningCertificates](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListSigningCertificates.html)
  # request.
  class ListSigningCertificatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of the user's signing certificate information.
    member certificates : ::Array(AWS::IAM::SigningCertificate), "Certificates", required: true,
      xml_read: {name: "Certificates", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListUserPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the user to list policies for.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListUserPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListUserPolicies.html)
  # request.
  class ListUserPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of policy names.
    member policy_names : ::Array(::String), "PolicyNames", required: true,
      xml_read: {name: "PolicyNames", kind: :list, elem: :read_text}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListUserTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM user whose tags you want to see.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListUserTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The list of tags that are currently attached to the user. Each tag
    # consists of a key name and an associated value. If no tags are
    # attached to the specified resource, the response contains an empty
    # list.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListUsersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The path prefix for filtering the results. For example:
    # `/division_abc/subdivision_xyz/`, which would get all user names whose
    # path starts with `/division_abc/subdivision_xyz/`.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/), listing all user names. This parameter allows (through its
    # [regex pattern](http://wikipedia.org/wiki/regex)) a string of
    # characters consisting of either a forward slash (/) by itself or a
    # string that must begin and end with forward slashes. In addition, it
    # can contain any ASCII character from the ! (`\u0021`) through the DEL
    # character (`\u007F`), including most punctuation characters, digits,
    # and upper and lowercased letters.
    member path_prefix : ::String, "PathPrefix",
      query: {key: "PathPrefix", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListUsers](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListUsers.html)
  # request.
  class ListUsersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of users.
    member users : ::Array(AWS::IAM::User), "Users", required: true,
      xml_read: {name: "Users", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListVirtualMFADevicesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The status (`Unassigned` or `Assigned`) of the devices to list. If you
    # do not specify an `AssignmentStatus`, the operation defaults to `Any`,
    # which lists both assigned and unassigned virtual MFA devices.,
    member assignment_status : (AWS::IAM::AssignmentStatusType | ::String), "AssignmentStatus",
      query: {key: "AssignmentStatus", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListVirtualMFADevices](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListVirtualMFADevices.html)
  # request.
  class ListVirtualMFADevicesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The list of virtual MFA devices in the current account that match the
    # `AssignmentStatus` value that was passed in the request.
    member virtual_mfa_devices : ::Array(AWS::IAM::VirtualMFADevice), "VirtualMFADevices", required: true,
      xml_read: {name: "VirtualMFADevices", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " virtual_mfa_devices="
      io << "[REDACTED]"
      io << ", is_truncated="
      @is_truncated.inspect(io)
      io << ", marker="
      @marker.inspect(io)
      io << ">"
    end
  end

  class ListWorkloadIdentityProviderOutboundSignersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity provider.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    #
    # Pass the value unmodified. A marker only works with the same provider
    # ARN, spelled exactly as in the request that returned it.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListWorkloadIdentityProviderOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviderOutboundSigners.html)
  # request.
  class ListWorkloadIdentityProviderOutboundSignersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The outbound signers on this page. The list is empty when the provider
    # has no signers.
    member outbound_signers : ::Array(AWS::IAM::WorkloadIdentityOutboundSignerSummary), "OutboundSigners", required: true,
      xml_read: {name: "OutboundSigners", kind: :list, elem: :struct}

    # **Required.**
    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false, required: true,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListWorkloadIdentityProviderTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity provider for
    # which you want to see the list of tags.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    #
    # Omit it on the first call.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of tags you want in the response. If additional tags exist beyond the
    # maximum you specify, the `IsTruncated` response element is `true`.
    #
    # There is no default value, so a request that omits this parameter
    # leaves the page size to the service. IAM might return fewer results
    # even when there are more results available. In that case, the
    # `IsTruncated` response element returns `true`, and `Marker` contains a
    # value to include in the subsequent call that tells the service where
    # to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListWorkloadIdentityProviderTags](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviderTags.html)
  # request.
  class ListWorkloadIdentityProviderTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The tags that are currently attached to the workload identity
    # provider. Each tag consists of a key name and an associated value. The
    # list is empty when the provider carries no tags.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListWorkloadIdentityProvidersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The collection to list. `ACCOUNT` lists the providers in your account
    # and `ORGANIZATION` lists the providers in your organization. If you do
    # not include this parameter, it defaults to `ACCOUNT`.
    member resource_scope : (AWS::IAM::WorkloadIdentityProviderScopeType | ::String), "ResourceScope",
      query: {key: "ResourceScope", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    # Note that IAM might return fewer results, even when there are more
    # results available. In that case, the `IsTruncated` response element
    # returns `true`, and `Marker` contains a value to include in the
    # subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListWorkloadIdentityProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviders.html)
  # request.
  class ListWorkloadIdentityProvidersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of providers. The list is empty when the collection holds no
    # provider.
    member workload_identity_providers : ::Array(AWS::IAM::WorkloadIdentityProviderListEntry), "WorkloadIdentityProviders", required: true,
      xml_read: {name: "WorkloadIdentityProviders", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListWorkloadIdentityTemplateTagsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity template for
    # which you want to see the list of tags.
    member workload_identity_template_arn : ::String, "WorkloadIdentityTemplateArn", required: true,
      query: {key: "WorkloadIdentityTemplateArn", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    #
    # Omit it on the first call.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of tags you want in the response. If additional tags exist beyond the
    # maximum you specify, the `IsTruncated` response element is `true`.
    #
    # There is no default value, so a request that omits this parameter
    # leaves the page size to the service. IAM might return fewer results
    # even when there are more results available. In that case, the
    # `IsTruncated` response element returns `true`, and `Marker` contains a
    # value to include in the subsequent call that tells the service where
    # to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListWorkloadIdentityTemplateTags](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityTemplateTags.html)
  # request.
  class ListWorkloadIdentityTemplateTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The tags that are currently attached to the workload identity
    # template. Each tag consists of a key name and an associated value. The
    # list is empty when the template carries no tags.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class ListWorkloadIdentityTemplatesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity provider whose
    # templates are listed.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # The scope to list templates at.
    member resource_scope : (AWS::IAM::WorkloadIdentityResourceScopeType | ::String), "ResourceScope",
      query: {key: "ResourceScope", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    # Note that IAM might return fewer results, even when there are more
    # results available. In that case, the `IsTruncated` response element
    # returns `true`, and `Marker` contains a value to include in the
    # subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    # A filter expression that narrows the page to templates whose
    # attestation policy admits a given service principal.
    #
    # The only supported attribute is `service_principal` and the only
    # supported filter type is `=`, so an expression reads
    # `service_principal = "eks.amazonaws.com"`. The value is the service
    # principal as it is written in a policy, for example
    # `eks.amazonaws.com`. Whitespace around `=` is optional. If you omit
    # the filter, the list is not filtered. A filter that is present but
    # blank is rejected. A value that IAM does not recognize as a service
    # principal returns `InvalidInputException` rather than an empty page.
    member filter : ::String, "Filter",
      query: {key: "Filter", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [ListWorkloadIdentityTemplates](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityTemplates.html)
  # request.
  class ListWorkloadIdentityTemplatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of templates. The list is empty when nothing matches.
    member workload_identity_templates : ::Array(AWS::IAM::WorkloadIdentityTemplateSummary), "WorkloadIdentityTemplates", required: true,
      xml_read: {name: "WorkloadIdentityTemplates", kind: :list, elem: :struct}

    # **Required.**
    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false, required: true,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  # Contains the user name and password create date for a user.
  #
  # This data type is used as a response element in the
  # [CreateLoginProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateLoginProfile.html)
  # and
  # [GetLoginProfile](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetLoginProfile.html)
  # operations.
  class LoginProfile
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the user, which can be used for signing in to the Amazon
    # Web Services Management Console.
    member user_name : ::String, "UserName", required: true,
      xml_read: {name: "UserName", kind: :read_text}

    # **Required.**
    # The date when the password for the user was created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # Specifies whether the user is required to set a new password on next
    # sign-in.
    member password_reset_required : ::Bool, "PasswordResetRequired", default: false,
      xml_read: {name: "PasswordResetRequired", kind: :read_bool}

    # The maximum duration (in seconds) of an Amazon Web Services Sign-In
    # session that uses this login profile (the user name and password).
    #
    # This setting applies only to sessions created through OAuth-based
    # flows (`signin:CreateOAuth2Token`). It does not affect Amazon Web
    # Services Management Console browser sessions or traditional STS
    # sessions.
    #
    # If no value is configured, the existing sign-in session behavior
    # applies.
    member max_signin_session_duration : ::Int32, "MaxSigninSessionDuration",
      xml_read: {name: "MaxSigninSessionDuration", kind: :read_i32}

    define_shape_methods
  end

  # Contains information about an MFA device.
  #
  # This data type is used as a response element in the
  # [ListMFADevices](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListMFADevices.html)
  # operation.
  class MFADevice
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The user with whom the MFA device is associated.
    member user_name : ::String, "UserName", required: true,
      xml_read: {name: "UserName", kind: :read_text}

    # **Required.**
    # The serial number that uniquely identifies the MFA device. For virtual
    # MFA devices, the serial number is the device ARN.
    member serial_number : ::String, "SerialNumber", required: true,
      xml_read: {name: "SerialNumber", kind: :read_text}

    # **Required.**
    # The date when the MFA device was enabled for the user.
    member enable_date : ::Time, "EnableDate", required: true,
      xml_read: {name: "EnableDate", kind: :read_time}

    define_shape_methods
  end

  # The request was rejected because the certificate was malformed or
  # expired. The error message describes the specific error.
  class MalformedCertificateException < ServiceError
    query_error
  end

  # The request was rejected because the policy document was malformed. The
  # error message describes the specific error.
  class MalformedPolicyDocumentException < ServiceError
    query_error
  end

  # Contains information about a managed policy, including the policy's ARN,
  # versions, and the number of principal entities (users, groups, and
  # roles) that the policy is attached to.
  #
  # This data type is used as a response element in the
  # [GetAccountAuthorizationDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountAuthorizationDetails.html)
  # operation.
  #
  # For more information about managed policies, see [Managed policies and
  # inline
  # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
  # in the *IAM User Guide*.
  class ManagedPolicyDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The friendly name (not ARN) identifying the policy.
    member policy_name : ::String, "PolicyName",
      xml_read: {name: "PolicyName", kind: :read_text}

    # The stable and unique string identifying the policy.
    #
    # For more information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member policy_id : ::String, "PolicyId",
      xml_read: {name: "PolicyId", kind: :read_text}

    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    # The path to the policy.
    #
    # For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member path : ::String, "Path",
      xml_read: {name: "Path", kind: :read_text}

    # The identifier for the version of the policy that is set as the
    # default (operative) version.
    #
    # For more information about policy versions, see [Versioning for
    # managed
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-versions.html)
    # in the *IAM User Guide*.
    member default_version_id : ::String, "DefaultVersionId",
      xml_read: {name: "DefaultVersionId", kind: :read_text}

    # The number of principal entities (users, groups, and roles) that the
    # policy is attached to.
    member attachment_count : ::Int32, "AttachmentCount",
      xml_read: {name: "AttachmentCount", kind: :read_i32}

    # The number of entities (users and roles) for which the policy is used
    # as the permissions boundary.
    #
    # For more information about permissions boundaries, see [Permissions
    # boundaries for IAM
    # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*.
    member permissions_boundary_usage_count : ::Int32, "PermissionsBoundaryUsageCount",
      xml_read: {name: "PermissionsBoundaryUsageCount", kind: :read_i32}

    # Specifies whether the policy can be attached to an IAM user, group, or
    # role.
    member is_attachable : ::Bool, "IsAttachable", default: false,
      xml_read: {name: "IsAttachable", kind: :read_bool}

    # A friendly description of the policy.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the policy was created.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the policy was last
    # updated.
    #
    # When a policy has only one version, this field contains the date and
    # time when the policy was created. When a policy has more than one
    # version, this field contains the date and time when the most recent
    # policy version was created.
    member update_date : ::Time, "UpdateDate",
      xml_read: {name: "UpdateDate", kind: :read_time}

    # A list containing information about the versions of the policy.
    member policy_version_list : ::Array(AWS::IAM::PolicyVersion), "PolicyVersionList",
      xml_read: {name: "PolicyVersionList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The request was rejected because the resulting role name conflicts with
  # an existing role in the account.
  class NameConflictException < ServiceError
    query_error
  end

  # The request was rejected because it referenced a resource entity that
  # does not exist. The error message describes the resource.
  class NoSuchEntityException < ServiceError
    query_error
  end

  # Contains the Amazon Resource Name (ARN) for an IAM OpenID Connect
  # provider.
  class OpenIDConnectProviderListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    # Specifies whether trusted identity propagation is enabled for the
    # OpenID Connect (OIDC) provider. This is `true` when an IAM Identity
    # Center instance is associated with the provider.
    member is_trusted_identity_propagation_enabled : ::Bool, "IsTrustedIdentityPropagationEnabled", default: false,
      xml_read: {name: "IsTrustedIdentityPropagationEnabled", kind: :read_bool}

    define_shape_methods
  end

  # The request failed because IAM cannot connect to the OpenID Connect
  # identity provider URL.
  class OpenIdIdpCommunicationErrorException < ServiceError
    query_error
  end

  # Represents one level of an Organizations hierarchy—the organization
  # root, an organizational unit (OU), or an account—together with the
  # service control policies (SCPs) that apply at that level. Each element
  # in the list represents one level of the hierarchy, ordered from the
  # organization root down to the account.
  #
  # For more information about SCPs, see [Service control policies
  # (SCPs)](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps.html)
  # in the *Organizations User Guide*.
  class OrderedOrganizationPolicyType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A list of SCP documents that apply at this level of the Organizations
    # hierarchy. Each document is specified as a string containing the
    # complete, valid JSON text of an SCP.
    member service_control_policy_input_list : ::Array(::String), "ServiceControlPolicyInputList",
      query: {key: "ServiceControlPolicyInputList", kind: :list}

    define_shape_methods
  end

  # The request was rejected because your organization still has
  # organization-level resources. Delete them before you disable
  # organization-level resources for your organization.
  class OrganizationLevelResourcesExistException < ServiceError
    query_error
  end

  # The request was rejected because no organization is associated with your
  # account.
  class OrganizationNotFoundException < ServiceError
    query_error
  end

  # The request was rejected because your organization does not have All
  # features enabled. For more information, see [Available feature
  # sets](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html#feature-set)
  # in the *Organizations User Guide*.
  class OrganizationNotInAllFeaturesModeException < ServiceError
    query_error
  end

  # Contains information about the effect that Organizations has on a policy
  # simulation.
  class OrganizationsDecisionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies whether the simulated operation is allowed by the
    # Organizations service control policies that impact the simulated
    # user's account.
    member allowed_by_organizations : ::Bool, "AllowedByOrganizations", default: false,
      xml_read: {name: "AllowedByOrganizations", kind: :read_bool}

    define_shape_methods
  end

  # Defines a parameter that a role template accepts. You supply values for
  # these parameters when you create a role with
  # [AcquireRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AcquireRole.html).
  class ParameterDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the parameter.
    member name : ::String, "Name", required: true,
      xml_read: {name: "Name", kind: :read_text}

    # **Required.**
    # The data type of the parameter. Valid values are `String`,
    # `StringList`, `Number`, `NumberList`, `Arn`, and `ArnList`.
    member type_ : (AWS::IAM::ParameterTypeType | ::String), "Type", required: true,
      xml_read: {name: "Type", kind: :enum}

    # An optional subtype that further constrains the values that are
    # allowed for the parameter.
    member sub_type : ::String, "SubType",
      xml_read: {name: "SubType", kind: :read_text}

    # A description of the parameter.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # Specifies whether you must supply a value for the parameter when you
    # create a role from the template.
    member is_required : ::Bool, "IsRequired", default: false,
      xml_read: {name: "IsRequired", kind: :read_bool}

    # The value that the service uses for the parameter when you do not
    # supply one.
    member default_value : ::String, "DefaultValue",
      xml_read: {name: "DefaultValue", kind: :read_text}

    # Specifies whether you can change the parameter value after you create
    # the role.
    member immutable : ::Bool, "Immutable", default: false,
      xml_read: {name: "Immutable", kind: :read_bool}

    define_shape_methods
  end

  # Contains information about the account password policy.
  #
  # This data type is used as a response element in the
  # [GetAccountPasswordPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountPasswordPolicy.html)
  # operation.
  class PasswordPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Minimum length to require for IAM user passwords.
    member minimum_password_length : ::Int32, "MinimumPasswordLength",
      xml_read: {name: "MinimumPasswordLength", kind: :read_i32}

    # Specifies whether IAM user passwords must contain at least one of the
    # following symbols:
    #
    # ! @ # $ % ^ & * ( ) _ + - = [ ] { } | '
    member require_symbols : ::Bool, "RequireSymbols", default: false,
      xml_read: {name: "RequireSymbols", kind: :read_bool}

    # Specifies whether IAM user passwords must contain at least one numeric
    # character (0 to 9).
    member require_numbers : ::Bool, "RequireNumbers", default: false,
      xml_read: {name: "RequireNumbers", kind: :read_bool}

    # Specifies whether IAM user passwords must contain at least one
    # uppercase character (A to Z).
    member require_uppercase_characters : ::Bool, "RequireUppercaseCharacters", default: false,
      xml_read: {name: "RequireUppercaseCharacters", kind: :read_bool}

    # Specifies whether IAM user passwords must contain at least one
    # lowercase character (a to z).
    member require_lowercase_characters : ::Bool, "RequireLowercaseCharacters", default: false,
      xml_read: {name: "RequireLowercaseCharacters", kind: :read_bool}

    # Specifies whether IAM users are allowed to change their own password.
    # Gives IAM users permissions to `iam:ChangePassword` for only their
    # user and to the `iam:GetAccountPasswordPolicy` action. This option
    # does not attach a permissions policy to each user, rather the
    # permissions are applied at the account-level for all users by IAM.
    member allow_users_to_change_password : ::Bool, "AllowUsersToChangePassword", default: false,
      xml_read: {name: "AllowUsersToChangePassword", kind: :read_bool}

    # Indicates whether passwords in the account expire. Returns true if
    # `MaxPasswordAge` contains a value greater than 0. Returns false if
    # MaxPasswordAge is 0 or not present.
    member expire_passwords : ::Bool, "ExpirePasswords", default: false,
      xml_read: {name: "ExpirePasswords", kind: :read_bool}

    # The number of days that an IAM user password is valid.
    member max_password_age : ::Int32, "MaxPasswordAge",
      xml_read: {name: "MaxPasswordAge", kind: :read_i32}

    # Specifies the number of previous passwords that IAM users are
    # prevented from reusing.
    member password_reuse_prevention : ::Int32, "PasswordReusePrevention",
      xml_read: {name: "PasswordReusePrevention", kind: :read_i32}

    # Specifies whether IAM users are prevented from setting a new password
    # via the Amazon Web Services Management Console after their password
    # has expired. The IAM user cannot access the console until an
    # administrator resets the password. IAM users with `iam:ChangePassword`
    # permission and active access keys can reset their own expired console
    # password using the CLI or API.
    member hard_expiry : ::Bool, "HardExpiry",
      xml_read: {name: "HardExpiry", kind: :read_bool}

    define_shape_methods
  end

  # The request was rejected because the provided password did not meet the
  # requirements imposed by the account password policy.
  class PasswordPolicyViolationException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::PermissionsBoundaryAttachmentType, PermissionsBoundaryAttachmentType,
    {Policy, "PermissionsBoundaryPolicy", ""},
  )

  # Contains information about the effect that a permissions boundary has on
  # a policy simulation when the boundary is applied to an IAM entity.
  class PermissionsBoundaryDecisionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies whether an action is allowed by a permissions boundary that
    # is applied to an IAM entity (user or role). A value of `true` means
    # that the permissions boundary does not deny the action. This means
    # that the policy includes an `Allow` statement that matches the
    # request. In this case, if an identity-based policy also allows the
    # action, the request is allowed. A value of `false` means that either
    # the requested action is not allowed (implicitly denied) or that the
    # action is explicitly denied by the permissions boundary. In both of
    # these cases, the action is not allowed, regardless of the
    # identity-based policy.
    member allowed_by_permissions_boundary : ::Bool, "AllowedByPermissionsBoundary", default: false,
      xml_read: {name: "AllowedByPermissionsBoundary", kind: :read_bool}

    define_shape_methods
  end

  # Contains information about a managed policy.
  #
  # This data type is used as a response element in the
  # [CreatePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreatePolicy.html),
  # [GetPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicy.html),
  # and
  # [ListPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPolicies.html)
  # operations.
  #
  # For more information about managed policies, refer to [Managed policies
  # and inline
  # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
  # in the *IAM User Guide*.
  class Policy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The friendly name (not ARN) identifying the policy.
    member policy_name : ::String, "PolicyName",
      xml_read: {name: "PolicyName", kind: :read_text}

    # The stable and unique string identifying the policy.
    #
    # For more information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member policy_id : ::String, "PolicyId",
      xml_read: {name: "PolicyId", kind: :read_text}

    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    # The path to the policy.
    #
    # For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member path : ::String, "Path",
      xml_read: {name: "Path", kind: :read_text}

    # The identifier for the version of the policy that is set as the
    # default version.
    member default_version_id : ::String, "DefaultVersionId",
      xml_read: {name: "DefaultVersionId", kind: :read_text}

    # The number of entities (users, groups, and roles) that the policy is
    # attached to.
    member attachment_count : ::Int32, "AttachmentCount",
      xml_read: {name: "AttachmentCount", kind: :read_i32}

    # The number of entities (users and roles) for which the policy is used
    # to set the permissions boundary.
    #
    # For more information about permissions boundaries, see [Permissions
    # boundaries for IAM
    # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*.
    member permissions_boundary_usage_count : ::Int32, "PermissionsBoundaryUsageCount",
      xml_read: {name: "PermissionsBoundaryUsageCount", kind: :read_i32}

    # Specifies whether the policy can be attached to an IAM user, group, or
    # role.
    member is_attachable : ::Bool, "IsAttachable", default: false,
      xml_read: {name: "IsAttachable", kind: :read_bool}

    # A friendly description of the policy.
    #
    # This element is included in the response to the
    # [GetPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicy.html)
    # operation. It is not included in the response to the
    # [ListPolicies](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPolicies.html)
    # operation.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the policy was created.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the policy was last
    # updated.
    #
    # When a policy has only one version, this field contains the date and
    # time when the policy was created. When a policy has more than one
    # version, this field contains the date and time when the most recent
    # policy version was created.
    member update_date : ::Time, "UpdateDate",
      xml_read: {name: "UpdateDate", kind: :read_time}

    # A list of tags that are attached to the instance profile. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains information about an IAM policy, including the policy document.
  #
  # This data type is used as a response element in the
  # [GetAccountAuthorizationDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountAuthorizationDetails.html)
  # operation.
  class PolicyDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the policy.
    member policy_name : ::String, "PolicyName",
      xml_read: {name: "PolicyName", kind: :read_text}

    # The policy document.
    member policy_document : ::String, "PolicyDocument",
      xml_read: {name: "PolicyDocument", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::PolicyEvaluationDecisionType, PolicyEvaluationDecisionType,
    {Allowed, "allowed", ""},
    {ExplicitDeny, "explicitDeny", ""},
    {ImplicitDeny, "implicitDeny", ""},
  )

  # The request failed because a provided policy could not be successfully
  # evaluated. An additional detailed message indicates the source of the
  # failure.
  class PolicyEvaluationException < ServiceError
    query_error
  end

  # Contains details about the permissions policies that are attached to the
  # specified identity (user, group, or role).
  #
  # This data type is an element of the
  # [ListPoliciesGrantingServiceAccessEntry](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPoliciesGrantingServiceAccessEntry.html)
  # object.
  class PolicyGrantingServiceAccess
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The policy name.
    member policy_name : ::String, "PolicyName", required: true,
      xml_read: {name: "PolicyName", kind: :read_text}

    # **Required.**
    # The policy type. For more information about these policy types, see
    # [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_managed-vs-inline.html)
    # in the *IAM User Guide*.
    member policy_type : (AWS::IAM::PolicyType | ::String), "PolicyType", required: true,
      xml_read: {name: "PolicyType", kind: :enum}

    member policy_arn : ::String, "PolicyArn",
      xml_read: {name: "PolicyArn", kind: :read_text}

    # The type of entity (user or role) that used the policy to access the
    # service to which the inline policy is attached.
    #
    # This field is null for managed policies. For more information about
    # these policy types, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_managed-vs-inline.html)
    # in the *IAM User Guide*.
    member entity_type : (AWS::IAM::PolicyOwnerEntityType | ::String), "EntityType",
      xml_read: {name: "EntityType", kind: :enum}

    # The name of the entity (user or role) to which the inline policy is
    # attached.
    #
    # This field is null for managed policies. For more information about
    # these policy types, see [Managed policies and inline
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_managed-vs-inline.html)
    # in the *IAM User Guide*.
    member entity_name : ::String, "EntityName",
      xml_read: {name: "EntityName", kind: :read_text}

    define_shape_methods
  end

  # Contains information about a group that a managed policy is attached to.
  #
  # This data type is used as a response element in the
  # [ListEntitiesForPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListEntitiesForPolicy.html)
  # operation.
  #
  # For more information about managed policies, refer to [Managed policies
  # and inline
  # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
  # in the *IAM User Guide*.
  class PolicyGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name (friendly name, not ARN) identifying the group.
    member group_name : ::String, "GroupName",
      xml_read: {name: "GroupName", kind: :read_text}

    # The stable and unique string identifying the group. For more
    # information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html)
    # in the *IAM User Guide*.
    member group_id : ::String, "GroupId",
      xml_read: {name: "GroupId", kind: :read_text}

    define_shape_methods
  end

  # Identifies one or more policies as a union type. Specify exactly one of
  # `PolicyType`, `PolicyArn`, or `InlinePolicyIdentifier` to identify
  # policies by their type, by Amazon Resource Name (ARN), or by the name of
  # an inline policy and the entity it is attached to.
  module PolicyIdentifier
    module Readers
      define_variant_readers(
        {as_policy_type, Variants::PolicyType, (AWS::IAM::PolicyIdentifierPolicyType | ::String)},
        {as_policy_arn, Variants::PolicyArn, ::String},
        {as_inline_policy_identifier, Variants::InlinePolicyIdentifier, AWS::IAM::InlinePolicyIdentifierType},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
      include ::AWS::Core::QueryEncodable

      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The policy type to identify. All policies of the specified type are
      # matched.
      class PolicyType
        include ::AWS::Core::QueryEncodable
        getter value : (AWS::IAM::PolicyIdentifierPolicyType | ::String)

        def initialize(@value : (AWS::IAM::PolicyIdentifierPolicyType | ::String))
        end

        include Readers
        override_variant_reader(as_policy_type, (AWS::IAM::PolicyIdentifierPolicyType | ::String))

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "PolicyType"])
        end
      end

      # The Amazon Resource Name (ARN) of an Amazon Web Services managed
      # policy or a customer managed policy that is attached to an IAM user,
      # group, or role. Wildcard characters are supported in the resource name
      # portion of the ARN to match multiple managed policies: use at most one
      # `*` (matches any sequence of characters, including none), and any
      # number of `?` (each matches exactly one character).
      #
      # For more information about ARNs, see [Amazon Resource Names
      # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
      # in the *Amazon Web Services General Reference*.
      class PolicyArn
        include ::AWS::Core::QueryEncodable
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_policy_arn, ::String)

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "PolicyArn"])
        end
      end

      # An inline policy identifier consisting of a policy name and the entity
      # it is attached to. Wildcard characters (`*` and `?`) in the entity
      # name can match multiple entities.
      class InlinePolicyIdentifier
        include ::AWS::Core::QueryEncodable
        getter value : AWS::IAM::InlinePolicyIdentifierType

        def initialize(@value : AWS::IAM::InlinePolicyIdentifierType)
        end

        include Readers
        override_variant_reader(as_inline_policy_identifier, AWS::IAM::InlinePolicyIdentifierType)

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "InlinePolicyIdentifier"])
        end
      end
    end

    alias Type = Variants::PolicyType | Variants::PolicyArn | Variants::InlinePolicyIdentifier | Unknown

    define_variant_factories(
      {policy_type, PolicyType, (AWS::IAM::PolicyIdentifierPolicyType | ::String)},
      {policy_arn, PolicyArn, ::String},
      {inline_policy_identifier, InlinePolicyIdentifier, AWS::IAM::InlinePolicyIdentifierType},
    )

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PolicyIdentifier",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "PolicyType"             then value = Variants::PolicyType.new((__enum_v = AWS::Core::XML.read_text(reader); PolicyIdentifierPolicyType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(PolicyIdentifierPolicyType, __enum_v)))
        when "PolicyArn"              then value = Variants::PolicyArn.new(AWS::Core::XML.read_text(reader))
        when "InlinePolicyIdentifier" then value = Variants::InlinePolicyIdentifier.new(AWS::IAM::InlinePolicyIdentifierType.from_xml(reader))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PolicyIdentifier",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::PolicyIdentifierPolicyType, PolicyIdentifierPolicyType,
    {Inline, "inline", ""},
    {AwsManaged, "aws-managed", ""},
    {UserManaged, "user-managed", ""},
    {PermissionBoundary, "permission-boundary", ""},
    {Scp, "scp", ""},
    {Rcp, "rcp", ""},
  )

  # The request failed because Amazon Web Services service role policies can
  # only be attached to the service-linked role for that service.
  class PolicyNotAttachableException < ServiceError
    query_error
  end

  # Contains information about a policy parameter used to customize
  # delegated permissions.
  class PolicyParameter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the policy parameter.
    member name : ::String, "Name",
      query: {key: "Name", kind: :scalar},
      xml_read: {name: "Name", kind: :read_text}

    # The allowed values for the policy parameter.
    member values : ::Array(::String), "Values",
      query: {key: "Values", kind: :list},
      xml_read: {name: "Values", kind: :list, elem: :read_text}

    # The data type of the policy parameter value.
    member type_ : (AWS::IAM::PolicyParameterTypeEnum | ::String), "Type",
      query: {key: "Type", kind: :scalar},
      xml_read: {name: "Type", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::PolicyParameterTypeEnum, PolicyParameterTypeEnum,
    {String, "string", ""},
    {StringList, "stringList", ""},
  )

  # Contains information about a role that a managed policy is attached to.
  #
  # This data type is used as a response element in the
  # [ListEntitiesForPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListEntitiesForPolicy.html)
  # operation.
  #
  # For more information about managed policies, refer to [Managed policies
  # and inline
  # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
  # in the *IAM User Guide*.
  class PolicyRole
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name (friendly name, not ARN) identifying the role.
    member role_name : ::String, "RoleName",
      xml_read: {name: "RoleName", kind: :read_text}

    # The stable and unique string identifying the role. For more
    # information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html)
    # in the *IAM User Guide*.
    member role_id : ::String, "RoleId",
      xml_read: {name: "RoleId", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::PolicySourceType, PolicySourceType,
    {User, "user", ""},
    {Group, "group", ""},
    {Role, "role", ""},
    {AwsManaged, "aws-managed", ""},
    {UserManaged, "user-managed", ""},
    {Resource, "resource", ""},
    {None, "none", ""},
  )

  # The policy usage type that indicates whether the policy is used as a
  # permissions policy or as the permissions boundary for an entity.
  #
  # For more information about permissions boundaries, see [Permissions
  # boundaries for IAM
  # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
  # in the *IAM User Guide*.
  ::AWS::Core.define_aws_enum(::AWS::IAM::PolicyUsageType, PolicyUsageType,
    {PermissionsPolicy, "PermissionsPolicy", ""},
    {PermissionsBoundary, "PermissionsBoundary", ""},
  )

  # Contains information about a user that a managed policy is attached to.
  #
  # This data type is used as a response element in the
  # [ListEntitiesForPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListEntitiesForPolicy.html)
  # operation.
  #
  # For more information about managed policies, refer to [Managed policies
  # and inline
  # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
  # in the *IAM User Guide*.
  class PolicyUser
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name (friendly name, not ARN) identifying the user.
    member user_name : ::String, "UserName",
      xml_read: {name: "UserName", kind: :read_text}

    # The stable and unique string identifying the user. For more
    # information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html)
    # in the *IAM User Guide*.
    member user_id : ::String, "UserId",
      xml_read: {name: "UserId", kind: :read_text}

    define_shape_methods
  end

  # Contains information about a version of a managed policy.
  #
  # This data type is used as a response element in the
  # [CreatePolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreatePolicyVersion.html),
  # [GetPolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicyVersion.html),
  # [ListPolicyVersions](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPolicyVersions.html),
  # and
  # [GetAccountAuthorizationDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountAuthorizationDetails.html)
  # operations.
  #
  # For more information about managed policies, refer to [Managed policies
  # and inline
  # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-vs-inline.html)
  # in the *IAM User Guide*.
  class PolicyVersion
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The policy document.
    #
    # The policy document is returned in the response to the
    # [GetPolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetPolicyVersion.html)
    # and
    # [GetAccountAuthorizationDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountAuthorizationDetails.html)
    # operations. It is not returned in the response to the
    # [CreatePolicyVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreatePolicyVersion.html)
    # or
    # [ListPolicyVersions](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListPolicyVersions.html)
    # operations.
    #
    # The policy document returned in this structure is URL-encoded
    # compliant with [RFC 3986](https://tools.ietf.org/html/rfc3986). You
    # can use a URL decoding method to convert the policy back to plain JSON
    # text. For example, if you use Java, you can use the `decode` method of
    # the `java.net.URLDecoder` utility class in the Java SDK. Other
    # languages and SDKs provide similar functionality.
    member document : ::String, "Document",
      xml_read: {name: "Document", kind: :read_text}

    # The identifier for the policy version.
    #
    # Policy version identifiers always begin with `v` (always lowercase).
    # When a policy is created, the first policy version is `v1`.
    member version_id : ::String, "VersionId",
      xml_read: {name: "VersionId", kind: :read_text}

    # Specifies whether the policy version is set as the policy's default
    # version.
    member is_default_version : ::Bool, "IsDefaultVersion", default: false,
      xml_read: {name: "IsDefaultVersion", kind: :read_bool}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the policy version was
    # created.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    define_shape_methods
  end

  # Contains the row and column of a location of a `Statement` element in a
  # policy document.
  #
  # This data type is used as a member of the `Statement` type.
  class Position
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The line containing the specified position in the document.
    member line : ::Int32, "Line", default: 0,
      xml_read: {name: "Line", kind: :read_i32}

    # The column in the line containing the specified position in the
    # document.
    member column : ::Int32, "Column", default: 0,
      xml_read: {name: "Column", kind: :read_i32}

    define_shape_methods
  end

  class PutAccountPropertiesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A map of property key-value pairs to set. All keys must belong to the
    # same namespace.
    #
    # Each key uses the format `Namespace/PropertyName`. The key must
    # contain exactly one `/` separating the namespace from the property
    # name, and cannot start or end with `/`.
    #
    # The service validates each value based on the property key's expected
    # type. For example, boolean properties expect `true` or `false`.
    member properties : ::Hash(::String, ::String), "Properties", required: true,
      query: {key: "Properties", kind: :map}

    define_shape_methods
  end

  class PutAccountPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class PutGroupPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the group to associate the policy with.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-.
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # **Required.**
    # The name of the policy document.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # **Required.**
    # The policy document.
    #
    # You must provide policies in JSON format in IAM. However, for
    # CloudFormation templates formatted in YAML, you can provide the policy
    # in JSON or YAML format. CloudFormation always converts a YAML policy
    # to JSON format before submitting it to IAM.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member policy_document : ::String, "PolicyDocument", required: true,
      query: {key: "PolicyDocument", kind: :scalar}

    define_shape_methods
  end

  class PutRolePermissionsBoundaryRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the IAM role for which you want
    # to set the permissions boundary.
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # The ARN of the managed policy that is used to set the permissions
    # boundary for the role.
    #
    # A permissions boundary policy defines the maximum permissions that
    # identity-based policies can grant to an entity, but does not grant
    # permissions. Permissions boundaries do not define the maximum
    # permissions that a resource-based policy can grant to an entity. To
    # learn more, see [Permissions boundaries for IAM
    # entities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*.
    #
    # For more information about policy types, see [Policy
    # types](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#access_policy-types)
    # in the *IAM User Guide*.
    member permissions_boundary : ::String, "PermissionsBoundary", required: true,
      query: {key: "PermissionsBoundary", kind: :scalar}

    define_shape_methods
  end

  class PutRolePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the role to associate the policy with.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # The name of the policy document.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # **Required.**
    # The policy document.
    #
    # You must provide policies in JSON format in IAM. However, for
    # CloudFormation templates formatted in YAML, you can provide the policy
    # in JSON or YAML format. CloudFormation always converts a YAML policy
    # to JSON format before submitting it to IAM.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member policy_document : ::String, "PolicyDocument", required: true,
      query: {key: "PolicyDocument", kind: :scalar}

    define_shape_methods
  end

  class PutUserPermissionsBoundaryRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name (friendly name, not ARN) of the IAM user for which you want
    # to set the permissions boundary.
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The ARN of the managed policy that is used to set the permissions
    # boundary for the user.
    #
    # A permissions boundary policy defines the maximum permissions that
    # identity-based policies can grant to an entity, but does not grant
    # permissions. Permissions boundaries do not define the maximum
    # permissions that a resource-based policy can grant to an entity. To
    # learn more, see [Permissions boundaries for IAM
    # entities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*.
    #
    # For more information about policy types, see [Policy
    # types](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#access_policy-types)
    # in the *IAM User Guide*.
    member permissions_boundary : ::String, "PermissionsBoundary", required: true,
      query: {key: "PermissionsBoundary", kind: :scalar}

    define_shape_methods
  end

  class PutUserPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the user to associate the policy with.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The name of the policy document.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # **Required.**
    # The policy document.
    #
    # You must provide policies in JSON format in IAM. However, for
    # CloudFormation templates formatted in YAML, you can provide the policy
    # in JSON or YAML format. CloudFormation always converts a YAML policy
    # to JSON format before submitting it to IAM.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member policy_document : ::String, "PolicyDocument", required: true,
      query: {key: "PolicyDocument", kind: :scalar}

    define_shape_methods
  end

  class PutWorkloadIdentityProviderResourcePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the provider to attach the policy
    # to.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # **Required.**
    # The resource policy to attach, written whole.
    #
    # Application-level quotas can bind sooner than the length constraint
    # shown here, in which case the request returns
    # `LimitExceededException`.
    member policy_document : ::String, "PolicyDocument", required: true,
      query: {key: "PolicyDocument", kind: :scalar}

    define_shape_methods
  end

  class PutWorkloadIdentityProviderResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class PutWorkloadIdentityTemplateAttestationPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the template whose policy is set.
    member workload_identity_template_arn : ::String, "WorkloadIdentityTemplateArn", required: true,
      query: {key: "WorkloadIdentityTemplateArn", kind: :scalar}

    # **Required.**
    # The attestation policy to set on the template.
    #
    # The policy's conditions must fit the template's stored `PathPattern`.
    # A policy that does not returns `InvalidInputException`.
    member attestation_policy : ::String, "AttestationPolicy", required: true,
      query: {key: "AttestationPolicy", kind: :scalar}

    define_shape_methods
  end

  class PutWorkloadIdentityTemplateAttestationPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class RejectDelegationRequestRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the delegation request to reject.
    member delegation_request_id : ::String, "DelegationRequestId", required: true,
      query: {key: "DelegationRequestId", kind: :scalar}

    # Optional notes explaining the reason for rejecting the delegation
    # request.
    member notes : ::String, "Notes",
      query: {key: "Notes", kind: :scalar}

    define_shape_methods
  end

  class RemoveClientIDFromOpenIDConnectProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM OIDC provider resource to
    # remove the client ID from. You can get a list of OIDC provider ARNs by
    # using the
    # [ListOpenIDConnectProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListOpenIDConnectProviders.html)
    # operation.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member open_id_connect_provider_arn : ::String, "OpenIDConnectProviderArn", required: true,
      query: {key: "OpenIDConnectProviderArn", kind: :scalar}

    # **Required.**
    # The client ID (also known as audience) to remove from the IAM OIDC
    # provider resource. For more information about client IDs, see
    # [CreateOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateOpenIDConnectProvider.html).
    member client_id : ::String, "ClientID", required: true,
      query: {key: "ClientID", kind: :scalar}

    define_shape_methods
  end

  class RemoveRoleFromInstanceProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the instance profile to update.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member instance_profile_name : ::String, "InstanceProfileName", required: true,
      query: {key: "InstanceProfileName", kind: :scalar}

    # **Required.**
    # The name of the role to remove.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    define_shape_methods
  end

  class RemoveUserFromGroupRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the group to update.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # **Required.**
    # The name of the user to remove.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    define_shape_methods
  end

  # Contains the list of replacement values for a single template parameter
  # used when creating a role from a role template.
  class ReplacementValueEntry
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The list of replacement values for the template parameter.
    member values : ::Array(::String), "Values", required: true,
      query: {key: "Values", kind: :list}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::ReportFormatType, ReportFormatType,
    {TextCsv, "text/csv", ""},
  )

  # The request failed because the maximum number of concurrent requests for
  # this account are already running.
  class ReportGenerationLimitExceededException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::ReportStateType, ReportStateType,
    {Started, "STARTED", ""},
    {Inprogress, "INPROGRESS", ""},
    {Complete, "COMPLETE", ""},
  )

  class ResetServiceSpecificCredentialRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the IAM user associated with the service-specific
    # credential. If this value is not specified, then the operation assumes
    # the user whose credentials are used to call the operation.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The unique identifier of the service-specific credential.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # can consist of any upper or lowercased letter or digit.
    member service_specific_credential_id : ::String, "ServiceSpecificCredentialId", required: true,
      query: {key: "ServiceSpecificCredentialId", kind: :scalar}

    define_shape_methods
  end

  class ResetServiceSpecificCredentialResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A structure with details about the updated service-specific
    # credential, including the new password.
    #
    # **Important:**
    #
    # This is the **only** time that you can access the password. You cannot
    # recover the password later, but you can reset it again.
    member service_specific_credential : AWS::IAM::ServiceSpecificCredential, "ServiceSpecificCredential",
      xml_read: {name: "ServiceSpecificCredential", kind: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_specific_credential="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the result of the simulation of a single API operation call on
  # a single resource.
  #
  # This data type is used by a member of the
  # [EvaluationResult](https://docs.aws.amazon.com/IAM/latest/APIReference/API_EvaluationResult.html)
  # data type.
  class ResourceSpecificResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the simulated resource, in Amazon Resource Name (ARN)
    # format.
    member eval_resource_name : ::String, "EvalResourceName", required: true,
      xml_read: {name: "EvalResourceName", kind: :read_text}

    # **Required.**
    # The result of the simulation of the simulated API operation on the
    # resource specified in `EvalResourceName`.
    member eval_resource_decision : (AWS::IAM::PolicyEvaluationDecisionType | ::String), "EvalResourceDecision", required: true,
      xml_read: {name: "EvalResourceDecision", kind: :enum}

    # A list of the statements in the input policies that determine the
    # result for this part of the simulation. Remember that even if multiple
    # statements allow the operation on the resource, if *any* statement
    # denies that operation, then the explicit deny overrides any allow. In
    # addition, the deny statement is the only entry included in the result.
    member matched_statements : ::Array(AWS::IAM::Statement), "MatchedStatements",
      xml_read: {name: "MatchedStatements", kind: :list, elem: :struct}

    # A list of context keys that are required by the included input
    # policies but that were not provided by one of the input parameters.
    # This list is used when a list of ARNs is included in the
    # `ResourceArns` parameter instead of "*". If you do not specify
    # individual resources, by setting `ResourceArns` to "*" or by not
    # including the `ResourceArns` parameter, then any missing context
    # values are instead included under the `EvaluationResults` section. To
    # discover the context keys used by a set of policies, you can call
    # [GetContextKeysForCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForCustomPolicy.html)
    # or
    # [GetContextKeysForPrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetContextKeysForPrincipalPolicy.html).
    member missing_context_values : ::Array(::String), "MissingContextValues",
      xml_read: {name: "MissingContextValues", kind: :list, elem: :read_text}

    # Additional details about the results of the evaluation decision on a
    # single resource. This parameter is returned only for cross-account
    # simulations. This parameter explains how each policy type contributes
    # to the resource-specific evaluation decision.
    member eval_decision_details : ::Hash(::String, (AWS::IAM::PolicyEvaluationDecisionType | ::String)), "EvalDecisionDetails",
      xml_read: {name: "EvalDecisionDetails", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { (__enum_v = AWS::Core::XML.read_text(reader); PolicyEvaluationDecisionType.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(PolicyEvaluationDecisionType, __enum_v)) })}

    # Contains information about the effect that a permissions boundary has
    # on a policy simulation when that boundary is applied to an IAM entity.
    member permissions_boundary_decision_detail : AWS::IAM::PermissionsBoundaryDecisionDetail, "PermissionsBoundaryDecisionDetail",
      xml_read: {name: "PermissionsBoundaryDecisionDetail", kind: :struct}

    define_shape_methods
  end

  class ResyncMFADeviceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the user whose MFA device you want to resynchronize.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # Serial number that uniquely identifies the MFA device.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member serial_number : ::String, "SerialNumber", required: true,
      query: {key: "SerialNumber", kind: :scalar}

    # **Required.**
    # An authentication code emitted by the device.
    #
    # The format for this parameter is a sequence of six digits.
    member authentication_code1 : ::String, "AuthenticationCode1", required: true,
      query: {key: "AuthenticationCode1", kind: :scalar}

    # **Required.**
    # A subsequent authentication code emitted by the device.
    #
    # The format for this parameter is a sequence of six digits.
    member authentication_code2 : ::String, "AuthenticationCode2", required: true,
      query: {key: "AuthenticationCode2", kind: :scalar}

    define_shape_methods
  end

  # Contains information about an IAM role. This structure is returned as a
  # response element in several API operations that interact with roles.
  class Role
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The path to the role. For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member path : ::String, "Path", required: true,
      xml_read: {name: "Path", kind: :read_text}

    # **Required.**
    # The friendly name that identifies the role.
    member role_name : ::String, "RoleName", required: true,
      xml_read: {name: "RoleName", kind: :read_text}

    # **Required.**
    # The stable and unique string identifying the role. For more
    # information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member role_id : ::String, "RoleId", required: true,
      xml_read: {name: "RoleId", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) specifying the role. For more
    # information about ARNs and how to use them in policies, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide* guide.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the role was created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # The policy that grants an entity permission to assume the role.
    member assume_role_policy_document : ::String, "AssumeRolePolicyDocument",
      xml_read: {name: "AssumeRolePolicyDocument", kind: :read_text}

    # A description of the role that you provide.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The maximum session duration (in seconds) for the specified role.
    # Anyone who uses the CLI, or API to assume the role can specify the
    # duration using the optional `DurationSeconds` API parameter or
    # `duration-seconds` CLI parameter.
    member max_session_duration : ::Int32, "MaxSessionDuration",
      xml_read: {name: "MaxSessionDuration", kind: :read_i32}

    # The maximum Amazon Web Services Sign-In duration (in seconds) for
    # users who authenticate with the specified role through OAuth-based
    # flows (`signin:CreateOAuth2Token`), such as the AWS CLI (`aws login`),
    # Amazon Web Services SDKs, and MCP clients. This setting does not
    # affect Amazon Web Services Management Console browser sessions or
    # traditional STS sessions. This setting is independent of
    # `MaxSessionDuration`. If this setting is not set, the existing session
    # duration behavior applies.
    member max_signin_session_duration : ::Int32, "MaxSigninSessionDuration",
      xml_read: {name: "MaxSigninSessionDuration", kind: :read_i32}

    # The ARN of the policy used to set the permissions boundary for the
    # role.
    #
    # For more information about permissions boundaries, see [Permissions
    # boundaries for IAM
    # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*.
    member permissions_boundary : AWS::IAM::AttachedPermissionsBoundary, "PermissionsBoundary",
      xml_read: {name: "PermissionsBoundary", kind: :struct}

    # A list of tags that are attached to the role. For more information
    # about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # Contains information about the last time that an IAM role was used.
    # This includes the date and time and the Region in which the role was
    # last used. Activity is only reported for the trailing 400 days. This
    # period can be shorter if your Region began supporting these features
    # within the last year. The role might have been used more than 400 days
    # ago. For more information, see [Regions where data is
    # tracked](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#access-advisor_tracking-period)
    # in the *IAM user Guide*.
    member role_last_used : AWS::IAM::RoleLastUsed, "RoleLastUsed",
      xml_read: {name: "RoleLastUsed", kind: :struct}

    # Contains information about the role template that this role was
    # created from. This member is present only for roles created with
    # [AcquireRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AcquireRole.html).
    member source_role_template : AWS::IAM::SourceRoleTemplate, "SourceRoleTemplate",
      xml_read: {name: "SourceRoleTemplate", kind: :struct}

    define_shape_methods
  end

  # Contains information about an IAM role, including all of the role's
  # policies.
  #
  # This data type is used as a response element in the
  # [GetAccountAuthorizationDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountAuthorizationDetails.html)
  # operation.
  class RoleDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The path to the role. For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member path : ::String, "Path",
      xml_read: {name: "Path", kind: :read_text}

    # The friendly name that identifies the role.
    member role_name : ::String, "RoleName",
      xml_read: {name: "RoleName", kind: :read_text}

    # The stable and unique string identifying the role. For more
    # information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member role_id : ::String, "RoleId",
      xml_read: {name: "RoleId", kind: :read_text}

    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the role was created.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    # The trust policy that grants permission to assume the role.
    member assume_role_policy_document : ::String, "AssumeRolePolicyDocument",
      xml_read: {name: "AssumeRolePolicyDocument", kind: :read_text}

    # A list of instance profiles that contain this role.
    member instance_profile_list : ::Array(AWS::IAM::InstanceProfile), "InstanceProfileList",
      xml_read: {name: "InstanceProfileList", kind: :list, elem: :struct}

    # A list of inline policies embedded in the role. These policies are the
    # role's access (permissions) policies.
    member role_policy_list : ::Array(AWS::IAM::PolicyDetail), "RolePolicyList",
      xml_read: {name: "RolePolicyList", kind: :list, elem: :struct}

    # A list of managed policies attached to the role. These policies are
    # the role's access (permissions) policies.
    member attached_managed_policies : ::Array(AWS::IAM::AttachedPolicy), "AttachedManagedPolicies",
      xml_read: {name: "AttachedManagedPolicies", kind: :list, elem: :struct}

    # The ARN of the policy used to set the permissions boundary for the
    # role.
    #
    # For more information about permissions boundaries, see [Permissions
    # boundaries for IAM
    # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*.
    member permissions_boundary : AWS::IAM::AttachedPermissionsBoundary, "PermissionsBoundary",
      xml_read: {name: "PermissionsBoundary", kind: :struct}

    # A list of tags that are attached to the role. For more information
    # about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    # Contains information about the last time that an IAM role was used.
    # This includes the date and time and the Region in which the role was
    # last used. Activity is only reported for the trailing 400 days. This
    # period can be shorter if your Region began supporting these features
    # within the last year. The role might have been used more than 400 days
    # ago. For more information, see [Regions where data is
    # tracked](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#access-advisor_tracking-period)
    # in the *IAM User Guide*.
    member role_last_used : AWS::IAM::RoleLastUsed, "RoleLastUsed",
      xml_read: {name: "RoleLastUsed", kind: :struct}

    define_shape_methods
  end

  # Contains information about the last time that an IAM role was used. This
  # includes the date and time and the Region in which the role was last
  # used. Activity is only reported for the trailing 400 days. This period
  # can be shorter if your Region began supporting these features within the
  # last year. The role might have been used more than 400 days ago. For
  # more information, see [Regions where data is
  # tracked](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#access-advisor_tracking-period)
  # in the *IAM user Guide*.
  #
  # This data type is returned as a response element in the
  # [GetRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetRole.html)
  # and
  # [GetAccountAuthorizationDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountAuthorizationDetails.html)
  # operations.
  class RoleLastUsed
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601) that the role was last used.
    #
    # This field is null if the role has not been used within the IAM
    # tracking period. For more information about the tracking period, see
    # [Regions where data is
    # tracked](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#access-advisor_tracking-period)
    # in the *IAM User Guide*.
    member last_used_date : ::Time, "LastUsedDate",
      xml_read: {name: "LastUsedDate", kind: :read_time}

    # The name of the Amazon Web Services Region in which the role was last
    # used.
    member region : ::String, "Region",
      xml_read: {name: "Region", kind: :read_text}

    define_shape_methods
  end

  # The request was rejected because someone modified the role template
  # while the service was creating the role. Wait a few minutes and try the
  # request again.
  class RoleModifiedException < ServiceError
    query_error
  end

  # The request was rejected because the specified role template is
  # disabled. A disabled role template cannot be used to create new roles.
  # Contact your administrator to enable the role template, or use a
  # different role template.
  class RoleTemplateDisabledException < ServiceError
    query_error
  end

  # Contains information about a version of an IAM role template, including
  # the configuration that is used to create roles with
  # [AcquireRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AcquireRole.html).
  # This structure is returned as a response element by the
  # [GetRoleTemplateVersion](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetRoleTemplateVersion.html)
  # operation.
  class RoleTemplateVersion
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) that identifies the role template.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member template_arn : ::String, "TemplateArn",
      xml_read: {name: "TemplateArn", kind: :read_text}

    # The friendly name that identifies the role template.
    member template_name : ::String, "TemplateName",
      xml_read: {name: "TemplateName", kind: :read_text}

    # The identifier of the role template version.
    member template_version_id : ::String, "TemplateVersionId",
      xml_read: {name: "TemplateVersionId", kind: :read_text}

    # The description of the role template.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The major version number of the role template.
    member major_version : ::Int32, "MajorVersion",
      xml_read: {name: "MajorVersion", kind: :read_i32}

    # The minor version that the service uses by default when you create a
    # role from this template without specifying a minor version.
    member default_minor_version : ::Int32, "DefaultMinorVersion",
      xml_read: {name: "DefaultMinorVersion", kind: :read_i32}

    # Indicates that the role template is managed by an Amazon Web Services
    # service.
    member managed_by_type : (AWS::IAM::ManagedByTypeType | ::String), "ManagedByType",
      xml_read: {name: "ManagedByType", kind: :enum}

    # The identifier of the Amazon Web Services service that manages the
    # role template.
    member managed_by_value : ::String, "ManagedByValue",
      xml_read: {name: "ManagedByValue", kind: :read_text}

    # Specifies whether the role template is enabled. When a template is
    # disabled, you cannot create roles from it.
    member enabled : ::Bool, "Enabled", default: false,
      xml_read: {name: "Enabled", kind: :read_bool}

    # The minor version number of this role template version.
    member minor_version : ::Int32, "MinorVersion",
      xml_read: {name: "MinorVersion", kind: :read_i32}

    # The pattern that is used to generate the name of a role that is
    # created from this template. The pattern can include `@{parameter}`
    # placeholders that are replaced with the values you supply in the
    # `ReplacementValues` parameter of
    # [AcquireRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AcquireRole.html).
    member role_name_pattern : ::String, "RoleNamePattern",
      xml_read: {name: "RoleNamePattern", kind: :read_text}

    # The pattern that is used to generate the path of a role that is
    # created from this template.
    member role_path_pattern : ::String, "RolePathPattern",
      xml_read: {name: "RolePathPattern", kind: :read_text}

    # The pattern that is used to generate the description of a role that is
    # created from this template.
    member role_description_pattern : ::String, "RoleDescriptionPattern",
      xml_read: {name: "RoleDescriptionPattern", kind: :read_text}

    # The trust policy template that grants an entity permission to assume
    # roles that you create from this template.
    member assume_role_policy_document_template : ::String, "AssumeRolePolicyDocumentTemplate",
      xml_read: {name: "AssumeRolePolicyDocumentTemplate", kind: :read_text}

    # A list of inline policy templates that the service embeds in roles
    # that you create from this template.
    member inline_policy_templates : ::Array(AWS::IAM::InlinePolicy), "InlinePolicyTemplates",
      xml_read: {name: "InlinePolicyTemplates", kind: :list, elem: :struct}

    # A list of the ARNs of the managed policies that the service attaches
    # to roles that you create from this template.
    member managed_policy_arns : ::Array(::String), "ManagedPolicyArns",
      xml_read: {name: "ManagedPolicyArns", kind: :list, elem: :read_text}

    # The ARN of the policy that sets the permissions boundary for roles
    # that you create from this template.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member permission_boundary_arn : ::String, "PermissionBoundaryArn",
      xml_read: {name: "PermissionBoundaryArn", kind: :read_text}

    # A list of the parameters that are defined for this role template
    # version. You supply values for these parameters when you create a role
    # with
    # [AcquireRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AcquireRole.html).
    member parameters_definition : ::Array(AWS::IAM::ParameterDefinition), "ParametersDefinition",
      xml_read: {name: "ParametersDefinition", kind: :list, elem: :struct}

    # A list of tag templates that are applied to roles that are created
    # from this template.
    member role_tags_template : ::Array(AWS::IAM::TagTemplate), "RoleTagsTemplate",
      xml_read: {name: "RoleTagsTemplate", kind: :list, elem: :struct}

    # The maximum session duration (in seconds) for roles that are created
    # from this template.
    member max_session_duration : ::Int32, "MaxSessionDuration",
      xml_read: {name: "MaxSessionDuration", kind: :read_i32}

    # Specifies whether this specific minor version of the role template is
    # enabled.
    member version_enabled : ::Bool, "VersionEnabled", default: false,
      xml_read: {name: "VersionEnabled", kind: :read_bool}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the role template
    # version was created.
    member create_timestamp : ::Time, "CreateTimestamp",
      xml_read: {name: "CreateTimestamp", kind: :read_time}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the role template
    # version was last updated.
    member update_timestamp : ::Time, "UpdateTimestamp",
      xml_read: {name: "UpdateTimestamp", kind: :read_time}

    define_shape_methods
  end

  # An object that contains details about how a service-linked role is used,
  # if that information is returned by the service.
  #
  # This data type is used as a response element in the
  # [GetServiceLinkedRoleDeletionStatus](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLinkedRoleDeletionStatus.html)
  # operation.
  class RoleUsageType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the Region where the service-linked role is being used.
    member region : ::String, "Region",
      xml_read: {name: "Region", kind: :read_text}

    # The name of the resource that is using the service-linked role.
    member resources : ::Array(::String), "Resources",
      xml_read: {name: "Resources", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Contains the key hashes that are associated with a SAML identity
  # provider issuer.
  #
  # This data type is used as a response element in the
  # [GetSAMLProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetSAMLProvider.html)
  # operation.
  class SAMLKeyHashEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The issuer URL of the SAML identity provider that the key hashes are
    # associated with.
    member issuer_url : ::String, "IssuerURL",
      xml_read: {name: "IssuerURL", kind: :read_text}

    # The list of key hashes for the SAML identity provider issuer.
    member key_hashes : ::Array(::String), "KeyHashes",
      xml_read: {name: "KeyHashes", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Contains the private keys for the SAML provider.
  #
  # This data type is used as a response element in the
  # [GetSAMLProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetSAMLProvider.html)
  # operation.
  class SAMLPrivateKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique identifier for the SAML private key.
    member key_id : ::String, "KeyId",
      xml_read: {name: "KeyId", kind: :read_text}

    # The date and time, in [ISO 8601
    # date-time](http://www.iso.org/iso/iso8601) format, when the private
    # key was uploaded.
    member timestamp : ::Time, "Timestamp",
      xml_read: {name: "Timestamp", kind: :read_time}

    define_shape_methods
  end

  # Contains the list of SAML providers for this account.
  class SAMLProviderListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the SAML provider.
    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    # The expiration date and time for the SAML provider.
    member valid_until : ::Time, "ValidUntil",
      xml_read: {name: "ValidUntil", kind: :read_time}

    # The date and time when the SAML provider was created.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    # Specifies whether trusted identity propagation is enabled for the SAML
    # provider. This is `true` when an IAM Identity Center instance is
    # associated with the provider.
    member is_trusted_identity_propagation_enabled : ::Bool, "IsTrustedIdentityPropagationEnabled", default: false,
      xml_read: {name: "IsTrustedIdentityPropagationEnabled", kind: :read_bool}

    define_shape_methods
  end

  # Contains information about an SSH public key.
  #
  # This data type is used as a response element in the
  # [GetSSHPublicKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetSSHPublicKey.html)
  # and
  # [UploadSSHPublicKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UploadSSHPublicKey.html)
  # operations.
  class SSHPublicKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the IAM user associated with the SSH public key.
    member user_name : ::String, "UserName", required: true,
      xml_read: {name: "UserName", kind: :read_text}

    # **Required.**
    # The unique identifier for the SSH public key.
    member ssh_public_key_id : ::String, "SSHPublicKeyId", required: true,
      xml_read: {name: "SSHPublicKeyId", kind: :read_text}

    # **Required.**
    # The MD5 message digest of the SSH public key.
    member fingerprint : ::String, "Fingerprint", required: true,
      xml_read: {name: "Fingerprint", kind: :read_text}

    # **Required.**
    # The SSH public key.
    member ssh_public_key_body : ::String, "SSHPublicKeyBody", required: true,
      xml_read: {name: "SSHPublicKeyBody", kind: :read_text}

    # **Required.**
    # The status of the SSH public key. `Active` means that the key can be
    # used for authentication with an CodeCommit repository. `Inactive`
    # means that the key cannot be used.
    member status : (AWS::IAM::StatusType | ::String), "Status", required: true,
      xml_read: {name: "Status", kind: :enum}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the SSH public key was
    # uploaded.
    member upload_date : ::Time, "UploadDate",
      xml_read: {name: "UploadDate", kind: :read_time}

    define_shape_methods
  end

  # Contains information about an SSH public key, without the key's body or
  # fingerprint.
  #
  # This data type is used as a response element in the
  # [ListSSHPublicKeys](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListSSHPublicKeys.html)
  # operation.
  class SSHPublicKeyMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the IAM user associated with the SSH public key.
    member user_name : ::String, "UserName", required: true,
      xml_read: {name: "UserName", kind: :read_text}

    # **Required.**
    # The unique identifier for the SSH public key.
    member ssh_public_key_id : ::String, "SSHPublicKeyId", required: true,
      xml_read: {name: "SSHPublicKeyId", kind: :read_text}

    # **Required.**
    # The status of the SSH public key. `Active` means that the key can be
    # used for authentication with an CodeCommit repository. `Inactive`
    # means that the key cannot be used.
    member status : (AWS::IAM::StatusType | ::String), "Status", required: true,
      xml_read: {name: "Status", kind: :enum}

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the SSH public key was
    # uploaded.
    member upload_date : ::Time, "UploadDate", required: true,
      xml_read: {name: "UploadDate", kind: :read_time}

    define_shape_methods
  end

  class SendDelegationTokenRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the delegation request for which to send the
    # token.
    member delegation_request_id : ::String, "DelegationRequestId", required: true,
      query: {key: "DelegationRequestId", kind: :scalar}

    define_shape_methods
  end

  # Contains information about a server certificate.
  #
  # This data type is used as a response element in the
  # [GetServerCertificate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServerCertificate.html)
  # operation.
  class ServerCertificate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The meta information of the server certificate, such as its name,
    # path, ID, and ARN.
    member server_certificate_metadata : AWS::IAM::ServerCertificateMetadata, "ServerCertificateMetadata", required: true,
      xml_read: {name: "ServerCertificateMetadata", kind: :struct}

    # **Required.**
    # The contents of the public key certificate.
    member certificate_body : ::String, "CertificateBody", required: true,
      xml_read: {name: "CertificateBody", kind: :read_text}

    # The contents of the public key certificate chain.
    member certificate_chain : ::String, "CertificateChain",
      xml_read: {name: "CertificateChain", kind: :read_text}

    # A list of tags that are attached to the server certificate. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains information about a server certificate without its certificate
  # body, certificate chain, and private key.
  #
  # This data type is used as a response element in the
  # [UploadServerCertificate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UploadServerCertificate.html)
  # and
  # [ListServerCertificates](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListServerCertificates.html)
  # operations.
  class ServerCertificateMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The path to the server certificate. For more information about paths,
    # see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member path : ::String, "Path", required: true,
      xml_read: {name: "Path", kind: :read_text}

    # **Required.**
    # The name that identifies the server certificate.
    member server_certificate_name : ::String, "ServerCertificateName", required: true,
      xml_read: {name: "ServerCertificateName", kind: :read_text}

    # **Required.**
    # The stable and unique string identifying the server certificate. For
    # more information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member server_certificate_id : ::String, "ServerCertificateId", required: true,
      xml_read: {name: "ServerCertificateId", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) specifying the server certificate. For
    # more information about ARNs and how to use them in policies, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # The date when the server certificate was uploaded.
    member upload_date : ::Time, "UploadDate",
      xml_read: {name: "UploadDate", kind: :read_time}

    # The date on which the certificate is set to expire.
    member expiration : ::Time, "Expiration",
      xml_read: {name: "Expiration", kind: :read_time}

    define_shape_methods
  end

  # The request was rejected because trusted access is not enabled for IAM
  # in Organizations. For details, see IAM and Organizations in the
  # *Organizations User Guide*.
  class ServiceAccessNotEnabledException < ServiceError
    query_error
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class ServiceFailureException < ServiceError
    query_error
  end

  # Contains details about the most recent attempt to access the service.
  #
  # This data type is used as a response element in the
  # [GetServiceLastAccessedDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLastAccessedDetails.html)
  # operation.
  class ServiceLastAccessed
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the service in which access was attempted.
    member service_name : ::String, "ServiceName", required: true,
      xml_read: {name: "ServiceName", kind: :read_text}

    # **Required.**
    # The namespace of the service in which access was attempted.
    #
    # To learn the service namespace of a service, see [Actions, resources,
    # and condition keys for Amazon Web Services
    # services](https://docs.aws.amazon.com/service-authorization/latest/reference/reference_policies_actions-resources-contextkeys.html)
    # in the *Service Authorization Reference*. Choose the name of the
    # service to view details for that service. In the first paragraph, find
    # the service prefix. For example, `(service prefix: a4b)`. For more
    # information about service namespaces, see [Amazon Web Services Service
    # Namespaces](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html#genref-aws-service-namespaces)
    # in the *Amazon Web Services General Reference*.
    member service_namespace : ::String, "ServiceNamespace", required: true,
      xml_read: {name: "ServiceNamespace", kind: :read_text}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when an authenticated entity
    # most recently attempted to access the service. Amazon Web Services
    # does not report unauthenticated requests.
    #
    # This field is null if no IAM entities attempted to access the service
    # within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    member last_authenticated : ::Time, "LastAuthenticated",
      xml_read: {name: "LastAuthenticated", kind: :read_time}

    # The ARN of the authenticated entity (user or role) that last attempted
    # to access the service. Amazon Web Services does not report
    # unauthenticated requests.
    #
    # This field is null if no IAM entities attempted to access the service
    # within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    member last_authenticated_entity : ::String, "LastAuthenticatedEntity",
      xml_read: {name: "LastAuthenticatedEntity", kind: :read_text}

    # The Region from which the authenticated entity (user or role) last
    # attempted to access the service. Amazon Web Services does not report
    # unauthenticated requests.
    #
    # This field is null if no IAM entities attempted to access the service
    # within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    member last_authenticated_region : ::String, "LastAuthenticatedRegion",
      xml_read: {name: "LastAuthenticatedRegion", kind: :read_text}

    # The total number of authenticated principals (root user, IAM users, or
    # IAM roles) that have attempted to access the service.
    #
    # This field is null if no principals attempted to access the service
    # within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    member total_authenticated_entities : ::Int32, "TotalAuthenticatedEntities",
      xml_read: {name: "TotalAuthenticatedEntities", kind: :read_i32}

    # An object that contains details about the most recent attempt to
    # access a tracked action within the service.
    #
    # This field is null if there no tracked actions or if the principal did
    # not use the tracked actions within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    # This field is also null if the report was generated at the service
    # level and not the action level. For more information, see the
    # `Granularity` field in
    # [GenerateServiceLastAccessedDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GenerateServiceLastAccessedDetails.html).
    member tracked_actions_last_accessed : ::Array(AWS::IAM::TrackedActionLastAccessed), "TrackedActionsLastAccessed",
      xml_read: {name: "TrackedActionsLastAccessed", kind: :list, elem: :struct}

    define_shape_methods
  end

  # The specified service does not support service-specific credentials.
  class ServiceNotSupportedException < ServiceError
    query_error
  end

  # Contains the details of a service-specific credential.
  class ServiceSpecificCredential
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the service-specific
    # credential were created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # **Required.**
    # The name of the service associated with the service-specific
    # credential.
    member service_name : ::String, "ServiceName", required: true,
      xml_read: {name: "ServiceName", kind: :read_text}

    # **Required.**
    # The unique identifier for the service-specific credential.
    member service_specific_credential_id : ::String, "ServiceSpecificCredentialId", required: true,
      xml_read: {name: "ServiceSpecificCredentialId", kind: :read_text}

    # **Required.**
    # The name of the IAM user associated with the service-specific
    # credential.
    member user_name : ::String, "UserName", required: true,
      xml_read: {name: "UserName", kind: :read_text}

    # **Required.**
    # The status of the service-specific credential. `Active` means that the
    # key is valid for API calls, while `Inactive` means it is not.
    member status : (AWS::IAM::StatusType | ::String), "Status", required: true,
      xml_read: {name: "Status", kind: :enum}

    # The date and time when the service specific credential expires. This
    # field is only present for Bedrock API keys and CloudWatch Logs API
    # keys that were created with an expiration period.
    member expiration_date : ::Time, "ExpirationDate",
      xml_read: {name: "ExpirationDate", kind: :read_time}

    # The generated user name for the service-specific credential. This
    # value is generated by combining the IAM user's name combined with the
    # ID number of the Amazon Web Services account, as in
    # `jane-at-123456789012`, for example. This value cannot be configured
    # by the user.
    member service_user_name : ::String, "ServiceUserName", default: "",
      xml_read: {name: "ServiceUserName", kind: :read_text}

    # The generated password for the service-specific credential.
    member service_password : ::String, "ServicePassword", default: "",
      xml_read: {name: "ServicePassword", kind: :read_text}

    # For Bedrock API keys and CloudWatch Logs API keys, this is the public
    # portion of the credential that includes the IAM user name and a suffix
    # containing version and creation information.
    member service_credential_alias : ::String, "ServiceCredentialAlias",
      xml_read: {name: "ServiceCredentialAlias", kind: :read_text}

    # For Bedrock API keys and CloudWatch Logs API keys, this is the secret
    # portion of the credential that should be used to authenticate API
    # calls. This value is returned only when the credential is created.
    member service_credential_secret : ::String, "ServiceCredentialSecret",
      xml_read: {name: "ServiceCredentialSecret", kind: :read_text}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " create_date="
      @create_date.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", service_specific_credential_id="
      @service_specific_credential_id.inspect(io)
      io << ", user_name="
      @user_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", expiration_date="
      @expiration_date.inspect(io)
      io << ", service_user_name="
      @service_user_name.inspect(io)
      io << ", service_password="
      io << "[REDACTED]"
      io << ", service_credential_alias="
      @service_credential_alias.inspect(io)
      io << ", service_credential_secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains additional details about a service-specific credential.
  class ServiceSpecificCredentialMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the IAM user associated with the service-specific
    # credential.
    member user_name : ::String, "UserName", required: true,
      xml_read: {name: "UserName", kind: :read_text}

    # **Required.**
    # The status of the service-specific credential. `Active` means that the
    # key is valid for API calls, while `Inactive` means it is not.
    member status : (AWS::IAM::StatusType | ::String), "Status", required: true,
      xml_read: {name: "Status", kind: :enum}

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the service-specific
    # credential were created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # **Required.**
    # The unique identifier for the service-specific credential.
    member service_specific_credential_id : ::String, "ServiceSpecificCredentialId", required: true,
      xml_read: {name: "ServiceSpecificCredentialId", kind: :read_text}

    # **Required.**
    # The name of the service associated with the service-specific
    # credential.
    member service_name : ::String, "ServiceName", required: true,
      xml_read: {name: "ServiceName", kind: :read_text}

    # The generated user name for the service-specific credential.
    member service_user_name : ::String, "ServiceUserName", default: "",
      xml_read: {name: "ServiceUserName", kind: :read_text}

    # For Bedrock API keys and CloudWatch Logs API keys, this is the public
    # portion of the credential that includes the IAM user name and a suffix
    # containing version and creation information.
    member service_credential_alias : ::String, "ServiceCredentialAlias",
      xml_read: {name: "ServiceCredentialAlias", kind: :read_text}

    # The date and time when the service specific credential expires. This
    # field is only present for Bedrock API keys and CloudWatch Logs API
    # keys that were created with an expiration period.
    member expiration_date : ::Time, "ExpirationDate",
      xml_read: {name: "ExpirationDate", kind: :read_time}

    define_shape_methods
  end

  class SetDefaultPolicyVersionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM policy whose default version
    # you want to set.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    # **Required.**
    # The version of the policy to set as the default (operative) version.
    #
    # For more information about managed policy versions, see [Versioning
    # for managed
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/policies-managed-versions.html)
    # in the *IAM User Guide*.
    member version_id : ::String, "VersionId", required: true,
      query: {key: "VersionId", kind: :scalar}

    define_shape_methods
  end

  class SetSecurityTokenServicePreferencesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The version of the global endpoint token. Version 1 tokens are valid
    # only in Amazon Web Services Regions that are available by default.
    # These tokens do not work in manually enabled Regions, such as Asia
    # Pacific (Hong Kong). Version 2 tokens are valid in all Regions.
    # However, version 2 tokens are longer and might affect systems where
    # you temporarily store tokens.
    #
    # For information, see [Activating and deactivating STS in an Amazon Web
    # Services
    # Region](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_enable-regions.html)
    # in the *IAM User Guide*.
    member global_endpoint_token_version : (AWS::IAM::GlobalEndpointTokenVersion | ::String), "GlobalEndpointTokenVersion", required: true,
      query: {key: "GlobalEndpointTokenVersion", kind: :scalar}

    define_shape_methods
  end

  # Contains information about an X.509 signing certificate.
  #
  # This data type is used as a response element in the
  # [UploadSigningCertificate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UploadSigningCertificate.html)
  # and
  # [ListSigningCertificates](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListSigningCertificates.html)
  # operations.
  class SigningCertificate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the user the signing certificate is associated with.
    member user_name : ::String, "UserName", required: true,
      xml_read: {name: "UserName", kind: :read_text}

    # **Required.**
    # The ID for the signing certificate.
    member certificate_id : ::String, "CertificateId", required: true,
      xml_read: {name: "CertificateId", kind: :read_text}

    # **Required.**
    # The contents of the signing certificate.
    member certificate_body : ::String, "CertificateBody", required: true,
      xml_read: {name: "CertificateBody", kind: :read_text}

    # **Required.**
    # The status of the signing certificate. `Active` means that the key is
    # valid for API calls, while `Inactive` means it is not.
    member status : (AWS::IAM::StatusType | ::String), "Status", required: true,
      xml_read: {name: "Status", kind: :enum}

    # The date when the signing certificate was uploaded.
    member upload_date : ::Time, "UploadDate",
      xml_read: {name: "UploadDate", kind: :read_time}

    define_shape_methods
  end

  class SimulateCustomPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A list of policy documents to include in the simulation. Each document
    # is specified as a string containing the complete, valid JSON text of
    # an IAM policy. Do not include any resource-based policies in this
    # parameter. Any resource-based policy must be submitted with the
    # `ResourcePolicy` parameter. The policies cannot be "scope-down"
    # policies, such as you could include in a call to
    # [GetFederationToken](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetFederationToken.html)
    # or one of the
    # [AssumeRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_AssumeRole.html)
    # API operations. In other words, do not use policies designed to
    # restrict what a user can do while using the temporary credentials.
    #
    # The maximum length of the policy document that you can pass in this
    # operation, including whitespace, is listed below. To view the maximum
    # character counts of a managed policy with no whitespaces, see [IAM and
    # STS character
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html#reference_iam-quotas-entity-length).
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member policy_input_list : ::Array(::String), "PolicyInputList", required: true,
      query: {key: "PolicyInputList", kind: :list}

    # The IAM permissions boundary policy to simulate. The permissions
    # boundary sets the maximum permissions that an IAM entity can have. You
    # can input only one permissions boundary when you pass a policy to this
    # operation. For more information about permissions boundaries, see
    # [Permissions boundaries for IAM
    # entities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*. The policy input is specified as a string
    # that contains the complete, valid JSON text of a permissions boundary
    # policy.
    #
    # The maximum length of the policy document that you can pass in this
    # operation, including whitespace, is listed below. To view the maximum
    # character counts of a managed policy with no whitespaces, see [IAM and
    # STS character
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html#reference_iam-quotas-entity-length).
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member permissions_boundary_policy_input_list : ::Array(::String), "PermissionsBoundaryPolicyInputList",
      query: {key: "PermissionsBoundaryPolicyInputList", kind: :list}

    # An ordered list of service control policies (SCPs) to include in the
    # simulation. Each element represents one level of an Organizations
    # hierarchy, from the organization root to the account.
    #
    # The simulator evaluates SCPs in the order that you provide, consistent
    # with how Organizations enforces SCPs. The first element must represent
    # the organization root, and the last element must represent the
    # account. Any elements between them represent organizational units
    # (OUs) in descending order.
    #
    # Use this parameter to simulate the effect of an SCP hierarchy without
    # calling
    # [SimulatePrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SimulatePrincipalPolicy.html).
    member ordered_organization_policy_input_list : ::Array(AWS::IAM::OrderedOrganizationPolicyType), "OrderedOrganizationPolicyInputList",
      query: {key: "OrderedOrganizationPolicyInputList", kind: :list}

    # **Required.**
    # A list of names of API operations to evaluate in the simulation. Each
    # operation is evaluated against each resource. Each operation must
    # include the service identifier, such as `iam:CreateUser`. This
    # operation does not support using wildcards (*) in an action name.
    member action_names : ::Array(::String), "ActionNames", required: true,
      query: {key: "ActionNames", kind: :list}

    # A list of ARNs of Amazon Web Services resources to include in the
    # simulation. If this parameter is not provided, then the value defaults
    # to `*` (all resources). Each API in the `ActionNames` parameter is
    # evaluated for each resource in this list. The simulation determines
    # the access result (allowed or denied) of each combination and reports
    # it in the response. You can simulate resources that don't exist in
    # your account.
    #
    # The simulation does not automatically retrieve policies for the
    # specified resources. If you want to include a resource policy in the
    # simulation, then you must include the policy as a string in the
    # `ResourcePolicy` parameter.
    #
    # If you include a `ResourcePolicy`, then it must be applicable to all
    # of the resources included in the simulation or you receive an invalid
    # input error.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    #
    # **Note:**
    #
    # Simulation of resource-based policies isn't supported for IAM roles.
    member resource_arns : ::Array(::String), "ResourceArns",
      query: {key: "ResourceArns", kind: :list}

    # A resource-based policy to include in the simulation provided as a
    # string. Each resource in the simulation is treated as if it had this
    # policy attached. You can include only one resource-based policy in a
    # simulation.
    #
    # The maximum length of the policy document that you can pass in this
    # operation, including whitespace, is listed below. To view the maximum
    # character counts of a managed policy with no whitespaces, see [IAM and
    # STS character
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html#reference_iam-quotas-entity-length).
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    #
    # **Note:**
    #
    # Simulation of resource-based policies isn't supported for IAM roles.
    member resource_policy : ::String, "ResourcePolicy",
      query: {key: "ResourcePolicy", kind: :scalar}

    # An ARN representing the Amazon Web Services account ID that specifies
    # the owner of any simulated resource that does not identify its owner
    # in the resource ARN. Examples of resource ARNs include an S3 bucket or
    # object. If `ResourceOwner` is specified, it is also used as the
    # account owner of any `ResourcePolicy` included in the simulation. If
    # the `ResourceOwner` parameter is not specified, then the owner of the
    # resources and the resource policy defaults to the account of the
    # identity provided in `CallerArn`. This parameter is required only if
    # you specify a resource-based policy and account that owns the resource
    # is different from the account that owns the simulated calling user
    # `CallerArn`.
    #
    # The ARN for an account uses the following syntax:
    # `arn:aws:iam::AWS-account-ID:root`. For example, to represent the
    # account with the 112233445566 ID, use the following ARN:
    # `arn:aws:iam::112233445566-ID:root`.
    member resource_owner : ::String, "ResourceOwner",
      query: {key: "ResourceOwner", kind: :scalar}

    # The ARN of the IAM user, group, or role that you want to use as the
    # simulated caller of the API operations. `CallerArn` is required if you
    # include a `ResourcePolicy` so that the policy's `Principal` element
    # has a value to use in evaluating the policy.
    #
    # You cannot specify the ARN of an assumed role, federated user, or a
    # service principal.
    member caller_arn : ::String, "CallerArn",
      query: {key: "CallerArn", kind: :scalar}

    # A list of context keys and corresponding values for the simulation to
    # use. Whenever a context key is evaluated in one of the simulated IAM
    # permissions policies, the corresponding value is supplied.
    member context_entries : ::Array(AWS::IAM::ContextEntry), "ContextEntries",
      query: {key: "ContextEntries", kind: :list}

    # Specifies the type of simulation to run. Different API operations that
    # support resource-based policies require different combinations of
    # resources. By specifying the type of simulation to run, you enable the
    # policy simulator to enforce the presence of the required resources to
    # ensure reliable simulation results. If your simulation does not match
    # one of the following scenarios, then you can omit this parameter. The
    # following list shows each of the supported scenario values and the
    # resources that you must define to run the simulation.
    #
    # Each of the Amazon EC2 scenarios requires that you specify instance,
    # image, and security group resources. If your scenario includes an EBS
    # volume, then you must specify that volume as a resource. If the Amazon
    # EC2 scenario includes VPC, then you must supply the network interface
    # resource. If it includes an IP subnet, then you must specify the
    # subnet resource. For more information on the Amazon EC2 scenario
    # options, see [Supported
    # platforms](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-supported-platforms.html)
    # in the *Amazon EC2 User Guide*.
    #
    # - **EC2-VPC-InstanceStore** instance, image, security group, network
    #   interface
    # - **EC2-VPC-InstanceStore-Subnet** instance, image, security group,
    #   network interface, subnet
    # - **EC2-VPC-EBS** instance, image, security group, network interface,
    #   volume
    # - **EC2-VPC-EBS-Subnet** instance, image, security group, network
    #   interface, subnet, volume
    member resource_handling_option : ::String, "ResourceHandlingOption",
      query: {key: "ResourceHandlingOption", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [SimulatePrincipalPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SimulatePrincipalPolicy.html)
  # or
  # [SimulateCustomPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_SimulateCustomPolicy.html)
  # request.
  class SimulatePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The results of the simulation.
    member evaluation_results : ::Array(AWS::IAM::EvaluationResult), "EvaluationResults",
      xml_read: {name: "EvaluationResults", kind: :list, elem: :struct}

    # A flag that indicates whether there are more items to return. If your
    # results were truncated, you can make a subsequent pagination request
    # using the `Marker` request parameter to retrieve more items. Note that
    # IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check
    # `IsTruncated` after every call to ensure that you receive all your
    # results.
    member is_truncated : ::Bool, "IsTruncated", default: false,
      xml_read: {name: "IsTruncated", kind: :read_bool}

    # When `IsTruncated` is `true`, this element is present and contains the
    # value to use for the `Marker` parameter in a subsequent pagination
    # request.
    member marker : ::String, "Marker",
      xml_read: {name: "Marker", kind: :read_text}

    define_shape_methods
  end

  class SimulatePrincipalPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of a user, group, or role whose
    # policies you want to include in the simulation. If you specify a user,
    # group, or role, the simulation includes all policies that are
    # associated with that entity. If you specify a user, the simulation
    # also includes all policies that are attached to any groups the user
    # belongs to.
    #
    # The maximum length of the policy document that you can pass in this
    # operation, including whitespace, is listed below. To view the maximum
    # character counts of a managed policy with no whitespaces, see [IAM and
    # STS character
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html#reference_iam-quotas-entity-length).
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member policy_source_arn : ::String, "PolicySourceArn", required: true,
      query: {key: "PolicySourceArn", kind: :scalar}

    # An optional list of additional policy documents to include in the
    # simulation. Each document is specified as a string containing the
    # complete, valid JSON text of an IAM policy.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member policy_input_list : ::Array(::String), "PolicyInputList",
      query: {key: "PolicyInputList", kind: :list}

    # The IAM permissions boundary policy to simulate. The permissions
    # boundary sets the maximum permissions that the entity can have. You
    # can input only one permissions boundary when you pass a policy to this
    # operation. An IAM entity can only have one permissions boundary in
    # effect at a time. For example, if a permissions boundary is attached
    # to an entity and you pass in a different permissions boundary policy
    # using this parameter, then the new permissions boundary policy is used
    # for the simulation. For more information about permissions boundaries,
    # see [Permissions boundaries for IAM
    # entities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*. The policy input is specified as a string
    # containing the complete, valid JSON text of a permissions boundary
    # policy.
    #
    # The maximum length of the policy document that you can pass in this
    # operation, including whitespace, is listed below. To view the maximum
    # character counts of a managed policy with no whitespaces, see [IAM and
    # STS character
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html#reference_iam-quotas-entity-length).
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member permissions_boundary_policy_input_list : ::Array(::String), "PermissionsBoundaryPolicyInputList",
      query: {key: "PermissionsBoundaryPolicyInputList", kind: :list}

    # A list of policies to exclude from the simulation. Use this parameter
    # to test what the simulation result would be if a policy were removed,
    # without changing which policies are actually attached to the principal
    # identified by `PolicySourceArn`.
    #
    # Each entry is a
    # [PolicyIdentifier](https://docs.aws.amazon.com/IAM/latest/APIReference/API_PolicyIdentifier.html)
    # that identifies one or more policies to exclude by policy type, by
    # Amazon Resource Name (ARN), or by the name of an inline policy and the
    # entity it is attached to.
    #
    # Syntactically invalid identifiers, such as malformed ARNs or wildcards
    # in disallowed positions, cause the request to fail with an
    # `InvalidInput` error. Syntactically valid identifiers that don't match
    # any attached policy are ignored. Resource control policies (RCPs) are
    # not supported in this release; identifiers that target RCPs are also
    # ignored.
    member policy_exclusion_list : ::Array(AWS::IAM::PolicyIdentifier::Type), "PolicyExclusionList",
      query: {key: "PolicyExclusionList", kind: :list}

    # **Required.**
    # A list of names of API operations to evaluate in the simulation. Each
    # operation is evaluated for each resource. Each operation must include
    # the service identifier, such as `iam:CreateUser`.
    member action_names : ::Array(::String), "ActionNames", required: true,
      query: {key: "ActionNames", kind: :list}

    # A list of ARNs of Amazon Web Services resources to include in the
    # simulation. If this parameter is not provided, then the value defaults
    # to `*` (all resources). Each API in the `ActionNames` parameter is
    # evaluated for each resource in this list. The simulation determines
    # the access result (allowed or denied) of each combination and reports
    # it in the response. You can simulate resources that don't exist in
    # your account.
    #
    # The simulation does not automatically retrieve policies for the
    # specified resources. If you want to include a resource policy in the
    # simulation, then you must include the policy as a string in the
    # `ResourcePolicy` parameter.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    #
    # **Note:**
    #
    # Simulation of resource-based policies isn't supported for IAM roles.
    member resource_arns : ::Array(::String), "ResourceArns",
      query: {key: "ResourceArns", kind: :list}

    # A resource-based policy to include in the simulation provided as a
    # string. Each resource in the simulation is treated as if it had this
    # policy attached. You can include only one resource-based policy in a
    # simulation.
    #
    # The maximum length of the policy document that you can pass in this
    # operation, including whitespace, is listed below. To view the maximum
    # character counts of a managed policy with no whitespaces, see [IAM and
    # STS character
    # quotas](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_iam-quotas.html#reference_iam-quotas-entity-length).
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    #
    # **Note:**
    #
    # Simulation of resource-based policies isn't supported for IAM roles.
    member resource_policy : ::String, "ResourcePolicy",
      query: {key: "ResourcePolicy", kind: :scalar}

    # An Amazon Web Services account ID that specifies the owner of any
    # simulated resource that does not identify its owner in the resource
    # ARN. Examples of resource ARNs include an S3 bucket or object. If
    # `ResourceOwner` is specified, it is also used as the account owner of
    # any `ResourcePolicy` included in the simulation. If the
    # `ResourceOwner` parameter is not specified, then the owner of the
    # resources and the resource policy defaults to the account of the
    # identity provided in `CallerArn`. This parameter is required only if
    # you specify a resource-based policy and account that owns the resource
    # is different from the account that owns the simulated calling user
    # `CallerArn`.
    member resource_owner : ::String, "ResourceOwner",
      query: {key: "ResourceOwner", kind: :scalar}

    # The ARN of the IAM user, group, or role that you want to specify as
    # the simulated caller of the API operations. If you do not specify a
    # `CallerArn`, it defaults to the ARN of the user, group, or role that
    # you specify in `PolicySourceArn`. If you include both a
    # `PolicySourceArn` (for example,
    # `arn:aws:iam::123456789012:user/David`) and a `CallerArn` (for
    # example, `arn:aws:iam::123456789012:user/Bob`), the result is that you
    # simulate calling the API operations as Bob, as if Bob had David's
    # policies.
    #
    # You can specify the ARN of an IAM user, group, or role. You cannot
    # specify the ARN of an assumed role, federated user, or a service
    # principal.
    #
    # `CallerArn` is required if you include a `ResourcePolicy` and the
    # `PolicySourceArn` is not the ARN for an IAM user, group, or role. This
    # is required so that the resource-based policy's `Principal` element
    # has a value to use in evaluating the policy.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member caller_arn : ::String, "CallerArn",
      query: {key: "CallerArn", kind: :scalar}

    # A list of context keys and corresponding values for the simulation to
    # use. Whenever a context key is evaluated in one of the simulated IAM
    # permissions policies, the corresponding value is supplied.
    member context_entries : ::Array(AWS::IAM::ContextEntry), "ContextEntries",
      query: {key: "ContextEntries", kind: :list}

    # Specifies the type of simulation to run. Different API operations that
    # support resource-based policies require different combinations of
    # resources. By specifying the type of simulation to run, you enable the
    # policy simulator to enforce the presence of the required resources to
    # ensure reliable simulation results. If your simulation does not match
    # one of the following scenarios, then you can omit this parameter. The
    # following list shows each of the supported scenario values and the
    # resources that you must define to run the simulation.
    #
    # Each of the Amazon EC2 scenarios requires that you specify instance,
    # image, and security group resources. If your scenario includes an EBS
    # volume, then you must specify that volume as a resource. If the Amazon
    # EC2 scenario includes VPC, then you must supply the network interface
    # resource. If it includes an IP subnet, then you must specify the
    # subnet resource. For more information on the Amazon EC2 scenario
    # options, see [Supported
    # platforms](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-supported-platforms.html)
    # in the *Amazon EC2 User Guide*.
    #
    # - **EC2-VPC-InstanceStore** instance, image, security group, network
    #   interface
    # - **EC2-VPC-InstanceStore-Subnet** instance, image, security group,
    #   network interface, subnet
    # - **EC2-VPC-EBS** instance, image, security group, network interface,
    #   volume
    # - **EC2-VPC-EBS-Subnet** instance, image, security group, network
    #   interface, subnet, volume
    member resource_handling_option : ::String, "ResourceHandlingOption",
      query: {key: "ResourceHandlingOption", kind: :scalar}

    # Use this only when paginating results to indicate the maximum number
    # of items you want in the response. If additional items exist beyond
    # the maximum you specify, the `IsTruncated` response element is `true`.
    #
    # If you do not include this parameter, the number of items defaults to
    # 100. Note that IAM might return fewer results, even when there are
    # more results available. In that case, the `IsTruncated` response
    # element returns `true`, and `Marker` contains a value to include in
    # the subsequent call that tells the service where to continue from.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    # Use this parameter only when paginating results and only after you
    # receive a response indicating that the results are truncated. Set it
    # to the value of the `Marker` element in the response that you received
    # to indicate where the next call should start.
    member marker : ::String, "Marker",
      query: {key: "Marker", kind: :scalar}

    define_shape_methods
  end

  # Contains information about the role template that a role was created
  # from.
  class SourceRoleTemplate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the role template that the role was
    # created from.
    member template_arn : ::String, "TemplateArn", required: true,
      xml_read: {name: "TemplateArn", kind: :read_text}

    # **Required.**
    # The minor version of the role template that was used to create the
    # role.
    member template_minor_version : ::Int32, "TemplateMinorVersion", required: true,
      xml_read: {name: "TemplateMinorVersion", kind: :read_i32}

    define_shape_methods
  end

  # Contains a reference to a `Statement` element in a policy document that
  # determines the result of the simulation.
  #
  # This data type is used by the `MatchedStatements` member of the
  # `EvaluationResult` type.
  class Statement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The identifier of the policy that was provided as an input.
    member source_policy_id : ::String, "SourcePolicyId",
      xml_read: {name: "SourcePolicyId", kind: :read_text}

    # The type of the policy.
    member source_policy_type : (AWS::IAM::PolicySourceType | ::String), "SourcePolicyType",
      xml_read: {name: "SourcePolicyType", kind: :enum}

    # The row and column of the beginning of the `Statement` in an IAM
    # policy.
    member start_position : AWS::IAM::Position, "StartPosition",
      xml_read: {name: "StartPosition", kind: :struct}

    # The row and column of the end of a `Statement` in an IAM policy.
    member end_position : AWS::IAM::Position, "EndPosition",
      xml_read: {name: "EndPosition", kind: :struct}

    define_shape_methods
  end

  # A structure that represents user-provided metadata that can be
  # associated with an IAM resource. For more information about tagging, see
  # [Tagging IAM
  # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
  # in the *IAM User Guide*.
  class Tag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The key name that can be used to look up or retrieve the associated
    # value. For example, `Department` or `Cost Center` are common choices.
    member key : ::String, "Key", required: true,
      query: {key: "Key", kind: :scalar},
      xml_read: {name: "Key", kind: :read_text}

    # **Required.**
    # The value associated with this tag. For example, tags with a key name
    # of `Department` could have values such as `Human Resources`,
    # `Accounting`, and `Support`. Tags with a key name of `Cost Center`
    # might have values that consist of the number associated with the
    # different cost centers in your company. Typically, many resources have
    # tags with the same key name but with different values.
    member value : ::String, "Value", required: true,
      query: {key: "Value", kind: :scalar},
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  class TagInstanceProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM instance profile to which you want to add tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member instance_profile_name : ::String, "InstanceProfileName", required: true,
      query: {key: "InstanceProfileName", kind: :scalar}

    # **Required.**
    # The list of tags that you want to attach to the IAM instance profile.
    # Each tag consists of a key name and an associated value.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class TagMFADeviceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier for the IAM virtual MFA device to which you want
    # to add tags. For virtual MFA devices, the serial number is the same as
    # the ARN.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member serial_number : ::String, "SerialNumber", required: true,
      query: {key: "SerialNumber", kind: :scalar}

    # **Required.**
    # The list of tags that you want to attach to the IAM virtual MFA
    # device. Each tag consists of a key name and an associated value.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class TagOpenIDConnectProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of the OIDC identity provider in IAM to which you want to add
    # tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member open_id_connect_provider_arn : ::String, "OpenIDConnectProviderArn", required: true,
      query: {key: "OpenIDConnectProviderArn", kind: :scalar}

    # **Required.**
    # The list of tags that you want to attach to the OIDC identity provider
    # in IAM. Each tag consists of a key name and an associated value.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class TagPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of the IAM customer managed policy to which you want to add
    # tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    # **Required.**
    # The list of tags that you want to attach to the IAM customer managed
    # policy. Each tag consists of a key name and an associated value.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class TagRoleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM role to which you want to add tags.
    #
    # This parameter accepts (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # consist of upper and lowercase alphanumeric characters with no spaces.
    # You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # The list of tags that you want to attach to the IAM role. Each tag
    # consists of a key name and an associated value.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class TagSAMLProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of the SAML identity provider in IAM to which you want to add
    # tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member saml_provider_arn : ::String, "SAMLProviderArn", required: true,
      query: {key: "SAMLProviderArn", kind: :scalar}

    # **Required.**
    # The list of tags that you want to attach to the SAML identity provider
    # in IAM. Each tag consists of a key name and an associated value.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class TagServerCertificateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM server certificate to which you want to add tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member server_certificate_name : ::String, "ServerCertificateName", required: true,
      query: {key: "ServerCertificateName", kind: :scalar}

    # **Required.**
    # The list of tags that you want to attach to the IAM server
    # certificate. Each tag consists of a key name and an associated value.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Represents a tag that is applied to roles that are created from a role
  # template. The key and value can include `@{parameter}` placeholders that
  # are replaced with template parameter values when the role is created.
  class TagTemplate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The key name of the tag.
    member key : ::String, "Key", required: true,
      xml_read: {name: "Key", kind: :read_text}

    # **Required.**
    # The value associated with the tag key.
    member value : ::String, "Value", required: true,
      xml_read: {name: "Value", kind: :read_text}

    define_shape_methods
  end

  class TagUserRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM user to which you want to add tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The list of tags that you want to attach to the IAM user. Each tag
    # consists of a key name and an associated value.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class TagWorkloadIdentityProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity provider to
    # which you want to add tags.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # **Required.**
    # The tags to add to the workload identity provider. Each tag consists
    # of a key name and an associated value. No member can be null, and IAM
    # rejects a tag key in the reserved `aws:` namespace.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the provider's tags
    # are not changed.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  class TagWorkloadIdentityTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity template to
    # which you want to add tags.
    member workload_identity_template_arn : ::String, "WorkloadIdentityTemplateArn", required: true,
      query: {key: "WorkloadIdentityTemplateArn", kind: :scalar}

    # **Required.**
    # The tags to add to the workload identity template. Each tag consists
    # of a key name and an associated value. No member can be null, and IAM
    # rejects a tag key in the reserved `aws:` namespace.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the template's tags
    # are not changed.
    member tags : ::Array(AWS::IAM::Tag), "Tags", required: true,
      query: {key: "Tags", kind: :list}

    define_shape_methods
  end

  # Contains details about the most recent attempt to access an action
  # within the service.
  #
  # This data type is used as a response element in the
  # [GetServiceLastAccessedDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetServiceLastAccessedDetails.html)
  # operation.
  class TrackedActionLastAccessed
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the tracked action to which access was attempted. Tracked
    # actions are actions that report activity to IAM.
    member action_name : ::String, "ActionName",
      xml_read: {name: "ActionName", kind: :read_text}

    member last_accessed_entity : ::String, "LastAccessedEntity",
      xml_read: {name: "LastAccessedEntity", kind: :read_text}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when an authenticated entity
    # most recently attempted to access the tracked service. Amazon Web
    # Services does not report unauthenticated requests.
    #
    # This field is null if no IAM entities attempted to access the service
    # within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    member last_accessed_time : ::Time, "LastAccessedTime",
      xml_read: {name: "LastAccessedTime", kind: :read_time}

    # The Region from which the authenticated entity (user or role) last
    # attempted to access the tracked action. Amazon Web Services does not
    # report unauthenticated requests.
    #
    # This field is null if no IAM entities attempted to access the service
    # within the [tracking
    # period](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_access-advisor.html#service-last-accessed-reporting-period).
    member last_accessed_region : ::String, "LastAccessedRegion",
      xml_read: {name: "LastAccessedRegion", kind: :read_text}

    define_shape_methods
  end

  # The request was rejected because service-linked roles are protected
  # Amazon Web Services resources. Only the service that depends on the
  # service-linked role can modify or delete the role on your behalf. The
  # error message includes the name of the service that depends on this
  # service-linked role. You must request the change through that service.
  class UnmodifiableEntityException < ServiceError
    query_error
  end

  # The request was rejected because the public key encoding format is
  # unsupported or unrecognized.
  class UnrecognizedPublicKeyEncodingException < ServiceError
    query_error
  end

  class UntagInstanceProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM instance profile from which you want to remove
    # tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member instance_profile_name : ::String, "InstanceProfileName", required: true,
      query: {key: "InstanceProfileName", kind: :scalar}

    # **Required.**
    # A list of key names as a simple array of strings. The tags with
    # matching keys are removed from the specified instance profile.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class UntagMFADeviceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier for the IAM virtual MFA device from which you
    # want to remove tags. For virtual MFA devices, the serial number is the
    # same as the ARN.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member serial_number : ::String, "SerialNumber", required: true,
      query: {key: "SerialNumber", kind: :scalar}

    # **Required.**
    # A list of key names as a simple array of strings. The tags with
    # matching keys are removed from the specified instance profile.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class UntagOpenIDConnectProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of the OIDC provider in IAM from which you want to remove
    # tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member open_id_connect_provider_arn : ::String, "OpenIDConnectProviderArn", required: true,
      query: {key: "OpenIDConnectProviderArn", kind: :scalar}

    # **Required.**
    # A list of key names as a simple array of strings. The tags with
    # matching keys are removed from the specified OIDC provider.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class UntagPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of the IAM customer managed policy from which you want to
    # remove tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member policy_arn : ::String, "PolicyArn", required: true,
      query: {key: "PolicyArn", kind: :scalar}

    # **Required.**
    # A list of key names as a simple array of strings. The tags with
    # matching keys are removed from the specified policy.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class UntagRoleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM role from which you want to remove tags.
    #
    # This parameter accepts (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # consist of upper and lowercase alphanumeric characters with no spaces.
    # You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # A list of key names as a simple array of strings. The tags with
    # matching keys are removed from the specified role.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class UntagSAMLProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The ARN of the SAML identity provider in IAM from which you want to
    # remove tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member saml_provider_arn : ::String, "SAMLProviderArn", required: true,
      query: {key: "SAMLProviderArn", kind: :scalar}

    # **Required.**
    # A list of key names as a simple array of strings. The tags with
    # matching keys are removed from the specified SAML identity provider.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class UntagServerCertificateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM server certificate from which you want to remove
    # tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member server_certificate_name : ::String, "ServerCertificateName", required: true,
      query: {key: "ServerCertificateName", kind: :scalar}

    # **Required.**
    # A list of key names as a simple array of strings. The tags with
    # matching keys are removed from the specified IAM server certificate.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class UntagUserRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM user from which you want to remove tags.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # A list of key names as a simple array of strings. The tags with
    # matching keys are removed from the specified user.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class UntagWorkloadIdentityProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity provider from
    # which you want to remove tags.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # **Required.**
    # A list of key names as a simple array of strings. The tags with
    # matching keys are removed from the specified workload identity
    # provider. No member can be null.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class UntagWorkloadIdentityTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity template from
    # which you want to remove tags.
    member workload_identity_template_arn : ::String, "WorkloadIdentityTemplateArn", required: true,
      query: {key: "WorkloadIdentityTemplateArn", kind: :scalar}

    # **Required.**
    # A list of key names as a simple array of strings. The tags with
    # matching keys are removed from the specified workload identity
    # template. No member can be null.
    member tag_keys : ::Array(::String), "TagKeys", required: true,
      query: {key: "TagKeys", kind: :list}

    define_shape_methods
  end

  class UpdateAccessKeyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user whose key you want to update.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The access key ID of the secret access key you want to update.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # can consist of any upper or lowercased letter or digit.
    member access_key_id : ::String, "AccessKeyId", required: true,
      query: {key: "AccessKeyId", kind: :scalar}

    # **Required.**
    # The status you want to assign to the secret access key. `Active` means
    # that the key can be used for programmatic calls to Amazon Web
    # Services, while `Inactive` means that the key cannot be used.
    member status : (AWS::IAM::StatusType | ::String), "Status", required: true,
      query: {key: "Status", kind: :scalar}

    define_shape_methods
  end

  class UpdateAccountPasswordPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The minimum number of characters allowed in an IAM user password.
    #
    # If you do not specify a value for this parameter, then the operation
    # uses the default value of `6`.
    member minimum_password_length : ::Int32, "MinimumPasswordLength",
      query: {key: "MinimumPasswordLength", kind: :scalar}

    # Specifies whether IAM user passwords must contain at least one of the
    # following non-alphanumeric characters:
    #
    # ! @ # $ % ^ & * ( ) _ + - = [ ] { } | '
    #
    # If you do not specify a value for this parameter, then the operation
    # uses the default value of `false`. The result is that passwords do not
    # require at least one symbol character.
    member require_symbols : ::Bool, "RequireSymbols",
      query: {key: "RequireSymbols", kind: :scalar}

    # Specifies whether IAM user passwords must contain at least one numeric
    # character (0 to 9).
    #
    # If you do not specify a value for this parameter, then the operation
    # uses the default value of `false`. The result is that passwords do not
    # require at least one numeric character.
    member require_numbers : ::Bool, "RequireNumbers",
      query: {key: "RequireNumbers", kind: :scalar}

    # Specifies whether IAM user passwords must contain at least one
    # uppercase character from the ISO basic Latin alphabet (A to Z).
    #
    # If you do not specify a value for this parameter, then the operation
    # uses the default value of `false`. The result is that passwords do not
    # require at least one uppercase character.
    member require_uppercase_characters : ::Bool, "RequireUppercaseCharacters",
      query: {key: "RequireUppercaseCharacters", kind: :scalar}

    # Specifies whether IAM user passwords must contain at least one
    # lowercase character from the ISO basic Latin alphabet (a to z).
    #
    # If you do not specify a value for this parameter, then the operation
    # uses the default value of `false`. The result is that passwords do not
    # require at least one lowercase character.
    member require_lowercase_characters : ::Bool, "RequireLowercaseCharacters",
      query: {key: "RequireLowercaseCharacters", kind: :scalar}

    # Allows all IAM users in your account to use the Amazon Web Services
    # Management Console to change their own passwords. For more
    # information, see [Permitting IAM users to change their own
    # passwords](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_passwords_enable-user-change.html)
    # in the *IAM User Guide*.
    #
    # If you do not specify a value for this parameter, then the operation
    # uses the default value of `false`. The result is that IAM users in the
    # account do not automatically have permissions to change their own
    # password.
    member allow_users_to_change_password : ::Bool, "AllowUsersToChangePassword",
      query: {key: "AllowUsersToChangePassword", kind: :scalar}

    # The number of days that an IAM user password is valid.
    #
    # If you do not specify a value for this parameter, then the operation
    # uses the default value of `0`. The result is that IAM user passwords
    # never expire.
    member max_password_age : ::Int32, "MaxPasswordAge",
      query: {key: "MaxPasswordAge", kind: :scalar}

    # Specifies the number of previous passwords that IAM users are
    # prevented from reusing.
    #
    # If you do not specify a value for this parameter, then the operation
    # uses the default value of `0`. The result is that IAM users are not
    # prevented from reusing previous passwords.
    member password_reuse_prevention : ::Int32, "PasswordReusePrevention",
      query: {key: "PasswordReusePrevention", kind: :scalar}

    # Prevents IAM users who are accessing the account via the Amazon Web
    # Services Management Console from setting a new console password after
    # their password has expired. The IAM user cannot access the console
    # until an administrator resets the password.
    #
    # If you do not specify a value for this parameter, then the operation
    # uses the default value of `false`. The result is that IAM users can
    # change their passwords after they expire and continue to sign in as
    # the user.
    #
    # **Note:**
    #
    # In the Amazon Web Services Management Console, the custom password
    # policy option **Allow users to change their own password** gives IAM
    # users permissions to `iam:ChangePassword` for only their user and to
    # the `iam:GetAccountPasswordPolicy` action. This option does not attach
    # a permissions policy to each user, rather the permissions are applied
    # at the account-level for all users by IAM. IAM users with
    # `iam:ChangePassword` permission and active access keys can reset their
    # own expired console password using the CLI or API.
    member hard_expiry : ::Bool, "HardExpiry",
      query: {key: "HardExpiry", kind: :scalar}

    define_shape_methods
  end

  class UpdateAssumeRolePolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the role to update with the new policy.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # The policy that grants an entity permission to assume the role.
    #
    # You must provide policies in JSON format in IAM. However, for
    # CloudFormation templates formatted in YAML, you can provide the policy
    # in JSON or YAML format. CloudFormation always converts a YAML policy
    # to JSON format before submitting it to IAM.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member policy_document : ::String, "PolicyDocument", required: true,
      query: {key: "PolicyDocument", kind: :scalar}

    define_shape_methods
  end

  class UpdateDelegationRequestRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The unique identifier of the delegation request to update.
    member delegation_request_id : ::String, "DelegationRequestId", required: true,
      query: {key: "DelegationRequestId", kind: :scalar}

    # Additional notes or comments to add to the delegation request.
    member notes : ::String, "Notes",
      query: {key: "Notes", kind: :scalar}

    define_shape_methods
  end

  class UpdateGroupRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # Name of the IAM group to update. If you're changing the name of the
    # group, this is the original name.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member group_name : ::String, "GroupName", required: true,
      query: {key: "GroupName", kind: :scalar}

    # New path for the IAM group. Only include this if changing the group's
    # path.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member new_path : ::String, "NewPath",
      query: {key: "NewPath", kind: :scalar}

    # New name for the IAM group. Only include this if changing the group's
    # name.
    #
    # IAM user, group, role, and policy names must be unique within the
    # account. Names are not distinguished by case. For example, you cannot
    # create resources named both "MyResource" and "myresource".
    member new_group_name : ::String, "NewGroupName",
      query: {key: "NewGroupName", kind: :scalar}

    define_shape_methods
  end

  class UpdateLoginProfileRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the user whose password you want to update.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # The new password for the specified IAM user.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    #
    # However, the format can be further restricted by the account
    # administrator by setting a password policy on the Amazon Web Services
    # account. For more information, see
    # [UpdateAccountPasswordPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateAccountPasswordPolicy.html).
    member password : ::String, "Password",
      query: {key: "Password", kind: :scalar}

    # Allows this new password to be used only once by requiring the
    # specified IAM user to set a new password on next sign-in.
    member password_reset_required : ::Bool, "PasswordResetRequired",
      query: {key: "PasswordResetRequired", kind: :scalar}

    # The maximum duration (in seconds) of an Amazon Web Services Sign-In
    # session that uses the specified IAM user's login profile (user name
    # and password). This setting can have a value from 1 hour (3600
    # seconds) to 90 days (7776000 seconds), inclusive.
    #
    # This setting applies only to sessions created through OAuth-based
    # flows (`signin:CreateOAuth2Token`). It does not affect Amazon Web
    # Services Management Console browser sessions or traditional STS
    # sessions.
    #
    # If you omit both this parameter and `ResetMaxSigninSessionDuration`,
    # the current setting is unchanged. You cannot specify this parameter
    # and set `ResetMaxSigninSessionDuration` to `true` in the same request.
    # If you update only the sign-in session duration, the user's password
    # and `PasswordResetRequired` setting do not change.
    #
    # Changes to this setting apply to new sign-in sessions. Sessions that
    # are already established are not affected.
    #
    # **Note:**
    #
    # This setting is not supported for the root user.
    member max_signin_session_duration : ::Int32, "MaxSigninSessionDuration",
      query: {key: "MaxSigninSessionDuration", kind: :scalar}

    # Specifies whether to clear the maximum sign-in session duration on the
    # specified IAM user's login profile. Set this value to `true` to return
    # the setting to its unset state, so that the existing sign-in session
    # behavior applies.
    #
    # If you set this value to `false` or omit it, the current setting is
    # not cleared. You cannot set this value to `true` and specify
    # `MaxSigninSessionDuration` in the same request. Clearing a setting
    # that is already unset has no effect.
    member reset_max_signin_session_duration : ::Bool, "ResetMaxSigninSessionDuration",
      query: {key: "ResetMaxSigninSessionDuration", kind: :scalar}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      @user_name.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", password_reset_required="
      @password_reset_required.inspect(io)
      io << ", max_signin_session_duration="
      @max_signin_session_duration.inspect(io)
      io << ", reset_max_signin_session_duration="
      @reset_max_signin_session_duration.inspect(io)
      io << ">"
    end
  end

  class UpdateOpenIDConnectProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM OIDC provider resource
    # object to update. You can get a list of OIDC provider resource ARNs by
    # using the
    # [ListOpenIDConnectProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListOpenIDConnectProviders.html)
    # operation.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member open_id_connect_provider_arn : ::String, "OpenIDConnectProviderArn", required: true,
      query: {key: "OpenIDConnectProviderArn", kind: :scalar}

    # The trusted identity propagation context provider configuration to set
    # on the OIDC provider. This configuration defines the subject mapping
    # and the source-to-target key mappings that are used when trusted
    # context is injected. For more information, see
    # [ContextProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ContextProvider.html).
    #
    # To remove the existing context provider instead of replacing it, use
    # `RemoveContextProvider`. Do not specify both `ContextProvider` and
    # `RemoveContextProvider` in the same request.
    member context_provider : AWS::IAM::ContextProvider, "ContextProvider",
      query: {key: "ContextProvider", kind: :nested}

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance to
    # associate with the OIDC provider.
    #
    # For the format, see
    # [InstanceMetadata](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_InstanceMetadata.html)
    # in the *IAM Identity Center API Reference*.
    #
    # To disassociate the currently associated instance instead of changing
    # it, use `RemoveIdentityCenterInstance`. Do not specify both
    # `IdentityCenterInstanceArn` and `RemoveIdentityCenterInstance` in the
    # same request.
    member identity_center_instance_arn : ::String, "IdentityCenterInstanceArn",
      query: {key: "IdentityCenterInstanceArn", kind: :scalar}

    # Specifies whether to remove the existing context provider
    # configuration from the OIDC provider. Set this value to `true` to
    # remove the context provider.
    #
    # This parameter is mutually exclusive with `ContextProvider`. In a
    # single request, specify either a new `ContextProvider` value or
    # `RemoveContextProvider`, but not both.
    member remove_context_provider : ::Bool, "RemoveContextProvider",
      query: {key: "RemoveContextProvider", kind: :scalar}

    # Specifies whether to disassociate the IAM Identity Center instance
    # from the OIDC provider. Set this value to `true` to remove the
    # association.
    #
    # This parameter is mutually exclusive with `IdentityCenterInstanceArn`.
    # In a single request, specify either a new `IdentityCenterInstanceArn`
    # value or `RemoveIdentityCenterInstance`, but not both.
    member remove_identity_center_instance : ::Bool, "RemoveIdentityCenterInstance",
      query: {key: "RemoveIdentityCenterInstance", kind: :scalar}

    define_shape_methods
  end

  class UpdateOpenIDConnectProviderThumbprintRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM OIDC provider resource
    # object for which you want to update the thumbprint. You can get a list
    # of OIDC provider ARNs by using the
    # [ListOpenIDConnectProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListOpenIDConnectProviders.html)
    # operation.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member open_id_connect_provider_arn : ::String, "OpenIDConnectProviderArn", required: true,
      query: {key: "OpenIDConnectProviderArn", kind: :scalar}

    # **Required.**
    # A list of certificate thumbprints that are associated with the
    # specified IAM OpenID Connect provider. For more information, see
    # [CreateOpenIDConnectProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateOpenIDConnectProvider.html).
    member thumbprint_list : ::Array(::String), "ThumbprintList", required: true,
      query: {key: "ThumbprintList", kind: :list}

    define_shape_methods
  end

  class UpdateRoleDescriptionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the role that you want to modify.
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # **Required.**
    # The new description that you want to apply to the specified role.
    member description : ::String, "Description", required: true,
      query: {key: "Description", kind: :scalar}

    define_shape_methods
  end

  class UpdateRoleDescriptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A structure that contains details about the modified role.
    member role : AWS::IAM::Role, "Role",
      xml_read: {name: "Role", kind: :struct}

    define_shape_methods
  end

  class UpdateRoleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the role that you want to modify.
    member role_name : ::String, "RoleName", required: true,
      query: {key: "RoleName", kind: :scalar}

    # The new description that you want to apply to the specified role.
    member description : ::String, "Description",
      query: {key: "Description", kind: :scalar}

    # The maximum session duration (in seconds) that you want to set for the
    # specified role. If you do not specify a value for this setting, the
    # default value of one hour is applied. This setting can have a value
    # from 1 hour to 12 hours.
    #
    # Anyone who assumes the role from the CLI or API can use the
    # `DurationSeconds` API parameter or the `duration-seconds` CLI
    # parameter to request a longer session. The `MaxSessionDuration`
    # setting determines the maximum duration that can be requested using
    # the `DurationSeconds` parameter. If users don't specify a value for
    # the `DurationSeconds` parameter, their security credentials are valid
    # for one hour by default. This applies when you use the `AssumeRole*`
    # API operations or the `assume-role*` CLI operations but does not apply
    # when you use those operations to create a console URL. For more
    # information, see [Using IAM
    # roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # IAM role credentials provided by Amazon EC2 instances assigned to the
    # role are not subject to the specified maximum session duration.
    member max_session_duration : ::Int32, "MaxSessionDuration",
      query: {key: "MaxSessionDuration", kind: :scalar}

    # The maximum Amazon Web Services Sign-In duration (in seconds) for
    # users who authenticate with the specified role through OAuth-based
    # flows (`signin:CreateOAuth2Token`), such as the AWS CLI (`aws login`),
    # Amazon Web Services SDKs, and MCP clients. This setting does not
    # affect Amazon Web Services Management Console browser sessions or
    # traditional STS sessions. This setting can have a value from 1 hour
    # (3600 seconds) to 90 days (7776000 seconds), inclusive, and overrides
    # any value currently configured for the role. This setting is
    # independent of `MaxSessionDuration`. If this parameter is not set, the
    # default session duration equals the role's `MaxSessionDuration`.
    #
    # If you omit both this parameter and `ResetMaxSigninSessionDuration`,
    # the current setting is unchanged. You cannot specify this parameter
    # and set `ResetMaxSigninSessionDuration` to `true` in the same request.
    #
    # Changes to this setting apply to new sign-in sessions. Sessions that
    # are already established are not affected.
    #
    # **Note:**
    #
    # You cannot set this value on a service-linked role.
    member max_signin_session_duration : ::Int32, "MaxSigninSessionDuration",
      query: {key: "MaxSigninSessionDuration", kind: :scalar}

    # Specifies whether to clear the role's maximum sign-in session
    # duration. Set this value to `true` to return the setting to its unset
    # state, so that the existing sign-in session behavior applies.
    #
    # If you set this value to `false` or omit it, the current setting is
    # not cleared. You cannot set this value to `true` and specify
    # `MaxSigninSessionDuration` in the same request. Clearing a setting
    # that is already unset has no effect.
    #
    # **Note:**
    #
    # You cannot reset this value on a service-linked role.
    member reset_max_signin_session_duration : ::Bool, "ResetMaxSigninSessionDuration",
      query: {key: "ResetMaxSigninSessionDuration", kind: :scalar}

    define_shape_methods
  end

  class UpdateRoleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class UpdateSAMLProviderRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # An XML document generated by an identity provider (IdP) that supports
    # SAML 2.0. The document includes the issuer's name, expiration
    # information, and keys that can be used to validate the SAML
    # authentication response (assertions) that are received from the IdP.
    # You must generate the metadata document using the identity management
    # software that is used as your IdP.
    member saml_metadata_document : ::String, "SAMLMetadataDocument",
      query: {key: "SAMLMetadataDocument", kind: :scalar}

    # **Required.**
    # The Amazon Resource Name (ARN) of the SAML provider to update.
    #
    # For more information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member saml_provider_arn : ::String, "SAMLProviderArn", required: true,
      query: {key: "SAMLProviderArn", kind: :scalar}

    # Specifies the encryption setting for the SAML provider.
    member assertion_encryption_mode : (AWS::IAM::AssertionEncryptionModeType | ::String), "AssertionEncryptionMode",
      query: {key: "AssertionEncryptionMode", kind: :scalar}

    # Specifies the new private key from your external identity provider.
    # The private key must be a .pem file that uses AES-GCM or AES-CBC
    # encryption algorithm to decrypt SAML assertions.
    member add_private_key : ::String, "AddPrivateKey",
      query: {key: "AddPrivateKey", kind: :scalar}

    # The Key ID of the private key to remove.
    member remove_private_key : ::String, "RemovePrivateKey",
      query: {key: "RemovePrivateKey", kind: :scalar}

    # The trusted identity propagation context provider configuration to
    # associate with the SAML provider. This replaces the existing context
    # provider configuration. For more information, see
    # [ContextProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ContextProvider.html).
    member context_provider : AWS::IAM::ContextProvider, "ContextProvider",
      query: {key: "ContextProvider", kind: :nested}

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance to
    # associate with the SAML provider.
    #
    # For the format, see
    # [InstanceMetadata](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_InstanceMetadata.html)
    # in the *IAM Identity Center API Reference*.
    member identity_center_instance_arn : ::String, "IdentityCenterInstanceArn",
      query: {key: "IdentityCenterInstanceArn", kind: :scalar}

    # Specifies whether to remove the existing trusted identity propagation
    # context provider configuration from the SAML provider. When set to
    # `true`, the context provider is removed. This parameter is mutually
    # exclusive with `ContextProvider`.
    member remove_context_provider : ::Bool, "RemoveContextProvider",
      query: {key: "RemoveContextProvider", kind: :scalar}

    # Specifies whether to disassociate the IAM Identity Center instance
    # from the SAML provider. When set to `true`, the instance is
    # disassociated. This parameter is mutually exclusive with
    # `IdentityCenterInstanceArn`.
    member remove_identity_center_instance : ::Bool, "RemoveIdentityCenterInstance",
      query: {key: "RemoveIdentityCenterInstance", kind: :scalar}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " saml_metadata_document="
      @saml_metadata_document.inspect(io)
      io << ", saml_provider_arn="
      @saml_provider_arn.inspect(io)
      io << ", assertion_encryption_mode="
      @assertion_encryption_mode.inspect(io)
      io << ", add_private_key="
      io << "[REDACTED]"
      io << ", remove_private_key="
      @remove_private_key.inspect(io)
      io << ", context_provider="
      @context_provider.inspect(io)
      io << ", identity_center_instance_arn="
      @identity_center_instance_arn.inspect(io)
      io << ", remove_context_provider="
      @remove_context_provider.inspect(io)
      io << ", remove_identity_center_instance="
      @remove_identity_center_instance.inspect(io)
      io << ">"
    end
  end

  # Contains the response to a successful
  # [UpdateSAMLProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateSAMLProvider.html)
  # request.
  class UpdateSAMLProviderResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The Amazon Resource Name (ARN) of the SAML provider that was updated.
    member saml_provider_arn : ::String, "SAMLProviderArn",
      xml_read: {name: "SAMLProviderArn", kind: :read_text}

    define_shape_methods
  end

  class UpdateSSHPublicKeyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM user associated with the SSH public key.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The unique identifier for the SSH public key.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # can consist of any upper or lowercased letter or digit.
    member ssh_public_key_id : ::String, "SSHPublicKeyId", required: true,
      query: {key: "SSHPublicKeyId", kind: :scalar}

    # **Required.**
    # The status to assign to the SSH public key. `Active` means that the
    # key can be used for authentication with an CodeCommit repository.
    # `Inactive` means that the key cannot be used.
    member status : (AWS::IAM::StatusType | ::String), "Status", required: true,
      query: {key: "Status", kind: :scalar}

    define_shape_methods
  end

  class UpdateServerCertificateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the server certificate that you want to update.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member server_certificate_name : ::String, "ServerCertificateName", required: true,
      query: {key: "ServerCertificateName", kind: :scalar}

    # The new path for the server certificate. Include this only if you are
    # updating the server certificate's path.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member new_path : ::String, "NewPath",
      query: {key: "NewPath", kind: :scalar}

    # The new name for the server certificate. Include this only if you are
    # updating the server certificate's name. The name of the certificate
    # cannot contain any spaces.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member new_server_certificate_name : ::String, "NewServerCertificateName",
      query: {key: "NewServerCertificateName", kind: :scalar}

    define_shape_methods
  end

  class UpdateServiceSpecificCredentialRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the IAM user associated with the service-specific
    # credential. If you do not specify this value, then the operation
    # assumes the user whose credentials are used to call the operation.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The unique identifier of the service-specific credential.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # can consist of any upper or lowercased letter or digit.
    member service_specific_credential_id : ::String, "ServiceSpecificCredentialId", required: true,
      query: {key: "ServiceSpecificCredentialId", kind: :scalar}

    # **Required.**
    # The status to be assigned to the service-specific credential.
    member status : (AWS::IAM::StatusType | ::String), "Status", required: true,
      query: {key: "Status", kind: :scalar}

    define_shape_methods
  end

  class UpdateSigningCertificateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the IAM user the signing certificate belongs to.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The ID of the signing certificate you want to update.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters that
    # can consist of any upper or lowercased letter or digit.
    member certificate_id : ::String, "CertificateId", required: true,
      query: {key: "CertificateId", kind: :scalar}

    # **Required.**
    # The status you want to assign to the certificate. `Active` means that
    # the certificate can be used for programmatic calls to Amazon Web
    # Services `Inactive` means that the certificate cannot be used.
    member status : (AWS::IAM::StatusType | ::String), "Status", required: true,
      query: {key: "Status", kind: :scalar}

    define_shape_methods
  end

  class UpdateUserRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # Name of the user to update. If you're changing the name of the user,
    # this is the original user name.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # New path for the IAM user. Include this parameter only if you're
    # changing the user's path.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    member new_path : ::String, "NewPath",
      query: {key: "NewPath", kind: :scalar}

    # New name for the user. Include this parameter only if you're changing
    # the user's name.
    #
    # IAM user, group, role, and policy names must be unique within the
    # account. Names are not distinguished by case. For example, you cannot
    # create resources named both "MyResource" and "myresource".
    member new_user_name : ::String, "NewUserName",
      query: {key: "NewUserName", kind: :scalar}

    define_shape_methods
  end

  class UpdateWorkloadIdentityProviderOutboundSignerRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the workload identity provider.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      query: {key: "WorkloadIdentityProviderArn", kind: :scalar}

    # **Required.**
    # The certificate authority to rotate to. Specify the `X509` member.
    member outbound_signer : AWS::IAM::WorkloadIdentityOutboundSignerConfiguration::Type, "OutboundSigner", required: true,
      query: {key: "OutboundSigner", kind: :nested}

    # The number of hours before the incoming authority starts signing.
    #
    # Default: 24.
    member signing_delay_in_hours : ::Int32, "SigningDelayInHours",
      query: {key: "SigningDelayInHours", kind: :scalar}

    define_shape_methods
  end

  class UpdateWorkloadIdentityProviderOutboundSignerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class UploadSSHPublicKeyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IAM user to associate the SSH public key with.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName", required: true,
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The SSH public key. The public key must be encoded in ssh-rsa format
    # or PEM format. The minimum bit-length of the public key is 2048 bits.
    # For example, you can generate a 2048-bit key, and the resulting PEM
    # file is 1679 bytes long.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member ssh_public_key_body : ::String, "SSHPublicKeyBody", required: true,
      query: {key: "SSHPublicKeyBody", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [UploadSSHPublicKey](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UploadSSHPublicKey.html)
  # request.
  class UploadSSHPublicKeyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Contains information about the SSH public key.
    member ssh_public_key : AWS::IAM::SSHPublicKey, "SSHPublicKey",
      xml_read: {name: "SSHPublicKey", kind: :struct}

    define_shape_methods
  end

  class UploadServerCertificateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The path for the server certificate. For more information about paths,
    # see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    #
    # This parameter is optional. If it is not included, it defaults to a
    # slash (/). This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of either a forward slash (/) by itself or a string that
    # must begin and end with forward slashes. In addition, it can contain
    # any ASCII character from the ! (`\u0021`) through the DEL character
    # (`\u007F`), including most punctuation characters, digits, and upper
    # and lowercased letters.
    #
    # **Note:**
    #
    # If you are uploading a server certificate specifically for use with
    # Amazon CloudFront distributions, you must specify a path using the
    # `path` parameter. The path must begin with `/cloudfront` and must
    # include a trailing slash (for example, `/cloudfront/test/`).
    member path : ::String, "Path",
      query: {key: "Path", kind: :scalar}

    # **Required.**
    # The name for the server certificate. Do not include the path in this
    # value. The name of the certificate cannot contain any spaces.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member server_certificate_name : ::String, "ServerCertificateName", required: true,
      query: {key: "ServerCertificateName", kind: :scalar}

    # **Required.**
    # The contents of the public key certificate in PEM-encoded format.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member certificate_body : ::String, "CertificateBody", required: true,
      query: {key: "CertificateBody", kind: :scalar}

    # **Required.**
    # The contents of the private key in PEM-encoded format.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member private_key : ::String, "PrivateKey", required: true,
      query: {key: "PrivateKey", kind: :scalar}

    # The contents of the certificate chain. This is typically a
    # concatenation of the PEM-encoded public key certificates of the chain.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member certificate_chain : ::String, "CertificateChain",
      query: {key: "CertificateChain", kind: :scalar}

    # A list of tags that you want to attach to the new IAM server
    # certificate resource. Each tag consists of a key name and an
    # associated value. For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum
    # number of tags, then the entire request fails and the resource is not
    # created.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      query: {key: "Tags", kind: :list}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " path="
      @path.inspect(io)
      io << ", server_certificate_name="
      @server_certificate_name.inspect(io)
      io << ", certificate_body="
      @certificate_body.inspect(io)
      io << ", private_key="
      io << "[REDACTED]"
      io << ", certificate_chain="
      @certificate_chain.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains the response to a successful
  # [UploadServerCertificate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UploadServerCertificate.html)
  # request.
  class UploadServerCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The meta information of the uploaded server certificate without its
    # certificate body, certificate chain, and private key.
    member server_certificate_metadata : AWS::IAM::ServerCertificateMetadata, "ServerCertificateMetadata",
      xml_read: {name: "ServerCertificateMetadata", kind: :struct}

    # A list of tags that are attached to the new IAM server certificate.
    # The returned list of tags is sorted by tag key. For more information
    # about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  class UploadSigningCertificateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the user the signing certificate is for.
    #
    # This parameter allows (through its [regex
    # pattern](http://wikipedia.org/wiki/regex)) a string of characters
    # consisting of upper and lowercase alphanumeric characters with no
    # spaces. You can also include any of the following characters: _+=,.@-
    member user_name : ::String, "UserName",
      query: {key: "UserName", kind: :scalar}

    # **Required.**
    # The contents of the signing certificate.
    #
    # The [regex pattern](http://wikipedia.org/wiki/regex) used to validate
    # this parameter is a string of characters consisting of the following:
    #
    # - Any printable ASCII character ranging from the space character
    #   (`\u0020`) through the end of the ASCII character range
    # - The printable characters in the Basic Latin and Latin-1 Supplement
    #   character set (through `\u00FF`)
    # - The special characters tab (`\u0009`), line feed (`\u000A`), and
    #   carriage return (`\u000D`)
    member certificate_body : ::String, "CertificateBody", required: true,
      query: {key: "CertificateBody", kind: :scalar}

    define_shape_methods
  end

  # Contains the response to a successful
  # [UploadSigningCertificate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UploadSigningCertificate.html)
  # request.
  class UploadSigningCertificateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Information about the certificate.
    member certificate : AWS::IAM::SigningCertificate, "Certificate", required: true,
      xml_read: {name: "Certificate", kind: :struct}

    define_shape_methods
  end

  # Contains information about an IAM user entity.
  #
  # This data type is used as a response element in the following
  # operations:
  #
  # - [CreateUser](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateUser.html)
  # - [GetUser](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetUser.html)
  # - [ListUsers](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListUsers.html)
  class User
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The path to the user. For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    #
    # The ARN of the policy used to set the permissions boundary for the
    # user.
    member path : ::String, "Path", required: true,
      xml_read: {name: "Path", kind: :read_text}

    # **Required.**
    # The friendly name identifying the user.
    member user_name : ::String, "UserName", required: true,
      xml_read: {name: "UserName", kind: :read_text}

    # **Required.**
    # The stable and unique string identifying the user. For more
    # information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member user_id : ::String, "UserId", required: true,
      xml_read: {name: "UserId", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the user. For more
    # information about ARNs and how to use ARNs in policies, see [IAM
    # Identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the user was created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the user's password was
    # last used to sign in to an Amazon Web Services website. For a list of
    # Amazon Web Services websites that capture a user's last sign-in time,
    # see the [Credential
    # reports](https://docs.aws.amazon.com/IAM/latest/UserGuide/credential-reports.html)
    # topic in the *IAM User Guide*. If a password is used more than once in
    # a five-minute span, only the first use is returned in this field. If
    # the field is null (no value), then it indicates that they never signed
    # in with a password. This can be because:
    #
    # - The user never had a password.
    # - A password exists but has not been used since IAM started tracking
    #   this information on October 20, 2014.
    #
    # A null value does not mean that the user *never* had a password. Also,
    # if the user does not currently have a password but had one in the
    # past, then this field contains the date and time the most recent
    # password was used.
    #
    # This value is returned only in the
    # [GetUser](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetUser.html)
    # and
    # [ListUsers](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListUsers.html)
    # operations.
    member password_last_used : ::Time, "PasswordLastUsed",
      xml_read: {name: "PasswordLastUsed", kind: :read_time}

    # For more information about permissions boundaries, see [Permissions
    # boundaries for IAM
    # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*.
    member permissions_boundary : AWS::IAM::AttachedPermissionsBoundary, "PermissionsBoundary",
      xml_read: {name: "PermissionsBoundary", kind: :struct}

    # A list of tags that are associated with the user. For more information
    # about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains information about an IAM user, including all the user's
  # policies and all the IAM groups the user is in.
  #
  # This data type is used as a response element in the
  # [GetAccountAuthorizationDetails](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetAccountAuthorizationDetails.html)
  # operation.
  class UserDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The path to the user. For more information about paths, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member path : ::String, "Path",
      xml_read: {name: "Path", kind: :read_text}

    # The friendly name identifying the user.
    member user_name : ::String, "UserName",
      xml_read: {name: "UserName", kind: :read_text}

    # The stable and unique string identifying the user. For more
    # information about IDs, see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html)
    # in the *IAM User Guide*.
    member user_id : ::String, "UserId",
      xml_read: {name: "UserId", kind: :read_text}

    member arn : ::String, "Arn",
      xml_read: {name: "Arn", kind: :read_text}

    # The date and time, in [ISO 8601 date-time
    # format](http://www.iso.org/iso/iso8601), when the user was created.
    member create_date : ::Time, "CreateDate",
      xml_read: {name: "CreateDate", kind: :read_time}

    # A list of the inline policies embedded in the user.
    member user_policy_list : ::Array(AWS::IAM::PolicyDetail), "UserPolicyList",
      xml_read: {name: "UserPolicyList", kind: :list, elem: :struct}

    # A list of IAM groups that the user is in.
    member group_list : ::Array(::String), "GroupList",
      xml_read: {name: "GroupList", kind: :list, elem: :read_text}

    # A list of the managed policies attached to the user.
    member attached_managed_policies : ::Array(AWS::IAM::AttachedPolicy), "AttachedManagedPolicies",
      xml_read: {name: "AttachedManagedPolicies", kind: :list, elem: :struct}

    # The ARN of the policy used to set the permissions boundary for the
    # user.
    #
    # For more information about permissions boundaries, see [Permissions
    # boundaries for IAM
    # identities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
    # in the *IAM User Guide*.
    member permissions_boundary : AWS::IAM::AttachedPermissionsBoundary, "PermissionsBoundary",
      xml_read: {name: "PermissionsBoundary", kind: :struct}

    # A list of tags that are associated with the user. For more information
    # about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains information about a virtual MFA device.
  class VirtualMFADevice
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The serial number associated with `VirtualMFADevice`.
    member serial_number : ::String, "SerialNumber", required: true,
      xml_read: {name: "SerialNumber", kind: :read_text}

    # The base32 seed defined as specified in
    # [RFC3548](https://tools.ietf.org/html/rfc3548.txt). The
    # `Base32StringSeed` is base32-encoded.
    member base32_string_seed : ::Bytes, "Base32StringSeed",
      xml_read: {name: "Base32StringSeed", kind: :read_bytes}

    # A QR code PNG image that encodes
    # `otpauth://totp/$virtualMFADeviceName@$AccountName?secret=$Base32String`
    # where `$virtualMFADeviceName` is one of the create call arguments.
    # `AccountName` is the user name if set (otherwise, the account ID
    # otherwise), and `Base32String` is the seed in base32 format. The
    # `Base32String` value is base64-encoded.
    member qr_code_png : ::Bytes, "QRCodePNG",
      xml_read: {name: "QRCodePNG", kind: :read_bytes}

    # The IAM user associated with this virtual MFA device.
    member user : AWS::IAM::User, "User",
      xml_read: {name: "User", kind: :struct}

    # The date and time on which the virtual MFA device was enabled.
    member enable_date : ::Time, "EnableDate",
      xml_read: {name: "EnableDate", kind: :read_time}

    # A list of tags that are attached to the virtual MFA device. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html)
    # in the *IAM User Guide*.
    member tags : ::Array(AWS::IAM::Tag), "Tags",
      xml_read: {name: "Tags", kind: :list, elem: :struct}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " serial_number="
      @serial_number.inspect(io)
      io << ", base32_string_seed="
      io << "[REDACTED]"
      io << ", qr_code_png="
      io << "[REDACTED]"
      io << ", user="
      @user.inspect(io)
      io << ", enable_date="
      @enable_date.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains the read-only form of one JWT outbound signer, as reported in
  # the `Jwt` member of a
  # [WorkloadIdentityOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityOutboundSigners.html)
  # object.
  #
  # IAM creates these keys with the provider and rotates them on its own
  # schedule, so you attach nothing here. What you read back is which
  # algorithm each key signs under, and since when.
  #
  # This data type carries no status and no retirement times, unlike the
  # X.509 signer detail, because these keys are never disabled, deleted or
  # scheduled to stop. Every key reported is signing.
  class WorkloadIdentityJwtOutboundSignerDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The JSON Web Signature (JWS) algorithm, `alg`, that the key signs
    # under. It matches both the `alg` header of the credentials this key
    # issues and the `alg` of its JWKS entry.
    member signing_algorithm : ::String, "SigningAlgorithm",
      xml_read: {name: "SigningAlgorithm", kind: :read_text}

    # The key's own configuration.
    member configuration : AWS::IAM::WorkloadIdentityJwtSignerConfiguration, "Configuration",
      xml_read: {name: "Configuration", kind: :struct}

    # The date and time, in ISO 8601 date-time format, when the provider was
    # created. These keys sign from the moment the provider exists, with no
    # propagation wait.
    member start_signing_time : ::Time, "StartSigningTime",
      xml_read: {name: "StartSigningTime", kind: :read_time}

    define_shape_methods
  end

  # Contains the configuration of an IAM-managed JWT signing key.
  class WorkloadIdentityJwtSignerConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The key's algorithm, for example `ECC_NIST_P384`.
    member key_algorithm : ::String, "KeyAlgorithm", required: true,
      xml_read: {name: "KeyAlgorithm", kind: :read_text}

    define_shape_methods
  end

  # Contains the certificate authority of an X.509 outbound signer, as you
  # specify it on the
  # [CreateWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityProviderOutboundSigner.html),
  # [UpdateWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateWorkloadIdentityProviderOutboundSigner.html)
  # and
  # [DeleteWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProviderOutboundSigner.html)
  # operations.
  #
  # This data type is a union, and `X509` is its only member. There is no JWT
  # member, because IAM manages JWT signing keys itself.
  module WorkloadIdentityOutboundSignerConfiguration
    module Readers
      define_variant_readers(
        {as_x509, Variants::X509, AWS::IAM::WorkloadIdentityPrivateCa},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
      include ::AWS::Core::QueryEncodable

      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The Amazon Web Services Private CA certificate authority of the X.509
      # signer.
      class X509
        include ::AWS::Core::QueryEncodable
        getter value : AWS::IAM::WorkloadIdentityPrivateCa

        def initialize(@value : AWS::IAM::WorkloadIdentityPrivateCa)
        end

        include Readers
        override_variant_reader(as_x509, AWS::IAM::WorkloadIdentityPrivateCa)

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "X509"])
        end
      end
    end

    alias Type = Variants::X509 | Unknown

    define_variant_factories(
      {x509, X509, AWS::IAM::WorkloadIdentityPrivateCa},
    )

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WorkloadIdentityOutboundSignerConfiguration",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "X509" then value = Variants::X509.new(AWS::IAM::WorkloadIdentityPrivateCa.from_xml(reader))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WorkloadIdentityOutboundSignerConfiguration",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  # Contains the authority of a listed outbound signer.
  #
  # This data type is a union: only one member is set, and `SignerType` on the
  # enclosing
  # [WorkloadIdentityOutboundSignerSummary](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityOutboundSignerSummary.html)
  # says which one.
  module WorkloadIdentityOutboundSignerDetailConfiguration
    module Readers
      define_variant_readers(
        {as_x509, Variants::X509, AWS::IAM::WorkloadIdentityPrivateCa},
        {as_jwt, Variants::Jwt, AWS::IAM::WorkloadIdentityJwtSignerConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
      include ::AWS::Core::QueryEncodable

      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The Amazon Web Services Private CA certificate authority of the
      # signer. Set when `SignerType` is `X509`.
      class X509
        include ::AWS::Core::QueryEncodable
        getter value : AWS::IAM::WorkloadIdentityPrivateCa

        def initialize(@value : AWS::IAM::WorkloadIdentityPrivateCa)
        end

        include Readers
        override_variant_reader(as_x509, AWS::IAM::WorkloadIdentityPrivateCa)

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "X509"])
        end
      end

      # The IAM-managed signing key of the signer. Set when `SignerType` is
      # `JWT`.
      class Jwt
        include ::AWS::Core::QueryEncodable
        getter value : AWS::IAM::WorkloadIdentityJwtSignerConfiguration

        def initialize(@value : AWS::IAM::WorkloadIdentityJwtSignerConfiguration)
        end

        include Readers
        override_variant_reader(as_jwt, AWS::IAM::WorkloadIdentityJwtSignerConfiguration)

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "Jwt"])
        end
      end
    end

    alias Type = Variants::X509 | Variants::Jwt | Unknown

    define_variant_factories(
      {x509, X509, AWS::IAM::WorkloadIdentityPrivateCa},
      {jwt, Jwt, AWS::IAM::WorkloadIdentityJwtSignerConfiguration},
    )

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WorkloadIdentityOutboundSignerDetailConfiguration",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "X509" then value = Variants::X509.new(AWS::IAM::WorkloadIdentityPrivateCa.from_xml(reader))
        when "Jwt"  then value = Variants::Jwt.new(AWS::IAM::WorkloadIdentityJwtSignerConfiguration.from_xml(reader))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WorkloadIdentityOutboundSignerDetailConfiguration",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  # Contains information about one outbound signer of a workload identity
  # provider.
  #
  # This data type is used as a response element in the
  # [ListWorkloadIdentityProviderOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviderOutboundSigners.html)
  # operation. It is the flat form of what
  # [WorkloadIdentityOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityOutboundSigners.html)
  # reports per credential format, so `SignerType` tells you an entry's
  # format and which member of `Configuration` is set.
  class WorkloadIdentityOutboundSignerSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The credential format of the signer. It is also the value you pass to
    # [DisableWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DisableWorkloadIdentityProviderOutboundSigner.html)
    # or
    # [EnableWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_EnableWorkloadIdentityProviderOutboundSigner.html)
    # to act on the signers of that format.
    member signer_type : (AWS::IAM::WorkloadIdentityOutboundSignerTypeType | ::String), "SignerType", required: true,
      xml_read: {name: "SignerType", kind: :enum}

    # **Required.**
    # The date and time, in ISO 8601 date-time format, when the signer
    # starts or started signing. For JWT signers, this is when the provider
    # was created.
    member start_signing_time : ::Time, "StartSigningTime", required: true,
      xml_read: {name: "StartSigningTime", kind: :read_time}

    # The signer's authority. The `X509` member is set for X.509 signers and
    # the `Jwt` member for JWT signers.
    member configuration : AWS::IAM::WorkloadIdentityOutboundSignerDetailConfiguration::Type, "Configuration",
      xml_read: {name: "Configuration", kind: :expr, expr: WorkloadIdentityOutboundSignerDetailConfiguration.from_xml(reader)}

    # The signer's status. IAM calculates it from the signer's times rather
    # than storing it. The start time counts as inside the signing window
    # and the end time as outside it. Returned for X.509 signers only.
    #
    # - `IN_TRANSITION` – Attached, but `StartSigningTime` has not
    #   arrived. IAM publishes the signer's trust material so that verifiers
    #   can obtain it before the signer starts signing.
    # - `ACTIVE` – Signing new credentials. This is the only status that
    #   issues credentials.
    # - `VALIDATING` – No longer signing, but IAM still publishes the
    #   signer's trust material, so credentials it issued still verify.
    # - `INACTIVE` – Retired. The signer neither signs nor verifies.
    member status : (AWS::IAM::WorkloadIdentityOutboundSignerStatusType | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The JSON Web Signature (JWS) algorithm, `alg`, that the signer uses.
    # Returned for JWT signers only.
    member signing_algorithm : ::String, "SigningAlgorithm",
      xml_read: {name: "SigningAlgorithm", kind: :read_text}

    # The date and time, in ISO 8601 date-time format, when the signer stops
    # or stopped signing. Absent while there is no end to the signing
    # window. Returned for X.509 signers only.
    member end_signing_time : ::Time, "EndSigningTime",
      xml_read: {name: "EndSigningTime", kind: :read_time}

    # The date and time, in ISO 8601 date-time format, when the signer's
    # trust material stops being published. Absent while the trust material
    # remains published. Returned for X.509 signers only.
    member discovery_expiration_time : ::Time, "DiscoveryExpirationTime",
      xml_read: {name: "DiscoveryExpirationTime", kind: :read_time}

    define_shape_methods
  end

  # Contains a workload identity provider's outbound signing material. An
  # outbound signer is the signing authority a provider uses to issue
  # credentials of one format.
  #
  # This data type is used as a response element in the
  # [CreateWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityProvider.html)
  # and
  # [GetWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProvider.html)
  # operations. None of the outbound signer operations returns it.
  #
  # The two format members are named `X509` and `Jwt`, after the credential
  # the signers under them issue, and they are spelled the way the
  # `SignerType` enumeration spells them. A format with no signer reports an
  # empty list, a format in the middle of a rotation reports both entries,
  # and retired entries are omitted. There is one `OidcIssuerUri` and one
  # `BundleEndpointUrl` per provider, covering every signer reported here.
  class WorkloadIdentityOutboundSigners
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The provider's X.509 outbound signers. The list is empty until a
    # certificate authority is attached.
    member x509 : ::Array(AWS::IAM::WorkloadIdentityX509OutboundSignerDetail), "X509",
      xml_read: {name: "X509", kind: :list, elem: :struct}

    # The provider's JSON Web Token (JWT) outbound signers, one for each
    # supported signing algorithm, created with the provider.
    member jwt : ::Array(AWS::IAM::WorkloadIdentityJwtOutboundSignerDetail), "Jwt",
      xml_read: {name: "Jwt", kind: :list, elem: :struct}

    # The issuer URI of the provider. It matches the `iss` claim of the JWT
    # SPIFFE Verifiable Identity Document (SVID) credentials that the
    # provider issues, and it is the OpenID Connect (OIDC) discovery root
    # for the provider's JSON Web Key Set (JWKS).
    member oidc_issuer_uri : ::String, "OidcIssuerUri",
      xml_read: {name: "OidcIssuerUri", kind: :read_text}

    # The SPIFFE trust bundle endpoint for the provider's trust domain.
    member bundle_endpoint_url : ::String, "BundleEndpointUrl",
      xml_read: {name: "BundleEndpointUrl", kind: :read_text}

    define_shape_methods
  end

  # Contains an Amazon Web Services Private CA certificate authority,
  # identified by its ID and its owning account.
  class WorkloadIdentityPrivateCa
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The certificate authority's ID, which is the last segment of its
    # Amazon Resource Name (ARN), for example
    # `a1b2c3d4-5678-90ab-cdef-EXAMPLE11111`. IAM looks the certificate
    # authority up in the Amazon Web Services Region of the IAM endpoint you
    # call.
    member certificate_authority_id : ::String, "CertificateAuthorityId", required: true,
      query: {key: "CertificateAuthorityId", kind: :scalar},
      xml_read: {name: "CertificateAuthorityId", kind: :read_text}

    # **Required.**
    # The account that owns the certificate authority. You must specify it
    # even when the certificate authority is in your own account.
    member account_id : ::String, "AccountId", required: true,
      query: {key: "AccountId", kind: :scalar},
      xml_read: {name: "AccountId", kind: :read_text}

    define_shape_methods
  end

  # Contains information about one workload identity provider. This data
  # type is used as a response element in the
  # [ListWorkloadIdentityProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviders.html)
  # operation.
  #
  # The entry is trimmed for enumeration, so a principal that is granted the
  # list operation does not thereby read every provider's full
  # configuration. To read a provider whole, call
  # [GetWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProvider.html).
  class WorkloadIdentityProviderListEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) specifying the provider. For more
    # information about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The friendly name that identifies the provider.
    member provider_name : ::String, "ProviderName", required: true,
      xml_read: {name: "ProviderName", kind: :read_text}

    # **Required.**
    # The unique identifier of the provider, which does not change for the
    # life of the provider. IAM prefixes it with `AWPA` for an
    # account-scoped provider and `AWPO` for an organization-scoped
    # provider.
    member provider_id : ::String, "ProviderId", required: true,
      xml_read: {name: "ProviderId", kind: :read_text}

    # **Required.**
    # The scope the provider was created at.
    member resource_scope : (AWS::IAM::WorkloadIdentityProviderScopeType | ::String), "ResourceScope", required: true,
      xml_read: {name: "ResourceScope", kind: :enum}

    # **Required.**
    # The naming scheme of the identifiers minted under the provider.
    # `SPIFFE` roots every identifier at the provider's domain, and `NONE`
    # renders the path alone.
    member scheme : (AWS::IAM::WorkloadIdentityProviderSchemeType | ::String), "Scheme", required: true,
      xml_read: {name: "Scheme", kind: :enum}

    # **Required.**
    # The date and time, in ISO 8601 date-time format, when the provider was
    # created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # The description of the provider. Present only when the provider
    # carries one.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The rendered naming root of the provider. Present only when a domain
    # is claimed.
    member workload_identity_domain : ::String, "WorkloadIdentityDomain",
      xml_read: {name: "WorkloadIdentityDomain", kind: :read_text}

    define_shape_methods
  end

  # Contains one entry of the `ReplacementValues` map of a
  # [WorkloadIdentityTemplateDefinitionType](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityTemplateDefinitionType.html)
  # object.
  class WorkloadIdentityReplacementValueEntry
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The values this entry supplies to the template definition.
    #
    # The value is a list rather than a single string because a policy
    # condition routinely takes several values.
    member values : ::Array(::String), "Values", required: true,
      query: {key: "Values", kind: :list}

    define_shape_methods
  end

  # Contains the scope a workload identity or a workload identity template
  # is created at. `ACCOUNT` is your account and `ORGANIZATION` is your
  # organization.
  ::AWS::Core.define_aws_enum(::AWS::IAM::WorkloadIdentityResourceScopeType, WorkloadIdentityResourceScopeType,
    {Account, "ACCOUNT", ""},
    {Organization, "ORGANIZATION", ""},
  )

  # Names a service-owned template definition and carries only the values
  # that definition leaves open.
  #
  # This data type is used as a request parameter in the
  # [CreateWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityTemplate.html)
  # operation, where supplying it selects the template definition mode. In
  # that mode the service renders `PathPattern` and `AttestationPolicy` from
  # the definition, so you author neither.
  #
  # There is no `Tags` member here. Tags are the request's top-level `Tags`
  # parameter in both modes, as on every other create operation, so a
  # definition carries only the values it leaves open and
  # `ReplacementValues` is never a channel for tags.
  class WorkloadIdentityTemplateDefinitionType
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the service-owned template
    # definition to render from.
    member template_definition_arn : ::String, "TemplateDefinitionArn", required: true,
      query: {key: "TemplateDefinitionArn", kind: :scalar}

    # The values the definition leaves open, keyed by the name the
    # definition gives each one.
    member replacement_values : ::Hash(::String, AWS::IAM::WorkloadIdentityReplacementValueEntry), "ReplacementValues",
      query: {key: "ReplacementValues", kind: :map}

    define_shape_methods
  end

  # Contains the status of a workload identity template deletion, returned
  # as `Status` by the
  # [DeleteWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityTemplate.html)
  # operation.
  #
  # The deletion is synchronous, so `SUCCEEDED` is the only value a response
  # can carry.
  ::AWS::Core.define_aws_enum(::AWS::IAM::WorkloadIdentityTemplateDeletionStatusType, WorkloadIdentityTemplateDeletionStatusType,
    {Succeeded, "SUCCEEDED", ""},
  )

  # Contains information about one workload identity template, as the
  # template appears on a
  # [ListWorkloadIdentityTemplates](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityTemplates.html)
  # page.
  #
  # The summary does not carry the attestation policy or the tags. Both are
  # read through their own operations,
  # [GetWorkloadIdentityTemplateAttestationPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityTemplateAttestationPolicy.html)
  # and
  # [ListWorkloadIdentityTemplateTags](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityTemplateTags.html).
  class WorkloadIdentityTemplateSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the template, and the leaf of its own resource ARN.
    member name : ::String, "Name", required: true,
      xml_read: {name: "Name", kind: :read_text}

    # **Required.**
    # The template's own Amazon Resource Name (ARN). For more information
    # about ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn", required: true,
      xml_read: {name: "Arn", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) of the provider the template was
    # created under.
    member workload_identity_provider_arn : ::String, "WorkloadIdentityProviderArn", required: true,
      xml_read: {name: "WorkloadIdentityProviderArn", kind: :read_text}

    # **Required.**
    # The scope the template is stored at.
    member resource_scope : (AWS::IAM::WorkloadIdentityResourceScopeType | ::String), "ResourceScope", required: true,
      xml_read: {name: "ResourceScope", kind: :enum}

    # **Required.**
    # The pattern that workload identifiers are rendered from.
    member path_pattern : ::String, "PathPattern", required: true,
      xml_read: {name: "PathPattern", kind: :read_text}

    # **Required.**
    # The date and time, in ISO 8601 date-time format, when the template was
    # created.
    member create_date : ::Time, "CreateDate", required: true,
      xml_read: {name: "CreateDate", kind: :read_time}

    # The description of the template.
    member description : ::String, "Description",
      xml_read: {name: "Description", kind: :read_text}

    # The namespace the pattern sits under.
    member path_prefix : ::String, "PathPrefix",
      xml_read: {name: "PathPrefix", kind: :read_text}

    define_shape_methods
  end

  # Contains the read-only form of one X.509 outbound signer, as reported in
  # the `X509` member of a
  # [WorkloadIdentityOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityOutboundSigners.html)
  # object.
  #
  # The times and the status say the same thing two ways. The times are
  # authoritative, so you can always reconstruct the state by comparing them
  # to the current time. `Status` is IAM's own reading of those times, so
  # the common question of whether a signer is signing does not require the
  # arithmetic.
  class WorkloadIdentityX509OutboundSignerDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The certificate authority that you attached, read back.
    member configuration : AWS::IAM::WorkloadIdentityPrivateCa, "Configuration",
      xml_read: {name: "Configuration", kind: :struct}

    # The signer's status, which IAM derives from the signer's times rather
    # than storing. For what each value means, see
    # [WorkloadIdentityOutboundSignerSummary](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityOutboundSignerSummary.html).
    member status : (AWS::IAM::WorkloadIdentityOutboundSignerStatusType | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # The date and time, in ISO 8601 date-time format, when the signer
    # begins or began signing.
    member start_signing_time : ::Time, "StartSigningTime",
      xml_read: {name: "StartSigningTime", kind: :read_time}

    # The date and time, in ISO 8601 date-time format, when the signer stops
    # or stopped signing. Absent while the signer has no scheduled end,
    # which is the steady state. It is set once a rotation, a disable or a
    # delete takes the signer out of service.
    member end_signing_time : ::Time, "EndSigningTime",
      xml_read: {name: "EndSigningTime", kind: :read_time}

    # The date and time, in ISO 8601 date-time format, when the signer's
    # trust material stops being published. Absent while the trust material
    # stays published. Once set, it is later than `EndSigningTime`, because
    # the trust material outlives the signing window so that credentials the
    # signer already issued keep verifying until they expire.
    member discovery_expiration_time : ::Time, "DiscoveryExpirationTime",
      xml_read: {name: "DiscoveryExpirationTime", kind: :read_time}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IAM::AssertionEncryptionModeType, AssertionEncryptionModeType,
    {Required, "Required", ""},
    {Allowed, "Allowed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::AssignmentStatusType, AssignmentStatusType,
    {Assigned, "Assigned", ""},
    {Unassigned, "Unassigned", ""},
    {Any, "Any", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::EncodingType, EncodingType,
    {Ssh, "SSH", ""},
    {Pem, "PEM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::GlobalEndpointTokenVersion, GlobalEndpointTokenVersion,
    {V1Token, "v1Token", ""},
    {V2Token, "v2Token", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::JobStatusType, JobStatusType,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::ManagedByTypeType, ManagedByTypeType,
    {Service, "Service", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::ParameterTypeType, ParameterTypeType,
    {String, "String", ""},
    {StringList, "StringList", ""},
    {Number, "Number", ""},
    {NumberList, "NumberList", ""},
    {Arn, "Arn", ""},
    {ArnList, "ArnList", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::PermissionCheckResultType, PermissionCheckResultType,
    {Allowed, "ALLOWED", ""},
    {Denied, "DENIED", ""},
    {Unsure, "UNSURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::PermissionCheckStatusType, PermissionCheckStatusType,
    {Complete, "COMPLETE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::PolicyOwnerEntityType, PolicyOwnerEntityType,
    {User, "USER", ""},
    {Role, "ROLE", ""},
    {Group, "GROUP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::PolicyScopeType, PolicyScopeType,
    {All, "All", ""},
    {Aws, "AWS", ""},
    {Local, "Local", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::PolicyType, PolicyType,
    {Inline, "INLINE", ""},
    {Managed, "MANAGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::SortKeyType, SortKeyType,
    {ServiceNamespaceAscending, "SERVICE_NAMESPACE_ASCENDING", ""},
    {ServiceNamespaceDescending, "SERVICE_NAMESPACE_DESCENDING", ""},
    {LastAuthenticatedTimeAscending, "LAST_AUTHENTICATED_TIME_ASCENDING", ""},
    {LastAuthenticatedTimeDescending, "LAST_AUTHENTICATED_TIME_DESCENDING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::StateType, StateType,
    {Unassigned, "UNASSIGNED", ""},
    {Assigned, "ASSIGNED", ""},
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Finalized, "FINALIZED", ""},
    {Accepted, "ACCEPTED", ""},
    {Rejected, "REJECTED", ""},
    {Expired, "EXPIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::StatusType, StatusType,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
    {Expired, "Expired", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::SummaryKeyType, SummaryKeyType,
    {Users, "Users", ""},
    {UsersQuota, "UsersQuota", ""},
    {Groups, "Groups", ""},
    {GroupsQuota, "GroupsQuota", ""},
    {ServerCertificates, "ServerCertificates", ""},
    {ServerCertificatesQuota, "ServerCertificatesQuota", ""},
    {UserPolicySizeQuota, "UserPolicySizeQuota", ""},
    {GroupPolicySizeQuota, "GroupPolicySizeQuota", ""},
    {GroupsPerUserQuota, "GroupsPerUserQuota", ""},
    {SigningCertificatesPerUserQuota, "SigningCertificatesPerUserQuota", ""},
    {AccessKeysPerUserQuota, "AccessKeysPerUserQuota", ""},
    {MfaDevices, "MFADevices", ""},
    {MfaDevicesInUse, "MFADevicesInUse", ""},
    {AccountMfaEnabled, "AccountMFAEnabled", ""},
    {AccountAccessKeysPresent, "AccountAccessKeysPresent", ""},
    {AccountPasswordPresent, "AccountPasswordPresent", ""},
    {AccountSigningCertificatesPresent, "AccountSigningCertificatesPresent", ""},
    {AttachedPoliciesPerGroupQuota, "AttachedPoliciesPerGroupQuota", ""},
    {AttachedPoliciesPerRoleQuota, "AttachedPoliciesPerRoleQuota", ""},
    {AttachedPoliciesPerUserQuota, "AttachedPoliciesPerUserQuota", ""},
    {Policies, "Policies", ""},
    {PoliciesQuota, "PoliciesQuota", ""},
    {PolicySizeQuota, "PolicySizeQuota", ""},
    {PolicyVersionsInUse, "PolicyVersionsInUse", ""},
    {PolicyVersionsInUseQuota, "PolicyVersionsInUseQuota", ""},
    {VersionsPerPolicyQuota, "VersionsPerPolicyQuota", ""},
    {GlobalEndpointTokenVersion, "GlobalEndpointTokenVersion", ""},
    {AssumeRolePolicySizeQuota, "AssumeRolePolicySizeQuota", ""},
    {InstanceProfiles, "InstanceProfiles", ""},
    {InstanceProfilesQuota, "InstanceProfilesQuota", ""},
    {Providers, "Providers", ""},
    {RolePolicySizeQuota, "RolePolicySizeQuota", ""},
    {Roles, "Roles", ""},
    {RolesQuota, "RolesQuota", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::SummaryStateType, SummaryStateType,
    {Available, "AVAILABLE", ""},
    {NotAvailable, "NOT_AVAILABLE", ""},
    {NotSupported, "NOT_SUPPORTED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::WorkloadIdentityOutboundSignerDeletionStatusType, WorkloadIdentityOutboundSignerDeletionStatusType,
    {Succeeded, "SUCCEEDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::WorkloadIdentityOutboundSignerStatusType, WorkloadIdentityOutboundSignerStatusType,
    {InTransition, "IN_TRANSITION", ""},
    {Active, "ACTIVE", ""},
    {Validating, "VALIDATING", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IAM::WorkloadIdentityOutboundSignerTypeType, WorkloadIdentityOutboundSignerTypeType,
    {X509, "X509", ""},
    {Jwt, "JWT", ""},
  )

  # Contains the naming scheme of the identifiers minted under a workload
  # identity provider.
  #
  # - `SPIFFE` – Renders the identifier in the form defined by SPIFFE
  #   (Secure Production Identity Framework For Everyone), an open standard
  #   for workload identity, rooted at the provider's
  #   `WorkloadIdentityDomain`.
  # - `NONE` – Renders the path alone, with neither the `spiffe://` prefix
  #   nor the domain.
  ::AWS::Core.define_aws_enum(::AWS::IAM::WorkloadIdentityProviderSchemeType, WorkloadIdentityProviderSchemeType,
    {None, "NONE", ""},
    {Spiffe, "SPIFFE", ""},
  )

  # Contains the scope a workload identity provider is created at, which is
  # fixed at creation. `ACCOUNT` is your account and `ORGANIZATION` is your
  # organization.
  ::AWS::Core.define_aws_enum(::AWS::IAM::WorkloadIdentityProviderScopeType, WorkloadIdentityProviderScopeType,
    {Account, "ACCOUNT", ""},
    {Organization, "ORGANIZATION", ""},
  )
end
