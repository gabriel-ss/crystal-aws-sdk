require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::WorkMail
  # A rule that controls access to an WorkMail organization.
  class AccessControlRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rule name.
    member name : ::String, "Name"

    # The rule effect.
    member effect : (AWS::WorkMail::AccessControlRuleEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::AccessControlRuleEffect

    # The rule description.
    member description : ::String, "Description"

    # IPv4 CIDR ranges to include in the rule.
    member ip_ranges : ::Array(::String), "IpRanges"

    # IPv4 CIDR ranges to exclude from the rule.
    member not_ip_ranges : ::Array(::String), "NotIpRanges"

    # Access protocol actions to include in the rule. Valid values include
    # `ActiveSync`, `AutoDiscover`, `EWS`, `IMAP`, `SMTP`, `WindowsOutlook`,
    # and `WebMail`.
    member actions : ::Array(::String), "Actions"

    # Access protocol actions to exclude from the rule. Valid values include
    # `ActiveSync`, `AutoDiscover`, `EWS`, `IMAP`, `SMTP`, `WindowsOutlook`,
    # and `WebMail`.
    member not_actions : ::Array(::String), "NotActions"

    # User IDs to include in the rule.
    member user_ids : ::Array(::String), "UserIds"

    # User IDs to exclude from the rule.
    member not_user_ids : ::Array(::String), "NotUserIds"

    # The date that the rule was created.
    member date_created : ::Time, "DateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The date that the rule was modified.
    member date_modified : ::Time, "DateModified", converter: AWS::JSON::EpochSecondsConverter

    # Impersonation role IDs to include in the rule.
    member impersonation_role_ids : ::Array(::String), "ImpersonationRoleIds"

    # Impersonation role IDs to exclude from the rule.
    member not_impersonation_role_ids : ::Array(::String), "NotImpersonationRoleIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::AccessControlRuleEffect, AccessControlRuleEffect,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::AccessEffect, AccessEffect,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  class AssociateDelegateToResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization under which the resource exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The resource for which members (users or groups) are associated.
    #
    # The identifier can accept *ResourceId*, *Resourcename*, or *email*.
    # The following identity formats are available:
    #
    # - Resource ID: r-0123456789a0123456789b0123456789
    # - Email address: resource@domain.tld
    # - Resource name: resource
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The member (user or group) to associate to the resource.
    #
    # The entity ID can accept *UserId or GroupID*, *Username or Groupname*,
    # or *email*.
    #
    # - Entity: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: entity@domain.tld
    # - Entity: entity
    member entity_id : ::String, "EntityId", required: true

    define_shape_methods
  end

  class AssociateDelegateToResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateMemberToGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization under which the group exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The group to which the member (user or group) is associated.
    #
    # The identifier can accept *GroupId*, *Groupname*, or *email*. The
    # following identity formats are available:
    #
    # - Group ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: group@domain.tld
    # - Group name: group
    member group_id : ::String, "GroupId", required: true

    # **Required.**
    # The member (user or group) to associate to the group.
    #
    # The member ID can accept *UserID or GroupId*, *Username or Groupname*,
    # or *email*.
    #
    # - Member: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: member@domain.tld
    # - Member name: member
    member member_id : ::String, "MemberId", required: true

    define_shape_methods
  end

  class AssociateMemberToGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssumeImpersonationRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization under which the impersonation role will be
    # assumed.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The impersonation role ID to assume.
    member impersonation_role_id : ::String, "ImpersonationRoleId", required: true

    define_shape_methods
  end

  class AssumeImpersonationRoleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authentication token for the impersonation role.
    member token : ::String, "Token"

    # The authentication token's validity, in seconds.
    member expires_in : ::Int64, "ExpiresIn"

    define_shape_methods
  end

  # List all the `AvailabilityConfiguration`'s for the given WorkMail
  # organization.
  class AvailabilityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Displays the domain to which the provider applies.
    member domain_name : ::String, "DomainName"

    # Displays the provider type that applies to this domain.
    member provider_type : (AWS::WorkMail::AvailabilityProviderType | ::String), "ProviderType", converter: AWS::WorkMail::Converters::AvailabilityProviderType

    # If `ProviderType` is `EWS`, then this field contains
    # `RedactedEwsAvailabilityProvider`. Otherwise, it is not required.
    member ews_provider : AWS::WorkMail::RedactedEwsAvailabilityProvider, "EwsProvider"

    # If ProviderType is `LAMBDA` then this field contains
    # `LambdaAvailabilityProvider`. Otherwise, it is not required.
    member lambda_provider : AWS::WorkMail::LambdaAvailabilityProvider, "LambdaProvider"

    # The date and time at which the availability configuration was created.
    member date_created : ::Time, "DateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The date and time at which the availability configuration was last
    # modified.
    member date_modified : ::Time, "DateModified", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::AvailabilityProviderType, AvailabilityProviderType,
    {Ews, "EWS", ""},
    {Lambda, "LAMBDA", ""},
  )

  # At least one delegate must be associated to the resource to disable
  # automatic replies from the resource.
  class BookingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource's ability to automatically reply to requests. If
    # disabled, delegates must be associated to the resource.
    member auto_accept_requests : ::Bool, "AutoAcceptRequests", default: false

    # The resource's ability to automatically decline any recurring
    # requests.
    member auto_decline_recurring_requests : ::Bool, "AutoDeclineRecurringRequests", default: false

    # The resource's ability to automatically decline any conflicting
    # requests.
    member auto_decline_conflicting_requests : ::Bool, "AutoDeclineConflictingRequests", default: false

    define_shape_methods
  end

  class CancelMailboxExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The idempotency token for the client request.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The job ID.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelMailboxExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization under which the member (user or group) exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The member (user or group) to which this alias is added.
    member entity_id : ::String, "EntityId", required: true

    # **Required.**
    # The alias to add to the member set.
    member alias_ : ::String, "Alias", required: true

    define_shape_methods
  end

  class CreateAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateAvailabilityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An idempotent token that ensures that an API request is executed only
    # once.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The WorkMail organization for which the `AvailabilityConfiguration`
    # will be created.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The domain to which the provider applies.
    member domain_name : ::String, "DomainName", required: true

    # Exchange Web Services (EWS) availability provider definition. The
    # request must contain exactly one provider definition, either
    # `EwsProvider` or `LambdaProvider`.
    member ews_provider : AWS::WorkMail::EwsAvailabilityProvider, "EwsProvider"

    # Lambda availability provider definition. The request must contain
    # exactly one provider definition, either `EwsProvider` or
    # `LambdaProvider`.
    member lambda_provider : AWS::WorkMail::LambdaAvailabilityProvider, "LambdaProvider"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", organization_id="
      @organization_id.inspect(io)
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ", ews_provider="
      io << "[REDACTED]"
      io << ", lambda_provider="
      @lambda_provider.inspect(io)
      io << ">"
    end
  end

  class CreateAvailabilityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization under which the group is to be created.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The name of the group.
    member name : ::String, "Name", required: true

    # If this parameter is enabled, the group will be hidden from the
    # address book.
    member hidden_from_global_address_list : ::Bool, "HiddenFromGlobalAddressList"

    define_shape_methods
  end

  class CreateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the group.
    member group_id : ::String, "GroupId"

    define_shape_methods
  end

  class CreateIdentityCenterApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the IAM Identity Center application.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the instance.
    member instance_arn : ::String, "InstanceArn", required: true

    # The idempotency token associated with the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateIdentityCenterApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "ApplicationArn"

    define_shape_methods
  end

  class CreateImpersonationRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The idempotency token for the client request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The WorkMail organization to create the new impersonation role within.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The name of the new impersonation role.
    member name : ::String, "Name", required: true

    # **Required.**
    # The impersonation role's type. The available impersonation role types
    # are `READ_ONLY` or `FULL_ACCESS`.
    member type_ : (AWS::WorkMail::ImpersonationRoleType | ::String), "Type", converter: AWS::WorkMail::Converters::ImpersonationRoleType, required: true

    # The description of the new impersonation role.
    member description : ::String, "Description"

    # **Required.**
    # The list of rules for the impersonation role.
    member rules : ::Array(AWS::WorkMail::ImpersonationRule), "Rules", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateImpersonationRoleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new impersonation role ID.
    member impersonation_role_id : ::String, "ImpersonationRoleId"

    define_shape_methods
  end

  class CreateMobileDeviceAccessRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization under which the rule will be created.
    member organization_id : ::String, "OrganizationId", required: true

    # The idempotency token for the client request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The rule name.
    member name : ::String, "Name", required: true

    # The rule description.
    member description : ::String, "Description"

    # **Required.**
    # The effect of the rule when it matches. Allowed values are `ALLOW` or
    # `DENY`.
    member effect : (AWS::WorkMail::MobileDeviceAccessRuleEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::MobileDeviceAccessRuleEffect, required: true

    # Device types that the rule will match.
    member device_types : ::Array(::String), "DeviceTypes"

    # Device types that the rule **will not** match. All other device types
    # will match.
    member not_device_types : ::Array(::String), "NotDeviceTypes"

    # Device models that the rule will match.
    member device_models : ::Array(::String), "DeviceModels"

    # Device models that the rule **will not** match. All other device
    # models will match.
    member not_device_models : ::Array(::String), "NotDeviceModels"

    # Device operating systems that the rule will match.
    member device_operating_systems : ::Array(::String), "DeviceOperatingSystems"

    # Device operating systems that the rule **will not** match. All other
    # device operating systems will match.
    member not_device_operating_systems : ::Array(::String), "NotDeviceOperatingSystems"

    # Device user agents that the rule will match.
    member device_user_agents : ::Array(::String), "DeviceUserAgents"

    # Device user agents that the rule **will not** match. All other device
    # user agents will match.
    member not_device_user_agents : ::Array(::String), "NotDeviceUserAgents"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateMobileDeviceAccessRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the newly created mobile device access rule.
    member mobile_device_access_rule_id : ::String, "MobileDeviceAccessRuleId"

    define_shape_methods
  end

  class CreateOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The AWS Directory Service directory ID.
    member directory_id : ::String, "DirectoryId"

    # **Required.**
    # The organization alias.
    member alias_ : ::String, "Alias", required: true

    # The idempotency token associated with the request.
    member client_token : ::String, "ClientToken"

    # The email domains to associate with the organization.
    member domains : ::Array(AWS::WorkMail::Domain), "Domains"

    # The Amazon Resource Name (ARN) of a customer managed key from AWS KMS.
    member kms_key_arn : ::String, "KmsKeyArn"

    # When `true`, allows organization interoperability between WorkMail and
    # Microsoft Exchange. If `true`, you must include a AD Connector
    # directory ID in the request.
    member enable_interoperability : ::Bool, "EnableInteroperability"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The organization ID.
    member organization_id : ::String, "OrganizationId"

    define_shape_methods
  end

  class CreateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier associated with the organization for which the resource
    # is created.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The name of the new resource.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the new resource. The available types are `equipment` and
    # `room`.
    member type_ : (AWS::WorkMail::ResourceType | ::String), "Type", converter: AWS::WorkMail::Converters::ResourceType, required: true

    # Resource description.
    member description : ::String, "Description"

    # If this parameter is enabled, the resource will be hidden from the
    # address book.
    member hidden_from_global_address_list : ::Bool, "HiddenFromGlobalAddressList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_id="
      @organization_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", hidden_from_global_address_list="
      @hidden_from_global_address_list.inspect(io)
      io << ">"
    end
  end

  class CreateResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the new resource.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  class CreateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the organization for which the user is created.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The name for the new user. WorkMail directory user names have a
    # maximum length of 64. All others have a maximum length of 20.
    member name : ::String, "Name", required: true

    # **Required.**
    # The display name for the new user.
    member display_name : ::String, "DisplayName", required: true

    # The password for the new user.
    member password : ::String, "Password"

    # The role of the new user.
    #
    # You cannot pass *SYSTEM_USER* or *RESOURCE* role in a single request.
    # When a user role is not selected, the default role of *USER* is
    # selected.
    member role : (AWS::WorkMail::UserRole | ::String), "Role", converter: AWS::WorkMail::Converters::UserRole

    # The first name of the new user.
    member first_name : ::String, "FirstName"

    # The last name of the new user.
    member last_name : ::String, "LastName"

    # If this parameter is enabled, the user will be hidden from the address
    # book.
    member hidden_from_global_address_list : ::Bool, "HiddenFromGlobalAddressList"

    # User ID from the IAM Identity Center. If this parameter is empty it
    # will be updated automatically when the user logs in for the first time
    # to the mailbox associated with WorkMail.
    member identity_provider_user_id : ::String, "IdentityProviderUserId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_id="
      @organization_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ", role="
      @role.inspect(io)
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", hidden_from_global_address_list="
      @hidden_from_global_address_list.inspect(io)
      io << ", identity_provider_user_id="
      @identity_provider_user_id.inspect(io)
      io << ">"
    end
  end

  class CreateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the new user.
    member user_id : ::String, "UserId"

    define_shape_methods
  end

  # The name of the attribute, which is one of the values defined in the
  # UserAttribute enumeration.
  class Delegate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the user or group associated as the resource's
    # delegate.
    member id : ::String, "Id", required: true

    # **Required.**
    # The type of the delegate: user or group.
    member type_ : (AWS::WorkMail::MemberType | ::String), "Type", converter: AWS::WorkMail::Converters::MemberType, required: true

    define_shape_methods
  end

  class DeleteAccessControlRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The name of the access control rule.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteAccessControlRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the user exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the member (user or group) from which to have the
    # aliases removed.
    member entity_id : ::String, "EntityId", required: true

    # **Required.**
    # The aliases to be removed from the user's set of aliases. Duplicate
    # entries in the list are collapsed into single entries (the list is
    # transformed into a set).
    member alias_ : ::String, "Alias", required: true

    define_shape_methods
  end

  class DeleteAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAvailabilityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization for which the `AvailabilityConfiguration`
    # will be deleted.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The domain for which the `AvailabilityConfiguration` will be deleted.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  class DeleteAvailabilityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEmailMonitoringConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the organization from which the email monitoring
    # configuration is deleted.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods
  end

  class DeleteEmailMonitoringConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization that contains the group.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the group to be deleted.
    #
    # The identifier can be the *GroupId*, or *Groupname*. The following
    # identity formats are available:
    #
    # - Group ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Group name: group
    member group_id : ::String, "GroupId", required: true

    define_shape_methods
  end

  class DeleteGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIdentityCenterApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "ApplicationArn", required: true

    define_shape_methods
  end

  class DeleteIdentityCenterApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIdentityProviderConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods
  end

  class DeleteIdentityProviderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteImpersonationRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization from which to delete the impersonation role.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The ID of the impersonation role to delete.
    member impersonation_role_id : ::String, "ImpersonationRoleId", required: true

    define_shape_methods
  end

  class DeleteImpersonationRoleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMailboxPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the organization under which the member (user or
    # group) exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the entity that owns the mailbox.
    #
    # The identifier can be *UserId or Group Id*, *Username or Groupname*,
    # or *email*.
    #
    # - Entity ID: 12345678-1234-1234-1234-123456789012,
    #   r-0123456789a0123456789b0123456789, or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: entity@domain.tld
    # - Entity name: entity
    member entity_id : ::String, "EntityId", required: true

    # **Required.**
    # The identifier of the entity for which to delete granted permissions.
    #
    # The identifier can be *UserId, ResourceID, or Group Id*, *Username or
    # Groupname*, or *email*.
    #
    # - Grantee ID:
    #   12345678-1234-1234-1234-123456789012,r-0123456789a0123456789b0123456789,
    #   or S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: grantee@domain.tld
    # - Grantee name: grantee
    member grantee_id : ::String, "GranteeId", required: true

    define_shape_methods
  end

  class DeleteMailboxPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMobileDeviceAccessOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization for which the access override will be
    # deleted.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The WorkMail user for which you want to delete the override. Accepts
    # the following types of user identities:
    #
    # - User ID: `12345678-1234-1234-1234-123456789012` or
    #   `S-1-1-12-1234567890-123456789-123456789-1234`
    # - Email address: `user@domain.tld`
    # - User name: `user`
    member user_id : ::String, "UserId", required: true

    # **Required.**
    # The mobile device for which you delete the override. `DeviceId` is
    # case insensitive.
    member device_id : ::String, "DeviceId", required: true

    define_shape_methods
  end

  class DeleteMobileDeviceAccessOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMobileDeviceAccessRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization under which the rule will be deleted.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the rule to be deleted.
    member mobile_device_access_rule_id : ::String, "MobileDeviceAccessRuleId", required: true

    define_shape_methods
  end

  class DeleteMobileDeviceAccessRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The idempotency token associated with the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # If true, deletes the AWS Directory Service directory associated with
    # the organization.
    member delete_directory : ::Bool, "DeleteDirectory", required: true

    # Deletes a WorkMail organization even if the organization has enabled
    # users.
    member force_delete : ::Bool, "ForceDelete"

    # Deletes IAM Identity Center application for WorkMail. This action does
    # not affect authentication settings for any organization.
    member delete_identity_center_application : ::Bool, "DeleteIdentityCenterApplication"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The organization ID.
    member organization_id : ::String, "OrganizationId"

    # The state of the organization.
    member state : ::String, "State"

    define_shape_methods
  end

  class DeletePersonalAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The Personal Access Token ID.
    member personal_access_token_id : ::String, "PersonalAccessTokenId", required: true

    define_shape_methods
  end

  class DeletePersonalAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier associated with the organization from which the
    # resource is deleted.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the resource to be deleted.
    #
    # The identifier can accept *ResourceId*, or *Resourcename*. The
    # following identity formats are available:
    #
    # - Resource ID: r-0123456789a0123456789b0123456789
    # - Resource name: resource
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class DeleteResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRetentionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The retention policy ID.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeleteRetentionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization that contains the user to be deleted.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the user to be deleted.
    #
    # The identifier can be the *UserId* or *Username*. The following
    # identity formats are available:
    #
    # - User ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - User name: user
    member user_id : ::String, "UserId", required: true

    define_shape_methods
  end

  class DeleteUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterFromWorkMailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the WorkMail entity
    # exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the member to be updated.
    #
    # The identifier can be *UserId, ResourceId, or Group Id*, *Username,
    # Resourcename, or Groupname*, or *email*.
    #
    # - Entity ID: 12345678-1234-1234-1234-123456789012,
    #   r-0123456789a0123456789b0123456789, or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: entity@domain.tld
    # - Entity name: entity
    member entity_id : ::String, "EntityId", required: true

    define_shape_methods
  end

  class DeregisterFromWorkMailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterMailDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization for which the domain will be deregistered.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The domain to deregister in WorkMail and SES.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  class DeregisterMailDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeEmailMonitoringConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the organization for which the email monitoring
    # configuration is described.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods
  end

  class DescribeEmailMonitoringConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the IAM Role associated with the
    # email monitoring configuration.
    member role_arn : ::String, "RoleArn"

    # The Amazon Resource Name (ARN) of the CloudWatch Log group associated
    # with the email monitoring configuration.
    member log_group_arn : ::String, "LogGroupArn"

    define_shape_methods
  end

  class DescribeEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the entity exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The email under which the entity exists.
    member email : ::String, "Email", required: true

    define_shape_methods
  end

  class DescribeEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The entity ID under which the entity exists.
    member entity_id : ::String, "EntityId"

    # Username, GroupName, or ResourceName based on entity type.
    member name : ::String, "Name"

    # Entity type.
    member type_ : (AWS::WorkMail::EntityType | ::String), "Type", converter: AWS::WorkMail::Converters::EntityType

    define_shape_methods
  end

  class DescribeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the group exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the group to be described.
    #
    # The identifier can accept *GroupId*, *Groupname*, or *email*. The
    # following identity formats are available:
    #
    # - Group ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: group@domain.tld
    # - Group name: group
    member group_id : ::String, "GroupId", required: true

    define_shape_methods
  end

  class DescribeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the described group.
    member group_id : ::String, "GroupId"

    # The name of the described group.
    member name : ::String, "Name"

    # The email of the described group.
    member email : ::String, "Email"

    # The state of the user: enabled (registered to WorkMail) or disabled
    # (deregistered or never registered to WorkMail).
    member state : (AWS::WorkMail::EntityState | ::String), "State", converter: AWS::WorkMail::Converters::EntityState

    # The date and time when a user was registered to WorkMail, in UNIX
    # epoch time format.
    member enabled_date : ::Time, "EnabledDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when a user was deregistered from WorkMail, in UNIX
    # epoch time format.
    member disabled_date : ::Time, "DisabledDate", converter: AWS::JSON::EpochSecondsConverter

    # If the value is set to *true*, the group is hidden from the address
    # book.
    member hidden_from_global_address_list : ::Bool, "HiddenFromGlobalAddressList", default: false

    define_shape_methods
  end

  class DescribeIdentityProviderConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods
  end

  class DescribeIdentityProviderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authentication mode used in WorkMail.
    member authentication_mode : (AWS::WorkMail::IdentityProviderAuthenticationMode | ::String), "AuthenticationMode", converter: AWS::WorkMail::Converters::IdentityProviderAuthenticationMode

    # The details of the IAM Identity Center configuration.
    member identity_center_configuration : AWS::WorkMail::IdentityCenterConfiguration, "IdentityCenterConfiguration"

    # The details of the Personal Access Token configuration.
    member personal_access_token_configuration : AWS::WorkMail::PersonalAccessTokenConfiguration, "PersonalAccessTokenConfiguration"

    define_shape_methods
  end

  class DescribeInboundDmarcSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists the ID of the given organization.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods
  end

  class DescribeInboundDmarcSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the enforcement setting of the applied policy.
    member enforced : ::Bool, "Enforced", default: false

    define_shape_methods
  end

  class DescribeMailboxExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The mailbox export job ID.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods
  end

  class DescribeMailboxExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the user or resource associated with the mailbox.
    member entity_id : ::String, "EntityId"

    # The mailbox export job description.
    member description : ::String, "Description"

    # The ARN of the AWS Identity and Access Management (IAM) role that
    # grants write permission to the Amazon Simple Storage Service (Amazon
    # S3) bucket.
    member role_arn : ::String, "RoleArn"

    # The Amazon Resource Name (ARN) of the symmetric AWS Key Management
    # Service (AWS KMS) key that encrypts the exported mailbox content.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The name of the S3 bucket.
    member s3_bucket_name : ::String, "S3BucketName"

    # The S3 bucket prefix.
    member s3_prefix : ::String, "S3Prefix"

    # The path to the S3 bucket and file that the mailbox export job is
    # exporting to.
    member s3_path : ::String, "S3Path"

    # The estimated progress of the mailbox export job, in percentage
    # points.
    member estimated_progress : ::Int32, "EstimatedProgress", default: 0

    # The state of the mailbox export job.
    member state : (AWS::WorkMail::MailboxExportJobState | ::String), "State", converter: AWS::WorkMail::Converters::MailboxExportJobState

    # Error information for failed mailbox export jobs.
    member error_info : ::String, "ErrorInfo"

    # The mailbox export job start timestamp.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The mailbox export job end timestamp.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization to be described.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods
  end

  class DescribeOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of an organization.
    member organization_id : ::String, "OrganizationId"

    # The alias for an organization.
    member alias_ : ::String, "Alias"

    # The state of an organization.
    member state : ::String, "State"

    # The identifier for the directory associated with an WorkMail
    # organization.
    member directory_id : ::String, "DirectoryId"

    # The type of directory associated with the WorkMail organization.
    member directory_type : ::String, "DirectoryType"

    # The default mail domain associated with the organization.
    member default_mail_domain : ::String, "DefaultMailDomain"

    # The date at which the organization became usable in the WorkMail
    # context, in UNIX epoch time format.
    member completed_date : ::Time, "CompletedDate", converter: AWS::JSON::EpochSecondsConverter

    # (Optional) The error message indicating if unexpected behavior was
    # encountered with regards to the organization.
    member error_message : ::String, "ErrorMessage"

    # The Amazon Resource Name (ARN) of the organization.
    member arn : ::String, "ARN"

    # The user ID of the migration admin if migration is enabled for the
    # organization.
    member migration_admin : ::String, "MigrationAdmin"

    # Indicates if interoperability is enabled for this organization.
    member interoperability_enabled : ::Bool, "InteroperabilityEnabled", default: false

    define_shape_methods
  end

  class DescribeResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier associated with the organization for which the resource
    # is described.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the resource to be described.
    #
    # The identifier can accept *ResourceId*, *Resourcename*, or *email*.
    # The following identity formats are available:
    #
    # - Resource ID: r-0123456789a0123456789b0123456789
    # - Email address: resource@domain.tld
    # - Resource name: resource
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class DescribeResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the described resource.
    member resource_id : ::String, "ResourceId"

    # The email of the described resource.
    member email : ::String, "Email"

    # The name of the described resource.
    member name : ::String, "Name"

    # The type of the described resource.
    member type_ : (AWS::WorkMail::ResourceType | ::String), "Type", converter: AWS::WorkMail::Converters::ResourceType

    # The booking options for the described resource.
    member booking_options : AWS::WorkMail::BookingOptions, "BookingOptions"

    # The state of the resource: enabled (registered to WorkMail), disabled
    # (deregistered or never registered to WorkMail), or deleted.
    member state : (AWS::WorkMail::EntityState | ::String), "State", converter: AWS::WorkMail::Converters::EntityState

    # The date and time when a resource was enabled for WorkMail, in UNIX
    # epoch time format.
    member enabled_date : ::Time, "EnabledDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when a resource was disabled from WorkMail, in UNIX
    # epoch time format.
    member disabled_date : ::Time, "DisabledDate", converter: AWS::JSON::EpochSecondsConverter

    # Description of the resource.
    member description : ::String, "Description"

    # If enabled, the resource is hidden from the global address list.
    member hidden_from_global_address_list : ::Bool, "HiddenFromGlobalAddressList", default: false

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_id="
      @resource_id.inspect(io)
      io << ", email="
      @email.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", booking_options="
      @booking_options.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", enabled_date="
      @enabled_date.inspect(io)
      io << ", disabled_date="
      @disabled_date.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", hidden_from_global_address_list="
      @hidden_from_global_address_list.inspect(io)
      io << ">"
    end
  end

  class DescribeUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the user exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the user to be described.
    #
    # The identifier can be the *UserId*, *Username*, or *email*. The
    # following identity formats are available:
    #
    # - User ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: user@domain.tld
    # - User name: user
    member user_id : ::String, "UserId", required: true

    define_shape_methods
  end

  class DescribeUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the described user.
    member user_id : ::String, "UserId"

    # The name for the user.
    member name : ::String, "Name"

    # The email of the user.
    member email : ::String, "Email"

    # The display name of the user.
    member display_name : ::String, "DisplayName"

    # The state of a user: enabled (registered to WorkMail) or disabled
    # (deregistered or never registered to WorkMail).
    member state : (AWS::WorkMail::EntityState | ::String), "State", converter: AWS::WorkMail::Converters::EntityState

    # In certain cases, other entities are modeled as users. If
    # interoperability is enabled, resources are imported into WorkMail as
    # users. Because different WorkMail organizations rely on different
    # directory types, administrators can distinguish between an
    # unregistered user (account is disabled and has a user role) and the
    # directory administrators. The values are USER, RESOURCE, SYSTEM_USER,
    # and REMOTE_USER.
    member user_role : (AWS::WorkMail::UserRole | ::String), "UserRole", converter: AWS::WorkMail::Converters::UserRole

    # The date and time at which the user was enabled for WorkMailusage, in
    # UNIX epoch time format.
    member enabled_date : ::Time, "EnabledDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time at which the user was disabled for WorkMail usage,
    # in UNIX epoch time format.
    member disabled_date : ::Time, "DisabledDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the mailbox was created for the user.
    member mailbox_provisioned_date : ::Time, "MailboxProvisionedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the mailbox was removed for the user.
    member mailbox_deprovisioned_date : ::Time, "MailboxDeprovisionedDate", converter: AWS::JSON::EpochSecondsConverter

    # First name of the user.
    member first_name : ::String, "FirstName"

    # Last name of the user.
    member last_name : ::String, "LastName"

    # If enabled, the user is hidden from the global address list.
    member hidden_from_global_address_list : ::Bool, "HiddenFromGlobalAddressList", default: false

    # Initials of the user.
    member initials : ::String, "Initials"

    # User's contact number.
    member telephone : ::String, "Telephone"

    # Street where the user is located.
    member street : ::String, "Street"

    # Job title of the user.
    member job_title : ::String, "JobTitle"

    # City where the user is located.
    member city : ::String, "City"

    # Company of the user.
    member company : ::String, "Company"

    # Zip code of the user.
    member zip_code : ::String, "ZipCode"

    # Department of the user.
    member department : ::String, "Department"

    # Country where the user is located.
    member country : ::String, "Country"

    # Office where the user is located.
    member office : ::String, "Office"

    # User ID from the IAM Identity Center. If this parameter is empty it
    # will be updated automatically when the user logs in for the first time
    # to the mailbox associated with WorkMail.
    member identity_provider_user_id : ::String, "IdentityProviderUserId"

    # Identity Store ID from the IAM Identity Center. If this parameter is
    # empty it will be updated automatically when the user logs in for the
    # first time to the mailbox associated with WorkMail.
    member identity_provider_identity_store_id : ::String, "IdentityProviderIdentityStoreId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", email="
      @email.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", state="
      @state.inspect(io)
      io << ", user_role="
      @user_role.inspect(io)
      io << ", enabled_date="
      @enabled_date.inspect(io)
      io << ", disabled_date="
      @disabled_date.inspect(io)
      io << ", mailbox_provisioned_date="
      @mailbox_provisioned_date.inspect(io)
      io << ", mailbox_deprovisioned_date="
      @mailbox_deprovisioned_date.inspect(io)
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", hidden_from_global_address_list="
      @hidden_from_global_address_list.inspect(io)
      io << ", initials="
      io << "[REDACTED]"
      io << ", telephone="
      io << "[REDACTED]"
      io << ", street="
      io << "[REDACTED]"
      io << ", job_title="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", company="
      io << "[REDACTED]"
      io << ", zip_code="
      io << "[REDACTED]"
      io << ", department="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", office="
      io << "[REDACTED]"
      io << ", identity_provider_user_id="
      @identity_provider_user_id.inspect(io)
      io << ", identity_provider_identity_store_id="
      @identity_provider_identity_store_id.inspect(io)
      io << ">"
    end
  end

  struct DirectoryInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The directory is already in use by another WorkMail organization in the
  # same account and Region.
  class DirectoryInUseException < ServiceError
    json_error DirectoryInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct DirectoryServiceAuthenticationFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The directory service doesn't recognize the credentials supplied by
  # WorkMail.
  class DirectoryServiceAuthenticationFailedException < ServiceError
    json_error DirectoryServiceAuthenticationFailedExceptionPayload, message: message, message_key: "Message"
  end

  struct DirectoryUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The directory is unavailable. It might be located in another Region or
  # deleted.
  class DirectoryUnavailableException < ServiceError
    json_error DirectoryUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  class DisassociateDelegateFromResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the resource exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the resource from which delegates' set members are
    # removed.
    #
    # The identifier can accept *ResourceId*, *Resourcename*, or *email*.
    # The following identity formats are available:
    #
    # - Resource ID: r-0123456789a0123456789b0123456789
    # - Email address: resource@domain.tld
    # - Resource name: resource
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The identifier for the member (user, group) to be removed from the
    # resource's delegates.
    #
    # The entity ID can accept *UserId or GroupID*, *Username or Groupname*,
    # or *email*.
    #
    # - Entity: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: entity@domain.tld
    # - Entity: entity
    member entity_id : ::String, "EntityId", required: true

    define_shape_methods
  end

  class DisassociateDelegateFromResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateMemberFromGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the group exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the group from which members are removed.
    #
    # The identifier can accept *GroupId*, *Groupname*, or *email*. The
    # following identity formats are available:
    #
    # - Group ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: group@domain.tld
    # - Group name: group
    member group_id : ::String, "GroupId", required: true

    # **Required.**
    # The identifier for the member to be removed from the group.
    #
    # The member ID can accept *UserID or GroupId*, *Username or Groupname*,
    # or *email*.
    #
    # - Member ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: member@domain.tld
    # - Member name: member
    member member_id : ::String, "MemberId", required: true

    define_shape_methods
  end

  class DisassociateMemberFromGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A DNS record uploaded to your DNS provider.
  class DnsRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The RFC 1035 record type. Possible values: `CNAME`, `A`, `MX`.
    member type_ : ::String, "Type"

    # The DNS hostname.- For example, `domain.example.com`.
    member hostname : ::String, "Hostname"

    # The value returned by the DNS for a query to that hostname and record
    # type.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::DnsRecordVerificationStatus, DnsRecordVerificationStatus,
    {Pending, "PENDING", ""},
    {Verified, "VERIFIED", ""},
    {Failed, "FAILED", ""},
  )

  # The domain to associate with an WorkMail organization.
  #
  # When you configure a domain hosted in Amazon Route 53 (Route 53), all
  # recommended DNS records are added to the organization when you create
  # it. For more information, see [Adding a
  # domain](https://docs.aws.amazon.com/workmail/latest/adminguide/add_domain.html)
  # in the *WorkMail Administrator Guide*.
  class Domain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified domain name.
    member domain_name : ::String, "DomainName", required: true

    # The hosted zone ID for a domain hosted in Route 53. Required when
    # configuring a domain hosted in Route 53.
    member hosted_zone_id : ::String, "HostedZoneId"

    define_shape_methods
  end

  struct EmailAddressInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The email address that you're trying to assign is already created for a
  # different user, group, or resource.
  class EmailAddressInUseException < ServiceError
    json_error EmailAddressInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct EntityAlreadyRegisteredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The user, group, or resource that you're trying to register is already
  # registered.
  class EntityAlreadyRegisteredException < ServiceError
    json_error EntityAlreadyRegisteredExceptionPayload, message: message, message_key: "Message"
  end

  struct EntityNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The identifier supplied for the user, group, or resource does not exist
  # in your organization.
  class EntityNotFoundException < ServiceError
    json_error EntityNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::EntityState, EntityState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Deleted, "DELETED", ""},
  )

  struct EntityStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You are performing an operation on a user, group, or resource that isn't
  # in the expected state, such as trying to delete an active user.
  class EntityStateException < ServiceError
    json_error EntityStateExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::EntityType, EntityType,
    {Group, "GROUP", ""},
    {User, "USER", ""},
    {Resource, "RESOURCE", ""},
  )

  # Describes an EWS based availability provider. This is only used as input
  # to the service.
  class EwsAvailabilityProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The endpoint of the remote EWS server.
    member ews_endpoint : ::String, "EwsEndpoint", required: true

    # **Required.**
    # The username used to authenticate the remote EWS server.
    member ews_username : ::String, "EwsUsername", required: true

    # **Required.**
    # The password used to authenticate the remote EWS server.
    member ews_password : ::String, "EwsPassword", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ews_endpoint="
      @ews_endpoint.inspect(io)
      io << ", ews_username="
      @ews_username.inspect(io)
      io << ", ews_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration applied to an organization's folders by its retention
  # policy.
  class FolderConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The folder name.
    member name : (AWS::WorkMail::FolderName | ::String), "Name", converter: AWS::WorkMail::Converters::FolderName, required: true

    # **Required.**
    # The action to take on the folder contents at the end of the folder
    # configuration period.
    member action : (AWS::WorkMail::RetentionAction | ::String), "Action", converter: AWS::WorkMail::Converters::RetentionAction, required: true

    # The number of days for which the folder-configuration action applies.
    member period : ::Int32, "Period"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::FolderName, FolderName,
    {Inbox, "INBOX", ""},
    {DeletedItems, "DELETED_ITEMS", ""},
    {SentItems, "SENT_ITEMS", ""},
    {Drafts, "DRAFTS", ""},
    {JunkEmail, "JUNK_EMAIL", ""},
  )

  class GetAccessControlEffectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The IPv4 address.
    member ip_address : ::String, "IpAddress", required: true

    # **Required.**
    # The access protocol action. Valid values include `ActiveSync`,
    # `AutoDiscover`, `EWS`, `IMAP`, `SMTP`, `WindowsOutlook`, and
    # `WebMail`.
    member action : ::String, "Action", required: true

    # The user ID.
    member user_id : ::String, "UserId"

    # The impersonation role ID.
    member impersonation_role_id : ::String, "ImpersonationRoleId"

    define_shape_methods
  end

  class GetAccessControlEffectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rule effect.
    member effect : (AWS::WorkMail::AccessControlRuleEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::AccessControlRuleEffect

    # The rules that match the given parameters, resulting in an effect.
    member matched_rules : ::Array(::String), "MatchedRules"

    define_shape_methods
  end

  class GetDefaultRetentionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods
  end

  class GetDefaultRetentionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The retention policy ID.
    member id : ::String, "Id"

    # The retention policy name.
    member name : ::String, "Name"

    # The retention policy description.
    member description : ::String, "Description"

    # The retention policy folder configurations.
    member folder_configurations : ::Array(AWS::WorkMail::FolderConfiguration), "FolderConfigurations"

    define_shape_methods
  end

  class GetImpersonationRoleEffectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization where the impersonation role is defined.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The impersonation role ID to test.
    member impersonation_role_id : ::String, "ImpersonationRoleId", required: true

    # **Required.**
    # The WorkMail organization user chosen to test the impersonation role.
    # The following identity formats are available:
    #
    # - User ID: `12345678-1234-1234-1234-123456789012` or
    #   `S-1-1-12-1234567890-123456789-123456789-1234`
    # - Email address: `user@domain.tld`
    # - User name: `user`
    member target_user : ::String, "TargetUser", required: true

    define_shape_methods
  end

  class GetImpersonationRoleEffectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The impersonation role type.
    member type_ : (AWS::WorkMail::ImpersonationRoleType | ::String), "Type", converter: AWS::WorkMail::Converters::ImpersonationRoleType

    # Effect of the impersonation role on the target user based on its
    # rules. Available effects are `ALLOW` or `DENY`.
    member effect : (AWS::WorkMail::AccessEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::AccessEffect

    # A list of the rules that match the input and produce the configured
    # effect.
    member matched_rules : ::Array(AWS::WorkMail::ImpersonationMatchedRule), "MatchedRules"

    define_shape_methods
  end

  class GetImpersonationRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization from which to retrieve the impersonation
    # role.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The impersonation role ID to retrieve.
    member impersonation_role_id : ::String, "ImpersonationRoleId", required: true

    define_shape_methods
  end

  class GetImpersonationRoleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The impersonation role ID.
    member impersonation_role_id : ::String, "ImpersonationRoleId"

    # The impersonation role name.
    member name : ::String, "Name"

    # The impersonation role type.
    member type_ : (AWS::WorkMail::ImpersonationRoleType | ::String), "Type", converter: AWS::WorkMail::Converters::ImpersonationRoleType

    # The impersonation role description.
    member description : ::String, "Description"

    # The list of rules for the given impersonation role.
    member rules : ::Array(AWS::WorkMail::ImpersonationRule), "Rules"

    # The date when the impersonation role was created.
    member date_created : ::Time, "DateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The date when the impersonation role was last modified.
    member date_modified : ::Time, "DateModified", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetMailDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization for which the domain is retrieved.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The domain from which you want to retrieve details.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  class GetMailDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the DNS records that WorkMail recommends adding in your DNS
    # provider for the best user experience. The records configure your
    # domain with DMARC, SPF, DKIM, and direct incoming email traffic to
    # SES. See admin guide for more details.
    member records : ::Array(AWS::WorkMail::DnsRecord), "Records"

    # Specifies whether the domain is a test domain provided by WorkMail, or
    # a custom domain.
    member is_test_domain : ::Bool, "IsTestDomain", default: false

    # Specifies whether the domain is the default domain for your
    # organization.
    member is_default : ::Bool, "IsDefault", default: false

    # Indicates the status of the domain ownership verification.
    member ownership_verification_status : (AWS::WorkMail::DnsRecordVerificationStatus | ::String), "OwnershipVerificationStatus", converter: AWS::WorkMail::Converters::DnsRecordVerificationStatus

    # Indicates the status of a DKIM verification.
    member dkim_verification_status : (AWS::WorkMail::DnsRecordVerificationStatus | ::String), "DkimVerificationStatus", converter: AWS::WorkMail::Converters::DnsRecordVerificationStatus

    define_shape_methods
  end

  class GetMailboxDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization that contains the user whose
    # mailbox details are being requested.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the user whose mailbox details are being requested.
    #
    # The identifier can be the *UserId*, *Username*, or *email*. The
    # following identity formats are available:
    #
    # - User ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: user@domain.tld
    # - User name: user
    member user_id : ::String, "UserId", required: true

    define_shape_methods
  end

  class GetMailboxDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum allowed mailbox size, in MB, for the specified user.
    member mailbox_quota : ::Int32, "MailboxQuota"

    # The current mailbox size, in MB, for the specified user.
    member mailbox_size : ::Float64, "MailboxSize", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class GetMobileDeviceAccessEffectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization to simulate the access effect for.
    member organization_id : ::String, "OrganizationId", required: true

    # Device type the simulated user will report.
    member device_type : ::String, "DeviceType"

    # Device model the simulated user will report.
    member device_model : ::String, "DeviceModel"

    # Device operating system the simulated user will report.
    member device_operating_system : ::String, "DeviceOperatingSystem"

    # Device user agent the simulated user will report.
    member device_user_agent : ::String, "DeviceUserAgent"

    define_shape_methods
  end

  class GetMobileDeviceAccessEffectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The effect of the simulated access, `ALLOW` or `DENY`, after
    # evaluating mobile device access rules in the WorkMail organization for
    # the simulated user parameters.
    member effect : (AWS::WorkMail::MobileDeviceAccessRuleEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::MobileDeviceAccessRuleEffect

    # A list of the rules which matched the simulated user input and
    # produced the effect.
    member matched_rules : ::Array(AWS::WorkMail::MobileDeviceAccessMatchedRule), "MatchedRules"

    define_shape_methods
  end

  class GetMobileDeviceAccessOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization to which you want to apply the override.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # Identifies the WorkMail user for the override. Accepts the following
    # types of user identities:
    #
    # - User ID: `12345678-1234-1234-1234-123456789012` or
    #   `S-1-1-12-1234567890-123456789-123456789-1234`
    # - Email address: `user@domain.tld`
    # - User name: `user`
    member user_id : ::String, "UserId", required: true

    # **Required.**
    # The mobile device to which the override applies. `DeviceId` is case
    # insensitive.
    member device_id : ::String, "DeviceId", required: true

    define_shape_methods
  end

  class GetMobileDeviceAccessOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The WorkMail user to which the access override applies.
    member user_id : ::String, "UserId"

    # The device to which the access override applies.
    member device_id : ::String, "DeviceId"

    # The effect of the override, `ALLOW` or `DENY`.
    member effect : (AWS::WorkMail::MobileDeviceAccessRuleEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::MobileDeviceAccessRuleEffect

    # A description of the override.
    member description : ::String, "Description"

    # The date the override was first created.
    member date_created : ::Time, "DateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The date the description was last modified.
    member date_modified : ::Time, "DateModified", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetPersonalAccessTokenMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The Personal Access Token ID.
    member personal_access_token_id : ::String, "PersonalAccessTokenId", required: true

    define_shape_methods
  end

  class GetPersonalAccessTokenMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Personal Access Token ID.
    member personal_access_token_id : ::String, "PersonalAccessTokenId"

    # The WorkMail User ID.
    member user_id : ::String, "UserId"

    # The Personal Access Token name.
    member name : ::String, "Name"

    # The date when the Personal Access Token ID was created.
    member date_created : ::Time, "DateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The date when the Personal Access Token ID was last used.
    member date_last_used : ::Time, "DateLastUsed", converter: AWS::JSON::EpochSecondsConverter

    # The time when the Personal Access Token ID will expire.
    member expires_time : ::Time, "ExpiresTime", converter: AWS::JSON::EpochSecondsConverter

    # Lists all the Personal Access Token permissions for a mailbox.
    member scopes : ::Array(::String), "Scopes"

    define_shape_methods
  end

  # The representation of an WorkMail group.
  class Group
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the group.
    member id : ::String, "Id"

    # The email of the group.
    member email : ::String, "Email"

    # The name of the group.
    member name : ::String, "Name"

    # The state of the group, which can be ENABLED, DISABLED, or DELETED.
    member state : (AWS::WorkMail::EntityState | ::String), "State", converter: AWS::WorkMail::Converters::EntityState

    # The date indicating when the group was enabled for WorkMail use.
    member enabled_date : ::Time, "EnabledDate", converter: AWS::JSON::EpochSecondsConverter

    # The date indicating when the group was disabled from WorkMail use.
    member disabled_date : ::Time, "DisabledDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The identifier that contains the Group ID and name of a group.
  class GroupIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Group ID that matched the group.
    member group_id : ::String, "GroupId"

    # Group name that matched the group.
    member group_name : ::String, "GroupName"

    define_shape_methods
  end

  # The IAM Identity Center configuration.
  class IdentityCenterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the of IAM Identity Center instance.
    # Must be in the same AWS account and region as WorkMail organization.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of IAMIdentity Center Application for
    # WorkMail. Must be created by the WorkMail API, see
    # CreateIdentityCenterApplication.
    member application_arn : ::String, "ApplicationArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::IdentityProviderAuthenticationMode, IdentityProviderAuthenticationMode,
    {IdentityProviderOnly, "IDENTITY_PROVIDER_ONLY", ""},
    {IdentityProviderAndDirectory, "IDENTITY_PROVIDER_AND_DIRECTORY", ""},
  )

  # The impersonation rule that matched the input.
  class ImpersonationMatchedRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the rule that matched the input
    member impersonation_rule_id : ::String, "ImpersonationRuleId"

    # The name of the rule that matched the input.
    member name : ::String, "Name"

    define_shape_methods
  end

  # An impersonation role for the given WorkMail organization.
  class ImpersonationRole
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the impersonation role.
    member impersonation_role_id : ::String, "ImpersonationRoleId"

    # The impersonation role name.
    member name : ::String, "Name"

    # The impersonation role type.
    member type_ : (AWS::WorkMail::ImpersonationRoleType | ::String), "Type", converter: AWS::WorkMail::Converters::ImpersonationRoleType

    # The date when the impersonation role was created.
    member date_created : ::Time, "DateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The date when the impersonation role was last modified.
    member date_modified : ::Time, "DateModified", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::ImpersonationRoleType, ImpersonationRoleType,
    {FullAccess, "FULL_ACCESS", ""},
    {ReadOnly, "READ_ONLY", ""},
  )

  # The rules for the given impersonation role.
  class ImpersonationRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the rule.
    member impersonation_rule_id : ::String, "ImpersonationRuleId", required: true

    # **Required.**
    # The effect of the rule when it matches the input. Allowed effect
    # values are `ALLOW` or `DENY`.
    member effect : (AWS::WorkMail::AccessEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::AccessEffect, required: true

    # The rule name.
    member name : ::String, "Name"

    # The rule description.
    member description : ::String, "Description"

    # A list of user IDs that match the rule.
    member target_users : ::Array(::String), "TargetUsers"

    # A list of user IDs that don't match the rule.
    member not_target_users : ::Array(::String), "NotTargetUsers"

    define_shape_methods
  end

  struct InvalidConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The configuration for a resource isn't valid. A resource must either be
  # able to auto-respond to requests or have at least one delegate
  # associated that can do so on its behalf.
  class InvalidConfigurationException < ServiceError
    json_error InvalidConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidCustomSesConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You SES configuration has customizations that WorkMail cannot save. The
  # error message lists the invalid setting. For examples of invalid
  # settings, refer to
  # [CreateReceiptRule](https://docs.aws.amazon.com/ses/latest/APIReference/API_CreateReceiptRule.html).
  class InvalidCustomSesConfigurationException < ServiceError
    json_error InvalidCustomSesConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more of the input parameters don't match the service's
  # restrictions.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidPasswordExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The supplied password doesn't match the minimum security constraints,
  # such as length or use of special characters.
  class InvalidPasswordException < ServiceError
    json_error InvalidPasswordExceptionPayload, message: message, message_key: "Message"
  end

  # Describes a Lambda based availability provider.
  class LambdaAvailabilityProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda that acts as the
    # availability provider.
    member lambda_arn : ::String, "LambdaArn", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeds the limit of the resource.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListAccessControlRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods
  end

  class ListAccessControlRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access control rules.
    member rules : ::Array(AWS::WorkMail::AccessControlRule), "Rules"

    define_shape_methods
  end

  class ListAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the entity exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the entity for which to list the aliases.
    member entity_id : ::String, "EntityId", required: true

    # The token to use to retrieve the next page of results. The first call
    # does not contain any tokens.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The entity's paginated aliases.
    member aliases : ::Array(::String), "Aliases"

    # The token to use to retrieve the next page of results. The value is
    # "null" when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAvailabilityConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization for which the `AvailabilityConfiguration`'s
    # will be listed.
    member organization_id : ::String, "OrganizationId", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # The token to use to retrieve the next page of results. The first call
    # does not require a token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAvailabilityConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of `AvailabilityConfiguration`'s that exist for the specified
    # WorkMail organization.
    member availability_configurations : ::Array(AWS::WorkMail::AvailabilityConfiguration), "AvailabilityConfigurations"

    # The token to use to retrieve the next page of results. The value is
    # `null` when there are no further results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGroupMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the group exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the group to which the members (users or groups)
    # are associated.
    #
    # The identifier can accept *GroupId*, *Groupname*, or *email*. The
    # following identity formats are available:
    #
    # - Group ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: group@domain.tld
    # - Group name: group
    member group_id : ::String, "GroupId", required: true

    # The token to use to retrieve the next page of results. The first call
    # does not contain any tokens.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListGroupMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The members associated to the group.
    member members : ::Array(AWS::WorkMail::Member), "Members"

    # The token to use to retrieve the next page of results. The first call
    # does not contain any tokens.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Filtering options for *ListGroups* operation. This is only used as input
  # to Operation.
  class ListGroupsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters only groups with the provided name prefix.
    member name_prefix : ::String, "NamePrefix"

    # Filters only groups with the provided primary email prefix.
    member primary_email_prefix : ::String, "PrimaryEmailPrefix"

    # Filters only groups with the provided state.
    member state : (AWS::WorkMail::EntityState | ::String), "State", converter: AWS::WorkMail::Converters::EntityState

    define_shape_methods
  end

  # Filtering options for *ListGroupsForEntity* operation. This is only used
  # as input to Operation.
  class ListGroupsForEntityFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters only group names that start with the provided name prefix.
    member group_name_prefix : ::String, "GroupNamePrefix"

    define_shape_methods
  end

  class ListGroupsForEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the entity exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the entity.
    #
    # The entity ID can accept *UserId or GroupID*, *Username or Groupname*,
    # or *email*.
    #
    # - Entity ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: entity@domain.tld
    # - Entity name: entity
    member entity_id : ::String, "EntityId", required: true

    # Limit the search results based on the filter criteria.
    member filters : AWS::WorkMail::ListGroupsForEntityFilters, "Filters"

    # The token to use to retrieve the next page of results. The first call
    # does not contain any tokens.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListGroupsForEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The overview of groups in an organization.
    member groups : ::Array(AWS::WorkMail::GroupIdentifier), "Groups"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the groups exist.
    member organization_id : ::String, "OrganizationId", required: true

    # The token to use to retrieve the next page of results. The first call
    # does not contain any tokens.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Limit the search results based on the filter criteria. Only one filter
    # per request is supported.
    member filters : AWS::WorkMail::ListGroupsFilters, "Filters"

    define_shape_methods
  end

  class ListGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The overview of groups for an organization.
    member groups : ::Array(AWS::WorkMail::Group), "Groups"

    # The token to use to retrieve the next page of results. The value is
    # "null" when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListImpersonationRolesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization to which the listed impersonation roles
    # belong.
    member organization_id : ::String, "OrganizationId", required: true

    # The token used to retrieve the next page of results. The first call
    # doesn't require a token.
    member next_token : ::String, "NextToken"

    # The maximum number of results returned in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListImpersonationRolesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of impersonation roles under the given WorkMail organization.
    member roles : ::Array(AWS::WorkMail::ImpersonationRole), "Roles"

    # The token to retrieve the next page of results. The value is `null`
    # when there are no results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMailDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization for which to list domains.
    member organization_id : ::String, "OrganizationId", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # The token to use to retrieve the next page of results. The first call
    # does not require a token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMailDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of mail domain summaries, specifying domains that exist in
    # the specified WorkMail organization, along with the information about
    # whether the domain is or isn't the default.
    member mail_domains : ::Array(AWS::WorkMail::MailDomainSummary), "MailDomains"

    # The token to use to retrieve the next page of results. The value
    # becomes `null` when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMailboxExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMailboxExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The mailbox export job details.
    member jobs : ::Array(AWS::WorkMail::MailboxExportJob), "Jobs"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMailboxPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the organization under which the user, group, or
    # resource exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the user, or resource for which to list mailbox
    # permissions.
    #
    # The entity ID can accept *UserId or ResourceId*, *Username or
    # Resourcename*, or *email*.
    #
    # - Entity ID: 12345678-1234-1234-1234-123456789012, or
    #   r-0123456789a0123456789b0123456789
    # - Email address: entity@domain.tld
    # - Entity name: entity
    member entity_id : ::String, "EntityId", required: true

    # The token to use to retrieve the next page of results. The first call
    # does not contain any tokens.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMailboxPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One page of the user, group, or resource mailbox permissions.
    member permissions : ::Array(AWS::WorkMail::Permission), "Permissions"

    # The token to use to retrieve the next page of results. The value is
    # "null" when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMobileDeviceAccessOverridesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization under which to list mobile device access
    # overrides.
    member organization_id : ::String, "OrganizationId", required: true

    # The WorkMail user under which you list the mobile device access
    # overrides. Accepts the following types of user identities:
    #
    # - User ID: `12345678-1234-1234-1234-123456789012` or
    #   `S-1-1-12-1234567890-123456789-123456789-1234`
    # - Email address: `user@domain.tld`
    # - User name: `user`
    member user_id : ::String, "UserId"

    # The mobile device to which the access override applies.
    member device_id : ::String, "DeviceId"

    # The token to use to retrieve the next page of results. The first call
    # does not require a token.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListMobileDeviceAccessOverridesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of mobile device access overrides that exist for the
    # specified WorkMail organization and user.
    member overrides : ::Array(AWS::WorkMail::MobileDeviceAccessOverride), "Overrides"

    # The token to use to retrieve the next page of results. The value is
    # “null” when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMobileDeviceAccessRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization for which to list the rules.
    member organization_id : ::String, "OrganizationId", required: true

    define_shape_methods
  end

  class ListMobileDeviceAccessRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of mobile device access rules that exist under the specified
    # WorkMail organization.
    member rules : ::Array(AWS::WorkMail::MobileDeviceAccessRule), "Rules"

    define_shape_methods
  end

  class ListOrganizationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to retrieve the next page of results. The first call
    # does not contain any tokens.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListOrganizationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The overview of owned organizations presented as a list of
    # organization summaries.
    member organization_summaries : ::Array(AWS::WorkMail::OrganizationSummary), "OrganizationSummaries"

    # The token to use to retrieve the next page of results. The value is
    # "null" when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPersonalAccessTokensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    # The WorkMail User ID.
    member user_id : ::String, "UserId"

    # The token from the previous response to query the next page.
    member next_token : ::String, "NextToken"

    # The maximum amount of items that should be returned in a response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPersonalAccessTokensResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token from the previous response to query the next page.
    member next_token : ::String, "NextToken"

    # Lists all the personal tokens in an organization or user, if user ID
    # is provided.
    member personal_access_token_summaries : ::Array(AWS::WorkMail::PersonalAccessTokenSummary), "PersonalAccessTokenSummaries"

    define_shape_methods
  end

  class ListResourceDelegatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization that contains the resource for
    # which delegates are listed.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the resource whose delegates are listed.
    #
    # The identifier can accept *ResourceId*, *Resourcename*, or *email*.
    # The following identity formats are available:
    #
    # - Resource ID: r-0123456789a0123456789b0123456789
    # - Email address: resource@domain.tld
    # - Resource name: resource
    member resource_id : ::String, "ResourceId", required: true

    # The token used to paginate through the delegates associated with a
    # resource.
    member next_token : ::String, "NextToken"

    # The number of maximum results in a page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListResourceDelegatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One page of the resource's delegates.
    member delegates : ::Array(AWS::WorkMail::Delegate), "Delegates"

    # The token used to paginate through the delegates associated with a
    # resource. While results are still available, it has an associated
    # value. When the last page is reached, the token is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Filtering options for *ListResources* operation. This is only used as
  # input to Operation.
  class ListResourcesFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters only resource that start with the entered name prefix .
    member name_prefix : ::String, "NamePrefix"

    # Filters only resource with the provided primary email prefix.
    member primary_email_prefix : ::String, "PrimaryEmailPrefix"

    # Filters only resource with the provided state.
    member state : (AWS::WorkMail::EntityState | ::String), "State", converter: AWS::WorkMail::Converters::EntityState

    define_shape_methods
  end

  class ListResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the resources exist.
    member organization_id : ::String, "OrganizationId", required: true

    # The token to use to retrieve the next page of results. The first call
    # does not contain any tokens.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Limit the resource search results based on the filter criteria. You
    # can only use one filter per request.
    member filters : AWS::WorkMail::ListResourcesFilters, "Filters"

    define_shape_methods
  end

  class ListResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One page of the organization's resource representation.
    member resources : ::Array(AWS::WorkMail::Resource), "Resources"

    # The token used to paginate through all the organization's resources.
    # While results are still available, it has an associated value. When
    # the last page is reached, the token is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resources="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tag key-value pairs.
    member tags : ::Array(AWS::WorkMail::Tag), "Tags"

    define_shape_methods
  end

  # Filtering options for *ListUsers* operation. This is only used as input
  # to Operation.
  class ListUsersFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters only users with the provided username prefix.
    member username_prefix : ::String, "UsernamePrefix"

    # Filters only users with the provided display name prefix.
    member display_name_prefix : ::String, "DisplayNamePrefix"

    # Filters only users with the provided email prefix.
    member primary_email_prefix : ::String, "PrimaryEmailPrefix"

    # Filters only users with the provided state.
    member state : (AWS::WorkMail::EntityState | ::String), "State", converter: AWS::WorkMail::Converters::EntityState

    # Filters only users with the ID from the IAM Identity Center.
    member identity_provider_user_id_prefix : ::String, "IdentityProviderUserIdPrefix"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username_prefix="
      @username_prefix.inspect(io)
      io << ", display_name_prefix="
      io << "[REDACTED]"
      io << ", primary_email_prefix="
      @primary_email_prefix.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", identity_provider_user_id_prefix="
      @identity_provider_user_id_prefix.inspect(io)
      io << ">"
    end
  end

  class ListUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the users exist.
    member organization_id : ::String, "OrganizationId", required: true

    # The token to use to retrieve the next page of results. The first call
    # does not contain any tokens.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Limit the user search results based on the filter criteria. You can
    # only use one filter per request.
    member filters : AWS::WorkMail::ListUsersFilters, "Filters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_id="
      @organization_id.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The overview of users for an organization.
    member users : ::Array(AWS::WorkMail::User), "Users"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct MailDomainInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The domain you're trying to change is in use by another user or
  # organization in your account. See the error message for details.
  class MailDomainInUseException < ServiceError
    json_error MailDomainInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct MailDomainNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The domain specified is not found in your organization.
  class MailDomainNotFoundException < ServiceError
    json_error MailDomainNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct MailDomainStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # After a domain has been added to the organization, it must be verified.
  # The domain is not yet verified.
  class MailDomainStateException < ServiceError
    json_error MailDomainStateExceptionPayload, message: message, message_key: "Message"
  end

  # The data for a given domain.
  class MailDomainSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain name.
    member domain_name : ::String, "DomainName"

    # Whether the domain is default or not.
    member default_domain : ::Bool, "DefaultDomain", default: false

    define_shape_methods
  end

  # The details of a mailbox export job, including the user or resource ID
  # associated with the mailbox and the S3 bucket that the mailbox contents
  # are exported to.
  class MailboxExportJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the mailbox export job.
    member job_id : ::String, "JobId"

    # The identifier of the user or resource associated with the mailbox.
    member entity_id : ::String, "EntityId"

    # The mailbox export job description.
    member description : ::String, "Description"

    # The name of the S3 bucket.
    member s3_bucket_name : ::String, "S3BucketName"

    # The path to the S3 bucket and file that the mailbox export job exports
    # to.
    member s3_path : ::String, "S3Path"

    # The estimated progress of the mailbox export job, in percentage
    # points.
    member estimated_progress : ::Int32, "EstimatedProgress", default: 0

    # The state of the mailbox export job.
    member state : (AWS::WorkMail::MailboxExportJobState | ::String), "State", converter: AWS::WorkMail::Converters::MailboxExportJobState

    # The mailbox export job start timestamp.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The mailbox export job end timestamp.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::MailboxExportJobState, MailboxExportJobState,
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # The representation of a user or group.
  class Member
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the member.
    member id : ::String, "Id"

    # The name of the member.
    member name : ::String, "Name"

    # A member can be a user or group.
    member type_ : (AWS::WorkMail::MemberType | ::String), "Type", converter: AWS::WorkMail::Converters::MemberType

    # The state of the member, which can be ENABLED, DISABLED, or DELETED.
    member state : (AWS::WorkMail::EntityState | ::String), "State", converter: AWS::WorkMail::Converters::EntityState

    # The date indicating when the member was enabled for WorkMail use.
    member enabled_date : ::Time, "EnabledDate", converter: AWS::JSON::EpochSecondsConverter

    # The date indicating when the member was disabled from WorkMail use.
    member disabled_date : ::Time, "DisabledDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::MemberType, MemberType,
    {Group, "GROUP", ""},
    {User, "USER", ""},
  )

  # The rule that a simulated user matches.
  class MobileDeviceAccessMatchedRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier of the rule that a simulated user matches.
    member mobile_device_access_rule_id : ::String, "MobileDeviceAccessRuleId"

    # Name of a rule that a simulated user matches.
    member name : ::String, "Name"

    define_shape_methods
  end

  # The override object.
  class MobileDeviceAccessOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The WorkMail user to which the access override applies.
    member user_id : ::String, "UserId"

    # The device to which the override applies.
    member device_id : ::String, "DeviceId"

    # The effect of the override, `ALLOW` or `DENY`.
    member effect : (AWS::WorkMail::MobileDeviceAccessRuleEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::MobileDeviceAccessRuleEffect

    # A description of the override.
    member description : ::String, "Description"

    # The date the override was first created.
    member date_created : ::Time, "DateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The date the override was last modified.
    member date_modified : ::Time, "DateModified", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A rule that controls access to mobile devices for an WorkMail group.
  class MobileDeviceAccessRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to a mobile access rule.
    member mobile_device_access_rule_id : ::String, "MobileDeviceAccessRuleId"

    # The name of a mobile access rule.
    member name : ::String, "Name"

    # The description of a mobile access rule.
    member description : ::String, "Description"

    # The effect of the rule when it matches. Allowed values are `ALLOW` or
    # `DENY`.
    member effect : (AWS::WorkMail::MobileDeviceAccessRuleEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::MobileDeviceAccessRuleEffect

    # Device types that a rule will match.
    member device_types : ::Array(::String), "DeviceTypes"

    # Device types that a rule **will not** match. All other device types
    # will match.
    member not_device_types : ::Array(::String), "NotDeviceTypes"

    # Device models that a rule will match.
    member device_models : ::Array(::String), "DeviceModels"

    # Device models that a rule **will not** match. All other device models
    # will match.
    member not_device_models : ::Array(::String), "NotDeviceModels"

    # Device operating systems that a rule will match.
    member device_operating_systems : ::Array(::String), "DeviceOperatingSystems"

    # Device operating systems that a rule **will not** match. All other
    # device types will match.
    member not_device_operating_systems : ::Array(::String), "NotDeviceOperatingSystems"

    # Device user agents that a rule will match.
    member device_user_agents : ::Array(::String), "DeviceUserAgents"

    # Device user agents that a rule **will not** match. All other device
    # user agents will match.
    member not_device_user_agents : ::Array(::String), "NotDeviceUserAgents"

    # The date and time at which an access rule was created.
    member date_created : ::Time, "DateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The date and time at which an access rule was modified.
    member date_modified : ::Time, "DateModified", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::MobileDeviceAccessRuleEffect, MobileDeviceAccessRuleEffect,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  struct NameAvailabilityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The user, group, or resource name isn't unique in WorkMail.
  class NameAvailabilityException < ServiceError
    json_error NameAvailabilityExceptionPayload, message: message, message_key: "Message"
  end

  struct OrganizationNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An operation received a valid organization identifier that either
  # doesn't belong or exist in the system.
  class OrganizationNotFoundException < ServiceError
    json_error OrganizationNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct OrganizationStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The organization must have a valid state to perform certain operations
  # on the organization or its members.
  class OrganizationStateException < ServiceError
    json_error OrganizationStateExceptionPayload, message: message, message_key: "Message"
  end

  # The representation of an organization.
  class OrganizationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier associated with the organization.
    member organization_id : ::String, "OrganizationId"

    # The alias associated with the organization.
    member alias_ : ::String, "Alias"

    # The default email domain associated with the organization.
    member default_mail_domain : ::String, "DefaultMailDomain"

    # The error message associated with the organization. It is only present
    # if unexpected behavior has occurred with regards to the organization.
    # It provides insight or solutions regarding unexpected behavior.
    member error_message : ::String, "ErrorMessage"

    # The state associated with the organization.
    member state : ::String, "State"

    define_shape_methods
  end

  # Permission granted to a user, group, or resource to access a certain
  # aspect of another user, group, or resource mailbox.
  class Permission
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the user, group, or resource to which the
    # permissions are granted.
    member grantee_id : ::String, "GranteeId", required: true

    # **Required.**
    # The type of user, group, or resource referred to in GranteeId.
    member grantee_type : (AWS::WorkMail::MemberType | ::String), "GranteeType", converter: AWS::WorkMail::Converters::MemberType, required: true

    # **Required.**
    # The permissions granted to the grantee. SEND_AS allows the grantee to
    # send email as the owner of the mailbox (the grantee is not mentioned
    # on these emails). SEND_ON_BEHALF allows the grantee to send email on
    # behalf of the owner of the mailbox (the grantee is not mentioned as
    # the physical sender of these emails). FULL_ACCESS allows the grantee
    # full access to the mailbox, irrespective of other folder-level
    # permissions set on the mailbox.
    member permission_values : ::Array((AWS::WorkMail::PermissionType | ::String)), "PermissionValues", converter: ::JSON::ArrayConverter(AWS::WorkMail::Converters::PermissionType), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::PermissionType, PermissionType,
    {FullAccess, "FULL_ACCESS", ""},
    {SendAs, "SEND_AS", ""},
    {SendOnBehalf, "SEND_ON_BEHALF", ""},
  )

  # Displays the Personal Access Token status.
  class PersonalAccessTokenConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the Personal Access Token allowed for the organization.
    #
    # - *Active* - Mailbox users can login to the web application and choose
    #   *Settings* to see the new *Personal Access Tokens* page to create
    #   and delete the Personal Access Tokens. Mailbox users can use the
    #   Personal Access Tokens to set up mailbox connection from desktop or
    #   mobile email clients.
    # - *Inactive* - Personal Access Tokens are disabled for your
    #   organization. Mailbox users can’t create, list, or delete Personal
    #   Access Tokens and can’t use them to connect to their mailboxes
    #   from desktop or mobile email clients.
    member status : (AWS::WorkMail::PersonalAccessTokenConfigurationStatus | ::String), "Status", converter: AWS::WorkMail::Converters::PersonalAccessTokenConfigurationStatus, required: true

    # The validity of the Personal Access Token status in days.
    member lifetime_in_days : ::Int32, "LifetimeInDays"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::PersonalAccessTokenConfigurationStatus, PersonalAccessTokenConfigurationStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # The summary of the Personal Access Token.
  class PersonalAccessTokenSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Personal Access Token.
    member personal_access_token_id : ::String, "PersonalAccessTokenId"

    # The user ID of the WorkMail user associated with the Personal Access
    # Token.
    member user_id : ::String, "UserId"

    # The name of the Personal Access Token.
    member name : ::String, "Name"

    # The date when the Personal Access Token was created.
    member date_created : ::Time, "DateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The date when the Personal Access Token was last used.
    member date_last_used : ::Time, "DateLastUsed", converter: AWS::JSON::EpochSecondsConverter

    # The date when the Personal Access Token will expire.
    member expires_time : ::Time, "ExpiresTime", converter: AWS::JSON::EpochSecondsConverter

    # Lists all the Personal Access Token permissions for a mailbox.
    member scopes : ::Array(::String), "Scopes"

    define_shape_methods
  end

  class PutAccessControlRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The rule name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The rule effect.
    member effect : (AWS::WorkMail::AccessControlRuleEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::AccessControlRuleEffect, required: true

    # **Required.**
    # The rule description.
    member description : ::String, "Description", required: true

    # IPv4 CIDR ranges to include in the rule.
    member ip_ranges : ::Array(::String), "IpRanges"

    # IPv4 CIDR ranges to exclude from the rule.
    member not_ip_ranges : ::Array(::String), "NotIpRanges"

    # Access protocol actions to include in the rule. Valid values include
    # `ActiveSync`, `AutoDiscover`, `EWS`, `IMAP`, `SMTP`, `WindowsOutlook`,
    # and `WebMail`.
    member actions : ::Array(::String), "Actions"

    # Access protocol actions to exclude from the rule. Valid values include
    # `ActiveSync`, `AutoDiscover`, `EWS`, `IMAP`, `SMTP`, `WindowsOutlook`,
    # and `WebMail`.
    member not_actions : ::Array(::String), "NotActions"

    # User IDs to include in the rule.
    member user_ids : ::Array(::String), "UserIds"

    # User IDs to exclude from the rule.
    member not_user_ids : ::Array(::String), "NotUserIds"

    # **Required.**
    # The identifier of the organization.
    member organization_id : ::String, "OrganizationId", required: true

    # Impersonation role IDs to include in the rule.
    member impersonation_role_ids : ::Array(::String), "ImpersonationRoleIds"

    # Impersonation role IDs to exclude from the rule.
    member not_impersonation_role_ids : ::Array(::String), "NotImpersonationRoleIds"

    define_shape_methods
  end

  class PutAccessControlRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutEmailMonitoringConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the organization for which the email monitoring
    # configuration is set.
    member organization_id : ::String, "OrganizationId", required: true

    # The Amazon Resource Name (ARN) of the IAM Role associated with the
    # email monitoring configuration. If absent, the IAM Role Arn of
    # AWSServiceRoleForAmazonWorkMailEvents will be used.
    member role_arn : ::String, "RoleArn"

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudWatch Log group associated
    # with the email monitoring configuration.
    member log_group_arn : ::String, "LogGroupArn", required: true

    define_shape_methods
  end

  class PutEmailMonitoringConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutIdentityProviderConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the WorkMail Organization.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The authentication mode used in WorkMail.
    member authentication_mode : (AWS::WorkMail::IdentityProviderAuthenticationMode | ::String), "AuthenticationMode", converter: AWS::WorkMail::Converters::IdentityProviderAuthenticationMode, required: true

    # **Required.**
    # The details of the IAM Identity Center configuration.
    member identity_center_configuration : AWS::WorkMail::IdentityCenterConfiguration, "IdentityCenterConfiguration", required: true

    # **Required.**
    # The details of the Personal Access Token configuration.
    member personal_access_token_configuration : AWS::WorkMail::PersonalAccessTokenConfiguration, "PersonalAccessTokenConfiguration", required: true

    define_shape_methods
  end

  class PutIdentityProviderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutInboundDmarcSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the organization that you are applying the DMARC policy to.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # Enforces or suspends a policy after it's applied.
    member enforced : ::Bool, "Enforced", required: true

    define_shape_methods
  end

  class PutInboundDmarcSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutMailboxPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the organization under which the user, group, or
    # resource exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the user or resource for which to update mailbox
    # permissions.
    #
    # The identifier can be *UserId, ResourceID, or Group Id*, *Username,
    # Resourcename, or Groupname*, or *email*.
    #
    # - Entity ID: 12345678-1234-1234-1234-123456789012,
    #   r-0123456789a0123456789b0123456789, or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: entity@domain.tld
    # - Entity name: entity
    member entity_id : ::String, "EntityId", required: true

    # **Required.**
    # The identifier of the user, group, or resource to which to grant the
    # permissions.
    #
    # The identifier can be *UserId, ResourceID, or Group Id*, *Username,
    # Resourcename, or Groupname*, or *email*.
    #
    # - Grantee ID: 12345678-1234-1234-1234-123456789012,
    #   r-0123456789a0123456789b0123456789, or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: grantee@domain.tld
    # - Grantee name: grantee
    member grantee_id : ::String, "GranteeId", required: true

    # **Required.**
    # The permissions granted to the grantee. SEND_AS allows the grantee to
    # send email as the owner of the mailbox (the grantee is not mentioned
    # on these emails). SEND_ON_BEHALF allows the grantee to send email on
    # behalf of the owner of the mailbox (the grantee is not mentioned as
    # the physical sender of these emails). FULL_ACCESS allows the grantee
    # full access to the mailbox, irrespective of other folder-level
    # permissions set on the mailbox.
    member permission_values : ::Array((AWS::WorkMail::PermissionType | ::String)), "PermissionValues", converter: ::JSON::ArrayConverter(AWS::WorkMail::Converters::PermissionType), required: true

    define_shape_methods
  end

  class PutMailboxPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutMobileDeviceAccessOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifies the WorkMail organization for which you create the
    # override.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The WorkMail user for which you create the override. Accepts the
    # following types of user identities:
    #
    # - User ID: `12345678-1234-1234-1234-123456789012` or
    #   `S-1-1-12-1234567890-123456789-123456789-1234`
    # - Email address: `user@domain.tld`
    # - User name: `user`
    member user_id : ::String, "UserId", required: true

    # **Required.**
    # The mobile device for which you create the override. `DeviceId` is
    # case insensitive.
    member device_id : ::String, "DeviceId", required: true

    # **Required.**
    # The effect of the override, `ALLOW` or `DENY`.
    member effect : (AWS::WorkMail::MobileDeviceAccessRuleEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::MobileDeviceAccessRuleEffect, required: true

    # A description of the override.
    member description : ::String, "Description"

    define_shape_methods
  end

  class PutMobileDeviceAccessOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutRetentionPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization ID.
    member organization_id : ::String, "OrganizationId", required: true

    # The retention policy ID.
    member id : ::String, "Id"

    # **Required.**
    # The retention policy name.
    member name : ::String, "Name", required: true

    # The retention policy description.
    member description : ::String, "Description"

    # **Required.**
    # The retention policy folder configurations.
    member folder_configurations : ::Array(AWS::WorkMail::FolderConfiguration), "FolderConfigurations", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_id="
      @organization_id.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", folder_configurations="
      @folder_configurations.inspect(io)
      io << ">"
    end
  end

  class PutRetentionPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes an EWS based availability provider when returned from the
  # service. It does not contain the password of the endpoint.
  class RedactedEwsAvailabilityProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint of the remote EWS server.
    member ews_endpoint : ::String, "EwsEndpoint"

    # The username used to authenticate the remote EWS server.
    member ews_username : ::String, "EwsUsername"

    define_shape_methods
  end

  class RegisterMailDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Idempotency token used when retrying requests.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The WorkMail organization under which you're creating the domain.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The name of the mail domain to create in WorkMail and SES.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RegisterMailDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RegisterToWorkMailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the user, group, or
    # resource exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the user, group, or resource to be updated.
    #
    # The identifier can accept *UserId, ResourceId, or GroupId*, or
    # *Username, Resourcename, or Groupname*. The following identity formats
    # are available:
    #
    # - Entity ID: 12345678-1234-1234-1234-123456789012,
    #   r-0123456789a0123456789b0123456789, or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Entity name: entity
    member entity_id : ::String, "EntityId", required: true

    # **Required.**
    # The email for the user, group, or resource to be updated.
    member email : ::String, "Email", required: true

    define_shape_methods
  end

  class RegisterToWorkMailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ReservedNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This user, group, or resource name is not allowed in WorkMail.
  class ReservedNameException < ServiceError
    json_error ReservedNameExceptionPayload, message: message, message_key: "Message"
  end

  class ResetPasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the organization that contains the user for which
    # the password is reset.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the user for whom the password is reset.
    member user_id : ::String, "UserId", required: true

    # **Required.**
    # The new password for the user.
    member password : ::String, "Password", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_id="
      @organization_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ResetPasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The representation of a resource.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the resource.
    member id : ::String, "Id"

    # The email of the resource.
    member email : ::String, "Email"

    # The name of the resource.
    member name : ::String, "Name"

    # The type of the resource: equipment or room.
    member type_ : (AWS::WorkMail::ResourceType | ::String), "Type", converter: AWS::WorkMail::Converters::ResourceType

    # The state of the resource, which can be ENABLED, DISABLED, or DELETED.
    member state : (AWS::WorkMail::EntityState | ::String), "State", converter: AWS::WorkMail::Converters::EntityState

    # The date indicating when the resource was enabled for WorkMail use.
    member enabled_date : ::Time, "EnabledDate", converter: AWS::JSON::EpochSecondsConverter

    # The date indicating when the resource was disabled from WorkMail use.
    member disabled_date : ::Time, "DisabledDate", converter: AWS::JSON::EpochSecondsConverter

    # Resource description.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", email="
      @email.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", enabled_date="
      @enabled_date.inspect(io)
      io << ", disabled_date="
      @disabled_date.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource cannot be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::ResourceType, ResourceType,
    {Room, "ROOM", ""},
    {Equipment, "EQUIPMENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::RetentionAction, RetentionAction,
    {None, "NONE", ""},
    {Delete, "DELETE", ""},
    {PermanentlyDelete, "PERMANENTLY_DELETE", ""},
  )

  class StartMailboxExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The idempotency token for the client request.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The identifier associated with the organization.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the user or resource associated with the mailbox.
    #
    # The identifier can accept *UserId or ResourceId*, *Username or
    # Resourcename*, or *email*. The following identity formats are
    # available:
    #
    # - Entity ID: 12345678-1234-1234-1234-123456789012,
    #   r-0123456789a0123456789b0123456789 , or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: entity@domain.tld
    # - Entity name: entity
    member entity_id : ::String, "EntityId", required: true

    # The mailbox export job description.
    member description : ::String, "Description"

    # **Required.**
    # The ARN of the AWS Identity and Access Management (IAM) role that
    # grants write permission to the S3 bucket.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the symmetric AWS Key Management
    # Service (AWS KMS) key that encrypts the exported mailbox content.
    member kms_key_arn : ::String, "KmsKeyArn", required: true

    # **Required.**
    # The name of the S3 bucket.
    member s3_bucket_name : ::String, "S3BucketName", required: true

    # **Required.**
    # The S3 bucket prefix.
    member s3_prefix : ::String, "S3Prefix", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartMailboxExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job ID.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  # Describes a tag applied to a resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tag key-value pairs.
    member tags : ::Array(AWS::WorkMail::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TestAvailabilityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization where the availability provider will be
    # tested.
    member organization_id : ::String, "OrganizationId", required: true

    # The domain to which the provider applies. If this field is provided, a
    # stored availability provider associated to this domain name will be
    # tested.
    member domain_name : ::String, "DomainName"

    member ews_provider : AWS::WorkMail::EwsAvailabilityProvider, "EwsProvider"

    member lambda_provider : AWS::WorkMail::LambdaAvailabilityProvider, "LambdaProvider"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_id="
      @organization_id.inspect(io)
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ", ews_provider="
      io << "[REDACTED]"
      io << ", lambda_provider="
      @lambda_provider.inspect(io)
      io << ">"
    end
  end

  class TestAvailabilityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Boolean indicating whether the test passed or failed.
    member test_passed : ::Bool, "TestPassed", default: false

    # String containing the reason for a failed test if `TestPassed` is
    # false.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource can have up to 50 user-applied tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "Message"
  end

  struct UnsupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You can't perform a write operation against a read-only directory.
  class UnsupportedOperationException < ServiceError
    json_error UnsupportedOperationExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAvailabilityConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization for which the `AvailabilityConfiguration`
    # will be updated.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The domain to which the provider applies the availability
    # configuration.
    member domain_name : ::String, "DomainName", required: true

    # The EWS availability provider definition. The request must contain
    # exactly one provider definition, either `EwsProvider` or
    # `LambdaProvider`. The previously stored provider will be overridden by
    # the one provided.
    member ews_provider : AWS::WorkMail::EwsAvailabilityProvider, "EwsProvider"

    # The Lambda availability provider definition. The request must contain
    # exactly one provider definition, either `EwsProvider` or
    # `LambdaProvider`. The previously stored provider will be overridden by
    # the one provided.
    member lambda_provider : AWS::WorkMail::LambdaAvailabilityProvider, "LambdaProvider"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_id="
      @organization_id.inspect(io)
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ", ews_provider="
      io << "[REDACTED]"
      io << ", lambda_provider="
      @lambda_provider.inspect(io)
      io << ">"
    end
  end

  class UpdateAvailabilityConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDefaultMailDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization for which to list domains.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The domain name that will become the default domain.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  class UpdateDefaultMailDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the group exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the group to be updated.
    #
    # The identifier can accept *GroupId*, *Groupname*, or *email*. The
    # following identity formats are available:
    #
    # - Group ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: group@domain.tld
    # - Group name: group
    member group_id : ::String, "GroupId", required: true

    # If enabled, the group is hidden from the global address list.
    member hidden_from_global_address_list : ::Bool, "HiddenFromGlobalAddressList"

    define_shape_methods
  end

  class UpdateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateImpersonationRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization that contains the impersonation role to
    # update.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The ID of the impersonation role to update.
    member impersonation_role_id : ::String, "ImpersonationRoleId", required: true

    # **Required.**
    # The updated impersonation role name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The updated impersonation role type.
    member type_ : (AWS::WorkMail::ImpersonationRoleType | ::String), "Type", converter: AWS::WorkMail::Converters::ImpersonationRoleType, required: true

    # The updated impersonation role description.
    member description : ::String, "Description"

    # **Required.**
    # The updated list of rules.
    member rules : ::Array(AWS::WorkMail::ImpersonationRule), "Rules", required: true

    define_shape_methods
  end

  class UpdateImpersonationRoleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMailboxQuotaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization that contains the user for whom to
    # update the mailbox quota.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifer for the user for whom to update the mailbox quota.
    #
    # The identifier can be the *UserId*, *Username*, or *email*. The
    # following identity formats are available:
    #
    # - User ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: user@domain.tld
    # - User name: user
    member user_id : ::String, "UserId", required: true

    # **Required.**
    # The updated mailbox quota, in MB, for the specified user.
    member mailbox_quota : ::Int32, "MailboxQuota", required: true

    define_shape_methods
  end

  class UpdateMailboxQuotaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMobileDeviceAccessRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WorkMail organization under which the rule will be updated.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the rule to be updated.
    member mobile_device_access_rule_id : ::String, "MobileDeviceAccessRuleId", required: true

    # **Required.**
    # The updated rule name.
    member name : ::String, "Name", required: true

    # The updated rule description.
    member description : ::String, "Description"

    # **Required.**
    # The effect of the rule when it matches. Allowed values are `ALLOW` or
    # `DENY`.
    member effect : (AWS::WorkMail::MobileDeviceAccessRuleEffect | ::String), "Effect", converter: AWS::WorkMail::Converters::MobileDeviceAccessRuleEffect, required: true

    # Device types that the updated rule will match.
    member device_types : ::Array(::String), "DeviceTypes"

    # Device types that the updated rule **will not** match. All other
    # device types will match.
    member not_device_types : ::Array(::String), "NotDeviceTypes"

    # Device models that the updated rule will match.
    member device_models : ::Array(::String), "DeviceModels"

    # Device models that the updated rule **will not** match. All other
    # device models will match.
    member not_device_models : ::Array(::String), "NotDeviceModels"

    # Device operating systems that the updated rule will match.
    member device_operating_systems : ::Array(::String), "DeviceOperatingSystems"

    # Device operating systems that the updated rule **will not** match. All
    # other device operating systems will match.
    member not_device_operating_systems : ::Array(::String), "NotDeviceOperatingSystems"

    # User agents that the updated rule will match.
    member device_user_agents : ::Array(::String), "DeviceUserAgents"

    # User agents that the updated rule **will not** match. All other user
    # agents will match.
    member not_device_user_agents : ::Array(::String), "NotDeviceUserAgents"

    define_shape_methods
  end

  class UpdateMobileDeviceAccessRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePrimaryEmailAddressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The organization that contains the user, group, or resource to update.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The user, group, or resource to update.
    #
    # The identifier can accept *UseriD, ResourceId, or GroupId*, *Username,
    # Resourcename, or Groupname*, or *email*. The following identity
    # formats are available:
    #
    # - Entity ID: 12345678-1234-1234-1234-123456789012,
    #   r-0123456789a0123456789b0123456789, or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: entity@domain.tld
    # - Entity name: entity
    member entity_id : ::String, "EntityId", required: true

    # **Required.**
    # The value of the email to be updated as primary.
    member email : ::String, "Email", required: true

    define_shape_methods
  end

  class UpdatePrimaryEmailAddressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier associated with the organization for which the resource
    # is updated.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier of the resource to be updated.
    #
    # The identifier can accept *ResourceId*, *Resourcename*, or *email*.
    # The following identity formats are available:
    #
    # - Resource ID: r-0123456789a0123456789b0123456789
    # - Email address: resource@domain.tld
    # - Resource name: resource
    member resource_id : ::String, "ResourceId", required: true

    # The name of the resource to be updated.
    member name : ::String, "Name"

    # The resource's booking options to be updated.
    member booking_options : AWS::WorkMail::BookingOptions, "BookingOptions"

    # Updates the resource description.
    member description : ::String, "Description"

    # Updates the resource type.
    member type_ : (AWS::WorkMail::ResourceType | ::String), "Type", converter: AWS::WorkMail::Converters::ResourceType

    # If enabled, the resource is hidden from the global address list.
    member hidden_from_global_address_list : ::Bool, "HiddenFromGlobalAddressList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_id="
      @organization_id.inspect(io)
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", booking_options="
      @booking_options.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", hidden_from_global_address_list="
      @hidden_from_global_address_list.inspect(io)
      io << ">"
    end
  end

  class UpdateResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the organization under which the user exists.
    member organization_id : ::String, "OrganizationId", required: true

    # **Required.**
    # The identifier for the user to be updated.
    #
    # The identifier can be the *UserId*, *Username*, or *email*. The
    # following identity formats are available:
    #
    # - User ID: 12345678-1234-1234-1234-123456789012 or
    #   S-1-1-12-1234567890-123456789-123456789-1234
    # - Email address: user@domain.tld
    # - User name: user
    member user_id : ::String, "UserId", required: true

    # Updates the user role.
    #
    # You cannot pass *SYSTEM_USER* or *RESOURCE*.
    member role : (AWS::WorkMail::UserRole | ::String), "Role", converter: AWS::WorkMail::Converters::UserRole

    # Updates the display name of the user.
    member display_name : ::String, "DisplayName"

    # Updates the user's first name.
    member first_name : ::String, "FirstName"

    # Updates the user's last name.
    member last_name : ::String, "LastName"

    # If enabled, the user is hidden from the global address list.
    member hidden_from_global_address_list : ::Bool, "HiddenFromGlobalAddressList"

    # Updates the user's initials.
    member initials : ::String, "Initials"

    # Updates the user's contact details.
    member telephone : ::String, "Telephone"

    # Updates the user's street address.
    member street : ::String, "Street"

    # Updates the user's job title.
    member job_title : ::String, "JobTitle"

    # Updates the user's city.
    member city : ::String, "City"

    # Updates the user's company.
    member company : ::String, "Company"

    # Updates the user's zip code.
    member zip_code : ::String, "ZipCode"

    # Updates the user's department.
    member department : ::String, "Department"

    # Updates the user's country.
    member country : ::String, "Country"

    # Updates the user's office.
    member office : ::String, "Office"

    # User ID from the IAM Identity Center. If this parameter is empty it
    # will be updated automatically when the user logs in for the first time
    # to the mailbox associated with WorkMail.
    member identity_provider_user_id : ::String, "IdentityProviderUserId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " organization_id="
      @organization_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", role="
      @role.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", hidden_from_global_address_list="
      @hidden_from_global_address_list.inspect(io)
      io << ", initials="
      io << "[REDACTED]"
      io << ", telephone="
      io << "[REDACTED]"
      io << ", street="
      io << "[REDACTED]"
      io << ", job_title="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", company="
      io << "[REDACTED]"
      io << ", zip_code="
      io << "[REDACTED]"
      io << ", department="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", office="
      io << "[REDACTED]"
      io << ", identity_provider_user_id="
      @identity_provider_user_id.inspect(io)
      io << ">"
    end
  end

  class UpdateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The representation of an WorkMail user.
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the user.
    member id : ::String, "Id"

    # The email of the user.
    member email : ::String, "Email"

    # The name of the user.
    member name : ::String, "Name"

    # The display name of the user.
    member display_name : ::String, "DisplayName"

    # The state of the user, which can be ENABLED, DISABLED, or DELETED.
    member state : (AWS::WorkMail::EntityState | ::String), "State", converter: AWS::WorkMail::Converters::EntityState

    # The role of the user.
    member user_role : (AWS::WorkMail::UserRole | ::String), "UserRole", converter: AWS::WorkMail::Converters::UserRole

    # The date indicating when the user was enabled for WorkMail use.
    member enabled_date : ::Time, "EnabledDate", converter: AWS::JSON::EpochSecondsConverter

    # The date indicating when the user was disabled from WorkMail use.
    member disabled_date : ::Time, "DisabledDate", converter: AWS::JSON::EpochSecondsConverter

    # User ID from the IAM Identity Center. If this parameter is empty it
    # will be updated automatically when the user logs in for the first time
    # to the mailbox associated with WorkMail.
    member identity_provider_user_id : ::String, "IdentityProviderUserId"

    # Identity store ID from the IAM Identity Center. If this parameter is
    # empty it will be updated automatically when the user logs in for the
    # first time to the mailbox associated with WorkMail.
    member identity_provider_identity_store_id : ::String, "IdentityProviderIdentityStoreId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkMail::UserRole, UserRole,
    {User, "USER", ""},
    {Resource, "RESOURCE", ""},
    {SystemUser, "SYSTEM_USER", ""},
    {RemoteUser, "REMOTE_USER", ""},
  )
end
