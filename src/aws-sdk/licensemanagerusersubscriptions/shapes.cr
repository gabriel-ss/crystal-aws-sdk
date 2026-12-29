require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LicenseManagerUserSubscriptions
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Details about an Active Directory identity provider.
  class ActiveDirectoryIdentityProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The directory ID for an Active Directory identity provider.
    member directory_id : ::String, "DirectoryId"

    # The `ActiveDirectorySettings` resource contains details about the
    # Active Directory, including network access details such as domain name
    # and IP addresses, and the credential provider for user administration.
    member active_directory_settings : AWS::LicenseManagerUserSubscriptions::ActiveDirectorySettings, "ActiveDirectorySettings"

    # The type of Active Directory – either a self-managed Active
    # Directory or an Amazon Web Services Managed Active Directory.
    member active_directory_type : (AWS::LicenseManagerUserSubscriptions::ActiveDirectoryType | ::String), "ActiveDirectoryType", converter: AWS::LicenseManagerUserSubscriptions::Converters::ActiveDirectoryType

    # Whether this directory is shared from an Amazon Web Services Managed
    # Active Directory. The default value is false.
    member is_shared_active_directory : ::Bool, "IsSharedActiveDirectory"

    define_shape_methods
  end

  # Contains network access and credential details that are needed for user
  # administration in the Active Directory.
  class ActiveDirectorySettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The domain name for the Active Directory.
    member domain_name : ::String, "DomainName"

    # A list of domain IPv4 addresses that are used for the Active
    # Directory.
    member domain_ipv4_list : ::Array(::String), "DomainIpv4List"

    # A list of domain IPv6 addresses that are used for the Active
    # Directory.
    member domain_ipv6_list : ::Array(::String), "DomainIpv6List"

    # Points to the `CredentialsProvider` resource that contains information
    # about the credential provider for user administration.
    member domain_credentials_provider : AWS::LicenseManagerUserSubscriptions::CredentialsProvider::Type, "DomainCredentialsProvider", converter: AWS::LicenseManagerUserSubscriptions::CredentialsProvider

    # The `DomainNetworkSettings` resource contains an array of subnets that
    # apply for the Active Directory.
    member domain_network_settings : AWS::LicenseManagerUserSubscriptions::DomainNetworkSettings, "DomainNetworkSettings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManagerUserSubscriptions::ActiveDirectoryType, ActiveDirectoryType,
    {SelfManaged, "SELF_MANAGED", "SELF_MANAGED type of Active Directory"},
    {AwsManaged, "AWS_MANAGED", "AWS_MANAGED type of Active Directory"},
  )

  class AssociateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user name from the identity provider.
    member username : ::String, "Username", required: true

    # **Required.**
    # The ID of the EC2 instance that provides the user-based subscription.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The identity provider for the user.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider, required: true

    # The domain name of the Active Directory that contains information for
    # the user to associate.
    member domain : ::String, "Domain"

    # The tags that apply for the user association.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", identity_provider="
      @identity_provider.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Metadata that describes the associate user operation.
    member instance_user_summary : AWS::LicenseManagerUserSubscriptions::InstanceUserSummary, "InstanceUserSummary", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request couldn't be completed because it conflicted with the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateLicenseServerEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the `IdentityProvider`
    # resource that contains details about a registered identity provider.
    # In the case of Active Directory, that can be a self-managed Active
    # Directory or an Amazon Web Services Managed Active Directory that
    # contains user identity details.
    member identity_provider_arn : ::String, "IdentityProviderArn", required: true

    # **Required.**
    # The `LicenseServerSettings` resource to create for the endpoint. The
    # settings include the type of license server and the Secrets Manager
    # secret that enables administrators to add or remove users associated
    # with the license server.
    member license_server_settings : AWS::LicenseManagerUserSubscriptions::LicenseServerSettings, "LicenseServerSettings", required: true

    # The tags that apply for the license server endpoint.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_provider_arn="
      @identity_provider_arn.inspect(io)
      io << ", license_server_settings="
      @license_server_settings.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateLicenseServerEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the identity provider specified in
    # the request.
    member identity_provider_arn : ::String, "IdentityProviderArn"

    # The ARN of the `LicenseServerEndpoint` resource.
    member license_server_endpoint_arn : ::String, "LicenseServerEndpointArn"

    define_shape_methods
  end

  # Contains information about the credential provider for user
  # administration.
  module CredentialsProvider
    module Readers
      define_variant_readers(
        {as_secrets_manager_credentials_provider, Variants::SecretsManagerCredentialsProvider, AWS::LicenseManagerUserSubscriptions::SecretsManagerCredentialsProvider},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Identifies the Secrets Manager secret that contains credentials needed
      # for user administration in the Active Directory.
      class SecretsManagerCredentialsProvider
        getter value : AWS::LicenseManagerUserSubscriptions::SecretsManagerCredentialsProvider

        def initialize(@value : AWS::LicenseManagerUserSubscriptions::SecretsManagerCredentialsProvider)
        end

        include Readers
        override_variant_reader(as_secrets_manager_credentials_provider, AWS::LicenseManagerUserSubscriptions::SecretsManagerCredentialsProvider)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LicenseManagerUserSubscriptions::SecretsManagerCredentialsProvider.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SecretsManagerCredentialsProvider | Unknown

    define_variant_factories(
      {secrets_manager_credentials_provider, SecretsManagerCredentialsProvider, AWS::LicenseManagerUserSubscriptions::SecretsManagerCredentialsProvider},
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
                 when "SecretsManagerCredentialsProvider" then Variants::SecretsManagerCredentialsProvider.new(pull)
                 else                                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CredentialsProvider",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CredentialsProvider",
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
              in Variants::SecretsManagerCredentialsProvider then "SecretsManagerCredentialsProvider"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LicenseManagerUserSubscriptions::CredentialsProvider::Unknown"))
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
        pull.read_array { arr << ::AWS::LicenseManagerUserSubscriptions::CredentialsProvider.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LicenseManagerUserSubscriptions::CredentialsProvider.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LicenseManagerUserSubscriptions::CredentialsProvider.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LicenseManagerUserSubscriptions::CredentialsProvider.to_json(__v, json) } }
        end
      end
    end
  end

  class DeleteLicenseServerEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the
    # `LicenseServerEndpoint` resource to delete.
    member license_server_endpoint_arn : ::String, "LicenseServerEndpointArn", required: true

    # **Required.**
    # The type of License Server that the delete request refers to.
    member server_type : (AWS::LicenseManagerUserSubscriptions::ServerType | ::String), "ServerType", converter: AWS::LicenseManagerUserSubscriptions::Converters::ServerType, required: true

    define_shape_methods
  end

  class DeleteLicenseServerEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Shows details from the `LicenseServerEndpoint` resource that was
    # deleted.
    member license_server_endpoint : AWS::LicenseManagerUserSubscriptions::LicenseServerEndpoint, "LicenseServerEndpoint"

    define_shape_methods
  end

  class DeregisterIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that specifies details for the Active Directory identity
    # provider.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider

    # The name of the user-based subscription product.
    #
    # Valid values: `VISUAL_STUDIO_ENTERPRISE` |
    # `VISUAL_STUDIO_PROFESSIONAL` | `OFFICE_PROFESSIONAL_PLUS` |
    # `OFFICE_STANDARD` | `REMOTE_DESKTOP_SERVICES`
    member product : ::String, "Product"

    # The Amazon Resource Name (ARN) that identifies the identity provider
    # to deregister.
    member identity_provider_arn : ::String, "IdentityProviderArn"

    define_shape_methods
  end

  class DeregisterIdentityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Metadata that describes the results of an identity provider operation.
    member identity_provider_summary : AWS::LicenseManagerUserSubscriptions::IdentityProviderSummary, "IdentityProviderSummary", required: true

    define_shape_methods
  end

  class DisassociateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user name from the Active Directory identity provider for the
    # user.
    member username : ::String, "Username"

    # The ID of the EC2 instance which provides user-based subscriptions.
    member instance_id : ::String, "InstanceId"

    # An object that specifies details for the Active Directory identity
    # provider.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider

    # The Amazon Resource Name (ARN) of the user to disassociate from the
    # EC2 instance.
    member instance_user_arn : ::String, "InstanceUserArn"

    # The domain name of the Active Directory that contains information for
    # the user to disassociate.
    member domain : ::String, "Domain"

    define_shape_methods
  end

  class DisassociateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Metadata that describes the associate user operation.
    member instance_user_summary : AWS::LicenseManagerUserSubscriptions::InstanceUserSummary, "InstanceUserSummary", required: true

    define_shape_methods
  end

  # Contains network settings for the Active Directory domain.
  class DomainNetworkSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains a list of subnets that apply for the Active Directory domain.
    member subnets : ::Array(::String), "Subnets", required: true

    define_shape_methods
  end

  # A filter name and value pair that is used to return more specific
  # results from a describe or list operation. You can use filters can be
  # used to match a set of resources by specific criteria, such as tags,
  # attributes, or IDs.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of an attribute to use as a filter.
    member attribute : ::String, "Attribute"

    # The type of search (For example, eq, geq, leq)
    member operation : ::String, "Operation"

    # Value of the filter.
    member value : ::String, "Value"

    define_shape_methods
  end

  # Refers to an identity provider.
  module IdentityProvider
    module Readers
      define_variant_readers(
        {as_active_directory_identity_provider, Variants::ActiveDirectoryIdentityProvider, AWS::LicenseManagerUserSubscriptions::ActiveDirectoryIdentityProvider},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The `ActiveDirectoryIdentityProvider` resource contains settings and
      # other details about a specific Active Directory identity provider.
      class ActiveDirectoryIdentityProvider
        getter value : AWS::LicenseManagerUserSubscriptions::ActiveDirectoryIdentityProvider

        def initialize(@value : AWS::LicenseManagerUserSubscriptions::ActiveDirectoryIdentityProvider)
        end

        include Readers
        override_variant_reader(as_active_directory_identity_provider, AWS::LicenseManagerUserSubscriptions::ActiveDirectoryIdentityProvider)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LicenseManagerUserSubscriptions::ActiveDirectoryIdentityProvider.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ActiveDirectoryIdentityProvider | Unknown

    define_variant_factories(
      {active_directory_identity_provider, ActiveDirectoryIdentityProvider, AWS::LicenseManagerUserSubscriptions::ActiveDirectoryIdentityProvider},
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
                 when "ActiveDirectoryIdentityProvider" then Variants::ActiveDirectoryIdentityProvider.new(pull)
                 else                                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentityProvider",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentityProvider",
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
              in Variants::ActiveDirectoryIdentityProvider then "ActiveDirectoryIdentityProvider"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LicenseManagerUserSubscriptions::IdentityProvider::Unknown"))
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
        pull.read_array { arr << ::AWS::LicenseManagerUserSubscriptions::IdentityProvider.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LicenseManagerUserSubscriptions::IdentityProvider.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LicenseManagerUserSubscriptions::IdentityProvider.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LicenseManagerUserSubscriptions::IdentityProvider.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes an identity provider.
  class IdentityProviderSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `IdentityProvider` resource contains information about an identity
    # provider.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider, required: true

    # **Required.**
    # The `Settings` resource contains details about the registered identity
    # provider’s product related configuration settings, such as the
    # subnets to provision VPC endpoints.
    member settings : AWS::LicenseManagerUserSubscriptions::Settings, "Settings", required: true

    # **Required.**
    # The name of the user-based subscription product.
    member product : ::String, "Product", required: true

    # **Required.**
    # The status of the identity provider.
    member status : ::String, "Status", required: true

    # The Amazon Resource Name (ARN) of the identity provider.
    member identity_provider_arn : ::String, "IdentityProviderArn"

    # The failure message associated with an identity provider.
    member failure_message : ::String, "FailureMessage"

    # The AWS Account ID of the owner of this resource.
    member owner_account_id : ::String, "OwnerAccountId"

    define_shape_methods
  end

  # Describes an EC2 instance providing user-based subscriptions.
  class InstanceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the EC2 instance, which provides user-based subscriptions.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The status of an EC2 instance resource.
    member status : ::String, "Status", required: true

    # **Required.**
    # A list of provided user-based subscription products.
    member products : ::Array(::String), "Products", required: true

    # The date of the last status check.
    member last_status_check_date : ::String, "LastStatusCheckDate"

    # The status message for an EC2 instance.
    member status_message : ::String, "StatusMessage"

    # The AWS Account ID of the owner of this resource.
    member owner_account_id : ::String, "OwnerAccountId"

    # The `IdentityProvider` resource specifies details about the identity
    # provider.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider

    define_shape_methods
  end

  # Describes users of an EC2 instance providing user-based subscriptions.
  class InstanceUserSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user name from the identity provider for the user.
    member username : ::String, "Username", required: true

    # **Required.**
    # The ID of the EC2 instance that provides user-based subscriptions.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The `IdentityProvider` resource specifies details about the identity
    # provider.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider, required: true

    # **Required.**
    # The status of a user associated with an EC2 instance.
    member status : ::String, "Status", required: true

    # The Amazon Resource Name (ARN) that identifies the instance user.
    member instance_user_arn : ::String, "InstanceUserArn"

    # The status message for users of an EC2 instance.
    member status_message : ::String, "StatusMessage"

    # The domain name of the Active Directory that contains the user
    # information for the product subscription.
    member domain : ::String, "Domain"

    # The date a user was associated with an EC2 instance.
    member association_date : ::String, "AssociationDate"

    # The date a user was disassociated from an EC2 instance.
    member disassociation_date : ::String, "DisassociationDate"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An exception occurred with the service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Information about a Remote Desktop Services (RDS) license server.
  class LicenseServer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the provisioning process for the RDS license
    # server.
    member provisioning_status : (AWS::LicenseManagerUserSubscriptions::LicenseServerEndpointProvisioningStatus | ::String), "ProvisioningStatus", converter: AWS::LicenseManagerUserSubscriptions::Converters::LicenseServerEndpointProvisioningStatus

    # The health status of the RDS license server.
    member health_status : (AWS::LicenseManagerUserSubscriptions::LicenseServerHealthStatus | ::String), "HealthStatus", converter: AWS::LicenseManagerUserSubscriptions::Converters::LicenseServerHealthStatus

    # A list of domain IPv4 addresses that are used for the RDS license
    # server.
    member ipv4_address : ::String, "Ipv4Address"

    # A list of domain IPv6 addresses that are used for the RDS license
    # server.
    member ipv6_address : ::String, "Ipv6Address"

    define_shape_methods
  end

  # Contains details about a network endpoint for a Remote Desktop Services
  # (RDS) license server.
  class LicenseServerEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the identity provider that's
    # associated with the RDS license server endpoint.
    member identity_provider_arn : ::String, "IdentityProviderArn"

    # The type of license server.
    member server_type : (AWS::LicenseManagerUserSubscriptions::ServerType | ::String), "ServerType", converter: AWS::LicenseManagerUserSubscriptions::Converters::ServerType

    # The `ServerEndpoint` resource contains the network address of the RDS
    # license server endpoint.
    member server_endpoint : AWS::LicenseManagerUserSubscriptions::ServerEndpoint, "ServerEndpoint"

    # The message associated with the provisioning status, if there is one.
    member status_message : ::String, "StatusMessage"

    # The ID of the license server endpoint.
    member license_server_endpoint_id : ::String, "LicenseServerEndpointId"

    # The ARN of the `ServerEndpoint` resource for the RDS license server.
    member license_server_endpoint_arn : ::String, "LicenseServerEndpointArn"

    # The current state of the provisioning process for the RDS license
    # server endpoint
    member license_server_endpoint_provisioning_status : (AWS::LicenseManagerUserSubscriptions::LicenseServerEndpointProvisioningStatus | ::String), "LicenseServerEndpointProvisioningStatus", converter: AWS::LicenseManagerUserSubscriptions::Converters::LicenseServerEndpointProvisioningStatus

    # An array of `LicenseServer` resources that represent the license
    # servers that are accessed through this endpoint.
    member license_servers : ::Array(AWS::LicenseManagerUserSubscriptions::LicenseServer), "LicenseServers"

    # The timestamp when License Manager created the license server
    # endpoint.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManagerUserSubscriptions::LicenseServerEndpointProvisioningStatus, LicenseServerEndpointProvisioningStatus,
    {Provisioning, "PROVISIONING", ""},
    {ProvisioningFailed, "PROVISIONING_FAILED", ""},
    {Provisioned, "PROVISIONED", ""},
    {Deleting, "DELETING", ""},
    {DeletionFailed, "DELETION_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LicenseManagerUserSubscriptions::LicenseServerHealthStatus, LicenseServerHealthStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
  )

  # The settings to configure your license server.
  class LicenseServerSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of license server.
    member server_type : (AWS::LicenseManagerUserSubscriptions::ServerType | ::String), "ServerType", converter: AWS::LicenseManagerUserSubscriptions::Converters::ServerType, required: true

    # **Required.**
    # The `ServerSettings` resource contains the settings for your server.
    member server_settings : AWS::LicenseManagerUserSubscriptions::ServerSettings::Type, "ServerSettings", converter: AWS::LicenseManagerUserSubscriptions::ServerSettings, required: true

    define_shape_methods
  end

  class ListIdentityProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return from a single request.
    member max_results : ::Int32, "MaxResults"

    # You can use the following filters to streamline results:
    #
    # - Product
    # - DirectoryId
    member filters : ::Array(AWS::LicenseManagerUserSubscriptions::Filter), "Filters"

    # A token to specify where to start paginating. This is the nextToken
    # from a previously truncated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIdentityProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `IdentityProviderSummary` resources that contain details
    # about the Active Directory identity providers that meet the request
    # criteria.
    member identity_provider_summaries : ::Array(AWS::LicenseManagerUserSubscriptions::IdentityProviderSummary), "IdentityProviderSummaries", required: true

    # The next token used for paginated responses. When this field isn't
    # empty, there are additional elements that the service hasn't included
    # in this request. Use this token with the next request to retrieve
    # additional objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return from a single request.
    member max_results : ::Int32, "MaxResults"

    # A token to specify where to start paginating. This is the nextToken
    # from a previously truncated response.
    member next_token : ::String, "NextToken"

    # You can use the following filters to streamline results:
    #
    # - Status
    # - InstanceId
    member filters : ::Array(AWS::LicenseManagerUserSubscriptions::Filter), "Filters"

    define_shape_methods
  end

  class ListInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `InstanceSummary` resources that contain details about the
    # instances that provide user-based subscriptions and also meet the
    # request criteria.
    member instance_summaries : ::Array(AWS::LicenseManagerUserSubscriptions::InstanceSummary), "InstanceSummaries"

    # The next token used for paginated responses. When this field isn't
    # empty, there are additional elements that the service hasn't included
    # in this request. Use this token with the next request to retrieve
    # additional objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseServerEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return from a single request.
    member max_results : ::Int32, "MaxResults"

    # You can use the following filters to streamline results:
    #
    # - IdentityProviderArn
    member filters : ::Array(AWS::LicenseManagerUserSubscriptions::Filter), "Filters"

    # A token to specify where to start paginating. This is the nextToken
    # from a previously truncated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseServerEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `LicenseServerEndpoint` resources that contain detailed
    # information about the RDS License Servers that meet the request
    # criteria.
    member license_server_endpoints : ::Array(AWS::LicenseManagerUserSubscriptions::LicenseServerEndpoint), "LicenseServerEndpoints"

    # The next token used for paginated responses. When this field isn't
    # empty, there are additional elements that the service hasn't included
    # in this request. Use this token with the next request to retrieve
    # additional objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProductSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the user-based subscription product.
    #
    # Valid values: `VISUAL_STUDIO_ENTERPRISE` |
    # `VISUAL_STUDIO_PROFESSIONAL` | `OFFICE_PROFESSIONAL_PLUS` |
    # `OFFICE_STANDARD` | `REMOTE_DESKTOP_SERVICES`
    member product : ::String, "Product"

    # **Required.**
    # An object that specifies details for the identity provider.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider, required: true

    # The maximum number of results to return from a single request.
    member max_results : ::Int32, "MaxResults"

    # You can use the following filters to streamline results:
    #
    # - Status
    # - Username
    # - Domain
    member filters : ::Array(AWS::LicenseManagerUserSubscriptions::Filter), "Filters"

    # A token to specify where to start paginating. This is the nextToken
    # from a previously truncated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProductSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metadata that describes the list product subscriptions operation.
    member product_user_summaries : ::Array(AWS::LicenseManagerUserSubscriptions::ProductUserSummary), "ProductUserSummaries"

    # The next token used for paginated responses. When this field isn't
    # empty, there are additional elements that the service hasn't included
    # in this request. Use this token with the next request to retrieve
    # additional objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource whose tags you want to
    # retrieve.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the specified resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListUserAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the EC2 instance, which provides user-based subscriptions.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # An object that specifies details for the identity provider.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider, required: true

    # The maximum number of results to return from a single request.
    member max_results : ::Int32, "MaxResults"

    # You can use the following filters to streamline results:
    #
    # - Status
    # - Username
    # - Domain
    member filters : ::Array(AWS::LicenseManagerUserSubscriptions::Filter), "Filters"

    # A token to specify where to start paginating. This is the nextToken
    # from a previously truncated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListUserAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metadata that describes the list user association operation.
    member instance_user_summaries : ::Array(AWS::LicenseManagerUserSubscriptions::InstanceUserSummary), "InstanceUserSummaries"

    # The next token used for paginated responses. When this field isn't
    # empty, there are additional elements that the service hasn't included
    # in this request. Use this token with the next request to retrieve
    # additional objects.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A summary of the user-based subscription products for a specific user.
  class ProductUserSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user name from the identity provider for this product user.
    member username : ::String, "Username", required: true

    # **Required.**
    # The name of the user-based subscription product.
    member product : ::String, "Product", required: true

    # **Required.**
    # An object that specifies details for the identity provider.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider, required: true

    # **Required.**
    # The status of a product for this user.
    member status : ::String, "Status", required: true

    # The Amazon Resource Name (ARN) for this product user.
    member product_user_arn : ::String, "ProductUserArn"

    # The status message for a product for this user.
    member status_message : ::String, "StatusMessage"

    # The domain name of the Active Directory that contains the user
    # information for the product subscription.
    member domain : ::String, "Domain"

    # The start date of a subscription.
    member subscription_start_date : ::String, "SubscriptionStartDate"

    # The end date of a subscription.
    member subscription_end_date : ::String, "SubscriptionEndDate"

    # The expiration date of the license associated with this subscription,
    # in ISO 8601 UTC format (for example, `2025-03-15T00:00:00Z`).
    #
    # This field applies only to subscriptions that use license server
    # endpoints, such as Remote Desktop Services (RDS) Subscriber Access
    # License (SAL). It returns `null` for products that don't use
    # license-based subscriptions.
    member license_expiration_date : ::String, "LicenseExpirationDate"

    define_shape_methods
  end

  # Server settings that are specific to a Remote Desktop Services (RDS)
  # license server.
  class RdsSalSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `CredentialsProvider` resource contains a reference to the
    # credentials provider that's used for RDS license server user
    # administration.
    member rds_sal_credentials_provider : AWS::LicenseManagerUserSubscriptions::CredentialsProvider::Type, "RdsSalCredentialsProvider", converter: AWS::LicenseManagerUserSubscriptions::CredentialsProvider, required: true

    define_shape_methods
  end

  class RegisterIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that specifies details for the identity provider to
    # register.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider, required: true

    # **Required.**
    # The name of the user-based subscription product.
    #
    # Valid values: `VISUAL_STUDIO_ENTERPRISE` |
    # `VISUAL_STUDIO_PROFESSIONAL` | `OFFICE_PROFESSIONAL_PLUS` |
    # `OFFICE_STANDARD` | `REMOTE_DESKTOP_SERVICES`
    member product : ::String, "Product", required: true

    # The registered identity provider’s product related configuration
    # settings such as the subnets to provision VPC endpoints.
    member settings : AWS::LicenseManagerUserSubscriptions::Settings, "Settings"

    # The tags that apply to the identity provider's registration.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_provider="
      @identity_provider.inspect(io)
      io << ", product="
      @product.inspect(io)
      io << ", settings="
      @settings.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RegisterIdentityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Metadata that describes the results of an identity provider operation.
    member identity_provider_summary : AWS::LicenseManagerUserSubscriptions::IdentityProviderSummary, "IdentityProviderSummary", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource couldn't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Contains a credentials secret that's stored in Secrets Manager.
  class SecretsManagerCredentialsProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the Secrets Manager secret that contains credentials.
    member secret_id : ::String, "SecretId"

    define_shape_methods
  end

  # A network endpoint through which you can access one or more servers.
  class ServerEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network address of the endpoint.
    member endpoint : ::String, "Endpoint"

    define_shape_methods
  end

  # Contains settings for a specific server.
  module ServerSettings
    module Readers
      define_variant_readers(
        {as_rds_sal_settings, Variants::RdsSalSettings, AWS::LicenseManagerUserSubscriptions::RdsSalSettings},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The `RdsSalSettings` resource contains settings to configure a
      # specific Remote Desktop Services (RDS) license server.
      class RdsSalSettings
        getter value : AWS::LicenseManagerUserSubscriptions::RdsSalSettings

        def initialize(@value : AWS::LicenseManagerUserSubscriptions::RdsSalSettings)
        end

        include Readers
        override_variant_reader(as_rds_sal_settings, AWS::LicenseManagerUserSubscriptions::RdsSalSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::LicenseManagerUserSubscriptions::RdsSalSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::RdsSalSettings | Unknown

    define_variant_factories(
      {rds_sal_settings, RdsSalSettings, AWS::LicenseManagerUserSubscriptions::RdsSalSettings},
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
                 when "RdsSalSettings" then Variants::RdsSalSettings.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ServerSettings",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ServerSettings",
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
              in Variants::RdsSalSettings then "RdsSalSettings"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("LicenseManagerUserSubscriptions::ServerSettings::Unknown"))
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
        pull.read_array { arr << ::AWS::LicenseManagerUserSubscriptions::ServerSettings.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::LicenseManagerUserSubscriptions::ServerSettings.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::LicenseManagerUserSubscriptions::ServerSettings.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::LicenseManagerUserSubscriptions::ServerSettings.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManagerUserSubscriptions::ServerType, ServerType,
    {RdsSal, "RDS_SAL", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because a service quota is exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The registered identity provider’s product related configuration
  # settings such as the subnets to provision VPC endpoints, and the
  # security group ID that is associated with the VPC endpoints. The
  # security group should permit inbound TCP port 1688 communication from
  # resources in the VPC.
  class Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subnets defined for the registered identity provider.
    member subnets : ::Array(::String), "Subnets", required: true

    # **Required.**
    # A security group ID that allows inbound TCP port 1688 communication
    # between resources in your VPC and the VPC endpoint for activation
    # servers.
    member security_group_id : ::String, "SecurityGroupId", required: true

    define_shape_methods
  end

  class StartProductSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user name from the identity provider of the user.
    member username : ::String, "Username", required: true

    # **Required.**
    # An object that specifies details for the identity provider.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider, required: true

    # **Required.**
    # The name of the user-based subscription product.
    #
    # Valid values: `VISUAL_STUDIO_ENTERPRISE` |
    # `VISUAL_STUDIO_PROFESSIONAL` | `OFFICE_PROFESSIONAL_PLUS` |
    # `OFFICE_STANDARD` | `REMOTE_DESKTOP_SERVICES`
    member product : ::String, "Product", required: true

    # The domain name of the Active Directory that contains the user for
    # whom to start the product subscription.
    member domain : ::String, "Domain"

    # The tags that apply to the product subscription.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", identity_provider="
      @identity_provider.inspect(io)
      io << ", product="
      @product.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartProductSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Metadata that describes the start product subscription operation.
    member product_user_summary : AWS::LicenseManagerUserSubscriptions::ProductUserSummary, "ProductUserSummary", required: true

    define_shape_methods
  end

  class StopProductSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user name from the identity provider for the user.
    member username : ::String, "Username"

    # An object that specifies details for the identity provider.
    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider

    # The name of the user-based subscription product.
    #
    # Valid values: `VISUAL_STUDIO_ENTERPRISE` |
    # `VISUAL_STUDIO_PROFESSIONAL` | `OFFICE_PROFESSIONAL_PLUS` |
    # `OFFICE_STANDARD` | `REMOTE_DESKTOP_SERVICES`
    member product : ::String, "Product"

    # The Amazon Resource Name (ARN) of the product user.
    member product_user_arn : ::String, "ProductUserArn"

    # The domain name of the Active Directory that contains the user for
    # whom to stop the product subscription.
    member domain : ::String, "Domain"

    define_shape_methods
  end

  class StopProductSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Metadata that describes the start product subscription operation.
    member product_user_summary : AWS::LicenseManagerUserSubscriptions::ProductUserSummary, "ProductUserSummary", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to tag.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags to apply to the specified resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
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

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because of request throttling. Retry the request.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to remove
    # tags from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateIdentityProviderSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member identity_provider : AWS::LicenseManagerUserSubscriptions::IdentityProvider::Type, "IdentityProvider", converter: AWS::LicenseManagerUserSubscriptions::IdentityProvider

    # The name of the user-based subscription product.
    #
    # Valid values: `VISUAL_STUDIO_ENTERPRISE` |
    # `VISUAL_STUDIO_PROFESSIONAL` | `OFFICE_PROFESSIONAL_PLUS` |
    # `OFFICE_STANDARD` | `REMOTE_DESKTOP_SERVICES`
    member product : ::String, "Product"

    # The Amazon Resource Name (ARN) of the identity provider to update.
    member identity_provider_arn : ::String, "IdentityProviderArn"

    # **Required.**
    # Updates the registered identity provider’s product related
    # configuration settings. You can update any combination of settings in
    # a single operation such as the:
    #
    # - Subnets which you want to add to provision VPC endpoints.
    # - Subnets which you want to remove the VPC endpoints from.
    # - Security group ID which permits traffic to the VPC endpoints.
    member update_settings : AWS::LicenseManagerUserSubscriptions::UpdateSettings, "UpdateSettings", required: true

    define_shape_methods
  end

  class UpdateIdentityProviderSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member identity_provider_summary : AWS::LicenseManagerUserSubscriptions::IdentityProviderSummary, "IdentityProviderSummary", required: true

    define_shape_methods
  end

  # Updates the registered identity provider’s product related
  # configuration settings such as the subnets to provision VPC endpoints.
  class UpdateSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of one or more subnets in which License Manager will create a
    # VPC endpoint for products that require connectivity to activation
    # servers.
    member add_subnets : ::Array(::String), "AddSubnets", required: true

    # **Required.**
    # The ID of one or more subnets to remove.
    member remove_subnets : ::Array(::String), "RemoveSubnets", required: true

    # A security group ID that allows inbound TCP port 1688 communication
    # between resources in your VPC and the VPC endpoints for activation
    # servers.
    member security_group_id : ::String, "SecurityGroupId"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A parameter is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
