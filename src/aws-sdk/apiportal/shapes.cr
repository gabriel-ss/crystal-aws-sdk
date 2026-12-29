require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::APIPortal
  # A custom domain for the portal and the ACM certificate that covers it.
  class ACMManaged
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The custom domain name for the portal.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The ARN of the ACM certificate for the domain. The certificate must be
    # in us-east-1, issued, not private, and must cover the domain name.
    member certificate_arn : ::String, "certificateArn", required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have permission to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Identifies the API an API page documents.
  class ApiId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource, method, and path that identify the API.
    member identifier_parts : AWS::APIPortal::IdentifierParts, "identifierParts"

    define_shape_methods
  end

  # Filters for listing API inventory items. All supplied filters must
  # match.
  class ApiInventoryFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member discovery_source : (AWS::APIPortal::DiscoverySource | ::String), "discoverySource", converter: AWS::APIPortal::Converters::DiscoverySource

    # Return only APIs served by this resource.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # An API found by discovery.
  class ApiInventoryItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP method of the API.
    member method : (AWS::APIPortal::HttpMethod | ::String), "method", converter: AWS::APIPortal::Converters::HttpMethod, required: true

    # **Required.**
    member host : ::String, "host", required: true

    # **Required.**
    # The port the API listens on, from 0 to 65535.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The request path of the API.
    member path : ::String, "path", required: true

    # **Required.**
    # The AWS account ID that owns the API.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The ARN of the resource that serves the API, such as an API Gateway
    # stage or a load balancer.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The AWS Region the API was discovered in.
    member region : ::String, "region", required: true

    # **Required.**
    member discovery_source : (AWS::APIPortal::DiscoverySource | ::String), "discoverySource", converter: AWS::APIPortal::Converters::DiscoverySource, required: true

    # When discovery first observed the API.
    member first_seen : ::Time, "firstSeen", converter: AWS::JSON::EpochSecondsConverter

    # When discovery most recently observed the API.
    member last_seen : ::Time, "lastSeen", converter: AWS::JSON::EpochSecondsConverter

    member visibility : (AWS::APIPortal::Visibility | ::String), "visibility", converter: AWS::APIPortal::Converters::Visibility

    member waf_status : (AWS::APIPortal::WafStatus | ::String), "wafStatus", converter: AWS::APIPortal::Converters::WafStatus

    member classification : (AWS::APIPortal::Classification | ::String), "classification", converter: AWS::APIPortal::Converters::Classification

    member managed_by : (AWS::APIPortal::ManagedBy | ::String), "managedBy", converter: AWS::APIPortal::Converters::ManagedBy

    # AI protocols seen in this API's traffic, each listed at most once.
    # Absent when none has been reported, which includes an account that has
    # not enabled AI discovery.
    member workloads : ::Array((AWS::APIPortal::Workload | ::String)), "workloads", converter: ::JSON::ArrayConverter(AWS::APIPortal::Converters::Workload)

    define_shape_methods
  end

  # The full details of an API found by discovery.
  class ApiInventoryItemDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HTTP method of the API.
    member method : (AWS::APIPortal::HttpMethod | ::String), "method", converter: AWS::APIPortal::Converters::HttpMethod, required: true

    # **Required.**
    member host : ::String, "host", required: true

    # **Required.**
    # The port the API listens on, from 0 to 65535.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The request path of the API.
    member path : ::String, "path", required: true

    # **Required.**
    # The AWS account ID that owns the API.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The ARN of the resource that serves the API, such as an API Gateway
    # stage or a load balancer.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The AWS Region the API was discovered in.
    member region : ::String, "region", required: true

    # **Required.**
    member discovery_source : (AWS::APIPortal::DiscoverySource | ::String), "discoverySource", converter: AWS::APIPortal::Converters::DiscoverySource, required: true

    member visibility : (AWS::APIPortal::Visibility | ::String), "visibility", converter: AWS::APIPortal::Converters::Visibility

    member waf_status : (AWS::APIPortal::WafStatus | ::String), "wafStatus", converter: AWS::APIPortal::Converters::WafStatus

    member classification : (AWS::APIPortal::Classification | ::String), "classification", converter: AWS::APIPortal::Converters::Classification

    member managed_by : (AWS::APIPortal::ManagedBy | ::String), "managedBy", converter: AWS::APIPortal::Converters::ManagedBy

    # AI protocols seen in this API's traffic, each listed at most once.
    # Absent when none has been reported, which includes an account that has
    # not enabled AI discovery.
    member workloads : ::Array((AWS::APIPortal::Workload | ::String)), "workloads", converter: ::JSON::ArrayConverter(AWS::APIPortal::Converters::Workload)

    # The identifier of the Managed API created from this API. Absent if
    # there is none.
    member managed_api_id : ::String, "managedApiId"

    define_shape_methods
  end

  # Exactly one of the members is set: `none` to use default display content,
  # or `overrides` to customize it. Modeled as a union so the "exactly one"
  # choice is enforced by type.
  module ApiPageDisplayContent
    module Readers
      define_variant_readers(
        {as_none, Variants::None, AWS::APIPortal::None},
        {as_overrides, Variants::Overrides, AWS::APIPortal::DisplayContentOverrides},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Use the content generated from the Managed API.
      class None
        getter value : AWS::APIPortal::None

        def initialize(@value : AWS::APIPortal::None)
        end

        include Readers
        override_variant_reader(as_none, AWS::APIPortal::None)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::APIPortal::None.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Replace the generated content with your own.
      class Overrides
        getter value : AWS::APIPortal::DisplayContentOverrides

        def initialize(@value : AWS::APIPortal::DisplayContentOverrides)
        end

        include Readers
        override_variant_reader(as_overrides, AWS::APIPortal::DisplayContentOverrides)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::APIPortal::DisplayContentOverrides.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::None | Variants::Overrides | Unknown

    define_variant_factories(
      {none, None, AWS::APIPortal::None},
      {overrides, Overrides, AWS::APIPortal::DisplayContentOverrides},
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
                 when "none"      then Variants::None.new(pull)
                 when "overrides" then Variants::Overrides.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ApiPageDisplayContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ApiPageDisplayContent",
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
              in Variants::None      then "none"
              in Variants::Overrides then "overrides"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("APIPortal::ApiPageDisplayContent::Unknown"))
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
        pull.read_array { arr << ::AWS::APIPortal::ApiPageDisplayContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::APIPortal::ApiPageDisplayContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::APIPortal::ApiPageDisplayContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::APIPortal::ApiPageDisplayContent.to_json(__v, json) } }
        end
      end
    end
  end

  # The content shown on an API page.
  class ApiPageDisplayContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The invoke URL shown on the page and used by Try-It.
    member api_url : ::String, "apiUrl", required: true

    # The operation name shown as the page title.
    member operation_name : ::String, "operationName"

    # The Markdown body of the page. Absent while the page is `IN_PROGRESS`.
    member body : ::String, "body"

    define_shape_methods
  end

  # How Managed APIs are selected for a product. With `CUSTOM`, you
  # associate APIs yourself. With `RULE_BASED`, the APIs that match
  # `ruleFilters` are selected.
  class ApiSelectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member api_selection_mode : (AWS::APIPortal::ApiSelectionMode | ::String), "apiSelectionMode", converter: AWS::APIPortal::Converters::ApiSelectionMode, required: true

    # Required for RULE_BASED, rejected for CUSTOM. Filters are combined
    # with AND, the values within one filter with OR, and evaluated only
    # over the account's Managed APIs. Replaced as a whole on update, not
    # merged.
    member rule_filters : ::Array(AWS::APIPortal::RuleFilter), "ruleFilters"

    define_shape_methods
  end

  # How a product's member Managed APIs are chosen. CUSTOM - the customer
  # associates and disassociates Managed APIs explicitly. RULE_BASED -
  # membership is derived from ruleFilters: every Managed API in the account
  # that matches is associated, and nothing else is.
  # BatchAssociateManagedApi and BatchDisassociateManagedApi are rejected
  # for these products.
  #
  # Fixed at create time. UpdateProduct cannot change the mode of an
  # existing product.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::ApiSelectionMode, ApiSelectionMode,
    {Custom, "CUSTOM", ""},
    {RuleBased, "RULE_BASED", ""},
  )

  # The attributes that identify an API.
  class ApiSignature
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource that serves the API.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The HTTP method of the API.
    member method : (AWS::APIPortal::HttpMethod | ::String), "method", converter: AWS::APIPortal::Converters::HttpMethod, required: true

    # **Required.**
    # The host name the API is served on.
    member hostname : ::String, "hostname", required: true

    # **Required.**
    # The port the API listens on, from 0 to 65535.
    member port : ::Int32, "port", required: true

    # **Required.**
    # The request path of the API.
    member path : ::String, "path", required: true

    define_shape_methods
  end

  class AssociateManagedApisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product to associate the Managed APIs with.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    member managed_api_ids : ::Array(::String), "managedApiIds", required: true

    define_shape_methods
  end

  class AssociateManagedApisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Managed APIs that could not be processed. IDs not listed here
    # succeeded.
    member failed_items : ::Array(AWS::APIPortal::FailedManagedApiItem), "failedItems", required: true

    define_shape_methods
  end

  # How readers sign in to a portal.
  class Authorization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member authorization_config : AWS::APIPortal::AuthorizationConfig::Type, "authorizationConfig", converter: AWS::APIPortal::AuthorizationConfig, required: true

    # **Required.**
    # Whether access to individual products in the portal is controlled per
    # reader.
    member fine_grained_access_control : (AWS::APIPortal::FineGrainedAccessControl | ::String), "fineGrainedAccessControl", converter: AWS::APIPortal::Converters::FineGrainedAccessControl, required: true

    define_shape_methods
  end

  # Exactly one of the members is set: `none` for no authorization, or
  # `cognitoConfig` for Cognito. Modeled as a union so the "exactly one"
  # choice is enforced by type.
  module AuthorizationConfig
    module Readers
      define_variant_readers(
        {as_none, Variants::None, AWS::APIPortal::None},
        {as_cognito_config, Variants::CognitoConfig, AWS::APIPortal::CognitoConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The portal is public and readers do not sign in.
      class None
        getter value : AWS::APIPortal::None

        def initialize(@value : AWS::APIPortal::None)
        end

        include Readers
        override_variant_reader(as_none, AWS::APIPortal::None)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::APIPortal::None.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Readers sign in through an Amazon Cognito user pool.
      class CognitoConfig
        getter value : AWS::APIPortal::CognitoConfig

        def initialize(@value : AWS::APIPortal::CognitoConfig)
        end

        include Readers
        override_variant_reader(as_cognito_config, AWS::APIPortal::CognitoConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::APIPortal::CognitoConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::None | Variants::CognitoConfig | Unknown

    define_variant_factories(
      {none, None, AWS::APIPortal::None},
      {cognito_config, CognitoConfig, AWS::APIPortal::CognitoConfig},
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
                 when "none"          then Variants::None.new(pull)
                 when "cognitoConfig" then Variants::CognitoConfig.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AuthorizationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AuthorizationConfig",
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
              in Variants::None          then "none"
              in Variants::CognitoConfig then "cognitoConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("APIPortal::AuthorizationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::APIPortal::AuthorizationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::APIPortal::AuthorizationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::APIPortal::AuthorizationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::APIPortal::AuthorizationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is not valid. The message identifies the field or value that
  # failed validation.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Whether any account has created a ManagedApi for a discovered API, and
  # for a managed API whether it is unused or no longer in the caller's
  # organization. SHADOW - no account has created a ManagedApi for this
  # item. MANAGED - some account in the caller's organization has created a
  # ManagedApi for this item. MANAGED_ZOMBIE - managed and unused: no
  # traffic for at least the account's no-traffic window. The API is still
  # reachable, so this clears once traffic resumes. MANAGED_ORPHANED -
  # managed, but the account hosting the API has left the caller's
  # organization or been closed. The item is a last-known snapshot: it is no
  # longer rediscovered, and its findings are not authorized for the caller.
  # An organizational unit move is not a trigger.
  #
  # MANAGED_ZOMBIE and MANAGED_ORPHANED add detail to a MANAGED item, so
  # neither is returned for an item the caller does not manage, and
  # MANAGED_ORPHANED takes priority over MANAGED_ZOMBIE. Both are derived
  # per request rather than stored, so neither expires on its own.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::Classification, Classification,
    {Shadow, "SHADOW", ""},
    {Managed, "MANAGED", ""},
    {ManagedZombie, "MANAGED_ZOMBIE", ""},
    {ManagedOrphaned, "MANAGED_ORPHANED", ""},
  )

  # The Amazon Cognito resources readers use to sign in to a portal.
  class CognitoConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Cognito user pool.
    member user_pool_arn : ::String, "userPoolArn", required: true

    # **Required.**
    # The ID of the user pool app client the portal uses.
    member app_client_id : ::String, "appClientId", required: true

    # **Required.**
    # The domain of the user pool's hosted sign-in pages.
    member user_pool_domain : ::String, "userPoolDomain", required: true

    # The ID of the Cognito identity pool. Required only for fine-grained
    # access control.
    member identity_pool_id : ::String, "identityPoolId"

    define_shape_methods
  end

  # Confidence tier of a detection.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::Confidence, Confidence,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource, for
  # example because another operation on it is still in progress.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateManagedApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource, method, host, port, and path that identify the API.
    member api_signature : AWS::APIPortal::ApiSignature, "apiSignature", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateManagedApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Managed API.
    member managed_api_id : ::String, "managedApiId", required: true

    # **Required.**
    # The ARN of the Managed API.
    member managed_api_arn : ::String, "managedApiArn", required: true

    # **Required.**
    # The attributes that identify the API.
    member api_signature : AWS::APIPortal::ApiSignature, "apiSignature", required: true

    # **Required.**
    # When the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePortalPreviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the portal.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    define_shape_methods
  end

  class CreatePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The portal's display name, description, and theme.
    member portal_content : AWS::APIPortal::PortalContent, "portalContent", required: true

    # **Required.**
    member endpoint_configuration : AWS::APIPortal::EndpointConfigurationRequest::Type, "endpointConfiguration", converter: AWS::APIPortal::EndpointConfigurationRequest, required: true

    # **Required.**
    # How readers sign in to the portal, and whether fine-grained access
    # control is on.
    member authorization : AWS::APIPortal::Authorization, "authorization", required: true

    # The ARNs of the products the portal includes, up to 200.
    member included_product_arns : ::Array(::String), "includedProductArns"

    # The S3 location of the portal logo, in the form `s3://bucket/key`.
    member logo_uri : ::String, "logoUri"

    # The name of the CloudWatch RUM app monitor that collects reader
    # telemetry for the portal.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreatePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the portal.
    member portal_id : ::String, "portalId", required: true

    # **Required.**
    # The ARN of the portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The domain configuration of the portal.
    member endpoint_configuration : AWS::APIPortal::EndpointConfigurationResponse, "endpointConfiguration", required: true

    # **Required.**
    # How readers sign in to the portal, and whether fine-grained access
    # control is on.
    member authorization : AWS::APIPortal::Authorization, "authorization", required: true

    # **Required.**
    # The portal's display name, description, and theme.
    member portal_content : AWS::APIPortal::PortalContent, "portalContent", required: true

    # **Required.**
    # The ARNs of the products the portal includes.
    member included_product_arns : ::Array(::String), "includedProductArns", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The publish status of the portal. Absent if the portal has never been
    # published.
    member publish_status : (AWS::APIPortal::PublishStatus | ::String), "publishStatus", converter: AWS::APIPortal::Converters::PublishStatus

    member status_exception : AWS::APIPortal::PortalStatusException, "statusException"

    # When the portal was last published.
    member published_at : ::Time, "publishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The description supplied with the most recent publish request.
    member publish_description : ::String, "publishDescription"

    # The name of the CloudWatch RUM app monitor that collects reader
    # telemetry for the portal.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateProductApiPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The Managed API this page documents. It must already be associated
    # with the product, and the page's API identifier is taken from the
    # Managed API rather than supplied by the caller.
    member managed_api_id : ::String, "managedApiId", required: true

    member display_content : AWS::APIPortal::ApiPageDisplayContent::Type, "displayContent", converter: AWS::APIPortal::ApiPageDisplayContent

    # Whether readers can call the API from the page with Try-It. Defaults
    # to `DISABLED`. To enable it, the page's API URL must use HTTPS on a
    # domain that supports Try-It.
    member try_it_state : (AWS::APIPortal::TryItState | ::String), "tryItState", converter: AWS::APIPortal::Converters::TryItState

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateProductApiPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the API page.
    member product_api_page_id : ::String, "productApiPageId", required: true

    # **Required.**
    # The ARN of the API page.
    member product_api_page_arn : ::String, "productApiPageArn", required: true

    # **Required.**
    # The API the page documents.
    member api_id : AWS::APIPortal::ApiId, "apiId", required: true

    # **Required.**
    # The content shown on the page.
    member display_content : AWS::APIPortal::ApiPageDisplayContentResponse, "displayContent", required: true

    # **Required.**
    # Whether Try-It is enabled on the page.
    member try_it_state : (AWS::APIPortal::TryItState | ::String), "tryItState", converter: AWS::APIPortal::Converters::TryItState, required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the page content: `IN_PROGRESS` while it is generated,
    # then `AVAILABLE` or `FAILED`.
    member status : (AWS::APIPortal::Status | ::String), "status", converter: AWS::APIPortal::Converters::Status, required: true

    member status_exception : AWS::APIPortal::ProductApiPageStatusException, "statusException"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateProductPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The title and body of the page.
    member display_content : AWS::APIPortal::DisplayContent, "displayContent", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateProductPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the product page.
    member product_page_id : ::String, "productPageId", required: true

    # **Required.**
    # The ARN of the product page.
    member product_page_arn : ::String, "productPageArn", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The title and body of the page.
    member display_content : AWS::APIPortal::DisplayContent, "displayContent"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the product, from 1 to 255 characters.
    member display_name : ::String, "displayName", required: true

    # A description of the product, up to 1024 characters.
    member description : ::String, "description"

    member tags : ::Hash(::String, ::String), "tags"

    # How Managed APIs are selected for the product. The selection mode
    # can't be changed after the product is created.
    member api_selection_configuration : AWS::APIPortal::ApiSelectionConfiguration, "apiSelectionConfiguration"

    define_shape_methods
  end

  class CreateProductResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", required: true

    # **Required.**
    # The ARN of the product.
    member product_arn : ::String, "productArn", required: true

    # **Required.**
    # The name of the product, from 1 to 255 characters.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The order of the product's pages and API page sections in the portal
    # navigation.
    member display_order : AWS::APIPortal::DisplayOrder, "displayOrder"

    # A description of the product, up to 1024 characters.
    member description : ::String, "description"

    member tags : ::Hash(::String, ::String), "tags"

    # How Managed APIs are selected for the product.
    member api_selection_configuration : AWS::APIPortal::ApiSelectionConfiguration, "apiSelectionConfiguration"

    member status : (AWS::APIPortal::ProductStatus | ::String), "status", converter: AWS::APIPortal::Converters::ProductStatus

    member failure_reason : (AWS::APIPortal::ProductFailureReason | ::String), "failureReason", converter: AWS::APIPortal::Converters::ProductFailureReason

    define_shape_methods
  end

  # The colors of a portal. Each value is a color string of up to 16
  # characters.
  class CustomColors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The page background color.
    member background_color : ::String, "backgroundColor", required: true

    # **Required.**
    # The navigation pane color.
    member navigation_color : ::String, "navigationColor", required: true

    # **Required.**
    # The header color.
    member header_color : ::String, "headerColor", required: true

    # **Required.**
    # The text color.
    member text_color : ::String, "textColor", required: true

    # **Required.**
    # The color of links, buttons, and other highlighted elements.
    member accent_color : ::String, "accentColor", required: true

    # **Required.**
    # The color of error and validation messages.
    member error_validation_color : ::String, "errorValidationColor", required: true

    define_shape_methods
  end

  class DeleteDiscoveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DeleteManagedApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Managed API.
    member managed_api_id : ::String, "managedApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "managedApiId"}

    define_shape_methods
  end

  class DeleteManagedApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteOrganizationDiscoveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DeletePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the portal.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    define_shape_methods
  end

  class DeleteProductApiPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The identifier of the API page.
    member product_api_page_id : ::String, "productApiPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "productApiPageId"}

    define_shape_methods
  end

  class DeleteProductPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The identifier of the product page.
    member product_page_id : ::String, "productPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "productPageId"}

    define_shape_methods
  end

  class DeleteProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    define_shape_methods
  end

  class DeleteProductSharingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    define_shape_methods
  end

  # The terminal publish state a caller can request for a portal via
  # UpdatePortalPublishStatus. Only the two client-requestable targets are
  # modeled here; the transient and failed states in PublishStatus are set
  # by the service and are not valid caller input.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::DesiredPublishStatus, DesiredPublishStatus,
    {Published, "PUBLISHED", ""},
    {Disabled, "DISABLED", ""},
  )

  class DisassociateManagedApisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product to disassociate the Managed APIs from.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    member managed_api_ids : ::Array(::String), "managedApiIds", required: true

    define_shape_methods
  end

  class DisassociateManagedApisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Managed APIs that could not be processed. IDs not listed here
    # succeeded.
    member failed_items : ::Array(AWS::APIPortal::FailedManagedApiItem), "failedItems", required: true

    define_shape_methods
  end

  # An account-level discovery configuration.
  class DiscoveryConfigurationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the discovery configuration.
    member arn : ::String, "arn", required: true

    # The current status of the discovery configuration.
    member status : (AWS::APIPortal::DiscoveryConfigurationStatus | ::String), "status", converter: AWS::APIPortal::Converters::DiscoveryConfigurationStatus

    # The sources APIs are discovered from.
    member discovery_sources : ::Array((AWS::APIPortal::DiscoverySource | ::String)), "discoverySources", converter: ::JSON::ArrayConverter(AWS::APIPortal::Converters::DiscoverySource)

    # The ARNs of resources left out of discovery.
    member excluded_resources : ::Array(::String), "excludedResources"

    # Optional capabilities enabled for this configuration. Absent when none
    # are.
    member features : ::Array((AWS::APIPortal::DiscoveryFeature | ::String)), "features", converter: ::JSON::ArrayConverter(AWS::APIPortal::Converters::DiscoveryFeature)

    # When the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIPortal::DiscoveryConfigurationStatus, DiscoveryConfigurationStatus,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {Updating, "UPDATING", ""},
  )

  # Exclusion filters for organization-scoped discovery. Resources matching
  # any of these filters are excluded from discovery.
  class DiscoveryExclusionFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of organizational unit IDs to exclude from discovery.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # List of AWS account IDs to exclude from discovery.
    member account_ids : ::Array(::String), "accountIds"

    # List of resource ARNs to exclude. Only ELB and CloudFront resource
    # ARNs are supported.
    member resource_arns : ::Array(::String), "resourceArns"

    define_shape_methods
  end

  # Machine-readable reason discovery failed for a given account/service,
  # present only when `status` is `FAILED`. Clients should branch recovery
  # logic off this enum rather than parsing `message`, whose text is
  # informational and may change. New reasons may be added over time, so
  # clients MUST treat any unrecognized value as `UNKNOWN` and fall back to
  # generic handling.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::DiscoveryFailureReason, DiscoveryFailureReason,
    {AccessDenied, "ACCESS_DENIED", "Discovery is not permitted for the target account/resource (e.g. missing\nor insufficient cross-account permissions, SLR not provisioned, or a\ndenied assume-role)."},
    {DependencyError, "DEPENDENCY_ERROR", "A required dependency or upstream service was unavailable or returned an\nerror."},
    {Throttled, "THROTTLED", "Discovery was throttled by a downstream service or an account/service\nquota was exceeded."},
    {InvalidConfiguration, "INVALID_CONFIGURATION", "The account or resource configuration is invalid for discovery (e.g.\nunsupported region, account not in the organization, or an invalid\nexclusion filter)."},
    {InternalError, "INTERNAL_ERROR", "An unexpected internal error occurred while running discovery."},
  )

  # An optional discovery capability, enabled per discovery configuration.
  # AI_DISCOVERY - also identify AI protocols (MCP, LLM, A2A) in each API's
  # traffic and report them as the API's workloads.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::DiscoveryFeature, DiscoveryFeature,
    {AiDiscovery, "AI_DISCOVERY", ""},
  )

  # Inclusion filters for organization-scoped discovery. Only Resources
  # matching any of these filters are included in discovery.
  class DiscoveryInclusionFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of organizational unit IDs to include in discovery.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # List of AWS account IDs to include in discovery.
    member account_ids : ::Array(::String), "accountIds"

    define_shape_methods
  end

  # The AWS service that is the SOURCE of discovered APIs — i.e. the
  # front-door service type whose resources discovery crawls to find APIs.
  # New source services may be added over time, so clients MUST treat any
  # unrecognized value gracefully.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::DiscoverySource, DiscoverySource,
    {ApiGateway, "API_GATEWAY", ""},
    {Elb, "ELB", ""},
    {Cloudfront, "CLOUDFRONT", ""},
  )

  # The state of API discovery for one discovery source.
  class DiscoveryStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member discovery_source : (AWS::APIPortal::DiscoverySource | ::String), "discoverySource", converter: AWS::APIPortal::Converters::DiscoverySource, required: true

    # **Required.**
    # The current state of discovery for this source.
    member status : (AWS::APIPortal::DiscoveryStatusValue | ::String), "status", converter: AWS::APIPortal::Converters::DiscoveryStatusValue, required: true

    # The AWS account ID the status applies to.
    member account_id : ::String, "accountId"

    # Typed reason for failure, present only when `status` is `FAILED`
    member failure_reason : (AWS::APIPortal::DiscoveryFailureReason | ::String), "failureReason", converter: AWS::APIPortal::Converters::DiscoveryFailureReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIPortal::DiscoveryStatusValue, DiscoveryStatusValue,
    {Stopped, "STOPPED", ""},
    {Provisioning, "PROVISIONING", ""},
    {Running, "RUNNING", ""},
    {Failed, "FAILED", ""},
  )

  # The content of a product page.
  class DisplayContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The page title, from 1 to 255 characters.
    member title : ::String, "title", required: true

    # **Required.**
    # The Markdown body of the page, from 1 to 32,768 characters.
    member body : ::String, "body", required: true

    define_shape_methods
  end

  # Content that replaces the defaults generated for an API page.
  class DisplayContentOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operation name shown as the page title, from 1 to 255 characters.
    member operation_name : ::String, "operationName"

    # The invoke URL shown on the page and used for Try-It and the portal's
    # allowed-domain list: http(s)://host[:port][/path], with no whitespace,
    # quotes or angle brackets. On this request member only, as ApiEndpoint
    # is also returned in responses.
    member api_url : ::String, "apiUrl"

    # The Markdown body of the page, from 1 to 32,768 characters.
    member body : ::String, "body"

    define_shape_methods
  end

  # The order of a product's content in the portal navigation.
  class DisplayOrder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the product page shown as the product overview.
    member overview_page_arn : ::String, "overviewPageArn"

    member product_page_arns : ::Array(::String), "productPageArns"

    member contents : ::Array(AWS::APIPortal::Section), "contents"

    define_shape_methods
  end

  # Exactly one of the members is set: `none` for no custom domain, or
  # `acmManaged` to bring a domain + ACM certificate. Modeled as a union so
  # the "exactly one" choice is enforced by type.
  module EndpointConfigurationRequest
    module Readers
      define_variant_readers(
        {as_none, Variants::None, AWS::APIPortal::None},
        {as_acm_managed, Variants::AcmManaged, AWS::APIPortal::ACMManaged},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Serve the portal only on its default domain.
      class None
        getter value : AWS::APIPortal::None

        def initialize(@value : AWS::APIPortal::None)
        end

        include Readers
        override_variant_reader(as_none, AWS::APIPortal::None)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::APIPortal::None.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Serve the portal on your own domain, using a certificate from AWS
      # Certificate Manager.
      class AcmManaged
        getter value : AWS::APIPortal::ACMManaged

        def initialize(@value : AWS::APIPortal::ACMManaged)
        end

        include Readers
        override_variant_reader(as_acm_managed, AWS::APIPortal::ACMManaged)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::APIPortal::ACMManaged.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::None | Variants::AcmManaged | Unknown

    define_variant_factories(
      {none, None, AWS::APIPortal::None},
      {acm_managed, AcmManaged, AWS::APIPortal::ACMManaged},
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
                 when "none"       then Variants::None.new(pull)
                 when "acmManaged" then Variants::AcmManaged.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EndpointConfigurationRequest",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EndpointConfigurationRequest",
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
              in Variants::None       then "none"
              in Variants::AcmManaged then "acmManaged"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("APIPortal::EndpointConfigurationRequest::Unknown"))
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
        pull.read_array { arr << ::AWS::APIPortal::EndpointConfigurationRequest.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::APIPortal::EndpointConfigurationRequest.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::APIPortal::EndpointConfigurationRequest.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::APIPortal::EndpointConfigurationRequest.to_json(__v, json) } }
        end
      end
    end
  end

  # The domains a portal is served on.
  class EndpointConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the hosted zone for the portal's distribution. Use it to
    # create an alias record for a custom domain.
    member portal_domain_hosted_zone_id : ::String, "portalDomainHostedZoneId", required: true

    # **Required.**
    # The default domain name assigned to the portal.
    member portal_default_domain_name : ::String, "portalDefaultDomainName", required: true

    # The custom domain name of the portal. Absent if the portal has no
    # custom domain.
    member domain_name : ::String, "domainName"

    # The ARN of the ACM certificate for the custom domain. Absent if the
    # portal has no custom domain.
    member certificate_arn : ::String, "certificateArn"

    define_shape_methods
  end

  # Lifecycle status of a security event.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::EventStatus, EventStatus,
    {EventStarted, "EVENT_STARTED", ""},
    {EventInProgress, "EVENT_IN_PROGRESS", ""},
    {EventEnded, "EVENT_ENDED", ""},
  )

  # The kind of security event surfaced for a managed API. Only
  # WAF_API_SECURITY events are returned today; kept as a discriminator so
  # additional per-API event categories can be added later without reshaping
  # the summary.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::EventType, EventType,
    {WafApiSecurity, "WAF_API_SECURITY", ""},
  )

  # Machine-readable reason a Managed API ID couldn't be processed in a
  # batch call. Clients should key retry logic off this enum rather than
  # parsing errorMessage.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::FailedItemErrorCode, FailedItemErrorCode,
    {ManagedApiNotFound, "MANAGED_API_NOT_FOUND", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # One entry per Managed API ID that could not be processed in a batch
  # call. Ids that succeed are omitted from the response — callers infer
  # success by absence.
  class FailedManagedApiItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Managed API that could not be processed.
    member managed_api_id : ::String, "managedApiId", required: true

    # **Required.**
    member error_code : (AWS::APIPortal::FailedItemErrorCode | ::String), "errorCode", converter: AWS::APIPortal::Converters::FailedItemErrorCode, required: true

    # **Required.**
    # A description of the failure.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # Why a posture is not satisfied, or why no verdict was reached. Present
  # only when `postureStatus` is `FALSE` or `INSUFFICIENT_DATA`. New reasons
  # may be added over time, so clients MUST treat any unrecognized value as
  # `UNKNOWN` and fall back to generic handling.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::FindingReason, FindingReason,
    {AuthenticationNotConfigured, "AUTHENTICATION_NOT_CONFIGURED", ""},
    {RequestValidationNotEnabled, "REQUEST_VALIDATION_NOT_ENABLED", ""},
    {ApiKeyNotConfigured, "API_KEY_NOT_CONFIGURED", ""},
    {ThrottlingNotEnabled, "THROTTLING_NOT_ENABLED", ""},
    {ThrottlingRateLimitNotSet, "THROTTLING_RATE_LIMIT_NOT_SET", ""},
    {ThrottlingBurstLimitNotSet, "THROTTLING_BURST_LIMIT_NOT_SET", ""},
    {ResponseCachingNotEnabled, "RESPONSE_CACHING_NOT_ENABLED", ""},
    {StageWafNotAssociated, "STAGE_WAF_NOT_ASSOCIATED", ""},
    {StageAccessLoggingNotEnabled, "STAGE_ACCESS_LOGGING_NOT_ENABLED", ""},
    {PrivateApiResourcePolicyMissing, "PRIVATE_API_RESOURCE_POLICY_MISSING", ""},
    {RestApiTlsBelow12, "REST_API_TLS_BELOW_1_2", ""},
    {LoadBalancerWafNotAssociated, "LOAD_BALANCER_WAF_NOT_ASSOCIATED", ""},
    {ListenerTlsBelow12, "LISTENER_TLS_BELOW_1_2", ""},
    {DistributionTlsBelow12, "DISTRIBUTION_TLS_BELOW_1_2", ""},
    {DistributionWafNotAssociated, "DISTRIBUTION_WAF_NOT_ASSOCIATED", ""},
    {DistributionServesPlaintextHttp, "DISTRIBUTION_SERVES_PLAINTEXT_HTTP", ""},
    {DistributionAccessLoggingNotEnabled, "DISTRIBUTION_ACCESS_LOGGING_NOT_ENABLED", ""},
    {GeoRestrictionNotConfigured, "GEO_RESTRICTION_NOT_CONFIGURED", ""},
    {Unknown, "UNKNOWN", "A reason was recorded but has no more specific value."},
  )

  ::AWS::Core.define_aws_enum(::AWS::APIPortal::FineGrainedAccessControl, FineGrainedAccessControl,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class GetApiInventoryItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTP method of the API.
    member method : (AWS::APIPortal::HttpMethod | ::String), "method", converter: AWS::APIPortal::Converters::HttpMethod, ignore_serialize: true, required: true, http: {location: :query, wire: "method"}

    # **Required.**
    member host : ::String, "host", ignore_serialize: true, required: true, http: {location: :query, wire: "host"}

    # **Required.**
    # The port the API listens on, from 0 to 65535.
    member port : ::Int32, "port", ignore_serialize: true, required: true, http: {location: :query, wire: "port"}

    # **Required.**
    # The request path of the API.
    member path : ::String, "path", ignore_serialize: true, required: true, http: {location: :query, wire: "path"}

    # **Required.**
    # The ARN of the resource that serves the API, such as an API Gateway
    # stage or a load balancer.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class GetApiInventoryItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the API inventory item.
    member item : AWS::APIPortal::ApiInventoryItemDetail, "item", required: true

    define_shape_methods
  end

  class GetDiscoveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetDiscoveryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The discovery configuration for the account.
    member discovery_configuration : AWS::APIPortal::DiscoveryConfigurationData, "discoveryConfiguration", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetManagedApiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Managed API.
    member managed_api_id : ::String, "managedApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "managedApiId"}

    define_shape_methods
  end

  class GetManagedApiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Managed API.
    member managed_api_id : ::String, "managedApiId", required: true

    # **Required.**
    # The ARN of the Managed API.
    member managed_api_arn : ::String, "managedApiArn", required: true

    # **Required.**
    # The attributes that identify the API.
    member api_signature : AWS::APIPortal::ApiSignature, "apiSignature", required: true

    # **Required.**
    # When the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The security posture findings for the API, up to 100.
    member findings : ::Array(AWS::APIPortal::ManagedApiFinding), "findings"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetOrganizationDiscoveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetOrganizationDiscoveryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The discovery configuration for the organization.
    member discovery_configuration : AWS::APIPortal::OrganizationDiscoveryConfigurationData, "discoveryConfiguration", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetPortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the portal.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    define_shape_methods
  end

  class GetPortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the portal.
    member portal_id : ::String, "portalId", required: true

    # **Required.**
    # The ARN of the portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The domain configuration of the portal.
    member endpoint_configuration : AWS::APIPortal::EndpointConfigurationResponse, "endpointConfiguration", required: true

    # **Required.**
    # How readers sign in to the portal, and whether fine-grained access
    # control is on.
    member authorization : AWS::APIPortal::Authorization, "authorization", required: true

    # **Required.**
    # The portal's display name, description, and theme.
    member portal_content : AWS::APIPortal::PortalContent, "portalContent", required: true

    # **Required.**
    # The ARNs of the products the portal includes.
    member included_product_arns : ::Array(::String), "includedProductArns", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The publish status of the portal. Absent if the portal has never been
    # published.
    member publish_status : (AWS::APIPortal::PublishStatus | ::String), "publishStatus", converter: AWS::APIPortal::Converters::PublishStatus

    member status_exception : AWS::APIPortal::PortalStatusException, "statusException"

    # When the portal was last published.
    member published_at : ::Time, "publishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The description supplied with the most recent publish request.
    member publish_description : ::String, "publishDescription"

    # The name of the CloudWatch RUM app monitor that collects reader
    # telemetry for the portal.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    # The most recent preview of the portal. Absent if no preview has been
    # created.
    member preview : AWS::APIPortal::Preview, "preview"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetProductApiPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The identifier of the API page.
    member product_api_page_id : ::String, "productApiPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "productApiPageId"}

    # The AWS account ID that owns the product. Supply it to read a product
    # shared with you by another account. Omit it for products in your own
    # account.
    member resource_owner_account_id : ::String, "resourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    # Set to `true` to also return the page body in `rawDisplayContent`.
    member include_raw_display_content : ::Bool, "includeRawDisplayContent", ignore_serialize: true, http: {location: :query, wire: "includeRawDisplayContent"}

    define_shape_methods
  end

  class GetProductApiPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the API page.
    member product_api_page_id : ::String, "productApiPageId", required: true

    # **Required.**
    # The ARN of the API page.
    member product_api_page_arn : ::String, "productApiPageArn", required: true

    # **Required.**
    # The API the page documents.
    member api_id : AWS::APIPortal::ApiId, "apiId", required: true

    # **Required.**
    # The content shown on the page.
    member display_content : AWS::APIPortal::ApiPageDisplayContentResponse, "displayContent", required: true

    # **Required.**
    # Whether Try-It is enabled on the page.
    member try_it_state : (AWS::APIPortal::TryItState | ::String), "tryItState", converter: AWS::APIPortal::Converters::TryItState, required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the page content: `IN_PROGRESS` while it is generated,
    # then `AVAILABLE` or `FAILED`.
    member status : (AWS::APIPortal::Status | ::String), "status", converter: AWS::APIPortal::Converters::Status, required: true

    # The Markdown body of the page. Returned only when
    # `includeRawDisplayContent` is `true`.
    member raw_display_content : ::String, "rawDisplayContent"

    member status_exception : AWS::APIPortal::ProductApiPageStatusException, "statusException"

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetProductPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The identifier of the product page.
    member product_page_id : ::String, "productPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "productPageId"}

    # The AWS account ID that owns the product. Supply it to read a product
    # shared with you by another account. Omit it for products in your own
    # account.
    member resource_owner_account_id : ::String, "resourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    define_shape_methods
  end

  class GetProductPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the product page.
    member product_page_id : ::String, "productPageId", required: true

    # **Required.**
    # The ARN of the product page.
    member product_page_arn : ::String, "productPageArn", required: true

    # **Required.**
    # The title and body of the page.
    member display_content : AWS::APIPortal::DisplayContent, "displayContent", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # The AWS account ID that owns the product. Supply it to read a product
    # shared with you by another account. Omit it for products in your own
    # account.
    member resource_owner_account_id : ::String, "resourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    define_shape_methods
  end

  class GetProductResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", required: true

    # **Required.**
    # The ARN of the product.
    member product_arn : ::String, "productArn", required: true

    # **Required.**
    # The name of the product, from 1 to 255 characters.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The order of the product's pages and API page sections in the portal
    # navigation.
    member display_order : AWS::APIPortal::DisplayOrder, "displayOrder", required: true

    # **Required.**
    # A description of the product, up to 1024 characters.
    member description : ::String, "description", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    member tags : ::Hash(::String, ::String), "tags"

    # How Managed APIs are selected for the product.
    member api_selection_configuration : AWS::APIPortal::ApiSelectionConfiguration, "apiSelectionConfiguration"

    member status : (AWS::APIPortal::ProductStatus | ::String), "status", converter: AWS::APIPortal::Converters::ProductStatus

    member failure_reason : (AWS::APIPortal::ProductFailureReason | ::String), "failureReason", converter: AWS::APIPortal::Converters::ProductFailureReason

    define_shape_methods
  end

  class GetProductSharingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    define_shape_methods
  end

  class GetProductSharingPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", required: true

    # **Required.**
    # The sharing policy as a JSON resource policy document.
    member policy_document : ::String, "policyDocument", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIPortal::HttpMethod, HttpMethod,
    {Get, "GET", ""},
    {Post, "POST", ""},
    {Put, "PUT", ""},
    {Delete, "DELETE", ""},
    {Patch, "PATCH", ""},
    {Any, "ANY", ""},
    {Head, "HEAD", ""},
    {Options, "OPTIONS", ""},
  )

  # The parts that together identify an API.
  class IdentifierParts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The request path of the API.
    member path : ::String, "path", required: true

    # **Required.**
    # The HTTP method of the API.
    member method : ::String, "method", required: true

    # **Required.**
    # The ARN of the resource that serves the API.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The service encountered an internal error. Try the request again.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request rate or a service quota was exceeded. Reduce the request
  # rate or the number of resources and try again.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListApiInventoryItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters that limit the results. Omit it to list every discovered API.
    member filters : AWS::APIPortal::ApiInventoryFilters, "filters"

    # The maximum number of results to return in one page, from 1 to 100.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous call. Omit it to get the
    # first page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListApiInventoryItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The discovered APIs in this page of results.
    member items : ::Array(AWS::APIPortal::ApiInventoryItem), "items", required: true

    # The token to pass in the next request to get the next page. Absent
    # when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDiscoveryStatusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member discovery_source : (AWS::APIPortal::DiscoverySource | ::String), "discoverySource", converter: AWS::APIPortal::Converters::DiscoverySource, ignore_serialize: true, http: {location: :query, wire: "discoverySource"}

    # The maximum number of results to return in one page, from 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned by a previous call. Omit it to get the
    # first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDiscoveryStatusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The discovery status for each account and discovery source.
    member items : ::Array(AWS::APIPortal::DiscoveryStatus), "items", required: true

    # The token to pass in the next request to get the next page. Absent
    # when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedApiEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Managed API.
    member managed_api_id : ::String, "managedApiId", ignore_serialize: true, required: true, http: {location: :label, wire: "managedApiId"}

    # Inclusive lower bound on each event's start time; only events that
    # started at or after this time are returned. Optional; defaults to 30
    # days before the current time.
    member started_after : ::Time, "startedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startedAfter"}

    # Exclusive upper bound on each event's start time; only events that
    # started before this time are returned. Optional; defaults to the
    # current time.
    member started_before : ::Time, "startedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startedBefore"}

    # The maximum number of results to return in one page, from 1 to 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned by a previous call. Omit it to get the
    # first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListManagedApiEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member items : ::Array(AWS::APIPortal::ManagedApiEventSummary), "items", required: true

    # The token to pass in the next request to get the next page. Absent
    # when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedApisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in one page, from 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned by a previous call. Omit it to get the
    # first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional filter: when supplied, only Managed APIs associated with this
    # product are returned.
    member product_id : ::String, "productId", ignore_serialize: true, http: {location: :query, wire: "productId"}

    define_shape_methods
  end

  class ListManagedApisResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Managed APIs in this page of results.
    member items : ::Array(AWS::APIPortal::ManagedApiSummary), "items", required: true

    # The token to pass in the next request to get the next page. Absent
    # when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPortalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in one page, from 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned by a previous call. Omit it to get the
    # first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPortalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The portals in this page of results.
    member items : ::Array(AWS::APIPortal::PortalSummary), "items"

    # The token to pass in the next request to get the next page. Absent
    # when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProductApiPagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # The pagination token returned by a previous call. Omit it to get the
    # first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in one page, from 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The AWS account ID that owns the product. Supply it to read a product
    # shared with you by another account. Omit it for products in your own
    # account.
    member resource_owner_account_id : ::String, "resourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    define_shape_methods
  end

  class ListProductApiPagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The API pages in this page of results.
    member items : ::Array(AWS::APIPortal::ProductApiPageSummaryNoBody), "items", required: true

    # The token to pass in the next request to get the next page. Absent
    # when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProductPagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # The pagination token returned by a previous call. Omit it to get the
    # first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in one page, from 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The AWS account ID that owns the product. Supply it to read a product
    # shared with you by another account. Omit it for products in your own
    # account.
    member resource_owner_account_id : ::String, "resourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    define_shape_methods
  end

  class ListProductPagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The product pages in this page of results.
    member items : ::Array(AWS::APIPortal::ProductPageSummaryNoBody), "items", required: true

    # The token to pass in the next request to get the next page. Absent
    # when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProductsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in one page, from 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned by a previous call. Omit it to get the
    # first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Whose products to return: `SELF` for your own, `OTHER_ACCOUNTS` for
    # products shared with you, or `ALL`. Defaults to `ALL`, or to `SELF`
    # when `managedApiId` is supplied.
    member resource_owner : (AWS::APIPortal::ResourceOwner | ::String), "resourceOwner", converter: AWS::APIPortal::Converters::ResourceOwner, ignore_serialize: true, http: {location: :query, wire: "resourceOwner"}

    # Optional filter: when supplied, only Products this Managed API is
    # associated with are returned.
    member managed_api_id : ::String, "managedApiId", ignore_serialize: true, http: {location: :query, wire: "managedApiId"}

    define_shape_methods
  end

  class ListProductsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to pass in the next request to get the next page. Absent
    # when there are no more results.
    member next_token : ::String, "nextToken"

    # The products in this page of results.
    member items : ::Array(AWS::APIPortal::ProductSummary), "items"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Summary of a single security event attributed to a managed API. This is
  # the list view; full per-event detail will come from GetManagedApiEvent
  # in future.
  class ManagedApiEventSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Event identifier; row identity and input to GetManagedApiEvent.
    member event_id : ::String, "eventId", required: true

    # Always WAF_API_SECURITY today.
    member event_type : (AWS::APIPortal::EventType | ::String), "eventType", converter: AWS::APIPortal::Converters::EventType

    member status : (AWS::APIPortal::EventStatus | ::String), "status", converter: AWS::APIPortal::Converters::EventStatus

    # Detail specific to a WAF API-security event; populated when eventType
    # is WAF_API_SECURITY.
    member waf_api_security_event_detail : AWS::APIPortal::WafApiSecurityEventDetail, "wafApiSecurityEventDetail"

    # When the event was first observed.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # When the event completed; absent while it is still in progress.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter

    # When the event was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Security posture finding attached to this API. Shape mirrors the
  # inventory's Finding sub-document.
  class ManagedApiFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the posture check that produced the finding.
    member posture_id : ::String, "postureId"

    member posture_status : (AWS::APIPortal::PostureStatus | ::String), "postureStatus", converter: AWS::APIPortal::Converters::PostureStatus

    member reason : (AWS::APIPortal::FindingReason | ::String), "reason", converter: AWS::APIPortal::Converters::FindingReason

    # When the finding was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A summary of a Managed API.
  class ManagedApiSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Managed API.
    member managed_api_id : ::String, "managedApiId", required: true

    # **Required.**
    # The ARN of the Managed API.
    member managed_api_arn : ::String, "managedApiArn", required: true

    # **Required.**
    # The attributes that identify the API.
    member api_signature : AWS::APIPortal::ApiSignature, "apiSignature", required: true

    # **Required.**
    # When the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Who manages a MANAGED item, relative to the caller. Absent when the item
  # is SHADOW. SELF - the caller account has created the ManagedApi.
  # ORGANIZATION - some other account in the caller's organization has, but
  # the caller has not.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::ManagedBy, ManagedBy,
    {Self, "SELF", ""},
    {Organization, "ORGANIZATION", ""},
  )

  # An empty value, used in a union to choose the option that has no
  # settings.
  class None
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # An organization-level discovery configuration.
  class OrganizationDiscoveryConfigurationData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the organization discovery configuration.
    member arn : ::String, "arn", required: true

    # The current status of the discovery configuration.
    member status : (AWS::APIPortal::DiscoveryConfigurationStatus | ::String), "status", converter: AWS::APIPortal::Converters::DiscoveryConfigurationStatus

    # The sources APIs are discovered from.
    member discovery_sources : ::Array((AWS::APIPortal::DiscoverySource | ::String)), "discoverySources", converter: ::JSON::ArrayConverter(AWS::APIPortal::Converters::DiscoverySource)

    # Exclusion filters for organization-scoped discovery. @deprecated.
    # Remove this once client (Console) moves to discoveryFilters
    member exclusion_filters : AWS::APIPortal::DiscoveryExclusionFilters, "exclusionFilters"

    # The accounts or organizational units included in or excluded from
    # discovery.
    member discovery_filters : AWS::APIPortal::OrganizationDiscoveryFilters::Type, "discoveryFilters", converter: AWS::APIPortal::OrganizationDiscoveryFilters

    # Optional capabilities enabled for this configuration. Absent when none
    # are.
    member features : ::Array((AWS::APIPortal::DiscoveryFeature | ::String)), "features", converter: ::JSON::ArrayConverter(AWS::APIPortal::Converters::DiscoveryFeature)

    # When the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Limits organization-scoped discovery. Set exactly one member:
  # `inclusionFilters` to discover only the matching targets, or
  # `exclusionFilters` to discover everything except them.
  module OrganizationDiscoveryFilters
    module Readers
      define_variant_readers(
        {as_exclusion_filters, Variants::ExclusionFilters, AWS::APIPortal::DiscoveryExclusionFilters},
        {as_inclusion_filters, Variants::InclusionFilters, AWS::APIPortal::DiscoveryInclusionFilters},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class ExclusionFilters
        getter value : AWS::APIPortal::DiscoveryExclusionFilters

        def initialize(@value : AWS::APIPortal::DiscoveryExclusionFilters)
        end

        include Readers
        override_variant_reader(as_exclusion_filters, AWS::APIPortal::DiscoveryExclusionFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::APIPortal::DiscoveryExclusionFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class InclusionFilters
        getter value : AWS::APIPortal::DiscoveryInclusionFilters

        def initialize(@value : AWS::APIPortal::DiscoveryInclusionFilters)
        end

        include Readers
        override_variant_reader(as_inclusion_filters, AWS::APIPortal::DiscoveryInclusionFilters)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::APIPortal::DiscoveryInclusionFilters.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ExclusionFilters | Variants::InclusionFilters | Unknown

    define_variant_factories(
      {exclusion_filters, ExclusionFilters, AWS::APIPortal::DiscoveryExclusionFilters},
      {inclusion_filters, InclusionFilters, AWS::APIPortal::DiscoveryInclusionFilters},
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
                 when "exclusionFilters" then Variants::ExclusionFilters.new(pull)
                 when "inclusionFilters" then Variants::InclusionFilters.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OrganizationDiscoveryFilters",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OrganizationDiscoveryFilters",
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
              in Variants::ExclusionFilters then "exclusionFilters"
              in Variants::InclusionFilters then "inclusionFilters"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("APIPortal::OrganizationDiscoveryFilters::Unknown"))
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
        pull.read_array { arr << ::AWS::APIPortal::OrganizationDiscoveryFilters.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::APIPortal::OrganizationDiscoveryFilters.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::APIPortal::OrganizationDiscoveryFilters.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::APIPortal::OrganizationDiscoveryFilters.to_json(__v, json) } }
        end
      end
    end
  end

  # The display settings of a portal.
  class PortalContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name shown in the portal, from 3 to 255 characters.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The colors and logo of the portal.
    member theme : AWS::APIPortal::PortalTheme, "theme", required: true

    # A description of the portal, up to 1024 characters.
    member description : ::String, "description"

    define_shape_methods
  end

  # Failure detail attached to a Portal's publish/preview status: a typed
  # reason plus an optional human-readable message.
  class PortalStatusException
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member exception : (AWS::APIPortal::PortalStatusExceptionType | ::String), "exception", converter: AWS::APIPortal::Converters::PortalStatusExceptionType

    # A description of the failure.
    member message : ::String, "message"

    define_shape_methods
  end

  # Treat any unrecognized value as INTERNAL_FAILURE.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::PortalStatusExceptionType, PortalStatusExceptionType,
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {UnsharedProductException, "UNSHARED_PRODUCT_EXCEPTION", ""},
    {CloudfrontDomainInUse, "CLOUDFRONT_DOMAIN_IN_USE", ""},
    {MissingCloudfrontPermissions, "MISSING_CLOUDFRONT_PERMISSIONS", ""},
  )

  # A summary of a portal.
  class PortalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the portal.
    member portal_id : ::String, "portalId", required: true

    # **Required.**
    # The ARN of the portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The domain configuration of the portal.
    member endpoint_configuration : AWS::APIPortal::EndpointConfigurationResponse, "endpointConfiguration", required: true

    # **Required.**
    # How readers sign in to the portal, and whether fine-grained access
    # control is on.
    member authorization : AWS::APIPortal::Authorization, "authorization", required: true

    # **Required.**
    # The portal's display name, description, and theme.
    member portal_content : AWS::APIPortal::PortalContent, "portalContent", required: true

    # **Required.**
    # The ARNs of the products the portal includes.
    member included_product_arns : ::Array(::String), "includedProductArns", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The publish status of the portal. Absent if the portal has never been
    # published.
    member publish_status : (AWS::APIPortal::PublishStatus | ::String), "publishStatus", converter: AWS::APIPortal::Converters::PublishStatus

    member status_exception : AWS::APIPortal::PortalStatusException, "statusException"

    # When the portal was last published.
    member published_at : ::Time, "publishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The description supplied with the most recent publish request.
    member publish_description : ::String, "publishDescription"

    # The name of the CloudWatch RUM app monitor that collects reader
    # telemetry for the portal.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    # The most recent preview of the portal. Absent if no preview has been
    # created.
    member preview : AWS::APIPortal::Preview, "preview"

    define_shape_methods
  end

  # The visual theme of a portal.
  class PortalTheme
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The colors used in the portal.
    member custom_colors : AWS::APIPortal::CustomColors, "customColors", required: true

    # When the portal logo was last uploaded. Absent if the portal has no
    # logo.
    member logo_uploaded_at : ::Time, "logoUploadedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Values are spelled exactly as the inventory document stores them, so the
  # same string means the same thing at both layers and no second
  # translation sits between the index and the wire.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::PostureStatus, PostureStatus,
    {True, "TRUE", "The posture is satisfied."},
    {False, "FALSE", "The posture is not satisfied. See reason."},
    {NotApplicable, "NOT_APPLICABLE", "The posture does not describe this resource, so it was not evaluated.\nCarries no reason."},
    {InsufficientData, "INSUFFICIENT_DATA", "No verdict could be reached. See reason."},
  )

  # A preview of a portal.
  class Preview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the preview.
    member preview_status : (AWS::APIPortal::PreviewStatus | ::String), "previewStatus", converter: AWS::APIPortal::Converters::PreviewStatus, required: true

    member status_exception : AWS::APIPortal::PortalStatusException, "statusException"

    # The URL to view the preview. Present when `previewStatus` is
    # `PREVIEW_READY`.
    member preview_url : ::String, "previewUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIPortal::PreviewStatus, PreviewStatus,
    {PreviewInProgress, "PREVIEW_IN_PROGRESS", ""},
    {PreviewFailed, "PREVIEW_FAILED", ""},
    {PreviewReady, "PREVIEW_READY", ""},
  )

  # Failure detail attached to a ProductApiPage's status: a typed reason
  # plus an optional human-readable message.
  class ProductApiPageStatusException
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member exception : (AWS::APIPortal::ProductApiPageStatusExceptionType | ::String), "exception", converter: AWS::APIPortal::Converters::ProductApiPageStatusExceptionType

    # A description of the failure.
    member message : ::String, "message"

    define_shape_methods
  end

  # treat any unrecognized value as INTERNAL_FAILURE.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::ProductApiPageStatusExceptionType, ProductApiPageStatusExceptionType,
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {ResourceDeleted, "RESOURCE_DELETED", ""},
    {MemberLeftOrg, "MEMBER_LEFT_ORG", ""},
  )

  # A summary of an API page, without its body.
  class ProductApiPageSummaryNoBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the API page.
    member product_api_page_id : ::String, "productApiPageId", required: true

    # **Required.**
    # The ARN of the API page.
    member product_api_page_arn : ::String, "productApiPageArn", required: true

    # **Required.**
    # The API the page documents.
    member api_id : AWS::APIPortal::ApiId, "apiId", required: true

    # **Required.**
    # The invoke URL shown on the page and used by Try-It.
    member api_url : ::String, "apiUrl", required: true

    # **Required.**
    # Whether Try-It is enabled on the page.
    member try_it_state : (AWS::APIPortal::TryItState | ::String), "tryItState", converter: AWS::APIPortal::Converters::TryItState, required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the page content: `IN_PROGRESS` while it is generated,
    # then `AVAILABLE` or `FAILED`.
    member status : (AWS::APIPortal::Status | ::String), "status", converter: AWS::APIPortal::Converters::Status, required: true

    # The operation name shown as the page title.
    member operation_name : ::String, "operationName"

    member status_exception : AWS::APIPortal::ProductApiPageStatusException, "statusException"

    define_shape_methods
  end

  # Reason a product's rules could not be fully applied, present only when
  # `status` is `FAILED`. New reasons may be added over time, so clients
  # MUST treat any unrecognized value as `UNKNOWN` and fall back to generic
  # handling.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::ProductFailureReason, ProductFailureReason,
    {ApiPageAttached, "API_PAGE_ATTACHED", "A Managed API that stopped matching was left associated because it still\nhas an API page. Delete the page and update the product to retry."},
    {EvaluationError, "EVALUATION_ERROR", "An unexpected error occurred while applying the rules. Update the product\nto retry."},
  )

  # A summary of a product page, without its body.
  class ProductPageSummaryNoBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the product page.
    member product_page_id : ::String, "productPageId", required: true

    # **Required.**
    # The ARN of the product page.
    member product_page_arn : ::String, "productPageArn", required: true

    # **Required.**
    # The page title.
    member page_title : ::String, "pageTitle", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Whether the product's member APIs match its apiSelectionConfiguration.
  # ACTIVE - membership matches. The only status a CUSTOM product reports.
  # IN_PROGRESS - ruleFilters changed and membership is still being
  # evaluated. FAILED - evaluation could not finish and membership is
  # incomplete; failureReason says why.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::ProductStatus, ProductStatus,
    {Active, "ACTIVE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  # A summary of a product.
  class ProductSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", required: true

    # **Required.**
    # The ARN of the product.
    member product_arn : ::String, "productArn", required: true

    # **Required.**
    # The name of the product, from 1 to 255 characters.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # A description of the product, up to 1024 characters.
    member description : ::String, "description", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # How Managed APIs are selected for the product.
    member api_selection_configuration : AWS::APIPortal::ApiSelectionConfiguration, "apiSelectionConfiguration"

    member status : (AWS::APIPortal::ProductStatus | ::String), "status", converter: AWS::APIPortal::Converters::ProductStatus

    member failure_reason : (AWS::APIPortal::ProductFailureReason | ::String), "failureReason", converter: AWS::APIPortal::Converters::ProductFailureReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIPortal::PublishStatus, PublishStatus,
    {Published, "PUBLISHED", ""},
    {PublishInProgress, "PUBLISH_IN_PROGRESS", ""},
    {PublishFailed, "PUBLISH_FAILED", ""},
    {DisableInProgress, "DISABLE_IN_PROGRESS", ""},
    {DisableFailed, "DISABLE_FAILED", ""},
    {Disabled, "DISABLED", ""},
  )

  class PutDiscoveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The sources to discover APIs from. Omitting it removes all sources,
    # which stops discovery for this configuration.
    member discovery_sources : ::Array((AWS::APIPortal::DiscoverySource | ::String)), "discoverySources", converter: ::JSON::ArrayConverter(AWS::APIPortal::Converters::DiscoverySource)

    # The ARNs of resources to leave out of discovery, up to 50.
    member excluded_resources : ::Array(::String), "excludedResources"

    # Optional capabilities to enable. Omitting it disables all of them, as
    # with the other fields.
    member features : ::Array((AWS::APIPortal::DiscoveryFeature | ::String)), "features", converter: ::JSON::ArrayConverter(AWS::APIPortal::Converters::DiscoveryFeature)

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutDiscoveryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The discovery configuration for the account.
    member discovery_configuration : AWS::APIPortal::DiscoveryConfigurationData, "discoveryConfiguration", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutOrganizationDiscoveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The sources to discover APIs from. Omitting it removes all sources,
    # which stops discovery for this configuration.
    member discovery_sources : ::Array((AWS::APIPortal::DiscoverySource | ::String)), "discoverySources", converter: ::JSON::ArrayConverter(AWS::APIPortal::Converters::DiscoverySource)

    # Exclusion filters for organization-scoped discovery. @deprecated.
    # Remove this once client (Console) moves to discoveryFilters
    member exclusion_filters : AWS::APIPortal::DiscoveryExclusionFilters, "exclusionFilters"

    # The accounts or organizational units to include in or exclude from
    # discovery.
    member discovery_filters : AWS::APIPortal::OrganizationDiscoveryFilters::Type, "discoveryFilters", converter: AWS::APIPortal::OrganizationDiscoveryFilters

    # Optional capabilities to enable. Omitting it disables all of them, as
    # with the other fields.
    member features : ::Array((AWS::APIPortal::DiscoveryFeature | ::String)), "features", converter: ::JSON::ArrayConverter(AWS::APIPortal::Converters::DiscoveryFeature)

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutOrganizationDiscoveryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The discovery configuration for the organization.
    member discovery_configuration : AWS::APIPortal::OrganizationDiscoveryConfigurationData, "discoveryConfiguration", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class PutProductSharingPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The sharing policy as a JSON resource policy document.
    member policy_document : ::String, "policyDocument", required: true

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource does not exist, or you do not have access to it.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::APIPortal::ResourceOwner, ResourceOwner,
    {All, "ALL", ""},
    {Self, "SELF", ""},
    {OtherAccounts, "OTHER_ACCOUNTS", ""},
  )

  # Values are compared to the attribute as literals: exact and
  # case-sensitive, no wildcards.
  class RuleFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member key : (AWS::APIPortal::RuleFilterKey | ::String), "key", converter: AWS::APIPortal::Converters::RuleFilterKey, required: true

    # **Required.**
    # The values to match. The filter matches when the attribute equals any
    # of them.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # The Managed API attribute a RuleFilter compares against. RESOURCE_ARN -
  # apiSignature.resourceArn HOST - apiSignature.hostname METHOD -
  # apiSignature.method, so values must be HttpMethod names PATH -
  # apiSignature.path PORT - apiSignature.port, compared as its decimal
  # string, so values must be 0-65535 with no leading zeros ACCOUNT - the
  # account hosting the API, which for an ORGANIZATION-scoped Managed API is
  # the member account rather than the account that created it
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::RuleFilterKey, RuleFilterKey,
    {ResourceArn, "RESOURCE_ARN", ""},
    {Host, "HOST", ""},
    {Method, "METHOD", ""},
    {Path, "PATH", ""},
    {Port, "PORT", ""},
    {Account, "ACCOUNT", ""},
  )

  # A named group of API pages in the portal navigation.
  class Section
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Shown in the portal navigation. Same bound as page titles and
    # operation names, and no control characters (the service rejects a
    # blank name).
    member section_name : ::String, "sectionName"

    member product_api_page_arns : ::Array(::String), "productApiPageArns"

    define_shape_methods
  end

  class StartDiscoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the discovery configuration to start. Required. Today
    # this is the configuration ARN, which carries the owner account id so a
    # delegated admin or org admin can start an org-scoped configuration
    # that lives in a different account.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIPortal::Status, Status,
    {Available, "AVAILABLE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  class StopDiscoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the discovery configuration to stop. Required. Today
    # this is the configuration ARN, which carries the owner account id so a
    # delegated admin or org admin can stop an org-scoped configuration that
    # lives in a different account.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::APIPortal::TryItState, TryItState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to remove, up to 50.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePortalPublishStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the portal.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    # **Required.**
    member status : (AWS::APIPortal::DesiredPublishStatus | ::String), "status", converter: AWS::APIPortal::Converters::DesiredPublishStatus, required: true

    # A description of this publish request, up to 1024 characters.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdatePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the portal.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    # The new display name, description, and theme. Omit it to keep the
    # current values.
    member portal_content : AWS::APIPortal::PortalContent, "portalContent"

    member endpoint_configuration : AWS::APIPortal::EndpointConfigurationRequest::Type, "endpointConfiguration", converter: AWS::APIPortal::EndpointConfigurationRequest

    # The new authorization settings. Omit it to keep the current settings.
    member authorization : AWS::APIPortal::Authorization, "authorization"

    # The new CloudWatch RUM app monitor name. Omit it to keep the current
    # value.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    # The new list of product ARNs, up to 200. It replaces the current list.
    # Omit it to keep the current list.
    member included_product_arns : ::Array(::String), "includedProductArns"

    # The new S3 location of the portal logo, in the form `s3://bucket/key`.
    # An empty string removes the logo. Omit it to keep the current logo.
    member logo_uri : ::String, "logoUri"

    define_shape_methods
  end

  class UpdatePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the portal.
    member portal_id : ::String, "portalId", required: true

    # **Required.**
    # The ARN of the portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The domain configuration of the portal.
    member endpoint_configuration : AWS::APIPortal::EndpointConfigurationResponse, "endpointConfiguration", required: true

    # **Required.**
    # How readers sign in to the portal, and whether fine-grained access
    # control is on.
    member authorization : AWS::APIPortal::Authorization, "authorization", required: true

    # **Required.**
    # The portal's display name, description, and theme.
    member portal_content : AWS::APIPortal::PortalContent, "portalContent", required: true

    # **Required.**
    # The ARNs of the products the portal includes.
    member included_product_arns : ::Array(::String), "includedProductArns", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The publish status of the portal. Absent if the portal has never been
    # published.
    member publish_status : (AWS::APIPortal::PublishStatus | ::String), "publishStatus", converter: AWS::APIPortal::Converters::PublishStatus

    member status_exception : AWS::APIPortal::PortalStatusException, "statusException"

    # When the portal was last published.
    member published_at : ::Time, "publishedAt", converter: AWS::JSON::EpochSecondsConverter

    # The description supplied with the most recent publish request.
    member publish_description : ::String, "publishDescription"

    # The name of the CloudWatch RUM app monitor that collects reader
    # telemetry for the portal.
    member rum_app_monitor_name : ::String, "rumAppMonitorName"

    # The most recent preview of the portal. Absent if no preview has been
    # created.
    member preview : AWS::APIPortal::Preview, "preview"

    define_shape_methods
  end

  class UpdateProductApiPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The identifier of the API page.
    member product_api_page_id : ::String, "productApiPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "productApiPageId"}

    member display_content : AWS::APIPortal::ApiPageDisplayContent::Type, "displayContent", converter: AWS::APIPortal::ApiPageDisplayContent

    # The new Try-It setting. Omit it to keep the current setting. To enable
    # it, the page's API URL must use HTTPS on a domain that supports
    # Try-It.
    member try_it_state : (AWS::APIPortal::TryItState | ::String), "tryItState", converter: AWS::APIPortal::Converters::TryItState

    define_shape_methods
  end

  class UpdateProductApiPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the API page.
    member product_api_page_id : ::String, "productApiPageId", required: true

    # **Required.**
    # The ARN of the API page.
    member product_api_page_arn : ::String, "productApiPageArn", required: true

    # **Required.**
    # The API the page documents.
    member api_id : AWS::APIPortal::ApiId, "apiId", required: true

    # **Required.**
    # The content shown on the page.
    member display_content : AWS::APIPortal::ApiPageDisplayContentResponse, "displayContent", required: true

    # **Required.**
    # Whether Try-It is enabled on the page.
    member try_it_state : (AWS::APIPortal::TryItState | ::String), "tryItState", converter: AWS::APIPortal::Converters::TryItState, required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the page content: `IN_PROGRESS` while it is generated,
    # then `AVAILABLE` or `FAILED`.
    member status : (AWS::APIPortal::Status | ::String), "status", converter: AWS::APIPortal::Converters::Status, required: true

    member status_exception : AWS::APIPortal::ProductApiPageStatusException, "statusException"

    define_shape_methods
  end

  class UpdateProductPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # **Required.**
    # The identifier of the product page.
    member product_page_id : ::String, "productPageId", ignore_serialize: true, required: true, http: {location: :label, wire: "productPageId"}

    # The new title and body of the page. Omit it to keep the current
    # content.
    member display_content : AWS::APIPortal::DisplayContent, "displayContent"

    define_shape_methods
  end

  class UpdateProductPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the product page.
    member product_page_id : ::String, "productPageId", required: true

    # **Required.**
    # The ARN of the product page.
    member product_page_arn : ::String, "productPageArn", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The title and body of the page.
    member display_content : AWS::APIPortal::DisplayContent, "displayContent"

    define_shape_methods
  end

  class UpdateProductRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", ignore_serialize: true, required: true, http: {location: :label, wire: "productId"}

    # The new name of the product. Omit it to keep the current name.
    member display_name : ::String, "displayName"

    # The new description of the product. Omit it to keep the current
    # description.
    member description : ::String, "description"

    # The new page order. Omit it to keep the current order.
    member display_order : AWS::APIPortal::DisplayOrder, "displayOrder"

    # The new API selection settings. The selection mode must match the mode
    # the product was created with. Omit it to keep the current settings.
    member api_selection_configuration : AWS::APIPortal::ApiSelectionConfiguration, "apiSelectionConfiguration"

    define_shape_methods
  end

  class UpdateProductResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the product.
    member product_id : ::String, "productId", required: true

    # **Required.**
    # The ARN of the product.
    member product_arn : ::String, "productArn", required: true

    # **Required.**
    # The name of the product, from 1 to 255 characters.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # When the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The order of the product's pages and API page sections in the portal
    # navigation.
    member display_order : AWS::APIPortal::DisplayOrder, "displayOrder"

    # A description of the product, up to 1024 characters.
    member description : ::String, "description"

    # How Managed APIs are selected for the product.
    member api_selection_configuration : AWS::APIPortal::ApiSelectionConfiguration, "apiSelectionConfiguration"

    member status : (AWS::APIPortal::ProductStatus | ::String), "status", converter: AWS::APIPortal::Converters::ProductStatus

    member failure_reason : (AWS::APIPortal::ProductFailureReason | ::String), "failureReason", converter: AWS::APIPortal::Converters::ProductFailureReason

    define_shape_methods
  end

  # Whether a discovered API is reachable publicly or only from within a
  # private network.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::Visibility, Visibility,
    {Public, "PUBLIC", ""},
    {Private, "PRIVATE", ""},
  )

  # Detail specific to a WAF API-security event.
  class WafApiSecurityEventDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Detection label (attack type + confidence tier).
    member label : ::String, "label"

    # OWASP class — the primary display value (e.g. "API2:2023").
    member category : ::String, "category"

    # Confidence tier of the detection.
    member confidence : (AWS::APIPortal::Confidence | ::String), "confidence", converter: AWS::APIPortal::Converters::Confidence

    # WebACL that produced the event.
    member web_acl_arn : ::String, "webAclArn"

    define_shape_methods
  end

  # Whether a WAF web ACL is attached to the API's front-door service.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::WafStatus, WafStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # An AI protocol seen in an API's traffic, detected by the front door from
  # request or response headers (and, for A2A, a query parameter). MCP -
  # Model Context Protocol. LLM - traffic to or from an LLM inference server
  # or gateway. A2A - Agent2Agent protocol.
  ::AWS::Core.define_aws_enum(::AWS::APIPortal::Workload, Workload,
    {Mcp, "MCP", ""},
    {Llm, "LLM", ""},
    {A2A, "A2A", ""},
  )
end
