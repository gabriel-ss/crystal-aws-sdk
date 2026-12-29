require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CODA
  class AcceptDelegationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the delegation to accept.
    member delegation_arn : ::String, "DelegationArn", required: true

    # **Required.**
    # The acknowledgments that you make when accepting the delegation. The
    # list must contain `POLICY_AND_SCOPE_REVIEWED`; otherwise, the request
    # fails. By providing this value, you confirm that you have reviewed the
    # delegation and the underlying policies, and that you understand the
    # scope of access being granted. You understand that you are responsible
    # for all actions taken by the delegated party using credentials issued
    # under this delegation.
    member acknowledgments : ::Array((AWS::CODA::DelegationAcknowledgment | ::String)), "Acknowledgments", converter: ::JSON::ArrayConverter(AWS::CODA::Converters::DelegationAcknowledgment), required: true

    # Per-capability inputs, keyed by capability ARN. You can set only
    # `RoleName`, which replaces the role name set on CreateDelegation.
    # `RoleName` is required for a capability that provisions an IAM role
    # and has no role name set, and is not allowed for a capability that
    # provisions no IAM role. If an entry sets `Parameters` or sets neither
    # member, the request fails.
    member capability_parameters : ::Array(AWS::CODA::DelegationCapabilityParameter), "CapabilityParameters"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", delegation_arn="
      @delegation_arn.inspect(io)
      io << ", acknowledgments="
      @acknowledgments.inspect(io)
      io << ", capability_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AcceptDelegationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated delegation.
    member delegation : AWS::CODA::DelegationTransition, "Delegation", required: true

    define_shape_methods
  end

  class AcceptDelegationRenewalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the delegation whose pending renewal to accept.
    member delegation_arn : ::String, "DelegationArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AcceptDelegationRenewalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated delegation.
    member delegation : AWS::CODA::DelegationTransition, "Delegation", required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # An access group. The resource policy of an access group controls which
  # principals can call the IssueGrantContext operation of IAM CODA Access
  # for the capability grants associated with it. To get the resource
  # policy, call GetAccessGroupPolicy.
  class AccessGroupDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the access group.
    member access_group_arn : ::String, "AccessGroupArn", required: true

    # **Required.**
    # The name of the access group.
    member name : ::String, "Name", required: true

    # **Required.**
    # The date and time when the access group was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the access group was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the access group.
    member description : ::String, "Description"

    # The tags attached to the access group.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # An access group as returned by ListAccessGroups. For full detail, call
  # GetAccessGroup.
  class AccessGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the access group.
    member access_group_arn : ::String, "AccessGroupArn", required: true

    # **Required.**
    # The name of the access group.
    member name : ::String, "Name", required: true

    # **Required.**
    # The date and time when the access group was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the access group was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class AssociateCapabilityGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the access group to associate the capability grant with.
    member access_group_arn : ::String, "AccessGroupArn", required: true

    # **Required.**
    # The ARN of the capability grant to associate.
    member capability_grant_arn : ::String, "CapabilityGrantArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateCapabilityGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CancelDelegationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the delegation to cancel.
    member delegation_arn : ::String, "DelegationArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelDelegationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated delegation.
    member delegation : AWS::CODA::DelegationDetail, "Delegation", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delegation="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A permission template that a service provider can delegate to a
  # customer's accounts. A `DELEGATION_AND_ACCESS` capability provisions an
  # IAM role; a `DELEGATION_ONLY` capability does not. A capability cannot
  # be changed after creation.
  class CapabilityDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the capability.
    member capability_arn : ::String, "CapabilityArn", required: true

    # **Required.**
    # The type of owner of the capability.
    member owner_type : (AWS::CODA::OwnerType | ::String), "OwnerType", converter: AWS::CODA::Converters::OwnerType, required: true

    # **Required.**
    # The name of the capability.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the capability.
    member type_ : (AWS::CODA::CapabilityType | ::String), "Type", converter: AWS::CODA::Converters::CapabilityType, required: true

    # **Required.**
    # The date and time when the capability was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the capability was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the capability.
    member description : ::String, "Description"

    # The default name for the IAM role provisioned in linked accounts.
    member default_role_name : ::String, "DefaultRoleName"

    # The ARNs of the Amazon Web Services managed policies attached to the
    # role.
    member managed_policy_arns : ::Array(::String), "ManagedPolicyArns"

    # The inline IAM policy template of a `DELEGATION_AND_ACCESS`
    # capability. String values can use `{{AccountId}}`, which resolves to
    # the account that each role is created in, and `{{params.}}`, where ``
    # is a parameter declared in `ParameterDefinitions`.
    member policy_document : ::String, "PolicyDocument"

    # The parameters that the capability accepts.
    member parameter_definitions : ::Array(AWS::CODA::CapabilityParameterDefinition), "ParameterDefinitions"

    # The tags attached to the capability.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A capability grant for one capability of an accepted delegation in one
  # linked account. A `DELEGATION_AND_ACCESS` grant has an IAM role in the
  # linked account; a `DELEGATION_ONLY` grant is an entitlement with no
  # role.
  class CapabilityGrantDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the grant.
    member capability_grant_arn : ::String, "CapabilityGrantArn", required: true

    # **Required.**
    # The ARN of the delegation that the grant belongs to.
    member delegation_arn : ::String, "DelegationArn", required: true

    # **Required.**
    # The ARN of the capability that the grant was issued against.
    member capability_arn : ::String, "CapabilityArn", required: true

    # **Required.**
    # The ARN of the linked account that the grant is for. For a
    # `DELEGATION_AND_ACCESS` grant, the grant's IAM role is in this
    # account.
    member linked_account_arn : ::String, "LinkedAccountArn", required: true

    # **Required.**
    # The type of the grant.
    member type_ : (AWS::CODA::GrantType | ::String), "Type", converter: AWS::CODA::Converters::GrantType, required: true

    # **Required.**
    # The status of the grant.
    member status : (AWS::CODA::GrantStatus | ::String), "Status", converter: AWS::CODA::Converters::GrantStatus, required: true

    # **Required.**
    # The date and time when the grant was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the grant was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ARN of the IAM role provisioned for the grant. This member is
    # present only for `DELEGATION_AND_ACCESS` grants.
    member role_arn : ::String, "RoleArn"

    # The parameter values of the grant, as supplied on its delegation.
    member parameters : ::Array(AWS::CODA::ParameterValue), "Parameters"

    # The tags attached to the grant.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " capability_grant_arn="
      @capability_grant_arn.inspect(io)
      io << ", delegation_arn="
      @delegation_arn.inspect(io)
      io << ", capability_arn="
      @capability_arn.inspect(io)
      io << ", linked_account_arn="
      @linked_account_arn.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # A capability grant as returned by ListCapabilityGrants. For full detail,
  # call GetCapabilityGrant.
  class CapabilityGrantSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the grant.
    member capability_grant_arn : ::String, "CapabilityGrantArn", required: true

    # **Required.**
    # The ARN of the delegation that the grant belongs to.
    member delegation_arn : ::String, "DelegationArn", required: true

    # **Required.**
    # The ARN of the capability that the grant was issued against.
    member capability_arn : ::String, "CapabilityArn", required: true

    # **Required.**
    # The ARN of the linked account that the grant is for. For a
    # `DELEGATION_AND_ACCESS` grant, the grant's IAM role is in this
    # account.
    member linked_account_arn : ::String, "LinkedAccountArn", required: true

    # **Required.**
    # The type of the grant.
    member type_ : (AWS::CODA::GrantType | ::String), "Type", converter: AWS::CODA::Converters::GrantType, required: true

    # **Required.**
    # The status of the grant.
    member status : (AWS::CODA::GrantStatus | ::String), "Status", converter: AWS::CODA::Converters::GrantStatus, required: true

    # **Required.**
    # The date and time when the grant was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the grant was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A parameter that a capability accepts when it is delegated.
  class CapabilityParameterDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter.
    member name : ::String, "Name", required: true

    # **Required.**
    # The data type of the parameter's value.
    member type_ : (AWS::CODA::ParameterType | ::String), "Type", converter: AWS::CODA::Converters::ParameterType, required: true

    # **Required.**
    # A description of the parameter.
    member description : ::String, "Description", required: true

    # **Required.**
    # Specifies whether a value for the parameter is required.
    member is_required : ::Bool, "IsRequired", required: true

    # **Required.**
    # The source of the parameter's value.
    member source : (AWS::CODA::ParameterSource | ::String), "Source", converter: AWS::CODA::Converters::ParameterSource, required: true

    define_shape_methods
  end

  # A capability as returned by ListCapabilities. For full detail, call
  # GetCapability.
  class CapabilitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the capability.
    member capability_arn : ::String, "CapabilityArn", required: true

    # **Required.**
    # The type of owner of the capability.
    member owner_type : (AWS::CODA::OwnerType | ::String), "OwnerType", converter: AWS::CODA::Converters::OwnerType, required: true

    # **Required.**
    # The name of the capability.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the capability.
    member type_ : (AWS::CODA::CapabilityType | ::String), "Type", converter: AWS::CODA::Converters::CapabilityType, required: true

    # **Required.**
    # The date and time when the capability was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the capability was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the capability.
    member description : ::String, "Description"

    # The default name for the IAM role provisioned in linked accounts.
    member default_role_name : ::String, "DefaultRoleName"

    define_shape_methods
  end

  # The type of a capability: `DELEGATION_AND_ACCESS`, which provisions an
  # IAM role, or `DELEGATION_ONLY`, which does not.
  ::AWS::Core.define_aws_enum(::AWS::CODA::CapabilityType, CapabilityType,
    {DelegationAndAccess, "DELEGATION_AND_ACCESS", "The capability provisions an IAM role in each linked account."},
    {DelegationOnly, "DELEGATION_ONLY", "The capability provisions no IAM role, and no grant context is issued for\nits grants."},
  )

  # A list filter condition on the type of a capability.
  class CapabilityTypeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The comparison applied to `Value`.
    member comparison : (AWS::CODA::FilterComparison | ::String), "Comparison", converter: AWS::CODA::Converters::FilterComparison, required: true

    # The type to compare with. If the condition has no value, the request
    # fails.
    member value : (AWS::CODA::CapabilityType | ::String), "Value", converter: AWS::CODA::Converters::CapabilityType

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    # The ARN of the resource that is in conflict. This member is present
    # only when the error identifies a resource.
    member resource_id : ::String, "ResourceId"

    # The type of the resource that is in conflict. This member is present
    # only when the error identifies a resource.
    member resource_type : (AWS::CODA::ResourceType | ::String), "ResourceType", converter: AWS::CODA::Converters::ResourceType

    define_shape_methods
  end

  # The request was rejected because it conflicts with the current state of
  # the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateAccessGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the access group. Names do not have to be unique.
    member name : ::String, "Name", required: true

    # A description of the access group.
    member description : ::String, "Description"

    # The tags to attach to the access group.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created access group.
    member access_group : AWS::CODA::AccessGroupDetail, "AccessGroup", required: true

    define_shape_methods
  end

  class CreateCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the capability. Names do not have to be unique.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the capability. A `DELEGATION_AND_ACCESS` capability must
    # specify `ManagedPolicyArns`, `PolicyDocument`, or both. A
    # `DELEGATION_ONLY` capability cannot specify `DefaultRoleName`,
    # `ManagedPolicyArns`, or `PolicyDocument`.
    member type_ : (AWS::CODA::CapabilityType | ::String), "Type", converter: AWS::CODA::Converters::CapabilityType, required: true

    # A description of the capability. In a delegation that includes the
    # capability, it is returned only to the service provider that created
    # the delegation.
    member description : ::String, "Description"

    # The default name for the IAM role provisioned in linked accounts.
    member default_role_name : ::String, "DefaultRoleName"

    # The ARNs of the Amazon Web Services managed policies to attach to the
    # role. Each ARN must identify an existing Amazon Web Services managed
    # policy.
    member managed_policy_arns : ::Array(::String), "ManagedPolicyArns"

    # The inline IAM policy template of the capability. String values can
    # use `{{AccountId}}`, which resolves to the account that each role is
    # created in, and `{{params.}}`, where `` is a parameter declared in
    # `ParameterDefinitions`. If the template contains any other `{{...}}`
    # text, the request fails. With its variables resolved, the document
    # must be a valid IAM identity-based policy of at most 10,240
    # characters, not counting white space.
    member policy_document : ::String, "PolicyDocument"

    # The parameters that the capability accepts.
    member parameter_definitions : ::Array(AWS::CODA::CapabilityParameterDefinition), "ParameterDefinitions"

    # The tags to attach to the capability.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created capability.
    member capability : AWS::CODA::CapabilityDetail, "Capability", required: true

    define_shape_methods
  end

  class CreateDelegationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the package to delegate. You must own the package.
    member package_arn : ::String, "PackageArn", required: true

    # **Required.**
    # The ARN of the access group that capability grants are associated with
    # when the delegation is accepted. You must own the access group.
    member default_access_group_arn : ::String, "DefaultAccessGroupArn", required: true

    # **Required.**
    # The customer target: a single account, an entire organization, or
    # specific organizational units (OUs). The target account, or the
    # management account of the target organization, cannot be your account.
    member target : AWS::CODA::DelegationTarget::Type, "Target", converter: AWS::CODA::DelegationTarget, required: true

    # A label that you assign to the delegation's target, such as the
    # customer's name. It cannot be changed after creation.
    member target_name : ::String, "TargetName"

    # **Required.**
    # The date and time when the delegation and its grants expire. The value
    # must be at least 8 days after the request and no later than 23:59:59
    # UTC on the date 3 calendar years after the UTC date of the request
    # (February 28 for a request on February 29). Both bounds are inclusive.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the delegation. It is returned only to you, the
    # service provider that created the delegation, and cannot be changed
    # after creation.
    member description : ::String, "Description"

    # Per-capability inputs for the package's capabilities, one entry per
    # capability, keyed by capability ARN. An entry can set parameter values
    # and a `RoleName` to use for the capability in place of its
    # `DefaultRoleName`. An entry that sets neither has no effect.
    member capability_parameters : ::Array(AWS::CODA::DelegationCapabilityParameter), "CapabilityParameters"

    # The tags to apply to the IAM roles provisioned in linked accounts. Tag
    # keys cannot begin with `aws:` or `coda:`.
    member role_tags : ::Hash(::String, ::String), "RoleTags"

    # The tags to attach to the delegation.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", package_arn="
      @package_arn.inspect(io)
      io << ", default_access_group_arn="
      @default_access_group_arn.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", target_name="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", capability_parameters="
      io << "[REDACTED]"
      io << ", role_tags="
      @role_tags.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateDelegationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created delegation.
    member delegation : AWS::CODA::DelegationDetail, "Delegation", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delegation="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateDelegationRenewalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the delegation to renew.
    member delegation_arn : ::String, "DelegationArn", required: true

    # **Required.**
    # The proposed expiration date and time. The value must be in the
    # future, after the delegation's current `ExpiresAt`, and no later than
    # 23:59:59 UTC (inclusive) on the date 3 calendar years after the UTC
    # date of the request (February 28 for a request on February 29).
    member proposed_expires_at : ::Time, "ProposedExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDelegationRenewalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated delegation.
    member delegation : AWS::CODA::DelegationDetail, "Delegation", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delegation="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the package. Names do not have to be unique.
    member name : ::String, "Name", required: true

    # **Required.**
    # The ARNs of the capabilities to bundle.
    member capability_arns : ::Array(::String), "CapabilityArns", required: true

    # A description of the package.
    member description : ::String, "Description"

    # The tags to attach to the package.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created package.
    member package : AWS::CODA::PackageDetail, "Package", required: true

    define_shape_methods
  end

  # An acknowledgment that the customer makes when accepting a delegation.
  ::AWS::Core.define_aws_enum(::AWS::CODA::DelegationAcknowledgment, DelegationAcknowledgment,
    {PolicyAndScopeReviewed, "POLICY_AND_SCOPE_REVIEWED", "The customer acknowledges that they have reviewed the delegation and its\nIAM roles, including the underlying policies, understand the access that\nthe delegation's capability grants provide in the linked accounts, and are\nresponsible for all actions taken under the delegation using that access."},
  )

  # The permissions that a delegation provisions for one capability.
  class DelegationCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the capability.
    member capability_arn : ::String, "CapabilityArn", required: true

    # The name of the capability as it was when the delegation was created.
    member capability_name : ::String, "CapabilityName"

    # A description of the capability as it was when the delegation was
    # created. It is returned only to the service provider that created the
    # delegation.
    member description : ::String, "Description"

    # The type of capability grant that the capability provisions.
    member grant_type : (AWS::CODA::GrantType | ::String), "GrantType", converter: AWS::CODA::Converters::GrantType

    # The name of the IAM role provisioned in each linked account for the
    # capability. This member is present only when the capability provisions
    # an IAM role and a role name is set.
    member role_name : ::String, "RoleName"

    # The parameter values supplied for the capability on the delegation.
    member parameters : ::Array(AWS::CODA::ParameterValue), "Parameters"

    # The ARNs of the Amazon Web Services managed policies attached to the
    # role.
    member managed_policy_arns : ::Array(::String), "ManagedPolicyArns"

    # The inline IAM policy template of the capability as it was when the
    # delegation was created. Variables are not substituted.
    member policy_document : ::String, "PolicyDocument"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " capability_arn="
      @capability_arn.inspect(io)
      io << ", capability_name="
      @capability_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", grant_type="
      @grant_type.inspect(io)
      io << ", role_name="
      @role_name.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", managed_policy_arns="
      @managed_policy_arns.inspect(io)
      io << ", policy_document="
      @policy_document.inspect(io)
      io << ">"
    end
  end

  # Per-capability inputs for one capability in a delegation: parameter
  # values and an IAM role name. On AcceptDelegation, an entry must set a
  # member other than `CapabilityArn`. On CreateDelegation, an entry that
  # sets no other member has no effect.
  class DelegationCapabilityParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the capability that the entry applies to.
    member capability_arn : ::String, "CapabilityArn", required: true

    # Values for the capability's parameters, each naming one of its
    # parameter definitions. You can set this member only on
    # CreateDelegation, and the values cannot be changed after creation.
    member parameters : ::Array(AWS::CODA::ParameterValue), "Parameters"

    # The name of the IAM role to provision in linked accounts for the
    # capability. On CreateDelegation, the name replaces the capability's
    # `DefaultRoleName`. On AcceptDelegation, it replaces the name set on
    # CreateDelegation.
    member role_name : ::String, "RoleName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " capability_arn="
      @capability_arn.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", role_name="
      @role_name.inspect(io)
      io << ">"
    end
  end

  # A service provider's offer to provision one or more capabilities in a
  # customer account, or in an organization or organizational units (OUs) in
  # Organizations.
  #
  # A delegation in `REJECTED`, `CANCELLED`, `REQUEST_EXPIRED`, `EXPIRED`,
  # or `REVOKED` status continues to appear in ListDelegations results.
  class DelegationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the delegation.
    member delegation_arn : ::String, "DelegationArn", required: true

    # **Required.**
    # The ARN of the delegated package.
    member package_arn : ::String, "PackageArn", required: true

    # **Required.**
    # The account that the delegation is offered to and that accepts it: the
    # target account, or the organization's management account for an
    # organization or organizational unit (OU) target. An OU target does not
    # cover this account. For the full scope, see the delegation's `Target`.
    member target_account_id : ::String, "TargetAccountId", required: true

    # **Required.**
    # The status of the delegation.
    member status : (AWS::CODA::DelegationStatus | ::String), "Status", converter: AWS::CODA::Converters::DelegationStatus, required: true

    # **Required.**
    # The date and time when the delegation and its grants expire.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the delegation was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the delegation was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The target as the delegation was created: a single account, an entire
    # organization, or specific organizational units (OUs).
    member target : AWS::CODA::DelegationTarget::Type, "Target", converter: AWS::CODA::DelegationTarget, required: true

    # The date and time when the delegation was accepted.
    member accepted_at : ::Time, "AcceptedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the delegation was revoked.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the delegation's most recent renewal. `Status` remains
    # `ACCEPTED` throughout a renewal.
    member renewal_status : (AWS::CODA::RenewalStatus | ::String), "RenewalStatus", converter: AWS::CODA::Converters::RenewalStatus

    # The expiration date and time that the service provider most recently
    # proposed in a renewal. The proposal is pending only while
    # `RenewalStatus` is `PENDING_RENEWAL`. After a rejection, this member
    # keeps the rejected value. After an acceptance, this member is removed
    # and `ExpiresAt` has the accepted value.
    member proposed_expires_at : ::Time, "ProposedExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the access group that capability grants are associated with
    # when the delegation is accepted. This member is returned only to the
    # service provider that created the delegation.
    member default_access_group_arn : ::String, "DefaultAccessGroupArn"

    # A description of the delegation, set by the service provider. It is
    # returned only to the service provider that created the delegation and
    # cannot be changed after creation.
    member description : ::String, "Description"

    # A label that the service provider assigns to the delegation's target,
    # such as the customer's name. It is returned only to the service
    # provider that created the delegation and cannot be changed after
    # creation.
    member target_name : ::String, "TargetName"

    # The tags attached to the delegation. This member is returned only to
    # the service provider that created the delegation.
    member tags : ::Hash(::String, ::String), "Tags"

    # The tags applied to the IAM roles provisioned in linked accounts.
    member role_tags : ::Hash(::String, ::String), "RoleTags"

    # The acknowledgments that the customer made when accepting the
    # delegation.
    member acceptance_acknowledgments : ::Array((AWS::CODA::DelegationAcknowledgment | ::String)), "AcceptanceAcknowledgments", converter: ::JSON::ArrayConverter(AWS::CODA::Converters::DelegationAcknowledgment)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delegation_arn="
      @delegation_arn.inspect(io)
      io << ", package_arn="
      @package_arn.inspect(io)
      io << ", target_account_id="
      @target_account_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", accepted_at="
      @accepted_at.inspect(io)
      io << ", revoked_at="
      @revoked_at.inspect(io)
      io << ", renewal_status="
      @renewal_status.inspect(io)
      io << ", proposed_expires_at="
      @proposed_expires_at.inspect(io)
      io << ", default_access_group_arn="
      @default_access_group_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", target_name="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", role_tags="
      @role_tags.inspect(io)
      io << ", acceptance_acknowledgments="
      @acceptance_acknowledgments.inspect(io)
      io << ">"
    end
  end

  # The direction of a delegation listing: delegations that you offered, or
  # delegations that target your account.
  ::AWS::Core.define_aws_enum(::AWS::CODA::DelegationDirection, DelegationDirection,
    {Incoming, "INCOMING", "The listing contains delegations that target your account."},
    {Outgoing, "OUTGOING", "The listing contains delegations that you offered."},
  )

  # The lifecycle status of a delegation.
  ::AWS::Core.define_aws_enum(::AWS::CODA::DelegationStatus, DelegationStatus,
    {Requested, "REQUESTED", "The delegation is offered, and the customer has not accepted or rejected\nit."},
    {Rejected, "REJECTED", "The customer rejected the delegation."},
    {Cancelled, "CANCELLED", "The service provider canceled the delegation before it was accepted."},
    {Accepted, "ACCEPTED", "The customer accepted the delegation, and IAM CODA creates its capability\ngrants. The status remains `ACCEPTED` throughout a renewal."},
    {RequestExpired, "REQUEST_EXPIRED", "The customer did not accept or reject the delegation within 7 days."},
    {Expired, "EXPIRED", "The accepted delegation reached its `ExpiresAt`. Its grants become\n`INACTIVE`."},
    {Revoked, "REVOKED", "The service provider or the customer revoked the delegation. Its grants\nbecome `REVOKED`."},
    {Suspended, "SUSPENDED", "The delegation's target account is suspended or closed. The delegation\nreturns to `ACCEPTED` when the account is reinstated."},
  )

  # A list filter condition on the status of a delegation.
  class DelegationStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The comparison applied to `Value`.
    member comparison : (AWS::CODA::FilterComparison | ::String), "Comparison", converter: AWS::CODA::Converters::FilterComparison, required: true

    # The status to compare with. If the condition has no value, the request
    # fails.
    member value : (AWS::CODA::DelegationStatus | ::String), "Value", converter: AWS::CODA::Converters::DelegationStatus

    define_shape_methods
  end

  # A delegation as returned by ListDelegations. For full detail, call
  # GetDelegation.
  class DelegationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the delegation.
    member delegation_arn : ::String, "DelegationArn", required: true

    # **Required.**
    # The ARN of the delegated package.
    member package_arn : ::String, "PackageArn", required: true

    # **Required.**
    # The account that the delegation is offered to and that accepts it: the
    # target account, or the organization's management account for an
    # organization or organizational unit (OU) target. An OU target does not
    # cover this account. For the full scope, see the delegation's `Target`.
    member target_account_id : ::String, "TargetAccountId", required: true

    # **Required.**
    # The status of the delegation.
    member status : (AWS::CODA::DelegationStatus | ::String), "Status", converter: AWS::CODA::Converters::DelegationStatus, required: true

    # **Required.**
    # The date and time when the delegation and its grants expire.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the delegation was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the delegation was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time when the delegation was accepted.
    member accepted_at : ::Time, "AcceptedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the delegation was revoked.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the delegation's most recent renewal. `Status` remains
    # `ACCEPTED` throughout a renewal.
    member renewal_status : (AWS::CODA::RenewalStatus | ::String), "RenewalStatus", converter: AWS::CODA::Converters::RenewalStatus

    # A description of the delegation, set by the service provider. It is
    # returned only to the service provider that created the delegation and
    # cannot be changed after creation.
    member description : ::String, "Description"

    # A label that the service provider assigns to the delegation's target,
    # such as the customer's name. It is returned only to the service
    # provider that created the delegation and cannot be changed after
    # creation.
    member target_name : ::String, "TargetName"

    # The tags attached to the delegation. This member is returned only to
    # the service provider that created the delegation.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delegation_arn="
      @delegation_arn.inspect(io)
      io << ", package_arn="
      @package_arn.inspect(io)
      io << ", target_account_id="
      @target_account_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", accepted_at="
      @accepted_at.inspect(io)
      io << ", revoked_at="
      @revoked_at.inspect(io)
      io << ", renewal_status="
      @renewal_status.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", target_name="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The customer target of a delegation: a single account, an entire
  # organization in Organizations, or specific organizational units (OUs)
  # within an organization.
  module DelegationTarget
    module Readers
      define_variant_readers(
        {as_account, Variants::Account, ::String},
        {as_organization, Variants::Organization, AWS::CODA::OrganizationTarget},
        {as_organizational_units, Variants::OrganizationalUnits, AWS::CODA::OrganizationalUnitsTarget},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A single customer account.
      class Account
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_account, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An entire customer organization.
      class Organization
        getter value : AWS::CODA::OrganizationTarget

        def initialize(@value : AWS::CODA::OrganizationTarget)
        end

        include Readers
        override_variant_reader(as_organization, AWS::CODA::OrganizationTarget)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CODA::OrganizationTarget.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specific organizational units (OUs) within a customer organization.
      class OrganizationalUnits
        getter value : AWS::CODA::OrganizationalUnitsTarget

        def initialize(@value : AWS::CODA::OrganizationalUnitsTarget)
        end

        include Readers
        override_variant_reader(as_organizational_units, AWS::CODA::OrganizationalUnitsTarget)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CODA::OrganizationalUnitsTarget.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Account | Variants::Organization | Variants::OrganizationalUnits | Unknown

    define_variant_factories(
      {account, Account, ::String},
      {organization, Organization, AWS::CODA::OrganizationTarget},
      {organizational_units, OrganizationalUnits, AWS::CODA::OrganizationalUnitsTarget},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "Account"             then Variants::Account.new(pull)
                 when "Organization"        then Variants::Organization.new(pull)
                 when "OrganizationalUnits" then Variants::OrganizationalUnits.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DelegationTarget",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DelegationTarget",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Account             then "Account"
              in Variants::Organization        then "Organization"
              in Variants::OrganizationalUnits then "OrganizationalUnits"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CODA::DelegationTarget::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CODA::DelegationTarget.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CODA::DelegationTarget.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CODA::DelegationTarget.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CODA::DelegationTarget.to_json(__v, json) } }
        end
      end
    end
  end

  # A delegation as returned by the operations that accept, reject, or
  # revoke it, and by the operations that accept or reject its renewal. For
  # full detail, call GetDelegation.
  class DelegationTransition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the delegation.
    member delegation_arn : ::String, "DelegationArn", required: true

    # **Required.**
    # The ARN of the delegated package.
    member package_arn : ::String, "PackageArn", required: true

    # **Required.**
    # The account that the delegation is offered to and that accepts it: the
    # target account, or the organization's management account for an
    # organization or organizational unit (OU) target. An OU target does not
    # cover this account. For the full scope, see the delegation's `Target`.
    member target_account_id : ::String, "TargetAccountId", required: true

    # **Required.**
    # The status of the delegation.
    member status : (AWS::CODA::DelegationStatus | ::String), "Status", converter: AWS::CODA::Converters::DelegationStatus, required: true

    # **Required.**
    # The date and time when the delegation and its grants expire.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the delegation was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the delegation was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The target as the delegation was created: a single account, an entire
    # organization, or specific organizational units (OUs).
    member target : AWS::CODA::DelegationTarget::Type, "Target", converter: AWS::CODA::DelegationTarget, required: true

    # The date and time when the delegation was accepted.
    member accepted_at : ::Time, "AcceptedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the delegation was revoked.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the delegation's most recent renewal. `Status` remains
    # `ACCEPTED` throughout a renewal.
    member renewal_status : (AWS::CODA::RenewalStatus | ::String), "RenewalStatus", converter: AWS::CODA::Converters::RenewalStatus

    # The acknowledgments that the customer made when accepting the
    # delegation.
    member acceptance_acknowledgments : ::Array((AWS::CODA::DelegationAcknowledgment | ::String)), "AcceptanceAcknowledgments", converter: ::JSON::ArrayConverter(AWS::CODA::Converters::DelegationAcknowledgment)

    define_shape_methods
  end

  class DeleteAccessGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the access group to delete.
    member access_group_arn : ::String, "AccessGroupArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAccessGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the capability to delete.
    member capability_arn : ::String, "CapabilityArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the package to delete.
    member package_arn : ::String, "PackageArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeletePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateCapabilityGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the access group to disassociate the capability grant from.
    member access_group_arn : ::String, "AccessGroupArn", required: true

    # **Required.**
    # The ARN of the capability grant to disassociate.
    member capability_grant_arn : ::String, "CapabilityGrantArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateCapabilityGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The comparison that a list filter applies between its value and the
  # attribute that it filters on. Each filter states the comparisons that it
  # accepts. If a condition uses any other comparison, the request fails.
  ::AWS::Core.define_aws_enum(::AWS::CODA::FilterComparison, FilterComparison,
    {Equals, "EQUALS", "The attribute equals the value."},
    {Contains, "CONTAINS", "The attribute contains the value as a case-sensitive substring."},
  )

  class GetAccessGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the access group to return.
    member access_group_arn : ::String, "AccessGroupArn", required: true

    define_shape_methods
  end

  class GetAccessGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access group.
    member access_group : AWS::CODA::AccessGroupDetail, "AccessGroup", required: true

    define_shape_methods
  end

  class GetAccessGroupPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the access group whose resource policy to return.
    member access_group_arn : ::String, "AccessGroupArn", required: true

    define_shape_methods
  end

  class GetAccessGroupPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource policy of the access group.
    member policy_document : ::String, "PolicyDocument", required: true

    define_shape_methods
  end

  class GetCapabilityGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the capability grant to return.
    member capability_grant_arn : ::String, "CapabilityGrantArn", required: true

    define_shape_methods
  end

  class GetCapabilityGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The capability grant.
    member capability_grant : AWS::CODA::CapabilityGrantDetail, "CapabilityGrant", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " capability_grant="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the capability to return.
    member capability_arn : ::String, "CapabilityArn", required: true

    define_shape_methods
  end

  class GetCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The capability.
    member capability : AWS::CODA::CapabilityDetail, "Capability", required: true

    define_shape_methods
  end

  class GetDelegationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the delegation to return.
    member delegation_arn : ::String, "DelegationArn", required: true

    define_shape_methods
  end

  class GetDelegationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The delegation.
    member delegation : AWS::CODA::DelegationDetail, "Delegation", required: true

    # The permissions that each capability of the delegation provisions.
    member capabilities : ::Array(AWS::CODA::DelegationCapability), "Capabilities"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delegation="
      io << "[REDACTED]"
      io << ", capabilities="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetLinkedAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the linked account to return.
    member linked_account_arn : ::String, "LinkedAccountArn", required: true

    define_shape_methods
  end

  class GetLinkedAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The linked account.
    member linked_account : AWS::CODA::LinkedAccountDetail, "LinkedAccount", required: true

    define_shape_methods
  end

  class GetPackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the package to return.
    member package_arn : ::String, "PackageArn", required: true

    define_shape_methods
  end

  class GetPackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The package.
    member package : AWS::CODA::PackageDetail, "Package", required: true

    define_shape_methods
  end

  class GetSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The settings of the account. This member is present only when the
    # account has settings.
    member settings : AWS::CODA::SettingsDetail, "Settings"

    define_shape_methods
  end

  # The lifecycle status of a capability grant. A capability grant is
  # created in `ACTIVE` or `FAILED` status after provisioning for its linked
  # account completes. Until then, the grant is not returned.
  ::AWS::Core.define_aws_enum(::AWS::CODA::GrantStatus, GrantStatus,
    {Active, "ACTIVE", "The grant can be used. A grant context is issued only for an `ACTIVE`\ngrant."},
    {Failed, "FAILED", "The grant could not be activated because the IAM roles of its delegation\ncould not be created or are not usable in the linked account."},
    {Inactive, "INACTIVE", "The grant ended because its delegation expired or its account is no longer\ncovered by the delegation."},
    {Revoked, "REVOKED", "The grant ended because its delegation was revoked."},
    {Suspended, "SUSPENDED", "The grant cannot be used because its linked account, or its delegation's\ntarget account, is suspended or closed. The grant leaves `SUSPENDED` when\nthe account is reinstated."},
  )

  # A list filter condition on the status of a capability grant.
  class GrantStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The comparison applied to `Value`.
    member comparison : (AWS::CODA::FilterComparison | ::String), "Comparison", converter: AWS::CODA::Converters::FilterComparison, required: true

    # The status to compare with. If the condition has no value, the request
    # fails.
    member value : (AWS::CODA::GrantStatus | ::String), "Value", converter: AWS::CODA::Converters::GrantStatus

    define_shape_methods
  end

  # The type of a capability grant.
  ::AWS::Core.define_aws_enum(::AWS::CODA::GrantType, GrantType,
    {DelegationAndAccess, "DELEGATION_AND_ACCESS", "The grant has an IAM role in the linked account, which you access with a\ngrant context."},
    {DelegationOnly, "DELEGATION_ONLY", "The grant has no IAM role, and no grant context is issued for it."},
  )

  # A list filter condition on the type of a capability grant.
  class GrantTypeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The comparison applied to `Value`.
    member comparison : (AWS::CODA::FilterComparison | ::String), "Comparison", converter: AWS::CODA::Converters::FilterComparison, required: true

    # The type to compare with. If the condition has no value, the request
    # fails.
    member value : (AWS::CODA::GrantType | ::String), "Value", converter: AWS::CODA::Converters::GrantType

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because of an unexpected server-side error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # A customer Amazon Web Services account for which the service provider
  # has at least one capability grant. IAM CODA creates the linked account
  # when it first creates a grant for the account and deletes it when the
  # service provider's last grant for the account ends. The display name and
  # tags are set by the service provider; a linked account that is created
  # again later starts without them.
  class LinkedAccountDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the linked account.
    member linked_account_arn : ::String, "LinkedAccountArn", required: true

    # **Required.**
    # The date and time when the linked account was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the linked account was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The display name that the service provider set for the linked account.
    member display_name : ::String, "DisplayName"

    # The tags attached to the linked account.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A linked account as returned by ListLinkedAccounts. For full detail,
  # call GetLinkedAccount.
  class LinkedAccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the linked account.
    member linked_account_arn : ::String, "LinkedAccountArn", required: true

    # **Required.**
    # The date and time when the linked account was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the linked account was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The display name that the service provider set for the linked account.
    member display_name : ::String, "DisplayName"

    define_shape_methods
  end

  class ListAccessGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to return per page. If you do not
    # specify this parameter, the default is 50. A page can contain fewer
    # results, or none, when more are available.
    member max_results : ::Int32, "MaxResults"

    # The pagination token returned by a previous request. Use it with the
    # same request parameters. If the token is expired or not valid, the
    # request fails.
    member next_token : ::String, "NextToken"

    # A filter that returns only access groups whose name contains the
    # specified value (case-sensitive). The value can have up to 256
    # characters. This filter accepts the `CONTAINS` comparison.
    member name : ::Array(AWS::CODA::StringFilter), "Name"

    # A filter that returns only access groups that the specified capability
    # grant is associated with. This filter accepts the `EQUALS` comparison.
    # To list the grants associated with an access group, call
    # ListCapabilityGrants with `AccessGroupArn`.
    member capability_grant_arn : ::Array(AWS::CODA::StringFilter), "CapabilityGrantArn"

    # A filter that returns only access groups that have associated grants
    # for the specified linked account. This filter accepts the `EQUALS`
    # comparison. To list the grants associated with an access group, call
    # ListCapabilityGrants with `AccessGroupArn`.
    member linked_account_arn : ::Array(AWS::CODA::StringFilter), "LinkedAccountArn"

    define_shape_methods
  end

  class ListAccessGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of access groups.
    member access_groups : ::Array(AWS::CODA::AccessGroupSummary), "AccessGroups", required: true

    # The pagination token to pass to the next request. This member is
    # present only when more results are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCapabilitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to return per page. If you do not
    # specify this parameter, the default is 50. A page can contain fewer
    # results, or none, when more are available.
    member max_results : ::Int32, "MaxResults"

    # The pagination token returned by a previous request. Use it with the
    # same request parameters. If the token is expired or not valid, the
    # request fails.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The ownership scope to list. `SERVICE_PROVIDER` lists your
    # capabilities, and `AWS_MANAGED` lists Amazon Web Services managed
    # capabilities.
    member owner_type : (AWS::CODA::OwnerType | ::String), "OwnerType", converter: AWS::CODA::Converters::OwnerType, required: true

    # A filter that returns only capabilities whose name contains the
    # specified value (case-sensitive). The value can have up to 128
    # characters. This filter accepts the `CONTAINS` comparison.
    member name : ::Array(AWS::CODA::StringFilter), "Name"

    # A filter that returns only capabilities of the specified type. This
    # filter accepts the `EQUALS` comparison.
    member type_ : ::Array(AWS::CODA::CapabilityTypeFilter), "Type"

    define_shape_methods
  end

  class ListCapabilitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of capabilities.
    member capabilities : ::Array(AWS::CODA::CapabilitySummary), "Capabilities", required: true

    # The pagination token to pass to the next request. This member is
    # present only when more results are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCapabilityGrantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to return per page. If you do not
    # specify this parameter, the default is 50. A page can contain fewer
    # results, or none, when more are available.
    member max_results : ::Int32, "MaxResults"

    # The pagination token returned by a previous request. Use it with the
    # same request parameters. If the token is expired or not valid, the
    # request fails.
    member next_token : ::String, "NextToken"

    # A filter that returns only grants associated with the specified access
    # group. This filter accepts the `EQUALS` comparison.
    member access_group_arn : ::Array(AWS::CODA::StringFilter), "AccessGroupArn"

    # A filter on the capability of the grants. If you own the grants, only
    # grants for the specified capability are returned. If you are the
    # delegation's target account, you must specify this filter with
    # `DelegationArn`, the capability must be in the delegation, and the
    # grants of all of the delegation's capabilities are returned. This
    # filter accepts the `EQUALS` comparison.
    member capability_arn : ::Array(AWS::CODA::StringFilter), "CapabilityArn"

    # A filter that returns only grants produced by the specified
    # delegation. This filter accepts the `EQUALS` comparison.
    member delegation_arn : ::Array(AWS::CODA::StringFilter), "DelegationArn"

    # A filter that returns only grants for the specified linked account.
    # This filter accepts the `EQUALS` comparison.
    member linked_account_arn : ::Array(AWS::CODA::StringFilter), "LinkedAccountArn"

    # A filter that returns only grants with the specified status. This
    # filter accepts the `EQUALS` comparison.
    member status : ::Array(AWS::CODA::GrantStatusFilter), "Status"

    # A filter that returns only grants of the specified type. This filter
    # accepts the `EQUALS` comparison.
    member type_ : ::Array(AWS::CODA::GrantTypeFilter), "Type"

    define_shape_methods
  end

  class ListCapabilityGrantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of capability grants.
    member capability_grants : ::Array(AWS::CODA::CapabilityGrantSummary), "CapabilityGrants", required: true

    # The pagination token to pass to the next request. This member is
    # present only when more results are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDelegationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to return per page. If you do not
    # specify this parameter, the default is 50. A page can contain fewer
    # results, or none, when more are available.
    member max_results : ::Int32, "MaxResults"

    # The pagination token returned by a previous request. Use it with the
    # same request parameters. If the token is expired or not valid, the
    # request fails.
    member next_token : ::String, "NextToken"

    # The direction of the listing. `OUTGOING` lists delegations that you
    # offered. `INCOMING` lists delegations whose `TargetAccountId` is your
    # account; member accounts of a targeted organization do not see the
    # delegation. If you do not specify this parameter, the default is
    # `OUTGOING`.
    member direction : (AWS::CODA::DelegationDirection | ::String), "Direction", converter: AWS::CODA::Converters::DelegationDirection

    # A filter that returns only delegations with the specified status. This
    # filter accepts the `EQUALS` comparison.
    member status : ::Array(AWS::CODA::DelegationStatusFilter), "Status"

    # A filter that returns only delegations with the specified renewal
    # status. You can combine this filter with `Status`, which remains
    # `ACCEPTED` throughout a renewal. This filter accepts the `EQUALS`
    # comparison.
    member renewal_status : ::Array(AWS::CODA::RenewalStatusFilter), "RenewalStatus"

    # A filter that returns only delegations that target the specified
    # Amazon Web Services account. For a delegation that targets an
    # organization or organizational units (OUs), this is the organization's
    # management account, not a member account. If `Direction` is
    # `INCOMING`, the request fails. This filter accepts the `EQUALS`
    # comparison.
    member target_account_id : ::Array(AWS::CODA::StringFilter), "TargetAccountId"

    define_shape_methods
  end

  class ListDelegationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of delegations.
    member delegations : ::Array(AWS::CODA::DelegationSummary), "Delegations", required: true

    # The pagination token to pass to the next request. This member is
    # present only when more results are available.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delegations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListLinkedAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to return per page. If you do not
    # specify this parameter, the default is 50. A page can contain fewer
    # results, or none, when more are available.
    member max_results : ::Int32, "MaxResults"

    # The pagination token returned by a previous request. Use it with the
    # same request parameters. If the token is expired or not valid, the
    # request fails.
    member next_token : ::String, "NextToken"

    # A filter that returns only linked accounts whose display name contains
    # the specified value (case-sensitive). The value can have up to 256
    # characters. This filter accepts the `CONTAINS` comparison.
    member display_name : ::Array(AWS::CODA::StringFilter), "DisplayName"

    define_shape_methods
  end

  class ListLinkedAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of linked accounts.
    member linked_accounts : ::Array(AWS::CODA::LinkedAccountSummary), "LinkedAccounts", required: true

    # The pagination token to pass to the next request. This member is
    # present only when more results are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to return per page. If you do not
    # specify this parameter, the default is 50. A page can contain fewer
    # results, or none, when more are available.
    member max_results : ::Int32, "MaxResults"

    # The pagination token returned by a previous request. Use it with the
    # same request parameters. If the token is expired or not valid, the
    # request fails.
    member next_token : ::String, "NextToken"

    # A filter that returns only packages whose name contains the specified
    # value (case-sensitive). The value can have up to 256 characters. This
    # filter accepts the `CONTAINS` comparison.
    member name : ::Array(AWS::CODA::StringFilter), "Name"

    define_shape_methods
  end

  class ListPackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of packages.
    member packages : ::Array(AWS::CODA::PackageSummary), "Packages", required: true

    # The pagination token to pass to the next request. This member is
    # present only when more results are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource whose tags to return.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags attached to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # An entire customer organization in Organizations, identified by its
  # management account. The delegation covers every account in the
  # organization, including the organization's management account. Accounts
  # that join the organization later are covered, and accounts that leave it
  # are no longer covered. IAM CODA does not create capability grants for
  # accounts that are suspended or closed.
  class OrganizationTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID of the organization's management account. The
    # delegation can be accepted only from this account.
    member management_account_id : ::String, "ManagementAccountId", required: true

    define_shape_methods
  end

  # Specific organizational units (OUs) within a customer organization in
  # Organizations. The delegation covers every account in the specified OUs
  # and in any OUs nested beneath them. The organization's management
  # account is not covered, even if it belongs to one of those OUs. Accounts
  # that later move into or out of those OUs gain or lose coverage. IAM CODA
  # does not create capability grants for accounts that are suspended or
  # closed.
  class OrganizationalUnitsTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID of the organization's management account. The
    # delegation can be accepted only from this account.
    member management_account_id : ::String, "ManagementAccountId", required: true

    # **Required.**
    # The IDs of the organizational units (OUs) that the delegation targets.
    # Specify at least one, each only once. Every OU must belong to the
    # organization whose management account is `ManagementAccountId`;
    # otherwise, the delegation cannot be accepted.
    member organizational_unit_ids : ::Array(::String), "OrganizationalUnitIds", required: true

    define_shape_methods
  end

  # The type of owner of a capability or package. A package is always owned
  # by a service provider.
  ::AWS::Core.define_aws_enum(::AWS::CODA::OwnerType, OwnerType,
    {ServiceProvider, "SERVICE_PROVIDER", "The resource is owned by a service provider."},
    {AwsManaged, "AWS_MANAGED", "The resource is owned by AWS."},
  )

  # A reusable bundle of capabilities that can be delegated together. A
  # package cannot be changed after creation.
  class PackageDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the package.
    member package_arn : ::String, "PackageArn", required: true

    # **Required.**
    # The type of owner of the package.
    member owner_type : (AWS::CODA::OwnerType | ::String), "OwnerType", converter: AWS::CODA::Converters::OwnerType, required: true

    # **Required.**
    # The name of the package.
    member name : ::String, "Name", required: true

    # **Required.**
    # The ARNs of the capabilities bundled in the package.
    member capability_arns : ::Array(::String), "CapabilityArns", required: true

    # **Required.**
    # The date and time when the package was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the package was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the package.
    member description : ::String, "Description"

    # The tags attached to the package.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A package as returned by ListPackages. For full detail, call GetPackage.
  class PackageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the package.
    member package_arn : ::String, "PackageArn", required: true

    # **Required.**
    # The type of owner of the package.
    member owner_type : (AWS::CODA::OwnerType | ::String), "OwnerType", converter: AWS::CODA::Converters::OwnerType, required: true

    # **Required.**
    # The name of the package.
    member name : ::String, "Name", required: true

    # **Required.**
    # The ARNs of the capabilities bundled in the package.
    member capability_arns : ::Array(::String), "CapabilityArns", required: true

    # **Required.**
    # The date and time when the package was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the package was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the package.
    member description : ::String, "Description"

    define_shape_methods
  end

  # The source of a parameter's value.
  ::AWS::Core.define_aws_enum(::AWS::CODA::ParameterSource, ParameterSource,
    {ServiceProvider, "SERVICE_PROVIDER", "The service provider supplies the value when it creates the delegation."},
  )

  # The data type of a capability parameter value.
  ::AWS::Core.define_aws_enum(::AWS::CODA::ParameterType, ParameterType,
    {String, "STRING", "The value is a string."},
    {Number, "NUMBER", "The value is a number."},
    {Boolean, "BOOLEAN", "The value is `true` or `false`."},
  )

  # A value supplied for a capability parameter.
  class ParameterValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter, which must match one of the capability's
    # parameter definitions.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value of the parameter, which must match the parameter's declared
    # type.
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutAccessGroupPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the access group whose resource policy to set.
    member access_group_arn : ::String, "AccessGroupArn", required: true

    # **Required.**
    # The resource policy to set, in JSON format. Every principal that the
    # policy names must exist. Specify an empty string to reset the access
    # group to its default policy.
    member policy_document : ::String, "PolicyDocument", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutAccessGroupPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RejectDelegationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the delegation to reject.
    member delegation_arn : ::String, "DelegationArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RejectDelegationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated delegation.
    member delegation : AWS::CODA::DelegationTransition, "Delegation", required: true

    define_shape_methods
  end

  class RejectDelegationRenewalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the delegation whose pending renewal to reject.
    member delegation_arn : ::String, "DelegationArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RejectDelegationRenewalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated delegation.
    member delegation : AWS::CODA::DelegationTransition, "Delegation", required: true

    define_shape_methods
  end

  # The renewal status of a delegation, which is independent of its
  # lifecycle status.
  ::AWS::Core.define_aws_enum(::AWS::CODA::RenewalStatus, RenewalStatus,
    {PendingRenewal, "PENDING_RENEWAL", "The service provider proposed a renewal, and the customer has not accepted\nor rejected it. `ProposedExpiresAt` has the proposed expiration."},
    {Renewed, "RENEWED", "The customer accepted the renewal. The delegation's `ExpiresAt` has the\nnew expiration."},
    {RenewalRejected, "RENEWAL_REJECTED", "The customer rejected the renewal. The delegation keeps its `ExpiresAt`."},
    {RenewalRequestExpired, "RENEWAL_REQUEST_EXPIRED", "The delegation expired or was revoked while the renewal was pending."},
  )

  # A list filter condition on the renewal status of a delegation.
  class RenewalStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The comparison applied to `Value`.
    member comparison : (AWS::CODA::FilterComparison | ::String), "Comparison", converter: AWS::CODA::Converters::FilterComparison, required: true

    # The renewal status to compare with. If the condition has no value, the
    # request fails.
    member value : (AWS::CODA::RenewalStatus | ::String), "Value", converter: AWS::CODA::Converters::RenewalStatus

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    # The ARN of the resource that was not found. This member is present
    # only when the error identifies a resource.
    member resource_id : ::String, "ResourceId"

    # The type of the resource that was not found.
    member resource_type : (AWS::CODA::ResourceType | ::String), "ResourceType", converter: AWS::CODA::Converters::ResourceType

    define_shape_methods
  end

  # The request was rejected because it referenced a resource that does not
  # exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The type of a resource that an error refers to.
  ::AWS::Core.define_aws_enum(::AWS::CODA::ResourceType, ResourceType,
    {AccessGroup, "ACCESS_GROUP", "The resource is an access group."},
    {Capability, "CAPABILITY", "The resource is a capability."},
    {CapabilityGrant, "CAPABILITY_GRANT", "The resource is a capability grant."},
    {CapabilityGrantAssociation, "CAPABILITY_GRANT_ASSOCIATION", "The resource is the association of a capability grant with an access\ngroup. An association has no ARN, so the error has no `ResourceId`."},
    {Delegation, "DELEGATION", "The resource is a delegation."},
    {LinkedAccount, "LINKED_ACCOUNT", "The resource is a linked account."},
    {Package, "PACKAGE", "The resource is a package."},
  )

  class RevokeDelegationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the delegation to revoke.
    member delegation_arn : ::String, "DelegationArn", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RevokeDelegationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated delegation.
    member delegation : AWS::CODA::DelegationTransition, "Delegation", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    # The Service Quotas quota code of the quota that was exceeded.
    member quota_code : ::String, "QuotaCode"

    # The service code of the quota.
    member service_code : ::String, "ServiceCode"

    # The type of the resource that the quota limits.
    member resource_type : (AWS::CODA::ResourceType | ::String), "ResourceType", converter: AWS::CODA::Converters::ResourceType

    define_shape_methods
  end

  # The request was rejected because it would exceed a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Maps operator attributes to value expressions. IAM CODA uses the mapping
  # to set the operator context keys of each grant context that the
  # IssueGrantContext operation of IAM CODA Access returns:
  # `aws:CodaOperator`, `aws:CodaOperatorEntity`,
  # `aws:CodaOperatorDepartment`, and `aws:CodaOperatorTeam`. You can use
  # these keys in IAM policy conditions. They are not session tags, and they
  # are not present in sessions that a capability provider obtains through
  # IAM CODA Capability. If `Operator` or `OperatorEntity` cannot be
  # resolved, that operation fails with `ValidationException`. If a resolved
  # value is longer than 256 characters or contains characters that are not
  # allowed, it fails with `AccessDeniedException`.
  class SessionContextMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value expression for the operator entity, which sets
    # `aws:CodaOperatorEntity`.
    member operator_entity : ::String, "OperatorEntity", required: true

    # **Required.**
    # The value expression for the operator, which sets `aws:CodaOperator`.
    member operator : ::String, "Operator", required: true

    # The value expression for the operator department, which sets
    # `aws:CodaOperatorDepartment`.
    member operator_department : ::String, "OperatorDepartment"

    # The value expression for the operator team, which sets
    # `aws:CodaOperatorTeam`.
    member operator_team : ::String, "OperatorTeam"

    define_shape_methods
  end

  # The settings of a service provider account.
  class SettingsDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session context mapping of the account.
    member session_context_mapping : AWS::CODA::SessionContextMapping, "SessionContextMapping", required: true

    # **Required.**
    # The date and time when the settings were created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the settings were last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A list filter condition on a text attribute, such as a name, an ARN, or
  # an account ID.
  class StringFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The comparison applied to `Value`.
    member comparison : (AWS::CODA::FilterComparison | ::String), "Comparison", converter: AWS::CODA::Converters::FilterComparison, required: true

    # The value to compare with the attribute. If the condition has no
    # value, the request fails.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the resource to tag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags to add. A resource can have up to 50 tags.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because of throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the resource to untag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccessGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the access group to update.
    member access_group_arn : ::String, "AccessGroupArn", required: true

    # The new name of the access group. If you do not specify this
    # parameter, the name does not change.
    member name : ::String, "Name"

    # The new description of the access group. If you do not specify this
    # parameter, the description does not change. Specify an empty string to
    # remove the description.
    member description : ::String, "Description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAccessGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated access group.
    member access_group : AWS::CODA::AccessGroupDetail, "AccessGroup", required: true

    define_shape_methods
  end

  class UpdateLinkedAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The ARN of the linked account to update.
    member linked_account_arn : ::String, "LinkedAccountArn", required: true

    # The new display name of the linked account. If you do not specify this
    # parameter, the display name does not change. Specify an empty string
    # to remove the display name.
    member display_name : ::String, "DisplayName"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateLinkedAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated linked account.
    member linked_account : AWS::CODA::LinkedAccountDetail, "LinkedAccount", required: true

    define_shape_methods
  end

  class UpdateSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The new session context mapping.
    member session_context_mapping : AWS::CODA::SessionContextMapping, "SessionContextMapping", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated settings.
    member settings : AWS::CODA::SettingsDetail, "Settings", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because the input is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
