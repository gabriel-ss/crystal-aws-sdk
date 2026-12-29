require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IAMToolbox
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The caller does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # An entity that a policy is attached to, identified by its ARN.
  class AttachedTo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the entity that the policy is attached to. The ARN format
    # depends on the policy type:
    #
    # - For identity, session, and permissions boundary policies, this is
    #   the principal ARN (for example, an IAM role or user ARN).
    # - For resource-based policies, this is the resource ARN.
    # - For organization control policies (SCPs and RCPs), this is the AWS
    #   Organizations ARN of the account, organizational unit, or root.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # Represents one authorization requirement considered during an evaluation
  # and its result.
  class Check
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of requirement that the check evaluates. Valid values:
    #
    # - `SERVICE_CONTROL_POLICY` - The service control policies (SCPs)
    #   attached to one organization target, such as a root, organizational
    #   unit, or account, that apply to the principal.
    # - `RESOURCE_CONTROL_POLICY` - The resource control policies (RCPs)
    #   attached to one organization target that apply to the resource.
    # - `VPC_ENDPOINT` - The VPC endpoint policy for the endpoint through
    #   which the request passes.
    # - `RESOURCE` - The resource owner's resource-based policies, when the
    #   owner must allow the request separately, such as a cross-account
    #   request or a request to an AWS KMS key.
    # - `PRINCIPAL` - The principal's identity-based policies attached to
    #   the IAM user or role.
    # - `PERMISSIONS_BOUNDARY` - The permissions boundary on the IAM user or
    #   role.
    # - `SESSION` - The role session that made the request, decided by its
    #   session policies.
    member check_type : (AWS::IAMToolbox::CheckType | ::String), "checkType", converter: AWS::IAMToolbox::Converters::CheckType, required: true

    # **Required.**
    # The result of evaluating this requirement. Valid values:
    #
    # - `ALLOW` - A statement that applies to this check allows the request.
    # - `EXPLICIT_DENY` - A deny statement that applies to this check
    #   matches.
    # - `IMPLICIT_DENY` - The check required an allow and nothing that
    #   applies to it allows the request.
    # - `NO_IMPACT` - No statement in this check matched, and no allow was
    #   needed because another path allowed the request.
    member evaluated_effect : (AWS::IAMToolbox::CheckEffect | ::String), "evaluatedEffect", converter: AWS::IAMToolbox::Converters::CheckEffect, required: true

    # The ARN that distinguishes this check from other checks of the same
    # type. This value is absent when the check type alone identifies the
    # check. For SCP and RCP checks, this is the AWS Organizations ARN of
    # the root, organizational unit, or account that the evaluated policies
    # are attached to.
    member target_arn : ::String, "targetArn"

    # The policy types used to satisfy this check, plus the type of every
    # policy with a statement that matched in it. `matchedPolicies` lists
    # matching policies in the top-level `policies` list.
    member relevant_policy_types : ::Array((AWS::IAMToolbox::PolicyType | ::String)), "relevantPolicyTypes", converter: ::JSON::ArrayConverter(AWS::IAMToolbox::Converters::PolicyType)

    # The policies with statements that matched for this check. For
    # `GetRequestAuthorizationDetails`, each URI corresponds to an entry in
    # the top-level `policies` list. For `TestRequestAuthorizationPolicies`,
    # each URI identifies a replacement or captured policy used for the
    # test. The check's result accounts for every evaluated policy, but this
    # list includes only policies with matching statements. It can be empty
    # even when the result is `ALLOW`.
    member matched_policies : ::Array(AWS::IAMToolbox::MatchedPolicy), "matchedPolicies"

    define_shape_methods
  end

  # Whether the check allowed the request, denied it explicitly or
  # implicitly, or did not affect the outcome.
  ::AWS::Core.define_aws_enum(::AWS::IAMToolbox::CheckEffect, CheckEffect,
    {Allow, "ALLOW", ""},
    {NoImpact, "NO_IMPACT", ""},
    {ImplicitDeny, "IMPLICIT_DENY", ""},
    {ExplicitDeny, "EXPLICIT_DENY", ""},
  )

  # The authorization requirement that a check evaluates, such as SCPs at
  # one organization target, principal permissions, or the session.
  ::AWS::Core.define_aws_enum(::AWS::IAMToolbox::CheckType, CheckType,
    {ServiceControlPolicy, "SERVICE_CONTROL_POLICY", ""},
    {ResourceControlPolicy, "RESOURCE_CONTROL_POLICY", ""},
    {VpcEndpoint, "VPC_ENDPOINT", ""},
    {Resource, "RESOURCE", ""},
    {Principal, "PRINCIPAL", ""},
    {PermissionsBoundary, "PERMISSIONS_BOUNDARY", ""},
    {Session, "SESSION", ""},
  )

  # The result of a policy evaluation.
  ::AWS::Core.define_aws_enum(::AWS::IAMToolbox::EvaluatedEffect, EvaluatedEffect,
    {Allow, "ALLOW", ""},
    {ExplicitDeny, "EXPLICIT_DENY", ""},
    {ImplicitDeny, "IMPLICIT_DENY", ""},
  )

  # Represents an individual evaluation for a single action and resource
  # pair. This includes the context, the resulting effect, and any policies
  # that matched.
  class Evaluation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action evaluated for this request (for example, `iam:PassRole`).
    member action : ::String, "action", required: true

    # **Required.**
    # The resource that the action targeted. This is typically a resource
    # ARN, but can be a wildcard ARN that matches multiple resources, or
    # empty for actions that are not resource-specific.
    member resource : ::String, "resource", required: true

    # The context keys and values specific to this evaluation. These are
    # applied on top of the request context.
    member context : ::Hash(::String, ::AWS::Document), "context"

    # The result of the evaluation. Valid values:
    #
    # - `ALLOW` - The action was allowed.
    # - `EXPLICIT_DENY` - The action was explicitly denied by a policy.
    # - `IMPLICIT_DENY` - The action was denied because at least one
    #   required authorization check had no matching allow statement.
    member evaluated_effect : (AWS::IAMToolbox::EvaluatedEffect | ::String), "evaluatedEffect", converter: AWS::IAMToolbox::Converters::EvaluatedEffect

    # **Deprecated since 2026-11-13.** Use checks, which group matched
    # policies by the requirement they apply to.
    #
    # `matchedPolicies` is deprecated. Use `checks` instead. This value
    # contains the policies that matched during evaluation of this action
    # and resource.
    member matched_policies : ::Array(AWS::IAMToolbox::MatchedPolicy), "matchedPolicies"

    # `checks` contains the authorization checks that explain an evaluation
    # result. Each check is one authorization requirement and reports its
    # result and policies from the top-level `policies` list with matching
    # statements. The output lists RCP checks from the organization root to
    # the account, then SCP checks from the organization root to the
    # account. It then lists VPC endpoint, resource, principal, permissions
    # boundary, and session checks. When `checks` is present, an
    # `EXPLICIT_DENY` evaluation includes an `EXPLICIT_DENY` check. When
    # `checks` is present for an `IMPLICIT_DENY` evaluation, it includes an
    # `IMPLICIT_DENY` check and no `EXPLICIT_DENY` check. For more
    # information about how IAM evaluates policies, see [Policy evaluation
    # logic](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic_policy-eval-denyallow.html).
    #
    # `PRINCIPAL`, `PERMISSIONS_BOUNDARY`, and `SESSION` checks appear when
    # they apply to the principal that made the request, even if none of
    # their policies matched. A missing allow produces `IMPLICIT_DENY`, or
    # `NO_IMPACT` when another path already allowed the request.
    #
    # Returned when the caller is in the request principal's account or
    # organization. The absence of `checks` does not mean no authorization
    # checks applied.
    member checks : ::Array(AWS::IAMToolbox::Check), "checks"

    define_shape_methods
  end

  class GetRequestAuthorizationDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization ID received in the access denied error message. This
    # ID identifies the specific request to retrieve details for.
    member authorization_id : ::String, "authorizationId", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizationId"}

    # The pagination token from a previous call, used to retrieve the next
    # page of evaluations. Omit this value on the first call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetRequestAuthorizationDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The request context is the set of context keys and values that apply
    # to the entire request and are shared by all evaluations.
    member request_context : ::Hash(::String, ::AWS::Document), "requestContext", required: true

    # **Required.**
    # The list of evaluations for this request. Each evaluation shows how a
    # single action and resource pair was evaluated. This includes the
    # context, the effect, and any policies that matched.
    member evaluations : ::Array(AWS::IAMToolbox::Evaluation), "evaluations", required: true

    # **Required.**
    # The list of policies that were evaluated.
    member policies : ::Array(AWS::IAMToolbox::PolicyInfo), "policies", required: true

    # The pagination token for retrieving the next page of evaluations. This
    # value is absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetRequestAuthorizationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization ID received in the access denied error message. This
    # ID identifies the request whose evaluated policy you want to retrieve.
    member authorization_id : ::String, "authorizationId", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizationId"}

    # **Required.**
    # The URI that identifies the policy to retrieve. Use the `uri` value
    # from the `policies` list returned by `GetRequestAuthorizationDetails`
    # for the same authorization ID. For a managed policy, the URI is the
    # policy ARN. For an inline policy, the URI is an identifier generated
    # by AWS.
    member policy_uri : ::String, "policyUri", ignore_serialize: true, required: true, http: {location: :query, wire: "policyUri"}

    define_shape_methods
  end

  class GetRequestAuthorizationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The policy document evaluated for the denied request, returned as a
    # JSON object.
    #
    # For some AWS services and policy types, this document might be an
    # optimized version of the policy. Statements that apply to services
    # that aren't involved in the authorization might be missing, and the
    # `Action` element of the remaining statements might list only the
    # actions required by the service to authorize your request. If no
    # statement is necessary to evaluate the request, IAM might replace the
    # entire content of the policy with a single statement that has the
    # `Sid` value `DummyImplicitDeny`. This statement allows nothing, and
    # doesn't mean that your policy is empty. The optimization doesn't
    # change the result of the evaluation.
    member policy_document : ::AWS::Document, "policyDocument", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred while processing the request. Try again.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # A policy that matched during evaluation, referenced by URI. In a
  # `GetRequestAuthorizationDetails` response, the URI corresponds to a
  # policy in the top-level `policies` list. In a
  # `TestRequestAuthorizationPolicies` response, the URI identifies a
  # replacement or captured policy used for the test.
  class MatchedPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URI of the policy. In a `GetRequestAuthorizationDetails` response,
    # this cross-references an entry in the top-level `policies` list. In a
    # `TestRequestAuthorizationPolicies` response, it identifies a
    # replacement or captured policy used for the test. The value depends on
    # the policy type:
    #
    # - For managed policies, this is the policy ARN.
    # - For inline policies, this is an identifier generated by AWS.
    member uri : ::String, "uri", required: true

    # The statements within the policy that matched during the evaluation.
    member matched_statements : ::Array(AWS::IAMToolbox::MatchedStatement), "matchedStatements"

    define_shape_methods
  end

  # A statement that matched during evaluation.
  class MatchedStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The statement ID (Sid). If the statement has no Sid, one is generated
    # for reference.
    member sid : ::String, "sid"

    # The evaluated effect of this statement. Valid values:
    #
    # - `ALLOW` - The statement allows the action.
    # - `DENY` - The statement denies the action.
    member evaluated_effect : (AWS::IAMToolbox::StatementEffect | ::String), "evaluatedEffect", converter: AWS::IAMToolbox::Converters::StatementEffect

    define_shape_methods
  end

  # Contains details about a policy evaluated during authorization. Details
  # include the policy type, whether it is inline or managed, a URI that
  # identifies it, the entities it is attached to, and its source, if
  # present.
  class PolicyInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of policy. Valid values:
    #
    # - `IDENTITY_BASED_POLICY` - An identity-based policy attached to an
    #   IAM user, group, or role.
    # - `PERMISSIONS_BOUNDARY` - A permissions boundary for an IAM entity.
    # - `RESOURCE_BASED_POLICY` - A resource-based policy attached to a
    #   resource. An AWS service can evaluate and report a policy kind it
    #   defines, such as a KMS grant, as `RESOURCE_BASED_POLICY`.
    #   `policySource` identifies the kind.
    # - `RESOURCE_CONTROL_POLICY` - A resource control policy (RCP) in AWS
    #   Organizations.
    # - `SERVICE_CONTROL_POLICY` - A service control policy (SCP) in AWS
    #   Organizations.
    # - `SESSION_POLICY` - A session policy passed during role assumption or
    #   federation.
    # - `VPC_ENDPOINT_POLICY` - A VPC endpoint policy.
    member type_ : (AWS::IAMToolbox::PolicyType | ::String), "type", converter: AWS::IAMToolbox::Converters::PolicyType

    # Specifies whether this is an inline policy (`true`) or a managed
    # policy (`false`).
    member inline : ::Bool, "inline"

    # A URI that identifies the policy. Use this URI to cross-reference the
    # policy with the matching policies in each evaluation. To retrieve the
    # policy document, pass this URI as the `policyUri` parameter of
    # `GetRequestAuthorizationPolicy`, together with the same authorization
    # ID. To test a replacement policy, use this URI in a `policyOverrides`
    # entry for `TestRequestAuthorizationPolicies`. The value depends on the
    # policy type:
    #
    # - For managed policies, this is the policy ARN.
    # - For inline policies, which have no ARN, this is an identifier
    #   generated by AWS.
    member uri : ::String, "uri"

    # The entities that the policy is attached to. For identity, session,
    # and resource-based policies, this is typically a single entity. For
    # organization control policies (SCPs and RCPs), it can be multiple
    # entities at different levels of the organization hierarchy.
    member attached_to : ::Array(AWS::IAMToolbox::AttachedTo), "attachedTo"

    # What the policy was built from, such as a KMS key policy or grant.
    # Absent for other policies.
    #
    # The `type` and `typeName` keys are always present. `type` identifies
    # the policy-source kind. `typeName` is its readable name. Compare
    # `type`, not `typeName`.
    #
    # A policy source can include additional keys that depend on its type.
    # For example, a KMS grant includes a `grantId` key that identifies the
    # grant. A grant has no ARN. Use the grant ID with the KMS key ARN in
    # `attachedTo` to find the grant with the AWS KMS `ListGrants`
    # operation.
    #
    # New types and keys can be added, so clients should ignore types and
    # keys they don't recognize.
    member policy_source : ::Hash(::String, ::String), "policySource"

    define_shape_methods
  end

  # Specifies a policy to replace during the test, including its URI and
  # replacement document.
  class PolicyOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URI that identifies the policy to replace. Use the `uri` value
    # from the `policies` list returned by `GetRequestAuthorizationDetails`
    # for the same authorization ID. For a managed policy, the URI is the
    # policy ARN. For an inline policy, the URI is an identifier generated
    # by AWS.
    member policy_uri : ::String, "policyUri", required: true

    # **Required.**
    # The complete replacement policy document as a JSON object. Use the
    # same format returned by `GetRequestAuthorizationPolicy`. The only
    # supported top-level elements are `Version` and `Statement`.
    member policy_document : ::AWS::Document, "policyDocument", required: true

    define_shape_methods
  end

  # The policy type.
  ::AWS::Core.define_aws_enum(::AWS::IAMToolbox::PolicyType, PolicyType,
    {IdentityBasedPolicy, "IDENTITY_BASED_POLICY", ""},
    {ResourceBasedPolicy, "RESOURCE_BASED_POLICY", ""},
    {PermissionsBoundary, "PERMISSIONS_BOUNDARY", ""},
    {SessionPolicy, "SESSION_POLICY", ""},
    {ServiceControlPolicy, "SERVICE_CONTROL_POLICY", ""},
    {ResourceControlPolicy, "RESOURCE_CONTROL_POLICY", ""},
    {VpcEndpointPolicy, "VPC_ENDPOINT_POLICY", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested policy or authorization details do not exist in this
  # region or have expired. Verify that the authorization ID from the access
  # denied error message is correct and the call is made in the region where
  # the denial occurred. Ensure that the calling principal belongs to the
  # same account or organization as the original denied request. If you
  # specified a policy URI, verify that it is from the `policies` list that
  # `GetRequestAuthorizationDetails` returns for the same authorization ID.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The effect of a matched statement.
  ::AWS::Core.define_aws_enum(::AWS::IAMToolbox::StatementEffect, StatementEffect,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  class TestRequestAuthorizationPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization ID received in the access denied error message. This
    # ID identifies the request to test.
    member authorization_id : ::String, "authorizationId", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizationId"}

    # **Required.**
    # One to 10 policy replacements to use for the test. Each policy URI
    # must be unique and must come from `GetRequestAuthorizationDetails` for
    # the same authorization ID.
    member policy_overrides : ::Array(AWS::IAMToolbox::PolicyOverride), "policyOverrides", required: true

    define_shape_methods
  end

  class TestRequestAuthorizationPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The request context for the captured authorization request.
    member request_context : ::Hash(::String, ::AWS::Document), "requestContext", required: true

    # **Required.**
    # The evaluations produced with the replacement documents and the
    # captured versions of policies that you don't replace. Each evaluation
    # shows how a single action and resource pair was evaluated, including
    # the context, effect, checks, and any policies that matched.
    member evaluations : ::Array(AWS::IAMToolbox::Evaluation), "evaluations", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is malformed or is missing one or more required parameters.
  # Check the request parameters and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
