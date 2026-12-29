require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SSOAdmin
  # These are IAM Identity Center identity store attributes that you can
  # configure for use in attributes-based access control (ABAC). You can
  # create permissions policies that determine who can access your Amazon
  # Web Services resources based upon the configured attribute values. When
  # you enable ABAC and specify `AccessControlAttributes`, IAM Identity
  # Center passes the attribute values of the authenticated user into IAM
  # for use in policy evaluation.
  class AccessControlAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute associated with your identities in your
    # identity source. This is used to map a specified attribute in your
    # identity source with an attribute in IAM Identity Center.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value used for mapping a specified attribute to an identity
    # source.
    member value : AWS::SSOAdmin::AccessControlAttributeValue, "Value", required: true

    define_shape_methods
  end

  # The value used for mapping a specified attribute to an identity source.
  # For more information, see [Attribute
  # mappings](https://docs.aws.amazon.com/singlesignon/latest/userguide/attributemappingsconcept.html)
  # in the *IAM Identity Center User Guide*.
  class AccessControlAttributeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identity source to use when mapping a specified attribute to IAM
    # Identity Center.
    member source : ::Array(::String), "Source", required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the access denied exception.
    member reason : (AWS::SSOAdmin::AccessDeniedExceptionReason | ::String), "Reason", converter: AWS::SSOAdmin::Converters::AccessDeniedExceptionReason

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::AccessDeniedExceptionReason, AccessDeniedExceptionReason,
    {KmsAccessDeniedException, "KMS_AccessDeniedException", ""},
  )

  # The assignment that indicates a principal's limited access to a
  # specified Amazon Web Services account with a specified permission set.
  #
  # **Note:**
  #
  # The term *principal* here refers to a user or group that is defined in
  # IAM Identity Center.
  class AccountAssignment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Web Services account.
    member account_id : ::String, "AccountId"

    # The ARN of the permission set. For more information about ARNs, see
    # [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member permission_set_arn : ::String, "PermissionSetArn"

    # The entity type for which the assignment will be created.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType

    # An identifier for an object in IAM Identity Center, such as a user or
    # group. PrincipalIds are GUIDs (For example,
    # f81d4fae-7dec-11d0-a765-00a0c91e6bf6). For more information about
    # PrincipalIds in IAM Identity Center, see the [IAM Identity Center
    # Identity Store API
    # Reference](/singlesignon/latest/IdentityStoreAPIReference/welcome.html).
    member principal_id : ::String, "PrincipalId"

    define_shape_methods
  end

  # A structure that describes an assignment of an Amazon Web Services
  # account to a principal and the permissions that principal has in the
  # account.
  class AccountAssignmentForPrincipal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account ID number of the Amazon Web Services account.
    member account_id : ::String, "AccountId"

    # The ARN of the IAM Identity Center permission set assigned to this
    # principal for this Amazon Web Services account.
    member permission_set_arn : ::String, "PermissionSetArn"

    # The ID of the principal.
    member principal_id : ::String, "PrincipalId"

    # The type of the principal.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType

    define_shape_methods
  end

  # The status of the creation or deletion operation of an assignment that a
  # principal needs to access an account.
  class AccountAssignmentOperationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the permission set provisioning process.
    member status : (AWS::SSOAdmin::StatusValues | ::String), "Status", converter: AWS::SSOAdmin::Converters::StatusValues

    # The identifier for tracking the request operation that is generated by
    # the universally unique identifier (UUID) workflow.
    member request_id : ::String, "RequestId"

    # The message that contains an error or exception in case of an
    # operation failure.
    member failure_reason : ::String, "FailureReason"

    # TargetID is an Amazon Web Services account identifier, (For example,
    # 123456789012).
    member target_id : ::String, "TargetId"

    # The entity type for which the assignment will be created.
    member target_type : (AWS::SSOAdmin::TargetType | ::String), "TargetType", converter: AWS::SSOAdmin::Converters::TargetType

    # The ARN of the permission set. For more information about ARNs, see
    # [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member permission_set_arn : ::String, "PermissionSetArn"

    # The entity type for which the assignment will be created.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType

    # An identifier for an object in IAM Identity Center, such as a user or
    # group. PrincipalIds are GUIDs (For example,
    # f81d4fae-7dec-11d0-a765-00a0c91e6bf6). For more information about
    # PrincipalIds in IAM Identity Center, see the [IAM Identity Center
    # Identity Store API
    # Reference](/singlesignon/latest/IdentityStoreAPIReference/welcome.html).
    member principal_id : ::String, "PrincipalId"

    # The date that the permission set was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about the AccountAssignment creation request.
  class AccountAssignmentOperationStatusMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the permission set provisioning process.
    member status : (AWS::SSOAdmin::StatusValues | ::String), "Status", converter: AWS::SSOAdmin::Converters::StatusValues

    # The identifier for tracking the request operation that is generated by
    # the universally unique identifier (UUID) workflow.
    member request_id : ::String, "RequestId"

    # The date that the permission set was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class AddRegionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity Center instance to
    # replicate to the target Region.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The name of the Amazon Web Services Region to add to the IAM Identity
    # Center instance. The Region name must be 1-32 characters long and
    # follow the pattern of Amazon Web Services Region names (for example,
    # us-east-1).
    member region_name : ::String, "RegionName", required: true

    define_shape_methods
  end

  class AddRegionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the Region after the Add operation. The status is ADDING
    # when the asynchronous workflow is in progress and changes to ACTIVE
    # when complete.
    member status : (AWS::SSOAdmin::RegionStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::RegionStatus

    define_shape_methods
  end

  # A structure that describes an application that uses IAM Identity Center
  # for access management.
  class Application
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the application.
    member application_arn : ::String, "ApplicationArn"

    # The ARN of the application provider for this application.
    member application_provider_arn : ::String, "ApplicationProviderArn"

    # The name of the application.
    member name : ::String, "Name"

    # The Amazon Web Services account ID number of the application.
    member application_account : ::String, "ApplicationAccount"

    # The ARN of the instance of IAM Identity Center that is configured with
    # this application.
    member instance_arn : ::String, "InstanceArn"

    # The ARN of the identity store that is connected to the instance of IAM
    # Identity Center.
    member identity_store_arn : ::String, "IdentityStoreArn"

    # The current status of the application in this instance of IAM Identity
    # Center.
    member status : (AWS::SSOAdmin::ApplicationStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::ApplicationStatus

    # A structure that describes the options for the access portal
    # associated with this application.
    member portal_options : AWS::SSOAdmin::PortalOptions, "PortalOptions"

    # The description of the application.
    member description : ::String, "Description"

    # The date and time when the application was originally created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the application was created in
    # IAM Identity Center.
    member created_from : ::String, "CreatedFrom"

    define_shape_methods
  end

  # A structure that describes an assignment of a principal to an
  # application.
  class ApplicationAssignment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application that has principals assigned.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # The unique identifier of the principal assigned to the application.
    member principal_id : ::String, "PrincipalId", required: true

    # **Required.**
    # The type of the principal assigned to the application.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType, required: true

    define_shape_methods
  end

  # A structure that describes an application to which a principal is
  # assigned.
  class ApplicationAssignmentForPrincipal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the application to which the specified principal is
    # assigned.
    member application_arn : ::String, "ApplicationArn"

    # The unique identifier of the principal assigned to the application.
    member principal_id : ::String, "PrincipalId"

    # The type of the principal assigned to the application.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType

    define_shape_methods
  end

  # A structure that describes a provider that can be used to connect an
  # Amazon Web Services managed application or customer managed application
  # to IAM Identity Center.
  class ApplicationProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application provider.
    member application_provider_arn : ::String, "ApplicationProviderArn", required: true

    # The protocol that the application provider uses to perform federation.
    member federation_protocol : (AWS::SSOAdmin::FederationProtocol | ::String), "FederationProtocol", converter: AWS::SSOAdmin::Converters::FederationProtocol

    # A structure that describes how IAM Identity Center represents the
    # application provider in the portal.
    member display_data : AWS::SSOAdmin::DisplayData, "DisplayData"

    # A structure that describes the application provider's resource server.
    member resource_server_config : AWS::SSOAdmin::ResourceServerConfig, "ResourceServerConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::ApplicationStatus, ApplicationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::ApplicationVisibility, ApplicationVisibility,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class AttachCustomerManagedPolicyReferenceToPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the `PermissionSet`.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # **Required.**
    # Specifies the name and path of a customer managed policy. You must
    # have an IAM policy that matches the name and path in each Amazon Web
    # Services account where you want to deploy your permission set.
    member customer_managed_policy_reference : AWS::SSOAdmin::CustomerManagedPolicyReference, "CustomerManagedPolicyReference", required: true

    define_shape_methods
  end

  class AttachCustomerManagedPolicyReferenceToPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AttachManagedPolicyToPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the PermissionSet that the managed policy should be
    # attached to.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # **Required.**
    # The Amazon Web Services managed policy ARN to be attached to a
    # permission set.
    member managed_policy_arn : ::String, "ManagedPolicyArn", required: true

    define_shape_methods
  end

  class AttachManagedPolicyToPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure that stores a list of managed policy ARNs that describe the
  # associated Amazon Web Services managed policy.
  class AttachedManagedPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Web Services managed policy.
    member name : ::String, "Name"

    # The ARN of the Amazon Web Services managed policy. For more
    # information about ARNs, see [Amazon Resource Names (ARNs) and Amazon
    # Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # A structure that describes an authentication method that can be used by an
  # application.
  module AuthenticationMethod
    module Readers
      define_variant_readers(
        {as_iam, Variants::Iam, AWS::SSOAdmin::IamAuthenticationMethod},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A structure that describes details for IAM authentication.
      class Iam
        getter value : AWS::SSOAdmin::IamAuthenticationMethod

        def initialize(@value : AWS::SSOAdmin::IamAuthenticationMethod)
        end

        include Readers
        override_variant_reader(as_iam, AWS::SSOAdmin::IamAuthenticationMethod)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSOAdmin::IamAuthenticationMethod.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Iam | Unknown

    define_variant_factories(
      {iam, Iam, AWS::SSOAdmin::IamAuthenticationMethod},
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
                 when "Iam" then Variants::Iam.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AuthenticationMethod",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AuthenticationMethod",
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
              in Variants::Iam then "Iam"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSOAdmin::AuthenticationMethod::Unknown"))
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
        pull.read_array { arr << ::AWS::SSOAdmin::AuthenticationMethod.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSOAdmin::AuthenticationMethod.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSOAdmin::AuthenticationMethod.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSOAdmin::AuthenticationMethod.to_json(__v, json) } }
        end
      end
    end
  end

  # A structure that describes an authentication method and its type.
  class AuthenticationMethodItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of authentication that is used by this method.
    member authentication_method_type : (AWS::SSOAdmin::AuthenticationMethodType | ::String), "AuthenticationMethodType", converter: AWS::SSOAdmin::Converters::AuthenticationMethodType

    # A structure that describes an authentication method. The contents of
    # this structure is determined by the `AuthenticationMethodType`.
    member authentication_method : AWS::SSOAdmin::AuthenticationMethod::Type, "AuthenticationMethod", converter: AWS::SSOAdmin::AuthenticationMethod

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::AuthenticationMethodType, AuthenticationMethodType,
    {Iam, "IAM", ""},
  )

  # A structure that defines configuration settings for an application that
  # supports the OAuth 2.0 Authorization Code Grant.
  class AuthorizationCodeGrant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of URIs that are valid locations to redirect a user's browser
    # after the user is authorized.
    #
    # **Note:**
    #
    # RedirectUris is required when the grant type is `authorization_code`.
    member redirect_uris : ::Array(::String), "RedirectUris"

    define_shape_methods
  end

  # A structure that describes a trusted token issuer and associates it with
  # a set of authorized audiences.
  class AuthorizedTokenIssuer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the trusted token issuer.
    member trusted_token_issuer_arn : ::String, "TrustedTokenIssuerArn"

    # An array list of authorized audiences, or applications, that can
    # consume the tokens generated by the associated trusted token issuer.
    member authorized_audiences : ::Array(::String), "AuthorizedAudiences"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when a conflict with a previous successful write is detected.
  # This generally occurs when the previous write did not have time to
  # propagate to the host serving the current request. A retry (with
  # appropriate backoff logic) is the recommended response to this
  # exception.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateAccountAssignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # TargetID is an Amazon Web Services account identifier, (For example,
    # 123456789012).
    member target_id : ::String, "TargetId", required: true

    # **Required.**
    # The entity type for which the assignment will be created.
    member target_type : (AWS::SSOAdmin::TargetType | ::String), "TargetType", converter: AWS::SSOAdmin::Converters::TargetType, required: true

    # **Required.**
    # The ARN of the permission set that the admin wants to grant the
    # principal access to.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # **Required.**
    # The entity type for which the assignment will be created.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType, required: true

    # **Required.**
    # An identifier for an object in IAM Identity Center, such as a user or
    # group. PrincipalIds are GUIDs (For example,
    # f81d4fae-7dec-11d0-a765-00a0c91e6bf6). For more information about
    # PrincipalIds in IAM Identity Center, see the [IAM Identity Center
    # Identity Store API
    # Reference](/singlesignon/latest/IdentityStoreAPIReference/welcome.html).
    member principal_id : ::String, "PrincipalId", required: true

    define_shape_methods
  end

  class CreateAccountAssignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status object for the account assignment creation operation.
    member account_assignment_creation_status : AWS::SSOAdmin::AccountAssignmentOperationStatus, "AccountAssignmentCreationStatus"

    define_shape_methods
  end

  class CreateApplicationAssignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application for which the assignment is created.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # An identifier for an object in IAM Identity Center, such as a user or
    # group. PrincipalIds are GUIDs (For example,
    # f81d4fae-7dec-11d0-a765-00a0c91e6bf6). For more information about
    # PrincipalIds in IAM Identity Center, see the [IAM Identity Center
    # Identity Store API
    # Reference](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/welcome.html).
    member principal_id : ::String, "PrincipalId", required: true

    # **Required.**
    # The entity type for which the assignment will be created.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType, required: true

    define_shape_methods
  end

  class CreateApplicationAssignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the instance of IAM Identity Center under which the
    # operation will run. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the application provider under which the operation will
    # run.
    member application_provider_arn : ::String, "ApplicationProviderArn", required: true

    # **Required.**
    # The name of the .
    member name : ::String, "Name", required: true

    # The description of the .
    member description : ::String, "Description"

    # A structure that describes the options for the portal associated with
    # an application.
    member portal_options : AWS::SSOAdmin::PortalOptions, "PortalOptions"

    # Specifies tags to be attached to the application.
    member tags : ::Array(AWS::SSOAdmin::Tag), "Tags"

    # Specifies whether the application is enabled or disabled.
    member status : (AWS::SSOAdmin::ApplicationStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::ApplicationStatus

    # Specifies a unique, case-sensitive ID that you provide to ensure the
    # idempotency of the request. This lets you safely retry the request
    # without accidentally performing the same operation a second time.
    # Passing the same value to a later call to an operation requires that
    # you also pass the same value for all other parameters. We recommend
    # that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the ARN of the application.
    member application_arn : ::String, "ApplicationArn"

    # The ARN of the instance of IAM Identity Center under which the
    # operation will run. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn"

    # The ARN of the identity store that is connected to the instance of IAM
    # Identity Center.
    member identity_store_arn : ::String, "IdentityStoreArn"

    define_shape_methods
  end

  class CreateInstanceAccessControlAttributeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # Specifies the IAM Identity Center identity store attributes to add to
    # your ABAC configuration. When using an external identity provider as
    # an identity source, you can pass attributes through the SAML
    # assertion. Doing so provides an alternative to configuring attributes
    # from the IAM Identity Center identity store. If a SAML assertion
    # passes any of these attributes, IAM Identity Center will replace the
    # attribute value with the value from the IAM Identity Center identity
    # store.
    member instance_access_control_attribute_configuration : AWS::SSOAdmin::InstanceAccessControlAttributeConfiguration, "InstanceAccessControlAttributeConfiguration", required: true

    define_shape_methods
  end

  class CreateInstanceAccessControlAttributeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the instance of IAM Identity Center.
    member name : ::String, "Name"

    # Specifies a unique, case-sensitive ID that you provide to ensure the
    # idempotency of the request. This lets you safely retry the request
    # without accidentally performing the same operation a second time.
    # Passing the same value to a later call to an operation requires that
    # you also pass the same value for all other parameters. We recommend
    # that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "ClientToken"

    # Specifies tags to be attached to the instance of IAM Identity Center.
    member tags : ::Array(AWS::SSOAdmin::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the instance of IAM Identity Center under which the
    # operation will run.
    #
    # For more information about ARNs, see [Amazon Resource Names (ARNs) and
    # Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn"

    define_shape_methods
  end

  class CreatePermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the PermissionSet.
    member name : ::String, "Name", required: true

    # The description of the PermissionSet.
    member description : ::String, "Description"

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # The length of time that the application user sessions are valid in the
    # ISO-8601 standard.
    member session_duration : ::String, "SessionDuration"

    # Used to redirect users within the application during the federation
    # authentication process.
    member relay_state : ::String, "RelayState"

    # The tags to attach to the new PermissionSet.
    member tags : ::Array(AWS::SSOAdmin::Tag), "Tags"

    define_shape_methods
  end

  class CreatePermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines the level of access on an Amazon Web Services account.
    member permission_set : AWS::SSOAdmin::PermissionSet, "PermissionSet"

    define_shape_methods
  end

  class CreateTrustedTokenIssuerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the instance of IAM Identity Center to contain
    # the new trusted token issuer configuration.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # Specifies the name of the new trusted token issuer configuration.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies the type of the new trusted token issuer.
    member trusted_token_issuer_type : (AWS::SSOAdmin::TrustedTokenIssuerType | ::String), "TrustedTokenIssuerType", converter: AWS::SSOAdmin::Converters::TrustedTokenIssuerType, required: true

    # **Required.**
    # Specifies settings that apply to the new trusted token issuer
    # configuration. The settings that are available depend on what
    # `TrustedTokenIssuerType` you specify.
    member trusted_token_issuer_configuration : AWS::SSOAdmin::TrustedTokenIssuerConfiguration::Type, "TrustedTokenIssuerConfiguration", converter: AWS::SSOAdmin::TrustedTokenIssuerConfiguration, required: true

    # Specifies a unique, case-sensitive ID that you provide to ensure the
    # idempotency of the request. This lets you safely retry the request
    # without accidentally performing the same operation a second time.
    # Passing the same value to a later call to an operation requires that
    # you also pass the same value for all other parameters. We recommend
    # that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "ClientToken"

    # Specifies tags to be attached to the new trusted token issuer
    # configuration.
    member tags : ::Array(AWS::SSOAdmin::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTrustedTokenIssuerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the new trusted token issuer configuration.
    member trusted_token_issuer_arn : ::String, "TrustedTokenIssuerArn"

    define_shape_methods
  end

  # Specifies the name and path of a customer managed policy. You must have
  # an IAM policy that matches the name and path in each Amazon Web Services
  # account where you want to deploy your permission set.
  class CustomerManagedPolicyReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the IAM policy that you have configured in each account
    # where you want to deploy your permission set.
    member name : ::String, "Name", required: true

    # The path to the IAM policy that you have configured in each account
    # where you want to deploy your permission set. The default is `/`. For
    # more information, see [Friendly names and
    # paths](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-friendly-names)
    # in the *IAM User Guide*.
    member path : ::String, "Path"

    define_shape_methods
  end

  class DeleteAccountAssignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # TargetID is an Amazon Web Services account identifier, (For example,
    # 123456789012).
    member target_id : ::String, "TargetId", required: true

    # **Required.**
    # The entity type for which the assignment will be deleted.
    member target_type : (AWS::SSOAdmin::TargetType | ::String), "TargetType", converter: AWS::SSOAdmin::Converters::TargetType, required: true

    # **Required.**
    # The ARN of the permission set that will be used to remove access.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # **Required.**
    # The entity type for which the assignment will be deleted.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType, required: true

    # **Required.**
    # An identifier for an object in IAM Identity Center, such as a user or
    # group. PrincipalIds are GUIDs (For example,
    # f81d4fae-7dec-11d0-a765-00a0c91e6bf6). For more information about
    # PrincipalIds in IAM Identity Center, see the [IAM Identity Center
    # Identity Store API
    # Reference](/singlesignon/latest/IdentityStoreAPIReference/welcome.html).
    member principal_id : ::String, "PrincipalId", required: true

    define_shape_methods
  end

  class DeleteAccountAssignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status object for the account assignment deletion operation.
    member account_assignment_deletion_status : AWS::SSOAdmin::AccountAssignmentOperationStatus, "AccountAssignmentDeletionStatus"

    define_shape_methods
  end

  class DeleteApplicationAccessScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application with the access scope to delete.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # Specifies the name of the access scope to remove from the application.
    member scope : ::String, "Scope", required: true

    define_shape_methods
  end

  class DeleteApplicationAssignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # An identifier for an object in IAM Identity Center, such as a user or
    # group. PrincipalIds are GUIDs (For example,
    # f81d4fae-7dec-11d0-a765-00a0c91e6bf6). For more information about
    # PrincipalIds in IAM Identity Center, see the [IAM Identity Center
    # Identity Store API
    # Reference](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/welcome.html).
    member principal_id : ::String, "PrincipalId", required: true

    # **Required.**
    # The entity type for which the assignment will be deleted.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType, required: true

    define_shape_methods
  end

  class DeleteApplicationAssignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApplicationAuthenticationMethodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application with the authentication method to
    # delete.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # Specifies the authentication method type to delete from the
    # application.
    member authentication_method_type : (AWS::SSOAdmin::AuthenticationMethodType | ::String), "AuthenticationMethodType", converter: AWS::SSOAdmin::Converters::AuthenticationMethodType, required: true

    define_shape_methods
  end

  class DeleteApplicationGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application with the grant to delete.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # Specifies the type of grant to delete from the application.
    member grant_type : (AWS::SSOAdmin::GrantType | ::String), "GrantType", converter: AWS::SSOAdmin::Converters::GrantType, required: true

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application. For more information about ARNs,
    # see [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member application_arn : ::String, "ApplicationArn", required: true

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteInlinePolicyFromPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the permission set that will be used to remove access.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    define_shape_methods
  end

  class DeleteInlinePolicyFromPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteInstanceAccessControlAttributeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed.
    member instance_arn : ::String, "InstanceArn", required: true

    define_shape_methods
  end

  class DeleteInstanceAccessControlAttributeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the instance of IAM Identity Center under which the
    # operation will run.
    member instance_arn : ::String, "InstanceArn", required: true

    define_shape_methods
  end

  class DeleteInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the permission set that should be deleted.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    define_shape_methods
  end

  class DeletePermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePermissionsBoundaryFromPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the `PermissionSet`.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    define_shape_methods
  end

  class DeletePermissionsBoundaryFromPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTrustedTokenIssuerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the trusted token issuer configuration to delete.
    member trusted_token_issuer_arn : ::String, "TrustedTokenIssuerArn", required: true

    define_shape_methods
  end

  class DeleteTrustedTokenIssuerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeAccountAssignmentCreationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The identifier that is used to track the request operation progress.
    member account_assignment_creation_request_id : ::String, "AccountAssignmentCreationRequestId", required: true

    define_shape_methods
  end

  class DescribeAccountAssignmentCreationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status object for the account assignment creation operation.
    member account_assignment_creation_status : AWS::SSOAdmin::AccountAssignmentOperationStatus, "AccountAssignmentCreationStatus"

    define_shape_methods
  end

  class DescribeAccountAssignmentDeletionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The identifier that is used to track the request operation progress.
    member account_assignment_deletion_request_id : ::String, "AccountAssignmentDeletionRequestId", required: true

    define_shape_methods
  end

  class DescribeAccountAssignmentDeletionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status object for the account assignment deletion operation.
    member account_assignment_deletion_status : AWS::SSOAdmin::AccountAssignmentOperationStatus, "AccountAssignmentDeletionStatus"

    define_shape_methods
  end

  class DescribeApplicationAssignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application. For more information about ARNs,
    # see [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # An identifier for an object in IAM Identity Center, such as a user or
    # group. PrincipalIds are GUIDs (For example,
    # f81d4fae-7dec-11d0-a765-00a0c91e6bf6). For more information about
    # PrincipalIds in IAM Identity Center, see the [IAM Identity Center
    # Identity Store API
    # Reference](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/welcome.html).
    member principal_id : ::String, "PrincipalId", required: true

    # **Required.**
    # The entity type for which the assignment will be created.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType, required: true

    define_shape_methods
  end

  class DescribeApplicationAssignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The entity type for which the assignment will be created.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType

    # An identifier for an object in IAM Identity Center, such as a user or
    # group. PrincipalIds are GUIDs (For example,
    # f81d4fae-7dec-11d0-a765-00a0c91e6bf6). For more information about
    # PrincipalIds in IAM Identity Center, see the [IAM Identity Center
    # Identity Store API
    # Reference](https://docs.aws.amazon.com/singlesignon/latest/IdentityStoreAPIReference/welcome.html).
    member principal_id : ::String, "PrincipalId"

    # Specifies the ARN of the application. For more information about ARNs,
    # see [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member application_arn : ::String, "ApplicationArn"

    define_shape_methods
  end

  class DescribeApplicationProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application provider for which you want
    # details.
    member application_provider_arn : ::String, "ApplicationProviderArn", required: true

    define_shape_methods
  end

  class DescribeApplicationProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application provider.
    member application_provider_arn : ::String, "ApplicationProviderArn", required: true

    # The protocol used to federate to the application provider.
    member federation_protocol : (AWS::SSOAdmin::FederationProtocol | ::String), "FederationProtocol", converter: AWS::SSOAdmin::Converters::FederationProtocol

    # A structure with details about the display data for the application
    # provider.
    member display_data : AWS::SSOAdmin::DisplayData, "DisplayData"

    # A structure with details about the receiving application.
    member resource_server_config : AWS::SSOAdmin::ResourceServerConfig, "ResourceServerConfig"

    define_shape_methods
  end

  class DescribeApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application. For more information about ARNs,
    # see [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member application_arn : ::String, "ApplicationArn", required: true

    define_shape_methods
  end

  class DescribeApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the ARN of the application.
    member application_arn : ::String, "ApplicationArn"

    # The ARN of the application provider under which the operation will
    # run.
    member application_provider_arn : ::String, "ApplicationProviderArn"

    # The application name.
    member name : ::String, "Name"

    # The account ID.
    member application_account : ::String, "ApplicationAccount"

    # The ARN of the IAM Identity Center application under which the
    # operation will run. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn"

    # The ARN of the identity store that is connected to the instance of IAM
    # Identity Center.
    member identity_store_arn : ::String, "IdentityStoreArn"

    # Specifies whether the application is enabled or disabled.
    member status : (AWS::SSOAdmin::ApplicationStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::ApplicationStatus

    # A structure that describes the options for the portal associated with
    # an application.
    member portal_options : AWS::SSOAdmin::PortalOptions, "PortalOptions"

    # The description of the .
    member description : ::String, "Description"

    # The date the application was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the application was created in
    # IAM Identity Center.
    member created_from : ::String, "CreatedFrom"

    define_shape_methods
  end

  class DescribeInstanceAccessControlAttributeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed.
    member instance_arn : ::String, "InstanceArn", required: true

    define_shape_methods
  end

  class DescribeInstanceAccessControlAttributeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the attribute configuration process.
    member status : (AWS::SSOAdmin::InstanceAccessControlAttributeConfigurationStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::InstanceAccessControlAttributeConfigurationStatus

    # Provides more details about the current status of the specified
    # attribute.
    member status_reason : ::String, "StatusReason"

    # Gets the list of IAM Identity Center identity store attributes that
    # have been added to your ABAC configuration.
    member instance_access_control_attribute_configuration : AWS::SSOAdmin::InstanceAccessControlAttributeConfiguration, "InstanceAccessControlAttributeConfiguration"

    define_shape_methods
  end

  class DescribeInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the instance of IAM Identity Center under which the
    # operation will run.
    member instance_arn : ::String, "InstanceArn", required: true

    define_shape_methods
  end

  class DescribeInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the instance of IAM Identity Center under which the
    # operation will run. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn"

    # The identifier of the identity store that is connected to the instance
    # of IAM Identity Center.
    member identity_store_id : ::String, "IdentityStoreId"

    # The ARN of the identity store that is connected to the instance of IAM
    # Identity Center.
    member identity_store_arn : ::String, "IdentityStoreArn"

    # The identifier of the Amazon Web Services account for which the
    # instance was created.
    member owner_account_id : ::String, "OwnerAccountId"

    # Specifies the instance name.
    member name : ::String, "Name"

    # The date the instance was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The status of the instance.
    member status : (AWS::SSOAdmin::InstanceStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::InstanceStatus

    # Provides additional context about the current status of the IAM
    # Identity Center instance. This field is particularly useful when an
    # instance is in a non-ACTIVE state, such as CREATE_FAILED. When an
    # instance fails to create or update, this field contains information
    # about the cause, which may include issues with KMS key configuration,
    # permission problems with the specified KMS key, or service-related
    # errors.
    member status_reason : ::String, "StatusReason"

    # The primary Region where the IAM Identity Center instance was
    # originally enabled. The primary Region cannot be removed.
    member primary_region : ::String, "PrimaryRegion"

    # The list of Regions enabled in the IAM Identity Center instance,
    # including Regions with ACTIVE, ADDING, or REMOVING status.
    member regions : ::Array(AWS::SSOAdmin::RegionMetadata), "Regions"

    # Contains the encryption configuration for your IAM Identity Center
    # instance, including the encryption status, KMS key type, and KMS key
    # ARN.
    member encryption_configuration_details : AWS::SSOAdmin::EncryptionConfigurationDetails, "EncryptionConfigurationDetails"

    # The network access controls configured for your Identity Center
    # instance, including whether VPC endpoint access is required, and any
    # VPC, IP address range, or application controls applied to instance
    # traffic. Present only after a network configuration has been set on
    # the instance.
    member network_configuration_details : AWS::SSOAdmin::NetworkConfigurationInfo, "NetworkConfigurationDetails"

    # Indicates whether permission sets are enabled for this Identity Center
    # instance.
    member permission_sets_enabled : ::Bool, "PermissionSetsEnabled"

    # The Amazon Web Services account ID of the member account that is
    # registered as the delegated administrator for the IAM Identity Center
    # instance. Identity Center supports one delegated administrator at a
    # time. This field is returned only for an organization instance that
    # has a registered delegated administrator, and only when the caller is
    # the management account or the delegated administrator account.
    member delegated_administrators : ::Array(::String), "DelegatedAdministrators"

    define_shape_methods
  end

  class DescribePermissionSetProvisioningStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The identifier that is provided by the ProvisionPermissionSet call to
    # retrieve the current status of the provisioning workflow.
    member provision_permission_set_request_id : ::String, "ProvisionPermissionSetRequestId", required: true

    define_shape_methods
  end

  class DescribePermissionSetProvisioningStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status object for the permission set provisioning operation.
    member permission_set_provisioning_status : AWS::SSOAdmin::PermissionSetProvisioningStatus, "PermissionSetProvisioningStatus"

    define_shape_methods
  end

  class DescribePermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the permission set.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    define_shape_methods
  end

  class DescribePermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the level of access on an Amazon Web Services account.
    member permission_set : AWS::SSOAdmin::PermissionSet, "PermissionSet"

    define_shape_methods
  end

  class DescribeRegionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The name of the Amazon Web Services Region to retrieve information
    # about. The Region name must be 1-32 characters long and follow the
    # pattern of Amazon Web Services Region names (for example, us-east-1).
    member region_name : ::String, "RegionName", required: true

    define_shape_methods
  end

  class DescribeRegionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region name.
    member region_name : ::String, "RegionName"

    # The current status of the Region. Valid values are ACTIVE (Region is
    # operational), ADDING (Region replication workflow is in progress), or
    # REMOVING (Region removal workflow is in progress).
    member status : (AWS::SSOAdmin::RegionStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::RegionStatus

    # The timestamp when the Region was added to the IAM Identity Center
    # instance. For the primary Region, this is the IAM Identity Center
    # instance creation time.
    member added_date : ::Time, "AddedDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether this is the primary Region where the IAM Identity
    # Center instance was originally enabled. For more information on the
    # difference between the primary Region and additional Regions, see [IAM
    # Identity Center User
    # Guide](https://docs.aws.amazon.com/singlesignon/latest/userguide/multi-region-iam-identity-center.html)
    member is_primary_region : ::Bool, "IsPrimaryRegion", default: false

    define_shape_methods
  end

  class DescribeTrustedTokenIssuerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the trusted token issuer configuration that you
    # want details about.
    member trusted_token_issuer_arn : ::String, "TrustedTokenIssuerArn", required: true

    define_shape_methods
  end

  class DescribeTrustedTokenIssuerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the trusted token issuer configuration.
    member trusted_token_issuer_arn : ::String, "TrustedTokenIssuerArn"

    # The name of the trusted token issuer configuration.
    member name : ::String, "Name"

    # The type of the trusted token issuer.
    member trusted_token_issuer_type : (AWS::SSOAdmin::TrustedTokenIssuerType | ::String), "TrustedTokenIssuerType", converter: AWS::SSOAdmin::Converters::TrustedTokenIssuerType

    # A structure the describes the settings that apply of this trusted
    # token issuer.
    member trusted_token_issuer_configuration : AWS::SSOAdmin::TrustedTokenIssuerConfiguration::Type, "TrustedTokenIssuerConfiguration", converter: AWS::SSOAdmin::TrustedTokenIssuerConfiguration

    define_shape_methods
  end

  class DetachCustomerManagedPolicyReferenceFromPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the `PermissionSet`.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # **Required.**
    # Specifies the name and path of a customer managed policy. You must
    # have an IAM policy that matches the name and path in each Amazon Web
    # Services account where you want to deploy your permission set.
    member customer_managed_policy_reference : AWS::SSOAdmin::CustomerManagedPolicyReference, "CustomerManagedPolicyReference", required: true

    define_shape_methods
  end

  class DetachCustomerManagedPolicyReferenceFromPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DetachManagedPolicyFromPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the PermissionSet from which the policy should be detached.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # **Required.**
    # The Amazon Web Services managed policy ARN to be detached from a
    # permission set.
    member managed_policy_arn : ::String, "ManagedPolicyArn", required: true

    define_shape_methods
  end

  class DetachManagedPolicyFromPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure that describes how the portal represents an application
  # provider.
  class DisplayData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the application provider that appears in the portal.
    member display_name : ::String, "DisplayName"

    # A URL that points to an icon that represents the application provider.
    member icon_url : ::String, "IconUrl"

    # The description of the application provider that appears in the
    # portal.
    member description : ::String, "Description"

    define_shape_methods
  end

  # A structure that specifies the KMS key type and KMS key ARN used to
  # encrypt data in your IAM Identity Center instance.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of KMS key used for encryption.
    member key_type : (AWS::SSOAdmin::KmsKeyType | ::String), "KeyType", converter: AWS::SSOAdmin::Converters::KmsKeyType, required: true

    # The ARN of the KMS key used to encrypt data. Required when KeyType is
    # CUSTOMER_MANAGED_KEY. Cannot be specified when KeyType is
    # AWS_OWNED_KMS_KEY.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # The encryption configuration of your IAM Identity Center instance,
  # including the key type, KMS key ARN, and current encryption status.
  class EncryptionConfigurationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of KMS key used for encryption.
    member key_type : (AWS::SSOAdmin::KmsKeyType | ::String), "KeyType", converter: AWS::SSOAdmin::Converters::KmsKeyType

    # The ARN of the KMS key currently used to encrypt data in your IAM
    # Identity Center instance.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The current status of encryption configuration.
    member encryption_status : (AWS::SSOAdmin::KmsKeyStatus | ::String), "EncryptionStatus", converter: AWS::SSOAdmin::Converters::KmsKeyStatus

    # Provides additional context about the current encryption status. This
    # field is particularly useful when the encryption status is
    # UPDATE_FAILED. When encryption configuration update fails, this field
    # contains information about the cause, which may include KMS key access
    # issues, key not found errors, invalid key configuration, key in an
    # invalid state, or a disabled key.
    member encryption_status_reason : ::String, "EncryptionStatusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::FederationProtocol, FederationProtocol,
    {Saml, "SAML", ""},
    {Oauth, "OAUTH", ""},
  )

  class GetApplicationAccessScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application with the access scope that you
    # want to retrieve.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # Specifies the name of the access scope for which you want the
    # authorized targets.
    member scope : ::String, "Scope", required: true

    define_shape_methods
  end

  class GetApplicationAccessScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the access scope that can be used with the authorized
    # targets.
    member scope : ::String, "Scope", required: true

    # An array of authorized targets associated with this access scope.
    member authorized_targets : ::Array(::String), "AuthorizedTargets"

    define_shape_methods
  end

  class GetApplicationAssignmentConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application. For more information about ARNs,
    # see [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member application_arn : ::String, "ApplicationArn", required: true

    define_shape_methods
  end

  class GetApplicationAssignmentConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # If `AssignmentsRequired` is `true` (default value), users don’t have
    # access to the application unless an assignment is created using the
    # [CreateApplicationAssignment
    # API](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_CreateApplicationAssignment.html).
    # If `false`, all users have access to the application.
    member assignment_required : ::Bool, "AssignmentRequired", default: true, required: true

    define_shape_methods
  end

  class GetApplicationAuthenticationMethodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # Specifies the type of authentication method for which you want
    # details.
    member authentication_method_type : (AWS::SSOAdmin::AuthenticationMethodType | ::String), "AuthenticationMethodType", converter: AWS::SSOAdmin::Converters::AuthenticationMethodType, required: true

    define_shape_methods
  end

  class GetApplicationAuthenticationMethodResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the requested authentication
    # method.
    member authentication_method : AWS::SSOAdmin::AuthenticationMethod::Type, "AuthenticationMethod", converter: AWS::SSOAdmin::AuthenticationMethod

    define_shape_methods
  end

  class GetApplicationGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application that contains the grant.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # Specifies the type of grant.
    member grant_type : (AWS::SSOAdmin::GrantType | ::String), "GrantType", converter: AWS::SSOAdmin::Converters::GrantType, required: true

    define_shape_methods
  end

  class GetApplicationGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that describes the requested grant.
    member grant : AWS::SSOAdmin::Grant::Type, "Grant", converter: AWS::SSOAdmin::Grant, required: true

    define_shape_methods
  end

  class GetApplicationSessionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the application for which to
    # retrieve the session configuration.
    member application_arn : ::String, "ApplicationArn", required: true

    define_shape_methods
  end

  class GetApplicationSessionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of user background sessions for the application.
    member user_background_session_application_status : (AWS::SSOAdmin::UserBackgroundSessionApplicationStatus | ::String), "UserBackgroundSessionApplicationStatus", converter: AWS::SSOAdmin::Converters::UserBackgroundSessionApplicationStatus

    define_shape_methods
  end

  class GetInlinePolicyForPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the permission set.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    define_shape_methods
  end

  class GetInlinePolicyForPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inline policy that is attached to the permission set.
    #
    # **Note:**
    #
    # For `Length Constraints`, if a valid ARN is provided for a permission
    # set, it is possible for an empty inline policy to be returned.
    member inline_policy : ::String, "InlinePolicy"

    define_shape_methods
  end

  class GetPermissionsBoundaryForPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the `PermissionSet`.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    define_shape_methods
  end

  class GetPermissionsBoundaryForPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The permissions boundary attached to the specified permission set.
    member permissions_boundary : AWS::SSOAdmin::PermissionsBoundary, "PermissionsBoundary"

    define_shape_methods
  end

  # The Grant union represents the set of possible configuration options for
  # the selected grant type. Exactly one member of the union must be
  # specified, and must match the grant type selected.
  module Grant
    module Readers
      define_variant_readers(
        {as_authorization_code, Variants::AuthorizationCode, AWS::SSOAdmin::AuthorizationCodeGrant},
        {as_jwt_bearer, Variants::JwtBearer, AWS::SSOAdmin::JwtBearerGrant},
        {as_refresh_token, Variants::RefreshToken, AWS::SSOAdmin::RefreshTokenGrant},
        {as_token_exchange, Variants::TokenExchange, AWS::SSOAdmin::TokenExchangeGrant},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration options for the `authorization_code` grant type.
      class AuthorizationCode
        getter value : AWS::SSOAdmin::AuthorizationCodeGrant

        def initialize(@value : AWS::SSOAdmin::AuthorizationCodeGrant)
        end

        include Readers
        override_variant_reader(as_authorization_code, AWS::SSOAdmin::AuthorizationCodeGrant)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSOAdmin::AuthorizationCodeGrant.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration options for the
      # `urn:ietf:params:oauth:grant-type:jwt-bearer` grant type.
      class JwtBearer
        getter value : AWS::SSOAdmin::JwtBearerGrant

        def initialize(@value : AWS::SSOAdmin::JwtBearerGrant)
        end

        include Readers
        override_variant_reader(as_jwt_bearer, AWS::SSOAdmin::JwtBearerGrant)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSOAdmin::JwtBearerGrant.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration options for the `refresh_token` grant type.
      class RefreshToken
        getter value : AWS::SSOAdmin::RefreshTokenGrant

        def initialize(@value : AWS::SSOAdmin::RefreshTokenGrant)
        end

        include Readers
        override_variant_reader(as_refresh_token, AWS::SSOAdmin::RefreshTokenGrant)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSOAdmin::RefreshTokenGrant.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration options for the
      # `urn:ietf:params:oauth:grant-type:token-exchange` grant type.
      class TokenExchange
        getter value : AWS::SSOAdmin::TokenExchangeGrant

        def initialize(@value : AWS::SSOAdmin::TokenExchangeGrant)
        end

        include Readers
        override_variant_reader(as_token_exchange, AWS::SSOAdmin::TokenExchangeGrant)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSOAdmin::TokenExchangeGrant.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AuthorizationCode | Variants::JwtBearer | Variants::RefreshToken | Variants::TokenExchange | Unknown

    define_variant_factories(
      {authorization_code, AuthorizationCode, AWS::SSOAdmin::AuthorizationCodeGrant},
      {jwt_bearer, JwtBearer, AWS::SSOAdmin::JwtBearerGrant},
      {refresh_token, RefreshToken, AWS::SSOAdmin::RefreshTokenGrant},
      {token_exchange, TokenExchange, AWS::SSOAdmin::TokenExchangeGrant},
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
                 when "AuthorizationCode" then Variants::AuthorizationCode.new(pull)
                 when "JwtBearer"         then Variants::JwtBearer.new(pull)
                 when "RefreshToken"      then Variants::RefreshToken.new(pull)
                 when "TokenExchange"     then Variants::TokenExchange.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Grant",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Grant",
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
              in Variants::AuthorizationCode then "AuthorizationCode"
              in Variants::JwtBearer         then "JwtBearer"
              in Variants::RefreshToken      then "RefreshToken"
              in Variants::TokenExchange     then "TokenExchange"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSOAdmin::Grant::Unknown"))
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
        pull.read_array { arr << ::AWS::SSOAdmin::Grant.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSOAdmin::Grant.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSOAdmin::Grant.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSOAdmin::Grant.to_json(__v, json) } }
        end
      end
    end
  end

  # A structure that defines a single grant and its configuration.
  class GrantItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the selected grant.
    member grant_type : (AWS::SSOAdmin::GrantType | ::String), "GrantType", converter: AWS::SSOAdmin::Converters::GrantType, required: true

    # **Required.**
    # The configuration structure for the selected grant.
    member grant : AWS::SSOAdmin::Grant::Type, "Grant", converter: AWS::SSOAdmin::Grant, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::GrantType, GrantType,
    {AuthorizationCode, "authorization_code", ""},
    {RefreshToken, "refresh_token", ""},
    {JwtBearer, "urn:ietf:params:oauth:grant-type:jwt-bearer", ""},
    {TokenExchange, "urn:ietf:params:oauth:grant-type:token-exchange", ""},
  )

  # A structure that describes details for authentication that uses IAM.
  class IamAuthenticationMethod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An IAM policy document in JSON.
    member actor_policy : ::AWS::Document, "ActorPolicy", required: true

    define_shape_methods
  end

  # Specifies the attributes to add to your attribute-based access control
  # (ABAC) configuration.
  class InstanceAccessControlAttributeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists the attributes that are configured for ABAC in the specified IAM
    # Identity Center instance.
    member access_control_attributes : ::Array(AWS::SSOAdmin::AccessControlAttribute), "AccessControlAttributes", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::InstanceAccessControlAttributeConfigurationStatus, InstanceAccessControlAttributeConfigurationStatus,
    {Enabled, "ENABLED", ""},
    {CreationInProgress, "CREATION_IN_PROGRESS", ""},
    {CreationFailed, "CREATION_FAILED", ""},
  )

  # Provides information about the IAM Identity Center instance.
  class InstanceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Identity Center instance under which the operation will
    # be executed. For more information about ARNs, see [Amazon Resource
    # Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn"

    # The identifier of the identity store that is connected to the Identity
    # Center instance.
    member identity_store_id : ::String, "IdentityStoreId"

    # The ARN of the identity store that is connected to the Identity Center
    # instance.
    member identity_store_arn : ::String, "IdentityStoreArn"

    # The Amazon Web Services account ID number of the owner of the Identity
    # Center instance.
    member owner_account_id : ::String, "OwnerAccountId"

    # The name of the Identity Center instance.
    member name : ::String, "Name"

    # The date and time that the Identity Center instance was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The current status of this Identity Center instance.
    member status : (AWS::SSOAdmin::InstanceStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::InstanceStatus

    # Provides additional context about the current status of the IAM
    # Identity Center instance. This field is particularly useful when an
    # instance is in a non-ACTIVE state, such as CREATE_FAILED. When an
    # instance creation fails, this field contains information about the
    # cause, which may include issues with KMS key configuration or
    # insufficient permissions.
    member status_reason : ::String, "StatusReason"

    # The primary Region where the IAM Identity Center instance was
    # originally enabled. The primary Region cannot be removed.
    member primary_region : ::String, "PrimaryRegion"

    # The list of Regions enabled in the IAM Identity Center instance,
    # including Regions with ACTIVE, ADDING, or REMOVING status.
    member regions : ::Array(AWS::SSOAdmin::RegionMetadata), "Regions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::InstanceStatus, InstanceStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {Active, "ACTIVE", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error,
  # exception, or failure with an internal server.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::JwksRetrievalOption, JwksRetrievalOption,
    {OpenIdDiscovery, "OPEN_ID_DISCOVERY", ""},
  )

  # A structure that defines configuration settings for an application that
  # supports the JWT Bearer Token Authorization Grant. The
  # `AuthorizedAudience` field is the aud claim. For more information, see
  # [RFC 7523](https://datatracker.ietf.org/doc/html/rfc7523).
  class JwtBearerGrant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of allowed token issuers trusted by the Identity Center
    # instances for this application.
    #
    # **Note:**
    #
    # `AuthorizedTokenIssuers` is required when the grant type is
    # `JwtBearerGrant`.
    member authorized_token_issuers : ::Array(AWS::SSOAdmin::AuthorizedTokenIssuer), "AuthorizedTokenIssuers"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::KmsKeyStatus, KmsKeyStatus,
    {Updating, "UPDATING", ""},
    {Enabled, "ENABLED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::KmsKeyType, KmsKeyType,
    {AwsOwnedKmsKey, "AWS_OWNED_KMS_KEY", ""},
    {CustomerManagedKey, "CUSTOMER_MANAGED_KEY", ""},
  )

  class ListAccountAssignmentCreationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # The maximum number of results to display for the assignment.
    member max_results : ::Int32, "MaxResults"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    # Filters results based on the passed attribute value.
    member filter : AWS::SSOAdmin::OperationStatusFilter, "Filter"

    define_shape_methods
  end

  class ListAccountAssignmentCreationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status object for the account assignment creation operation.
    member account_assignments_creation_status : ::Array(AWS::SSOAdmin::AccountAssignmentOperationStatusMetadata), "AccountAssignmentsCreationStatus"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAccountAssignmentDeletionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # The maximum number of results to display for the assignment.
    member max_results : ::Int32, "MaxResults"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    # Filters results based on the passed attribute value.
    member filter : AWS::SSOAdmin::OperationStatusFilter, "Filter"

    define_shape_methods
  end

  class ListAccountAssignmentDeletionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status object for the account assignment deletion operation.
    member account_assignments_deletion_status : ::Array(AWS::SSOAdmin::AccountAssignmentOperationStatusMetadata), "AccountAssignmentsDeletionStatus"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A structure that describes a filter for account assignments.
  class ListAccountAssignmentsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID number of an Amazon Web Services account that filters the
    # results in the response.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class ListAccountAssignmentsForPrincipalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the instance of IAM Identity Center that contains
    # the principal.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # Specifies the principal for which you want to retrieve the list of
    # account assignments.
    member principal_id : ::String, "PrincipalId", required: true

    # **Required.**
    # Specifies the type of the principal.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType, required: true

    # Specifies an Amazon Web Services account ID number. Results are
    # filtered to only those that match this ID number.
    member filter : AWS::SSOAdmin::ListAccountAssignmentsFilter, "Filter"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "NextToken"

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAccountAssignmentsForPrincipalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array list of the account assignments for the principal.
    member account_assignments : ::Array(AWS::SSOAdmin::AccountAssignmentForPrincipal), "AccountAssignments"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAccountAssignmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The identifier of the Amazon Web Services account from which to list
    # the assignments.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The ARN of the permission set from which to list assignments.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # The maximum number of results to display for the assignment.
    member max_results : ::Int32, "MaxResults"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAccountAssignmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of assignments that match the input Amazon Web Services
    # account and permission set.
    member account_assignments : ::Array(AWS::SSOAdmin::AccountAssignment), "AccountAssignments"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAccountsForProvisionedPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the PermissionSet from which the associated Amazon Web
    # Services accounts will be listed.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # The permission set provisioning status for an Amazon Web Services
    # account.
    member provisioning_status : (AWS::SSOAdmin::ProvisioningStatus | ::String), "ProvisioningStatus", converter: AWS::SSOAdmin::Converters::ProvisioningStatus

    # The maximum number of results to display for the PermissionSet.
    member max_results : ::Int32, "MaxResults"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAccountsForProvisionedPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of Amazon Web Services `AccountIds`.
    member account_ids : ::Array(::String), "AccountIds"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationAccessScopesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application.
    member application_arn : ::String, "ApplicationArn", required: true

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationAccessScopesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array list of access scopes and their authorized targets that are
    # associated with the application.
    member scopes : ::Array(AWS::SSOAdmin::ScopeDetails), "Scopes", required: true

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A structure that describes a filter for application assignments.
  class ListApplicationAssignmentsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of an application.
    member application_arn : ::String, "ApplicationArn"

    define_shape_methods
  end

  class ListApplicationAssignmentsForPrincipalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the instance of IAM Identity Center that contains principal
    # and applications.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # Specifies the unique identifier of the principal for which you want to
    # retrieve its assignments.
    member principal_id : ::String, "PrincipalId", required: true

    # **Required.**
    # Specifies the type of the principal for which you want to retrieve its
    # assignments.
    member principal_type : (AWS::SSOAdmin::PrincipalType | ::String), "PrincipalType", converter: AWS::SSOAdmin::Converters::PrincipalType, required: true

    # Filters the output to include only assignments associated with the
    # application that has the specified ARN.
    member filter : AWS::SSOAdmin::ListApplicationAssignmentsFilter, "Filter"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "NextToken"

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListApplicationAssignmentsForPrincipalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array list of the application assignments for the specified
    # principal.
    member application_assignments : ::Array(AWS::SSOAdmin::ApplicationAssignmentForPrincipal), "ApplicationAssignments"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationAssignmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application.
    member application_arn : ::String, "ApplicationArn", required: true

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationAssignmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of users assigned to an application.
    member application_assignments : ::Array(AWS::SSOAdmin::ApplicationAssignment), "ApplicationAssignments"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationAuthenticationMethodsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application with the authentication methods
    # you want to list.
    member application_arn : ::String, "ApplicationArn", required: true

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationAuthenticationMethodsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array list of authentication methods for the specified application.
    member authentication_methods : ::Array(AWS::SSOAdmin::AuthenticationMethodItem), "AuthenticationMethods"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationGrantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application whose grants you want to list.
    member application_arn : ::String, "ApplicationArn", required: true

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationGrantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array list of structures that describe the requested grants.
    member grants : ::Array(AWS::SSOAdmin::GrantItem), "Grants", required: true

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array list of structures that describe application providers.
    member application_providers : ::Array(AWS::SSOAdmin::ApplicationProvider), "ApplicationProviders"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A structure that describes a filter for applications.
  class ListApplicationsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Web Services account ID number that filters the results in
    # the response.
    member application_account : ::String, "ApplicationAccount"

    # The ARN of an application provider that can filter the results in the
    # response.
    member application_provider : ::String, "ApplicationProvider"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center application under which the
    # operation will run. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "NextToken"

    # Filters response results.
    member filter : AWS::SSOAdmin::ListApplicationsFilter, "Filter"

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves all applications associated with the instance.
    member applications : ::Array(AWS::SSOAdmin::Application), "Applications"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomerManagedPolicyReferencesInPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the `PermissionSet`.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # The maximum number of results to display for the list call.
    member max_results : ::Int32, "MaxResults"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCustomerManagedPolicyReferencesInPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the names and paths of the customer managed policies that
    # you have attached to your permission set.
    member customer_managed_policy_references : ::Array(AWS::SSOAdmin::CustomerManagedPolicyReference), "CustomerManagedPolicyReferences"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to display for the instance.
    member max_results : ::Int32, "MaxResults"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    # Specifies which Amazon Web Services Regions to list IAM Identity
    # Center instances from. Valid values:
    #
    # - `CURRENT_REGION` - Lists only the instances in the Region that you
    #   call this API from.
    # - `ALL_REGIONS` - Lists the instances that the caller owns or that are
    #   shared with the caller across all Regions.
    #
    # If you don't specify a value, the default is `CURRENT_REGION`.
    member region_scope : (AWS::SSOAdmin::RegionScope | ::String), "RegionScope", converter: AWS::SSOAdmin::Converters::RegionScope

    define_shape_methods
  end

  class ListInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the IAM Identity Center instances that the caller has access to.
    member instances : ::Array(AWS::SSOAdmin::InstanceMetadata), "Instances"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedPoliciesInPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the PermissionSet whose managed policies will be listed.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # The maximum number of results to display for the PermissionSet.
    member max_results : ::Int32, "MaxResults"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedPoliciesInPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of the AttachedManagedPolicy data type object.
    member attached_managed_policies : ::Array(AWS::SSOAdmin::AttachedManagedPolicy), "AttachedManagedPolicies"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPermissionSetProvisioningStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # The maximum number of results to display for the assignment.
    member max_results : ::Int32, "MaxResults"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    # Filters results based on the passed attribute value.
    member filter : AWS::SSOAdmin::OperationStatusFilter, "Filter"

    define_shape_methods
  end

  class ListPermissionSetProvisioningStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status object for the permission set provisioning operation.
    member permission_sets_provisioning_status : ::Array(AWS::SSOAdmin::PermissionSetProvisioningStatusMetadata), "PermissionSetsProvisioningStatus"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPermissionSetsProvisionedToAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The identifier of the Amazon Web Services account from which to list
    # the assignments.
    member account_id : ::String, "AccountId", required: true

    # The status object for the permission set provisioning operation.
    member provisioning_status : (AWS::SSOAdmin::ProvisioningStatus | ::String), "ProvisioningStatus", converter: AWS::SSOAdmin::Converters::ProvisioningStatus

    # The maximum number of results to display for the assignment.
    member max_results : ::Int32, "MaxResults"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPermissionSetsProvisionedToAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    # Defines the level of access that an Amazon Web Services account has.
    member permission_sets : ::Array(::String), "PermissionSets"

    define_shape_methods
  end

  class ListPermissionSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    # The maximum number of results to display for the assignment.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPermissionSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines the level of access on an Amazon Web Services account.
    member permission_sets : ::Array(::String), "PermissionSets"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRegionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    member instance_arn : ::String, "InstanceArn", required: true

    # The maximum number of results to return in a single call. Default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of Regions enabled in the IAM Identity Center instance,
    # including Regions with ACTIVE, ADDING, or REMOVING status.
    member regions : ::Array(AWS::SSOAdmin::RegionMetadata), "Regions"

    # The pagination token to be used in subsequent calls. If the value is
    # null, then there are no more entries.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn"

    # **Required.**
    # The ARN of the resource with the tags to be listed.
    member resource_arn : ::String, "ResourceArn", required: true

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A set of key-value pairs that are used to manage the resource.
    member tags : ::Array(AWS::SSOAdmin::Tag), "Tags"

    # The pagination token for the list API. Initially the value is null.
    # Use the output of previous API calls to make subsequent calls.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTrustedTokenIssuersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the instance of IAM Identity Center with the
    # trusted token issuer configurations that you want to list.
    member instance_arn : ::String, "InstanceArn", required: true

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    member max_results : ::Int32, "MaxResults"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTrustedTokenIssuersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array list of the trusted token issuer configurations.
    member trusted_token_issuers : ::Array(AWS::SSOAdmin::TrustedTokenIssuerMetadata), "TrustedTokenIssuers"

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The network access controls for your Identity Center instance. These
  # controls restrict which networks can reach your instance and
  # applications.
  class NetworkConfigurationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether access to your Identity Center instance and to
    # applications must originate from a VPC endpoint. When this value is
    # `true` and no other field is specified, access is allowed from any VPC
    # in your organization, or from any VPC in the Amazon Web Services
    # account for an account instance, and applies to all applications. When
    # this value is `false`, no network access control is enforced and the
    # values of `RestrictSourceVpcs`, `AllowSourceIps`, and
    # `ExcludeApplicationArns` are cleared.
    member vpce_access_required : ::Bool, "VpceAccessRequired", required: true

    # Limits access to the VPC endpoints in the VPCs that you specify. These
    # VPCs must be in your organization, or in the Amazon Web Services
    # account for an account instance. If you don't specify this value,
    # access is allowed from any VPC in your organization or Amazon Web
    # Services account.
    member restrict_source_vpcs : ::Array(::String), "RestrictSourceVpcs"

    # Allows access from the IPv4 or IPv6 CIDR blocks that you specify, in
    # addition to the VPCs allowed by `RestrictSourceVpcs`. If you don't
    # specify this value, no additional IP address ranges are allowed.
    member allow_source_ips : ::Array(::String), "AllowSourceIps"

    # Exempts the applications that you specify from the network access
    # control, so that access to them is unchanged. You can specify both
    # Amazon Web Services managed applications and customer managed
    # applications, and you can use wildcards. These applications are not
    # restricted by `RestrictSourceVpcs` or `AllowSourceIps`. If you don't
    # specify this value, the controls apply to all applications.
    member exclude_application_arns : ::Array(::String), "ExcludeApplicationArns"

    define_shape_methods
  end

  # A structure that describes configuration settings for a trusted token
  # issuer that supports OpenID Connect (OIDC) and JSON Web Tokens (JWTs).
  class OidcJwtConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL that IAM Identity Center uses for OpenID Discovery. OpenID
    # Discovery is used to obtain the information required to verify the
    # tokens that the trusted token issuer generates.
    member issuer_url : ::String, "IssuerUrl", required: true

    # **Required.**
    # The path of the source attribute in the JWT from the trusted token
    # issuer. The attribute mapped by this JMESPath expression is compared
    # against the attribute mapped by `IdentityStoreAttributePath` when a
    # trusted token issuer token is exchanged for an IAM Identity Center
    # token.
    member claim_attribute_path : ::String, "ClaimAttributePath", required: true

    # **Required.**
    # The path of the destination attribute in a JWT from IAM Identity
    # Center. The attribute mapped by this JMESPath expression is compared
    # against the attribute mapped by `ClaimAttributePath` when a trusted
    # token issuer token is exchanged for an IAM Identity Center token.
    member identity_store_attribute_path : ::String, "IdentityStoreAttributePath", required: true

    # **Required.**
    # The method that the trusted token issuer can use to retrieve the JSON
    # Web Key Set used to verify a JWT.
    member jwks_retrieval_option : (AWS::SSOAdmin::JwksRetrievalOption | ::String), "JwksRetrievalOption", converter: AWS::SSOAdmin::Converters::JwksRetrievalOption, required: true

    define_shape_methods
  end

  # A structure that describes updated configuration settings for a trusted
  # token issuer that supports OpenID Connect (OIDC) and JSON Web Tokens
  # (JWTs).
  class OidcJwtUpdateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The path of the source attribute in the JWT from the trusted token
    # issuer. The attribute mapped by this JMESPath expression is compared
    # against the attribute mapped by `IdentityStoreAttributePath` when a
    # trusted token issuer token is exchanged for an IAM Identity Center
    # token.
    member claim_attribute_path : ::String, "ClaimAttributePath"

    # The path of the destination attribute in a JWT from IAM Identity
    # Center. The attribute mapped by this JMESPath expression is compared
    # against the attribute mapped by `ClaimAttributePath` when a trusted
    # token issuer token is exchanged for an IAM Identity Center token.
    member identity_store_attribute_path : ::String, "IdentityStoreAttributePath"

    # The method that the trusted token issuer can use to retrieve the JSON
    # Web Key Set used to verify a JWT.
    member jwks_retrieval_option : (AWS::SSOAdmin::JwksRetrievalOption | ::String), "JwksRetrievalOption", converter: AWS::SSOAdmin::Converters::JwksRetrievalOption

    define_shape_methods
  end

  # Filters the operation status list based on the passed attribute value.
  class OperationStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters the list operations result based on the status attribute.
    member status : (AWS::SSOAdmin::StatusValues | ::String), "Status", converter: AWS::SSOAdmin::Converters::StatusValues

    define_shape_methods
  end

  # An entity that contains IAM policies.
  class PermissionSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the permission set.
    member name : ::String, "Name"

    # The ARN of the permission set. For more information about ARNs, see
    # [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member permission_set_arn : ::String, "PermissionSetArn"

    # The description of the PermissionSet.
    member description : ::String, "Description"

    # The date that the permission set was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The length of time that the application user sessions are valid for in
    # the ISO-8601 standard.
    member session_duration : ::String, "SessionDuration"

    # Used to redirect users within the application during the federation
    # authentication process.
    member relay_state : ::String, "RelayState"

    define_shape_methods
  end

  # A structure that is used to provide the status of the provisioning
  # operation for a specified permission set.
  class PermissionSetProvisioningStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the permission set provisioning process.
    member status : (AWS::SSOAdmin::StatusValues | ::String), "Status", converter: AWS::SSOAdmin::Converters::StatusValues

    # The identifier for tracking the request operation that is generated by
    # the universally unique identifier (UUID) workflow.
    member request_id : ::String, "RequestId"

    # The identifier of the Amazon Web Services account from which to list
    # the assignments.
    member account_id : ::String, "AccountId"

    # The ARN of the permission set that is being provisioned. For more
    # information about ARNs, see [Amazon Resource Names (ARNs) and Amazon
    # Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member permission_set_arn : ::String, "PermissionSetArn"

    # The message that contains an error or exception in case of an
    # operation failure.
    member failure_reason : ::String, "FailureReason"

    # The date that the permission set was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about the permission set provisioning status.
  class PermissionSetProvisioningStatusMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the permission set provisioning process.
    member status : (AWS::SSOAdmin::StatusValues | ::String), "Status", converter: AWS::SSOAdmin::Converters::StatusValues

    # The identifier for tracking the request operation that is generated by
    # the universally unique identifier (UUID) workflow.
    member request_id : ::String, "RequestId"

    # The date that the permission set was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Specifies the configuration of the Amazon Web Services managed or
  # customer managed policy that you want to set as a permissions boundary.
  # Specify either `CustomerManagedPolicyReference` to use the name and path
  # of a customer managed policy, or `ManagedPolicyArn` to use the ARN of an
  # Amazon Web Services managed policy. A permissions boundary represents
  # the maximum permissions that any policy can grant your role. For more
  # information, see [Permissions boundaries for IAM
  # entities](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_boundaries.html)
  # in the *IAM User Guide*.
  #
  # **Important:**
  #
  # Policies used as permissions boundaries don't provide permissions. You
  # must also attach an IAM policy to the role. To learn how the effective
  # permissions for a role are evaluated, see [IAM JSON policy evaluation
  # logic](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_evaluation-logic.html)
  # in the *IAM User Guide*.
  class PermissionsBoundary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the name and path of a customer managed policy. You must
    # have an IAM policy that matches the name and path in each Amazon Web
    # Services account where you want to deploy your permission set.
    member customer_managed_policy_reference : AWS::SSOAdmin::CustomerManagedPolicyReference, "CustomerManagedPolicyReference"

    # The Amazon Web Services managed policy ARN that you want to attach to
    # a permission set as a permissions boundary.
    member managed_policy_arn : ::String, "ManagedPolicyArn"

    define_shape_methods
  end

  # A structure that describes the options for the access portal associated
  # with an application.
  class PortalOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that describes the sign-in options for the access portal.
    member sign_in_options : AWS::SSOAdmin::SignInOptions, "SignInOptions"

    # Indicates whether this application is visible in the access portal.
    member visibility : (AWS::SSOAdmin::ApplicationVisibility | ::String), "Visibility", default: AWS::SSOAdmin::ApplicationVisibility::Enabled, converter: AWS::SSOAdmin::Converters::ApplicationVisibility

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::PrincipalType, PrincipalType,
    {User, "USER", ""},
    {Group, "GROUP", ""},
  )

  class ProvisionPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the permission set.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # TargetID is an Amazon Web Services account identifier, (For example,
    # 123456789012).
    member target_id : ::String, "TargetId"

    # **Required.**
    # The entity type for which the assignment will be created.
    member target_type : (AWS::SSOAdmin::ProvisionTargetType | ::String), "TargetType", converter: AWS::SSOAdmin::Converters::ProvisionTargetType, required: true

    define_shape_methods
  end

  class ProvisionPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status object for the permission set provisioning operation.
    member permission_set_provisioning_status : AWS::SSOAdmin::PermissionSetProvisioningStatus, "PermissionSetProvisioningStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::ProvisionTargetType, ProvisionTargetType,
    {AwsAccount, "AWS_ACCOUNT", ""},
    {AllProvisionedAccounts, "ALL_PROVISIONED_ACCOUNTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::ProvisioningStatus, ProvisioningStatus,
    {LatestPermissionSetProvisioned, "LATEST_PERMISSION_SET_PROVISIONED", ""},
    {LatestPermissionSetNotProvisioned, "LATEST_PERMISSION_SET_NOT_PROVISIONED", ""},
  )

  class PutApplicationAccessScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the access scope to be associated with the
    # specified targets.
    member scope : ::String, "Scope", required: true

    # Specifies an array list of ARNs that represent the authorized targets
    # for this access scope.
    member authorized_targets : ::Array(::String), "AuthorizedTargets"

    # **Required.**
    # Specifies the ARN of the application with the access scope with the
    # targets to add or update.
    member application_arn : ::String, "ApplicationArn", required: true

    define_shape_methods
  end

  class PutApplicationAssignmentConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application. For more information about ARNs,
    # see [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # If `AssignmentsRequired` is `true` (default value), users don’t have
    # access to the application unless an assignment is created using the
    # [CreateApplicationAssignment
    # API](https://docs.aws.amazon.com/singlesignon/latest/APIReference/API_CreateApplicationAssignment.html).
    # If `false`, all users have access to the application.
    member assignment_required : ::Bool, "AssignmentRequired", required: true

    define_shape_methods
  end

  class PutApplicationAssignmentConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutApplicationAuthenticationMethodRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application with the authentication method to
    # add or update.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # Specifies the type of the authentication method that you want to add
    # or update.
    member authentication_method_type : (AWS::SSOAdmin::AuthenticationMethodType | ::String), "AuthenticationMethodType", converter: AWS::SSOAdmin::Converters::AuthenticationMethodType, required: true

    # **Required.**
    # Specifies a structure that describes the authentication method to add
    # or update. The structure type you provide is determined by the
    # `AuthenticationMethodType` parameter.
    member authentication_method : AWS::SSOAdmin::AuthenticationMethod::Type, "AuthenticationMethod", converter: AWS::SSOAdmin::AuthenticationMethod, required: true

    define_shape_methods
  end

  class PutApplicationGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application to update.
    member application_arn : ::String, "ApplicationArn", required: true

    # **Required.**
    # Specifies the type of grant to update.
    member grant_type : (AWS::SSOAdmin::GrantType | ::String), "GrantType", converter: AWS::SSOAdmin::Converters::GrantType, required: true

    # **Required.**
    # Specifies a structure that describes the grant to update.
    member grant : AWS::SSOAdmin::Grant::Type, "Grant", converter: AWS::SSOAdmin::Grant, required: true

    define_shape_methods
  end

  class PutApplicationSessionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the application for which to update
    # the session configuration.
    member application_arn : ::String, "ApplicationArn", required: true

    # The status of user background sessions for the application.
    member user_background_session_application_status : (AWS::SSOAdmin::UserBackgroundSessionApplicationStatus | ::String), "UserBackgroundSessionApplicationStatus", converter: AWS::SSOAdmin::Converters::UserBackgroundSessionApplicationStatus

    define_shape_methods
  end

  class PutApplicationSessionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutInlinePolicyToPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the permission set.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # **Required.**
    # The inline policy to attach to a PermissionSet.
    member inline_policy : ::String, "InlinePolicy", required: true

    define_shape_methods
  end

  class PutInlinePolicyToPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutPermissionsBoundaryToPermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the `PermissionSet`.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # **Required.**
    # The permissions boundary that you want to attach to a `PermissionSet`.
    member permissions_boundary : AWS::SSOAdmin::PermissionsBoundary, "PermissionsBoundary", required: true

    define_shape_methods
  end

  class PutPermissionsBoundaryToPermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure that defines configuration settings for an application that
  # supports the OAuth 2.0 Refresh Token Grant. For more, see [RFC
  # 6749](https://datatracker.ietf.org/doc/html/rfc6749#section-1.5).
  class RefreshTokenGrant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about an enabled Region of an IAM Identity Center
  # instance, including the Region name, status, date added, and whether it
  # is the primary Region.
  class RegionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region name.
    member region_name : ::String, "RegionName"

    # The current status of the Region. Valid values are ACTIVE (Region is
    # operational), ADDING (Region extension workflow is in progress), or
    # REMOVING (Region removal workflow is in progress).
    member status : (AWS::SSOAdmin::RegionStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::RegionStatus

    # The timestamp when the Region was added to the IAM Identity Center
    # instance. For the primary Region, this is the instance creation time.
    member added_date : ::Time, "AddedDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether this is the primary Region where the IAM Identity
    # Center instance was originally enabled. The primary Region cannot be
    # removed.
    member is_primary_region : ::Bool, "IsPrimaryRegion", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::RegionScope, RegionScope,
    {CurrentRegion, "CURRENT_REGION", ""},
    {AllRegions, "ALL_REGIONS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::RegionStatus, RegionStatus,
    {Active, "ACTIVE", ""},
    {Adding, "ADDING", ""},
    {Removing, "REMOVING", ""},
  )

  class RemoveRegionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The name of the Amazon Web Services Region to remove from the IAM
    # Identity Center instance. The Region name must be 1-32 characters long
    # and follow the pattern of Amazon Web Services Region names (for
    # example, us-east-1). The primary Region cannot be removed.
    member region_name : ::String, "RegionName", required: true

    define_shape_methods
  end

  class RemoveRegionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the Region after the remove operation. The status is
    # REMOVING when the asynchronous workflow is in progress. The Region
    # record is deleted when the workflow completes.
    member status : (AWS::SSOAdmin::RegionStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::RegionStatus

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the resource not found exception.
    member reason : (AWS::SSOAdmin::ResourceNotFoundExceptionReason | ::String), "Reason", converter: AWS::SSOAdmin::Converters::ResourceNotFoundExceptionReason

    define_shape_methods
  end

  # Indicates that a requested resource is not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::ResourceNotFoundExceptionReason, ResourceNotFoundExceptionReason,
    {KmsNotFoundException, "KMS_NotFoundException", ""},
  )

  # A structure that describes the configuration of a resource server.
  class ResourceServerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the IAM Identity Center access scopes that are associated
    # with this resource server.
    member scopes : ::Hash(::String, AWS::SSOAdmin::ResourceServerScopeDetails), "Scopes"

    define_shape_methods
  end

  # A structure that describes details for an IAM Identity Center access
  # scope that is associated with a resource server.
  class ResourceServerScopeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of an access scope for a resource server.
    member long_description : ::String, "LongDescription"

    # The title of an access scope for a resource server.
    member detailed_title : ::String, "DetailedTitle"

    define_shape_methods
  end

  # A structure that describes an IAM Identity Center access scope and its
  # authorized targets.
  class ScopeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the access scope.
    member scope : ::String, "Scope", required: true

    # An array list of ARNs of applications.
    member authorized_targets : ::Array(::String), "AuthorizedTargets"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that the principal has crossed the permitted number of
  # resources that can be created.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # A structure that describes the sign-in options for an application
  # portal.
  class SignInOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This determines how IAM Identity Center navigates the user to the
    # target application. It can be one of the following values:
    #
    # - `APPLICATION`: IAM Identity Center redirects the customer to the
    #   configured `ApplicationUrl`.
    # - `IDENTITY_CENTER`: IAM Identity Center uses SAML identity-provider
    #   initiated authentication to sign the customer directly into a
    #   SAML-based application.
    member origin : (AWS::SSOAdmin::SignInOrigin | ::String), "Origin", converter: AWS::SSOAdmin::Converters::SignInOrigin, required: true

    # The URL that accepts authentication requests for an application. This
    # is a required parameter if the `Origin` parameter is `APPLICATION`.
    member application_url : ::String, "ApplicationUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::SignInOrigin, SignInOrigin,
    {IdentityCenter, "IDENTITY_CENTER", ""},
    {Application, "APPLICATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::StatusValues, StatusValues,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # A set of key-value pairs that are used to manage the resource. Tags can
  # only be applied to permission sets and cannot be applied to
  # corresponding roles that IAM Identity Center creates in Amazon Web
  # Services accounts.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key for the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn"

    # **Required.**
    # The ARN of the resource with the tags to be listed.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A set of key-value pairs that are used to manage the resource.
    member tags : ::Array(AWS::SSOAdmin::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::TargetType, TargetType,
    {AwsAccount, "AWS_ACCOUNT", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the throttling exception.
    member reason : (AWS::SSOAdmin::ThrottlingExceptionReason | ::String), "Reason", converter: AWS::SSOAdmin::Converters::ThrottlingExceptionReason

    define_shape_methods
  end

  # Indicates that the principal has crossed the throttling limits of the
  # API operations.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::ThrottlingExceptionReason, ThrottlingExceptionReason,
    {KmsThrottlingException, "KMS_ThrottlingException", ""},
  )

  # A structure that defines configuration settings for an application that
  # supports the OAuth 2.0 Token Exchange Grant. For more information, see
  # [RFC 8693](https://datatracker.ietf.org/doc/html/rfc8693).
  class TokenExchangeGrant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure that describes the configuration of a trusted token issuer.
  # The structure and available settings are determined by the type of the
  # trusted token issuer.
  module TrustedTokenIssuerConfiguration
    module Readers
      define_variant_readers(
        {as_oidc_jwt_configuration, Variants::OidcJwtConfiguration, AWS::SSOAdmin::OidcJwtConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A structure that describes the settings for a trusted token issuer
      # that works with OpenID Connect (OIDC) by using JSON Web Tokens (JWT).
      class OidcJwtConfiguration
        getter value : AWS::SSOAdmin::OidcJwtConfiguration

        def initialize(@value : AWS::SSOAdmin::OidcJwtConfiguration)
        end

        include Readers
        override_variant_reader(as_oidc_jwt_configuration, AWS::SSOAdmin::OidcJwtConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSOAdmin::OidcJwtConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OidcJwtConfiguration | Unknown

    define_variant_factories(
      {oidc_jwt_configuration, OidcJwtConfiguration, AWS::SSOAdmin::OidcJwtConfiguration},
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
                 when "OidcJwtConfiguration" then Variants::OidcJwtConfiguration.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TrustedTokenIssuerConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TrustedTokenIssuerConfiguration",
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
              in Variants::OidcJwtConfiguration then "OidcJwtConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSOAdmin::TrustedTokenIssuerConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::SSOAdmin::TrustedTokenIssuerConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSOAdmin::TrustedTokenIssuerConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSOAdmin::TrustedTokenIssuerConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSOAdmin::TrustedTokenIssuerConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # A structure that describes a trusted token issuer.
  class TrustedTokenIssuerMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the trusted token issuer configuration in the instance of
    # IAM Identity Center.
    member trusted_token_issuer_arn : ::String, "TrustedTokenIssuerArn"

    # The name of the trusted token issuer configuration in the instance of
    # IAM Identity Center.
    member name : ::String, "Name"

    # The type of trusted token issuer.
    member trusted_token_issuer_type : (AWS::SSOAdmin::TrustedTokenIssuerType | ::String), "TrustedTokenIssuerType", converter: AWS::SSOAdmin::Converters::TrustedTokenIssuerType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::TrustedTokenIssuerType, TrustedTokenIssuerType,
    {OidcJwt, "OIDC_JWT", ""},
  )

  # A structure that contains details to be updated for a trusted token issuer
  # configuration. The structure and settings that you can include depend on
  # the type of the trusted token issuer being updated.
  module TrustedTokenIssuerUpdateConfiguration
    module Readers
      define_variant_readers(
        {as_oidc_jwt_configuration, Variants::OidcJwtConfiguration, AWS::SSOAdmin::OidcJwtUpdateConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A structure that describes an updated configuration for a trusted
      # token issuer that uses OpenID Connect (OIDC) with JSON web tokens
      # (JWT).
      class OidcJwtConfiguration
        getter value : AWS::SSOAdmin::OidcJwtUpdateConfiguration

        def initialize(@value : AWS::SSOAdmin::OidcJwtUpdateConfiguration)
        end

        include Readers
        override_variant_reader(as_oidc_jwt_configuration, AWS::SSOAdmin::OidcJwtUpdateConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSOAdmin::OidcJwtUpdateConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OidcJwtConfiguration | Unknown

    define_variant_factories(
      {oidc_jwt_configuration, OidcJwtConfiguration, AWS::SSOAdmin::OidcJwtUpdateConfiguration},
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
                 when "OidcJwtConfiguration" then Variants::OidcJwtConfiguration.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TrustedTokenIssuerUpdateConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TrustedTokenIssuerUpdateConfiguration",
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
              in Variants::OidcJwtConfiguration then "OidcJwtConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSOAdmin::TrustedTokenIssuerUpdateConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::SSOAdmin::TrustedTokenIssuerUpdateConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSOAdmin::TrustedTokenIssuerUpdateConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSOAdmin::TrustedTokenIssuerUpdateConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSOAdmin::TrustedTokenIssuerUpdateConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn"

    # **Required.**
    # The ARN of the resource with the tags to be listed.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The keys of tags that are attached to the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A structure that describes the options for the access portal associated
  # with an application that can be updated.
  class UpdateApplicationPortalOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member sign_in_options : AWS::SSOAdmin::SignInOptions, "SignInOptions"

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the application. For more information about ARNs,
    # see [Amazon Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member application_arn : ::String, "ApplicationArn", required: true

    # Specifies the updated name for the application.
    member name : ::String, "Name"

    # The description of the .
    member description : ::String, "Description"

    # Specifies whether the application is enabled or disabled.
    member status : (AWS::SSOAdmin::ApplicationStatus | ::String), "Status", converter: AWS::SSOAdmin::Converters::ApplicationStatus

    # A structure that describes the options for the portal associated with
    # an application.
    member portal_options : AWS::SSOAdmin::UpdateApplicationPortalOptions, "PortalOptions"

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateInstanceAccessControlAttributeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # Updates the attributes for your ABAC configuration.
    member instance_access_control_attribute_configuration : AWS::SSOAdmin::InstanceAccessControlAttributeConfiguration, "InstanceAccessControlAttributeConfiguration", required: true

    define_shape_methods
  end

  class UpdateInstanceAccessControlAttributeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Updates the instance name.
    member name : ::String, "Name"

    # **Required.**
    # The ARN of the instance of IAM Identity Center under which the
    # operation will run. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # Specifies the encryption configuration for your IAM Identity Center
    # instance. You can use this to configure customer managed KMS keys or
    # Amazon Web Services owned KMS keys for encrypting your instance data.
    #
    # **Note:**
    #
    # You can't set more than one of `EncryptionConfiguration`,
    # `PermissionSetsEnabled`, and `NetworkConfiguration` in the same
    # request. To configure more than one of them, make a separate
    # `UpdateInstance` call for each. These calls can be made in parallel.
    member encryption_configuration : AWS::SSOAdmin::EncryptionConfiguration, "EncryptionConfiguration"

    # Enables permission sets for this Identity Center instance. The only
    # accepted value is `true`. After permission sets are enabled, they
    # cannot be disabled.
    member permission_sets_enabled : ::Bool, "PermissionSetsEnabled"

    # Specifies the network access controls for your Identity Center
    # instance. Use this to require that access to your instance and to
    # applications originates from VPC endpoints, and to optionally restrict
    # which VPCs are permitted, allow specific IP address ranges that bypass
    # the VPC endpoint requirement, or exempt specific applications from the
    # controls.
    #
    # If you omit `NetworkConfiguration`, the stored network configuration
    # is preserved. If you specify `NetworkConfiguration`, it replaces the
    # stored network configuration in its entirety. Any list that you omit
    # from the object, or include as an empty list, is cleared.
    member network_configuration : AWS::SSOAdmin::NetworkConfigurationInfo, "NetworkConfiguration"

    define_shape_methods
  end

  class UpdateInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePermissionSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance under which the operation
    # will be executed. For more information about ARNs, see [Amazon
    # Resource Names (ARNs) and Amazon Web Services Service
    # Namespaces](/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    member instance_arn : ::String, "InstanceArn", required: true

    # **Required.**
    # The ARN of the permission set.
    member permission_set_arn : ::String, "PermissionSetArn", required: true

    # The description of the PermissionSet.
    member description : ::String, "Description"

    # The length of time that the application user sessions are valid for in
    # the ISO-8601 standard.
    member session_duration : ::String, "SessionDuration"

    # Used to redirect users within the application during the federation
    # authentication process.
    member relay_state : ::String, "RelayState"

    define_shape_methods
  end

  class UpdatePermissionSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateTrustedTokenIssuerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the trusted token issuer configuration that you
    # want to update.
    member trusted_token_issuer_arn : ::String, "TrustedTokenIssuerArn", required: true

    # Specifies the updated name to be applied to the trusted token issuer
    # configuration.
    member name : ::String, "Name"

    # Specifies a structure with settings to apply to the specified trusted
    # token issuer. The settings that you can provide are determined by the
    # type of the trusted token issuer that you are updating.
    member trusted_token_issuer_configuration : AWS::SSOAdmin::TrustedTokenIssuerUpdateConfiguration::Type, "TrustedTokenIssuerConfiguration", converter: AWS::SSOAdmin::TrustedTokenIssuerUpdateConfiguration

    define_shape_methods
  end

  class UpdateTrustedTokenIssuerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::UserBackgroundSessionApplicationStatus, UserBackgroundSessionApplicationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the validation exception.
    member reason : (AWS::SSOAdmin::ValidationExceptionReason | ::String), "Reason", converter: AWS::SSOAdmin::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The request failed because it contains a syntax error.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSOAdmin::ValidationExceptionReason, ValidationExceptionReason,
    {KmsInvalidKeyUsageException, "KMS_InvalidKeyUsageException", ""},
    {KmsInvalidStateException, "KMS_InvalidStateException", ""},
    {KmsDisabledException, "KMS_DisabledException", ""},
  )
end
