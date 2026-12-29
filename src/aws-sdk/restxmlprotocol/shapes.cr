require "../core/macros/aws_enum"

module AWS::RestXmlProtocol
  # The possible delimiters for an ARN resource segment.
  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::ResourceDelimiter, ResourceDelimiter,
    {ForwardSlash, "/", "The `/` character."},
    {Colon, ":", "The `:` character."},
  )

  # Structure representing the configuration of resource specific tagging
  # APIs
  class TaggableApiConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The `tagApi` property is a string value that references a non-instance
    # or create operation that creates or updates tags on the resource.
    @[::JSON::Field(key: "tagApi")]
    @tag_api : ::String? = nil
    define_field_accessors(tag_api, ::String)

    # **Required.**
    # The `untagApi` property is a string value that references a
    # non-instance operation that removes tags on the resource.
    @[::JSON::Field(key: "untagApi")]
    @untag_api : ::String? = nil
    define_field_accessors(untag_api, ::String)

    # **Required.**
    # The `listTagsApi` property is a string value that references a non-
    # instance operation which gets the current tags on the resource.
    @[::JSON::Field(key: "listTagsApi")]
    @list_tags_api : ::String? = nil
    define_field_accessors(list_tags_api, ::String)

    def initialize(
      @tag_api : ::String? = nil,
      @untag_api : ::String? = nil,
      @list_tags_api : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @tag_api.try do |__value|
          builder.element("tagApi") { builder.text(__value.to_s) }
        end
        @untag_api.try do |__value|
          builder.element("untagApi") { builder.text(__value.to_s) }
        end
        @list_tags_api.try do |__value|
          builder.element("listTagsApi") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Specifies an ARN template for the resource.
  class Arn
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # Defines the ARN template. The provided string contains URI-template
    # style label placeholders that contain the name of one of the
    # identifiers defined in the `identifiers` property of the resource.
    # These labels can be substituted at runtime with the actual identifiers
    # of the resource. Every identifier name of the resource MUST have
    # corresponding label of the same name. Note that percent-encoding **is
    # not** performed on these placeholder values; they are to be replaced
    # literally. For relative ARN templates that have not set `absolute` to
    # `true`, the template string contains only the resource part of the ARN
    # (for example, `foo/{MyResourceId}`). Relative ARNs MUST NOT start with
    # "/".
    @[::JSON::Field(key: "template")]
    @template : ::String? = nil
    define_field_accessors(template, ::String)

    # Set to true to indicate that the ARN template contains a fully-formed
    # ARN that does not need to be merged with the service. This type of ARN
    # MUST be used when the identifier of a resource is an ARN or is based
    # on the ARN identifier of a parent resource.
    @[::JSON::Field(key: "absolute")]
    @absolute : ::Bool? = nil
    define_field_accessors(absolute, ::Bool)

    # Set to true to specify that the ARN does not contain a region. If not
    # set, or if set to false, the resolved ARN will contain a placeholder
    # for the region. This can only be set to true if `absolute` is not set
    # or is false.
    @[::JSON::Field(key: "noRegion")]
    @no_region : ::Bool? = nil
    define_field_accessors(no_region, ::Bool)

    # Set to true to specify that the ARN does not contain an account ID. If
    # not set, or if set to false, the resolved ARN will contain a
    # placeholder for the customer account ID. This can only be set to true
    # if absolute is not set or is false.
    @[::JSON::Field(key: "noAccount")]
    @no_account : ::Bool? = nil
    define_field_accessors(no_account, ::Bool)

    # Defines which character is used to delimit sections of the resource
    # segment of an ARN. This can only be set if absolute is set to true.
    @[::JSON::Field(key: "resourceDelimiter", converter: AWS::RestXmlProtocol::Converters::ResourceDelimiter)]
    @resource_delimiter : (AWS::RestXmlProtocol::ResourceDelimiter | ::String)? = nil
    define_field_accessors(resource_delimiter, (AWS::RestXmlProtocol::ResourceDelimiter | ::String))

    # Set to true to indicate that an ARN may be reused for different
    # instances of a resource.
    @[::JSON::Field(key: "reusable")]
    @reusable : ::Bool? = nil
    define_field_accessors(reusable, ::Bool)

    def initialize(
      @template : ::String? = nil,
      @absolute : ::Bool? = nil,
      @no_region : ::Bool? = nil,
      @no_account : ::Bool? = nil,
      @resource_delimiter : (AWS::RestXmlProtocol::ResourceDelimiter | ::String)? = nil,
      @reusable : ::Bool? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @template.try do |__value|
          builder.element("template") { builder.text(__value.to_s) }
        end
        @absolute.try do |__value|
          builder.element("absolute") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @no_region.try do |__value|
          builder.element("noRegion") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @no_account.try do |__value|
          builder.element("noAccount") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @resource_delimiter.try do |__value|
          builder.element("resourceDelimiter") { builder.text(__value.to_s) }
        end
        @reusable.try do |__value|
          builder.element("reusable") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
      end
    end
  end

  # Marks a string as containing an ARN.
  class ArnReference
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # The AWS CloudFormation resource type contained in the ARN.
    @[::JSON::Field(key: "type")]
    @type_ : ::String? = nil
    define_field_accessors(type_, ::String)

    # An absolute shape ID that references the Smithy resource type
    # contained in the ARN (e.g., `com.foo#SomeResource`). The targeted
    # resource is not required to be found in the model, allowing for
    # external shapes to be referenced without needing to take on an
    # additional dependency. If the shape is found in the model, it MUST
    # target a resource shape, and the resource MUST be found within the
    # closure of the referenced service shape.
    @[::JSON::Field(key: "resource")]
    @resource : ::String? = nil
    define_field_accessors(resource, ::String)

    # The Smithy service absolute shape ID that is referenced by the ARN.
    # The targeted service is not required to be found in the model,
    # allowing for external shapes to be referenced without needing to take
    # on an additional dependency.
    @[::JSON::Field(key: "service")]
    @service : ::String? = nil
    define_field_accessors(service, ::String)

    def initialize(
      @type_ : ::String? = nil,
      @resource : ::String? = nil,
      @service : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @type_.try do |__value|
          builder.element("type") { builder.text(__value.to_s) }
        end
        @resource.try do |__value|
          builder.element("resource") { builder.text(__value.to_s) }
        end
        @service.try do |__value|
          builder.element("service") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Indicates that the streaming blob supports aws-chunked content encoding.
  #
  # When present, SDKs MUST aws-chunk encode the underlying data stream.
  # aws-chunked encoding is a series of data blocks followed by a final
  # block that contains metadata about the content transferred (e.g.,
  # checksums).
  class AwsChunked
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Indicates that the target operation should use the client's endpoint
  # discovery logic.
  class ClientDiscoveredEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # This field denotes whether or not this operation requires the use of a
    # specific endpoint. If this field is false, the standard regional
    # endpoint for a service can handle this request. The client will start
    # sending requests to the standard regional endpoint while working to
    # discover a more specific endpoint.
    @[::JSON::Field(key: "required")]
    @required : ::Bool? = nil
    define_field_accessors(required, ::Bool)

    def initialize(
      @required : ::Bool? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @required.try do |__value|
          builder.element("required") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
      end
    end
  end

  # Configures endpoint discovery for the service.
  class ClientEndpointDiscovery
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # Indicates the operation that clients should use to discover endpoints
    # for the service.
    @[::JSON::Field(key: "operation")]
    @operation : ::String? = nil
    define_field_accessors(operation, ::String)

    # Indicates the error that tells clients that the endpoint they are
    # using is no longer valid. This error MUST be bound to any operation
    # bound to the service which is marked with the
    # aws.api#clientDiscoveredEndpoint trait.
    @[::JSON::Field(key: "error")]
    @error : ::String? = nil
    define_field_accessors(error, ::String)

    def initialize(
      @operation : ::String? = nil,
      @error : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @operation.try do |__value|
          builder.element("operation") { builder.text(__value.to_s) }
        end
        @error.try do |__value|
          builder.element("error") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Indicates members of the operation input which should be use to discover
  # endpoints.
  class ClientEndpointDiscoveryId
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Defines a service, resource, or operation as operating on the control
  # plane.
  class ControlPlane
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Designates the target as containing data of a known classification
  # level.
  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::Data, Data,
    {CustomerContent, "content", "Customer content means any software (including machine images), data,\ntext, audio, video or images that customers or any customer end user\ntransfers to AWS for processing, storage or hosting by AWS services in\nconnection with the customer’s accounts and any computational results\nthat customers or any customer end user derive from the foregoing through\ntheir use of AWS services."},
    {CustomerAccountInformation, "account", "Account information means information about customers that customers\nprovide to AWS in connection with the creation or administration of\ncustomers’ accounts."},
    {ServiceAttributes, "usage", "Service Attributes means service usage data related to a customer’s\naccount, such as resource identifiers, metadata tags, security and access\nroles, rules, usage policies, permissions, usage statistics, logging data,\nand analytics."},
    {TagData, "tagging", "Designates metadata tags applied to AWS resources."},
    {PermissionsData, "permissions", "Designates security and access roles, rules, usage policies, and\npermissions."},
  )

  # Defines a service, resource, or operation as operating on the data
  # plane.
  class DataPlane
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # An AWS service is defined using the `aws.api#service` trait. This trait
  # provides information about the service like the name used to generate
  # AWS SDK client classes and the namespace used in ARNs.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The `sdkId` property is a required string value that specifies the AWS
    # SDK service ID (e.g., "API Gateway"). This value is used for
    # generating client names in SDKs and for linking between services.
    @[::JSON::Field(key: "sdkId")]
    @sdk_id : ::String? = nil
    define_field_accessors(sdk_id, ::String)

    # The `arnNamespace` property is a string value that defines the ARN
    # service namespace of the service (e.g., "apigateway"). This value is
    # used in ARNs assigned to resources in the service. If not set, this
    # value defaults to the lowercase name of the service shape.
    @[::JSON::Field(key: "arnNamespace")]
    @arn_namespace : ::String? = nil
    define_field_accessors(arn_namespace, ::String)

    # The `cloudFormationName` property is a string value that specifies the
    # AWS CloudFormation service name (e.g., `ApiGateway`). When not set,
    # this value defaults to the name of the service shape. This value is
    # part of the CloudFormation resource type name that is automatically
    # assigned to resources in the service (e.g., `AWS::::resourceName`).
    @[::JSON::Field(key: "cloudFormationName")]
    @cloud_formation_name : ::String? = nil
    define_field_accessors(cloud_formation_name, ::String)

    # The `cloudTrailEventSource` property is a string value that defines
    # the AWS customer-facing eventSource property contained in CloudTrail
    # event records emitted by the service. If not specified, this value
    # defaults to the `arnNamespace` plus `.amazonaws.com`.
    @[::JSON::Field(key: "cloudTrailEventSource")]
    @cloud_trail_event_source : ::String? = nil
    define_field_accessors(cloud_trail_event_source, ::String)

    # The `docId` property is a string value that defines the identifier
    # used to implement linking between service and SDK documentation for
    # AWS services. If not specified, this value defaults to the `sdkId` in
    # lower case plus the service `version` property, separated by dashes.
    @[::JSON::Field(key: "docId")]
    @doc_id : ::String? = nil
    define_field_accessors(doc_id, ::String)

    # The `endpointPrefix` property is a string value that identifies which
    # endpoint in a given region should be used to connect to the service.
    # For example, most services in the AWS standard partition have
    # endpoints which follow the format:
    # `{endpointPrefix}.{region}.amazonaws.com`. A service with the endpoint
    # prefix example in the region us-west-2 might have the endpoint
    # example.us-west-2.amazonaws.com.
    #
    # This value is not unique across services and is subject to change.
    # Therefore, it MUST NOT be used for client naming or for any other
    # purpose that requires a static, unique identifier. sdkId should be
    # used for those purposes. Additionally, this value can be used to
    # attempt to resolve endpoints.
    @[::JSON::Field(key: "endpointPrefix")]
    @endpoint_prefix : ::String? = nil
    define_field_accessors(endpoint_prefix, ::String)

    # The `cloudWatchNamespace` property is a string value that defines the
    # AWS customer-facing namespace of most metrics emitted by the service.
    @[::JSON::Field(key: "cloudWatchNamespace")]
    @cloud_watch_namespace : ::String? = nil
    define_field_accessors(cloud_watch_namespace, ::String)

    def initialize(
      @sdk_id : ::String? = nil,
      @arn_namespace : ::String? = nil,
      @cloud_formation_name : ::String? = nil,
      @cloud_trail_event_source : ::String? = nil,
      @doc_id : ::String? = nil,
      @endpoint_prefix : ::String? = nil,
      @cloud_watch_namespace : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @sdk_id.try do |__value|
          builder.element("sdkId") { builder.text(__value.to_s) }
        end
        @arn_namespace.try do |__value|
          builder.element("arnNamespace") { builder.text(__value.to_s) }
        end
        @cloud_formation_name.try do |__value|
          builder.element("cloudFormationName") { builder.text(__value.to_s) }
        end
        @cloud_trail_event_source.try do |__value|
          builder.element("cloudTrailEventSource") { builder.text(__value.to_s) }
        end
        @doc_id.try do |__value|
          builder.element("docId") { builder.text(__value.to_s) }
        end
        @endpoint_prefix.try do |__value|
          builder.element("endpointPrefix") { builder.text(__value.to_s) }
        end
        @cloud_watch_namespace.try do |__value|
          builder.element("cloudWatchNamespace") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Annotates a service as having tagging on 1 or more resources and
  # associated APIs to perform CRUD operations on those tags
  class TagEnabled
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # The `disableDefaultOperations` property is a boolean value that
    # specifies if the service does not have the standard tag operations
    # supporting all resources on the service. Default value is `false`
    @[::JSON::Field(key: "disableDefaultOperations")]
    @disable_default_operations : ::Bool? = nil
    define_field_accessors(disable_default_operations, ::Bool)

    def initialize(
      @disable_default_operations : ::Bool? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @disable_default_operations.try do |__value|
          builder.element("disableDefaultOperations") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
      end
    end
  end

  # Indicates a resource supports CRUD operations for tags. Either through
  # resource lifecycle or instance operations or tagging operations on the
  # service.
  class Taggable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # The `property` property is a string value that identifies which
    # resource property represents tags for the resource.
    @[::JSON::Field(key: "property")]
    @property : ::String? = nil
    define_field_accessors(property, ::String)

    # Specifies configuration for resource specific tagging APIs if the
    # resource has them.
    @[::JSON::Field(key: "apiConfig")]
    @api_config : AWS::RestXmlProtocol::TaggableApiConfig? = nil
    define_field_accessors(api_config, AWS::RestXmlProtocol::TaggableApiConfig)

    # Flag indicating if the resource is not able to carry AWS system level.
    # Used by service principals. Default value is `false`
    @[::JSON::Field(key: "disableSystemTags")]
    @disable_system_tags : ::Bool? = nil
    define_field_accessors(disable_system_tags, ::Bool)

    def initialize(
      @property : ::String? = nil,
      @api_config : AWS::RestXmlProtocol::TaggableApiConfig? = nil,
      @disable_system_tags : ::Bool? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @property.try do |__value|
          builder.element("property") { builder.text(__value.to_s) }
        end
        @api_config.try(&.to_xml(builder, "apiConfig"))
        @disable_system_tags.try do |__value|
          builder.element("disableSystemTags") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
      end
    end
  end

  # Configures an Amazon Cognito User Pools auth scheme.
  class CognitoUserPools
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # A list of the Amazon Cognito user pool ARNs. Each element is of this
    # format:
    # `arn:aws:cognito-idp:{region}:{account_id}:userpool/{user_pool_id}`.
    @[::JSON::Field(key: "providerArns")]
    @provider_arns : ::Array(::String)? = nil
    define_field_accessors(provider_arns, ::Array(::String))

    def initialize(
      @provider_arns : ::Array(::String)? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @provider_arns.try do |__list|
          builder.element("providerArns") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end
  end

  # [Signature Version
  # 4](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html)
  # is the process to add authentication information to AWS requests sent by
  # HTTP. For security, most requests to AWS must be signed with an access
  # key, which consists of an access key ID and secret access key. These two
  # keys are commonly referred to as your security credentials.
  class Sigv4
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The signature version 4 service signing name to use in the credential
    # scope when signing requests. This value SHOULD match the
    # `arnNamespace` property of the `aws.api#service` trait if present and
    # the `name` property of the `aws.api#sigv4a` trait if present.
    @[::JSON::Field(key: "name")]
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    def initialize(
      @name : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("name") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Signature Version 4 Asymmetric (SigV4A), an extension of Signature
  # Version 4 (SigV4), is the process to add authentication information to
  # AWS requests sent by HTTP. SigV4A is nearly identical to SigV4, but also
  # uses public-private keys and asymmetric cryptographic signatures for
  # every request. Most notably, SigV4A supports signatures for multi-region
  # API requests.
  class Sigv4a
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The signature version 4a service signing name to use in the credential
    # scope when signing requests. This value SHOULD match the
    # `arnNamespace` property of the `aws.api#service` trait if present and
    # the `name` property of the `aws.api#sigv4` trait.
    @[::JSON::Field(key: "name")]
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    def initialize(
      @name : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("name") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Indicates that the request payload of a signed request is not to be used
  # as part of the signature.
  class UnsignedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Indicates the response body from S3 is not wrapped in the
  # aws-restxml-protocol operation-level XML node. Intended to only be used
  # by AWS S3.
  class S3UnwrappedXmlOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::ChecksumAlgorithm, ChecksumAlgorithm,
    {Crc32, "CRC32", "CRC32"},
    {Crc32C, "CRC32C", "CRC32C"},
    {Crc64Nvme, "CRC64NVME", "CRC64NVME"},
    {Md5, "MD5", "MD5"},
    {Sha1, "SHA1", "SHA1"},
    {Sha256, "SHA256", "SHA256"},
    {Sha512, "SHA512", "SHA512"},
    {Xxhash64, "XXHASH64", "XXHASH64"},
    {Xxhash3, "XXHASH3", "XXHASH3"},
    {Xxhash128, "XXHASH128", "XXHASH128"},
  )

  # Contains HTTP protocol configuration for HTTP-based protocols.
  class HttpConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # The priority ordered list of supported HTTP protocol versions.
    @[::JSON::Field(key: "http")]
    @http : ::Array(::String)? = nil
    define_field_accessors(http, ::Array(::String))

    # The priority ordered list of supported HTTP protocol versions that are
    # required when using event streams with the service. If not set, this
    # value defaults to the value of the `http` member. Any entry in
    # `eventStreamHttp` MUST also appear in `http`.
    @[::JSON::Field(key: "eventStreamHttp")]
    @event_stream_http : ::Array(::String)? = nil
    define_field_accessors(event_stream_http, ::Array(::String))

    def initialize(
      @http : ::Array(::String)? = nil,
      @event_stream_http : ::Array(::String)? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @http.try do |__list|
          builder.element("http") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @event_stream_http.try do |__list|
          builder.element("eventStreamHttp") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end
  end

  # An RPC-based protocol that sends JSON payloads. This protocol does not
  # use HTTP binding traits.
  class AwsJson1_0
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # The priority ordered list of supported HTTP protocol versions.
    @[::JSON::Field(key: "http")]
    @http : ::Array(::String)? = nil
    define_field_accessors(http, ::Array(::String))

    # The priority ordered list of supported HTTP protocol versions that are
    # required when using event streams with the service. If not set, this
    # value defaults to the value of the `http` member. Any entry in
    # `eventStreamHttp` MUST also appear in `http`.
    @[::JSON::Field(key: "eventStreamHttp")]
    @event_stream_http : ::Array(::String)? = nil
    define_field_accessors(event_stream_http, ::Array(::String))

    def initialize(
      @http : ::Array(::String)? = nil,
      @event_stream_http : ::Array(::String)? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @http.try do |__list|
          builder.element("http") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @event_stream_http.try do |__list|
          builder.element("eventStreamHttp") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end
  end

  # An RPC-based protocol that sends JSON payloads. This protocol does not
  # use HTTP binding traits.
  class AwsJson1_1
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # The priority ordered list of supported HTTP protocol versions.
    @[::JSON::Field(key: "http")]
    @http : ::Array(::String)? = nil
    define_field_accessors(http, ::Array(::String))

    # The priority ordered list of supported HTTP protocol versions that are
    # required when using event streams with the service. If not set, this
    # value defaults to the value of the `http` member. Any entry in
    # `eventStreamHttp` MUST also appear in `http`.
    @[::JSON::Field(key: "eventStreamHttp")]
    @event_stream_http : ::Array(::String)? = nil
    define_field_accessors(event_stream_http, ::Array(::String))

    def initialize(
      @http : ::Array(::String)? = nil,
      @event_stream_http : ::Array(::String)? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @http.try do |__list|
          builder.element("http") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @event_stream_http.try do |__list|
          builder.element("eventStreamHttp") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end
  end

  # **Deprecated.**
  #
  # An RPC-based protocol that sends 'POST' requests in the body as
  # `x-www-form-urlencoded` strings and responses in XML documents. This
  # protocol does not use HTTP binding traits.
  class AwsQuery
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Enable backward compatibility when migrating from awsQuery to the
  # awsJson protocol or Smithy RPC v2 CBOR.
  class AwsQueryCompatible
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Provides the value in the 'Code' distinguishing field and HTTP response
  # code for an operation error.
  class AwsQueryError
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The value used to distinguish this error shape during serialization.
    @[::JSON::Field(key: "code")]
    @code : ::String? = nil
    define_field_accessors(code, ::String)

    # **Required.**
    # The HTTP response code used on a response containing this error shape.
    @[::JSON::Field(key: "httpResponseCode")]
    @http_response_code : ::Int32? = nil
    define_field_accessors(http_response_code, ::Int32)

    def initialize(
      @code : ::String? = nil,
      @http_response_code : ::Int32? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @code.try do |__value|
          builder.element("code") { builder.text(__value.to_s) }
        end
        @http_response_code.try do |__value|
          builder.element("httpResponseCode") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # **Deprecated.**
  #
  # An RPC-based protocol that sends 'POST' requests in the body as Amazon
  # EC2 formatted `x-www-form-urlencoded` strings and responses in XML
  # documents. This protocol does not use HTTP binding traits.
  class Ec2Query
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  # Indicates that an operation supports checksum validation.
  class HttpChecksum
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # Defines a top-level operation input member that is used to configure
    # request checksum behavior.
    @[::JSON::Field(key: "requestAlgorithmMember")]
    @request_algorithm_member : ::String? = nil
    define_field_accessors(request_algorithm_member, ::String)

    # Indicates an operation requires a checksum in its HTTP request.
    @[::JSON::Field(key: "requestChecksumRequired")]
    @request_checksum_required : ::Bool? = nil
    define_field_accessors(request_checksum_required, ::Bool)

    # Defines a top-level operation input member used to opt-in to response
    # checksum validation.
    @[::JSON::Field(key: "requestValidationModeMember")]
    @request_validation_mode_member : ::String? = nil
    define_field_accessors(request_validation_mode_member, ::String)

    # Defines the checksum algorithms clients should look for when
    # performing HTTP response checksum validation.
    @[::JSON::Field(key: "responseAlgorithms", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::ChecksumAlgorithm))]
    @response_algorithms : ::Array((AWS::RestXmlProtocol::ChecksumAlgorithm | ::String))? = nil
    define_field_accessors(response_algorithms, ::Array((AWS::RestXmlProtocol::ChecksumAlgorithm | ::String)))

    def initialize(
      @request_algorithm_member : ::String? = nil,
      @request_checksum_required : ::Bool? = nil,
      @request_validation_mode_member : ::String? = nil,
      @response_algorithms : ::Array((AWS::RestXmlProtocol::ChecksumAlgorithm | ::String))? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @request_algorithm_member.try do |__value|
          builder.element("requestAlgorithmMember") { builder.text(__value.to_s) }
        end
        @request_checksum_required.try do |__value|
          builder.element("requestChecksumRequired") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @request_validation_mode_member.try do |__value|
          builder.element("requestValidationModeMember") { builder.text(__value.to_s) }
        end
        @response_algorithms.try do |__list|
          builder.element("responseAlgorithms") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end
  end

  # A RESTful protocol that sends JSON in structured payloads.
  class RestJson1
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # The priority ordered list of supported HTTP protocol versions.
    @[::JSON::Field(key: "http")]
    @http : ::Array(::String)? = nil
    define_field_accessors(http, ::Array(::String))

    # The priority ordered list of supported HTTP protocol versions that are
    # required when using event streams with the service. If not set, this
    # value defaults to the value of the `http` member. Any entry in
    # `eventStreamHttp` MUST also appear in `http`.
    @[::JSON::Field(key: "eventStreamHttp")]
    @event_stream_http : ::Array(::String)? = nil
    define_field_accessors(event_stream_http, ::Array(::String))

    def initialize(
      @http : ::Array(::String)? = nil,
      @event_stream_http : ::Array(::String)? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @http.try do |__list|
          builder.element("http") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @event_stream_http.try do |__list|
          builder.element("eventStreamHttp") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end
  end

  # **Deprecated.**
  #
  # A RESTful protocol that sends XML in structured payloads.
  class RestXml
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # The priority ordered list of supported HTTP protocol versions.
    @[::JSON::Field(key: "http")]
    @http : ::Array(::String)? = nil
    define_field_accessors(http, ::Array(::String))

    # The priority ordered list of supported HTTP protocol versions that are
    # required when using event streams with the service. If not set, this
    # value defaults to the value of the `http` member. Any entry in
    # `eventStreamHttp` MUST also appear in `http`.
    @[::JSON::Field(key: "eventStreamHttp")]
    @event_stream_http : ::Array(::String)? = nil
    define_field_accessors(event_stream_http, ::Array(::String))

    # **Deprecated.**
    #
    # Disables the serialization wrapping of error properties in an 'Error'
    # XML element.
    @[::JSON::Field(key: "noErrorWrapping")]
    @no_error_wrapping : ::Bool? = nil
    define_field_accessors(no_error_wrapping, ::Bool)

    def initialize(
      @http : ::Array(::String)? = nil,
      @event_stream_http : ::Array(::String)? = nil,
      @no_error_wrapping : ::Bool? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @http.try do |__list|
          builder.element("http") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @event_stream_http.try do |__list|
          builder.element("eventStreamHttp") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @no_error_wrapping.try do |__value|
          builder.element("noErrorWrapping") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
      end
    end
  end

  class AwsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # This is the time that should be set during the course of the test.
    # This is important for things like signing where the clock time impacts
    # the result.
    @[::JSON::Field(key: "clockTime", converter: AWS::JSON::EpochSecondsConverter)]
    @clock_time : ::Time? = nil
    define_field_accessors(clock_time, ::Time)

    @[::JSON::Field(key: "scopedConfig")]
    @scoped_config : AWS::RestXmlProtocol::ScopedConfig? = nil
    define_field_accessors(scoped_config, AWS::RestXmlProtocol::ScopedConfig)

    def initialize(
      @clock_time : ::Time? = nil,
      @scoped_config : AWS::RestXmlProtocol::ScopedConfig? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @clock_time.try do |__value|
          builder.element("clockTime") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
        @scoped_config.try(&.to_xml(builder, "scopedConfig"))
      end
    end
  end

  # Configuration that is set on the constructed client.
  class ClientConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "aws_access_key_id")]
    @aws_access_key_id : ::String? = nil
    define_field_accessors(aws_access_key_id, ::String)

    @[::JSON::Field(key: "aws_secret_access_key")]
    @aws_secret_access_key : ::String? = nil
    define_field_accessors(aws_secret_access_key, ::String)

    @[::JSON::Field(key: "aws_session_token")]
    @aws_session_token : ::String? = nil
    define_field_accessors(aws_session_token, ::String)

    @[::JSON::Field(key: "region")]
    @region : ::String? = nil
    define_field_accessors(region, ::String)

    @[::JSON::Field(key: "s3")]
    @s3 : AWS::RestXmlProtocol::S3Config? = nil
    define_field_accessors(s3, AWS::RestXmlProtocol::S3Config)

    @[::JSON::Field(key: "retry_config")]
    @retry_config : AWS::RestXmlProtocol::RetryConfig? = nil
    define_field_accessors(retry_config, AWS::RestXmlProtocol::RetryConfig)

    @[::JSON::Field(key: "aws_profile")]
    @aws_profile : ::String? = nil
    define_field_accessors(aws_profile, ::String)

    def initialize(
      @aws_access_key_id : ::String? = nil,
      @aws_secret_access_key : ::String? = nil,
      @aws_session_token : ::String? = nil,
      @region : ::String? = nil,
      @s3 : AWS::RestXmlProtocol::S3Config? = nil,
      @retry_config : AWS::RestXmlProtocol::RetryConfig? = nil,
      @aws_profile : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @aws_access_key_id.try do |__value|
          builder.element("aws_access_key_id") { builder.text(__value.to_s) }
        end
        @aws_secret_access_key.try do |__value|
          builder.element("aws_secret_access_key") { builder.text(__value.to_s) }
        end
        @aws_session_token.try do |__value|
          builder.element("aws_session_token") { builder.text(__value.to_s) }
        end
        @region.try do |__value|
          builder.element("region") { builder.text(__value.to_s) }
        end
        @s3.try(&.to_xml(builder, "s3"))
        @retry_config.try(&.to_xml(builder, "retry_config"))
        @aws_profile.try do |__value|
          builder.element("aws_profile") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Config settings that can be set as environment variables.
  class EnvironmentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "AWS_ACCESS_KEY_ID")]
    @aws_access_key_id : ::String? = nil
    define_field_accessors(aws_access_key_id, ::String)

    @[::JSON::Field(key: "AWS_SECRET_ACCESS_KEY")]
    @aws_secret_access_key : ::String? = nil
    define_field_accessors(aws_secret_access_key, ::String)

    @[::JSON::Field(key: "AWS_DEFAULT_REGION")]
    @aws_default_region : ::String? = nil
    define_field_accessors(aws_default_region, ::String)

    @[::JSON::Field(key: "AWS_RETRY_MODE", converter: AWS::RestXmlProtocol::Converters::RetryMode)]
    @aws_retry_mode : (AWS::RestXmlProtocol::RetryMode | ::String)? = nil
    define_field_accessors(aws_retry_mode, (AWS::RestXmlProtocol::RetryMode | ::String))

    @[::JSON::Field(key: "AWS_SESSION_TOKEN")]
    @aws_session_token : ::String? = nil
    define_field_accessors(aws_session_token, ::String)

    @[::JSON::Field(key: "AWS_PROFILE")]
    @aws_profile : ::String? = nil
    define_field_accessors(aws_profile, ::String)

    def initialize(
      @aws_access_key_id : ::String? = nil,
      @aws_secret_access_key : ::String? = nil,
      @aws_default_region : ::String? = nil,
      @aws_retry_mode : (AWS::RestXmlProtocol::RetryMode | ::String)? = nil,
      @aws_session_token : ::String? = nil,
      @aws_profile : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @aws_access_key_id.try do |__value|
          builder.element("AWS_ACCESS_KEY_ID") { builder.text(__value.to_s) }
        end
        @aws_secret_access_key.try do |__value|
          builder.element("AWS_SECRET_ACCESS_KEY") { builder.text(__value.to_s) }
        end
        @aws_default_region.try do |__value|
          builder.element("AWS_DEFAULT_REGION") { builder.text(__value.to_s) }
        end
        @aws_retry_mode.try do |__value|
          builder.element("AWS_RETRY_MODE") { builder.text(__value.to_s) }
        end
        @aws_session_token.try do |__value|
          builder.element("AWS_SESSION_TOKEN") { builder.text(__value.to_s) }
        end
        @aws_profile.try do |__value|
          builder.element("AWS_PROFILE") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Vendor params to use when making assertions about error code or query
  # error type.
  class ErrorCodeParams
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The error code exposed to the customer.
    #
    # If the SDK exposes the error code to customers, this value MUST be
    # asserted to match the exposed error code.
    #
    # This is modifiable by the awsQueryError trait. For services with
    # awsQueryCompatible, it will be exposed in the `x-amzn-query-error`
    # header which takes the form `Code;Fault`. This value represents the
    # `Code` portion.
    @[::JSON::Field(key: "code")]
    @code : ::String? = nil
    define_field_accessors(code, ::String)

    # The query error type exposed to the customer.
    #
    # If the SDK exposes the query error type to customers, this value MUST
    # be asserted to match the exposed query error type.
    #
    # This is modifiable by the awsQueryError trait. For services with
    # awsQueryCompatible, it will be exposed in the `x-amzn-query-error`
    # header which takes the form `Code;Fault`. This value represents the
    # `Fault` portion.
    @[::JSON::Field(key: "type")]
    @type_ : ::String? = nil
    define_field_accessors(type_, ::String)

    def initialize(
      @code : ::String? = nil,
      @type_ : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @code.try do |__value|
          builder.element("code") { builder.text(__value.to_s) }
        end
        @type_.try do |__value|
          builder.element("type") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Config settings that can be set in the AWS config / credentials file as
  # part of a profile.
  class FileConfigSettings
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "aws_access_key_id")]
    @aws_access_key_id : ::String? = nil
    define_field_accessors(aws_access_key_id, ::String)

    @[::JSON::Field(key: "aws_secret_access_key")]
    @aws_secret_access_key : ::String? = nil
    define_field_accessors(aws_secret_access_key, ::String)

    @[::JSON::Field(key: "aws_session_token")]
    @aws_session_token : ::String? = nil
    define_field_accessors(aws_session_token, ::String)

    @[::JSON::Field(key: "region")]
    @region : ::String? = nil
    define_field_accessors(region, ::String)

    @[::JSON::Field(key: "s3")]
    @s3 : AWS::RestXmlProtocol::S3Config? = nil
    define_field_accessors(s3, AWS::RestXmlProtocol::S3Config)

    @[::JSON::Field(key: "retry_mode", converter: AWS::RestXmlProtocol::Converters::RetryMode)]
    @retry_mode : (AWS::RestXmlProtocol::RetryMode | ::String)? = nil
    define_field_accessors(retry_mode, (AWS::RestXmlProtocol::RetryMode | ::String))

    @[::JSON::Field(key: "max_attempts")]
    @max_attempts : ::Int16? = nil
    define_field_accessors(max_attempts, ::Int16)

    def initialize(
      @aws_access_key_id : ::String? = nil,
      @aws_secret_access_key : ::String? = nil,
      @aws_session_token : ::String? = nil,
      @region : ::String? = nil,
      @s3 : AWS::RestXmlProtocol::S3Config? = nil,
      @retry_mode : (AWS::RestXmlProtocol::RetryMode | ::String)? = nil,
      @max_attempts : ::Int16? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @aws_access_key_id.try do |__value|
          builder.element("aws_access_key_id") { builder.text(__value.to_s) }
        end
        @aws_secret_access_key.try do |__value|
          builder.element("aws_secret_access_key") { builder.text(__value.to_s) }
        end
        @aws_session_token.try do |__value|
          builder.element("aws_session_token") { builder.text(__value.to_s) }
        end
        @region.try do |__value|
          builder.element("region") { builder.text(__value.to_s) }
        end
        @s3.try(&.to_xml(builder, "s3"))
        @retry_mode.try do |__value|
          builder.element("retry_mode") { builder.text(__value.to_s) }
        end
        @max_attempts.try do |__value|
          builder.element("max_attempts") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Configuration that is set for the scope of a single operation.
  class OperationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "s3")]
    @s3 : AWS::RestXmlProtocol::S3Config? = nil
    define_field_accessors(s3, AWS::RestXmlProtocol::S3Config)

    def initialize(
      @s3 : AWS::RestXmlProtocol::S3Config? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @s3.try(&.to_xml(builder, "s3"))
      end
    end
  end

  # Configuration specific to retries.
  class RetryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "mode", converter: AWS::RestXmlProtocol::Converters::RetryMode)]
    @mode : (AWS::RestXmlProtocol::RetryMode | ::String)? = nil
    define_field_accessors(mode, (AWS::RestXmlProtocol::RetryMode | ::String))

    @[::JSON::Field(key: "max_attempts")]
    @max_attempts : ::Int16? = nil
    define_field_accessors(max_attempts, ::Int16)

    def initialize(
      @mode : (AWS::RestXmlProtocol::RetryMode | ::String)? = nil,
      @max_attempts : ::Int16? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @mode.try do |__value|
          builder.element("mode") { builder.text(__value.to_s) }
        end
        @max_attempts.try do |__value|
          builder.element("max_attempts") { builder.text(__value.to_s) }
        end
      end
    end
  end

  # Controls the strategy used for retries.
  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::RetryMode, RetryMode,
    {Legacy, "legacy", ""},
    {Standard, "standard", ""},
    {Adaptive, "adaptive", ""},
  )

  # Controls the S3 addressing bucket style.
  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::S3AddressingStyle, S3AddressingStyle,
    {Auto, "auto", ""},
    {Path, "path", ""},
    {Virtual, "virtual", ""},
  )

  # Configuration specific to S3.
  class S3Config
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "addressing_style", converter: AWS::RestXmlProtocol::Converters::S3AddressingStyle)]
    @addressing_style : (AWS::RestXmlProtocol::S3AddressingStyle | ::String)? = nil
    define_field_accessors(addressing_style, (AWS::RestXmlProtocol::S3AddressingStyle | ::String))

    @[::JSON::Field(key: "use_accelerate_endpoint")]
    @use_accelerate_endpoint : ::Bool? = nil
    define_field_accessors(use_accelerate_endpoint, ::Bool)

    @[::JSON::Field(key: "use_dualstack_endpoint")]
    @use_dualstack_endpoint : ::Bool? = nil
    define_field_accessors(use_dualstack_endpoint, ::Bool)

    def initialize(
      @addressing_style : (AWS::RestXmlProtocol::S3AddressingStyle | ::String)? = nil,
      @use_accelerate_endpoint : ::Bool? = nil,
      @use_dualstack_endpoint : ::Bool? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @addressing_style.try do |__value|
          builder.element("addressing_style") { builder.text(__value.to_s) }
        end
        @use_accelerate_endpoint.try do |__value|
          builder.element("use_accelerate_endpoint") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @use_dualstack_endpoint.try do |__value|
          builder.element("use_dualstack_endpoint") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
      end
    end
  end

  # Config settings that are scoped to different sources, such as
  # environment variables or the AWS config file.
  class ScopedConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "environment")]
    @environment : AWS::RestXmlProtocol::EnvironmentConfig? = nil
    define_field_accessors(environment, AWS::RestXmlProtocol::EnvironmentConfig)

    @[::JSON::Field(key: "configFile")]
    @config_file : ::Hash(::String, AWS::RestXmlProtocol::FileConfigSettings)? = nil
    define_field_accessors(config_file, ::Hash(::String, AWS::RestXmlProtocol::FileConfigSettings))

    @[::JSON::Field(key: "credentialsFile")]
    @credentials_file : ::Hash(::String, AWS::RestXmlProtocol::FileConfigSettings)? = nil
    define_field_accessors(credentials_file, ::Hash(::String, AWS::RestXmlProtocol::FileConfigSettings))

    @[::JSON::Field(key: "client")]
    @client : AWS::RestXmlProtocol::ClientConfig? = nil
    define_field_accessors(client, AWS::RestXmlProtocol::ClientConfig)

    @[::JSON::Field(key: "operation")]
    @operation : AWS::RestXmlProtocol::OperationConfig? = nil
    define_field_accessors(operation, AWS::RestXmlProtocol::OperationConfig)

    def initialize(
      @environment : AWS::RestXmlProtocol::EnvironmentConfig? = nil,
      @config_file : ::Hash(::String, AWS::RestXmlProtocol::FileConfigSettings)? = nil,
      @credentials_file : ::Hash(::String, AWS::RestXmlProtocol::FileConfigSettings)? = nil,
      @client : AWS::RestXmlProtocol::ClientConfig? = nil,
      @operation : AWS::RestXmlProtocol::OperationConfig? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @environment.try(&.to_xml(builder, "environment"))
        @config_file.try do |__map|
          builder.element("configFile") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __v.to_xml(builder, "value")
              end
            end
          end
        end
        @credentials_file.try do |__map|
          builder.element("credentialsFile") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __v.to_xml(builder, "value")
              end
            end
          end
        end
        @client.try(&.to_xml(builder, "client"))
        @operation.try(&.to_xml(builder, "operation"))
      end
    end
  end

  class AllQueryStringTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "queryString", ignore_serialize: true)]
    @query_string : ::String? = nil
    define_field_accessors(query_string, ::String)

    @[::JSON::Field(key: "queryStringList", ignore_serialize: true)]
    @query_string_list : ::Array(::String)? = nil
    define_field_accessors(query_string_list, ::Array(::String))

    @[::JSON::Field(key: "queryStringSet", ignore_serialize: true)]
    @query_string_set : ::Array(::String)? = nil
    define_field_accessors(query_string_set, ::Array(::String))

    @[::JSON::Field(key: "queryByte", ignore_serialize: true)]
    @query_byte : ::Int8? = nil
    define_field_accessors(query_byte, ::Int8)

    @[::JSON::Field(key: "queryShort", ignore_serialize: true)]
    @query_short : ::Int16? = nil
    define_field_accessors(query_short, ::Int16)

    @[::JSON::Field(key: "queryInteger", ignore_serialize: true)]
    @query_integer : ::Int32? = nil
    define_field_accessors(query_integer, ::Int32)

    @[::JSON::Field(key: "queryIntegerList", ignore_serialize: true)]
    @query_integer_list : ::Array(::Int32)? = nil
    define_field_accessors(query_integer_list, ::Array(::Int32))

    @[::JSON::Field(key: "queryIntegerSet", ignore_serialize: true)]
    @query_integer_set : ::Array(::Int32)? = nil
    define_field_accessors(query_integer_set, ::Array(::Int32))

    @[::JSON::Field(key: "queryLong", ignore_serialize: true)]
    @query_long : ::Int64? = nil
    define_field_accessors(query_long, ::Int64)

    @[::JSON::Field(key: "queryFloat", ignore_serialize: true, converter: AWS::JSON::Float32Converter)]
    @query_float : ::Float32? = nil
    define_field_accessors(query_float, ::Float32)

    @[::JSON::Field(key: "queryDouble", ignore_serialize: true, converter: AWS::JSON::Float64Converter)]
    @query_double : ::Float64? = nil
    define_field_accessors(query_double, ::Float64)

    @[::JSON::Field(key: "queryDoubleList", ignore_serialize: true, converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter))]
    @query_double_list : ::Array(::Float64)? = nil
    define_field_accessors(query_double_list, ::Array(::Float64))

    @[::JSON::Field(key: "queryBoolean", ignore_serialize: true)]
    @query_boolean : ::Bool? = nil
    define_field_accessors(query_boolean, ::Bool)

    @[::JSON::Field(key: "queryBooleanList", ignore_serialize: true)]
    @query_boolean_list : ::Array(::Bool)? = nil
    define_field_accessors(query_boolean_list, ::Array(::Bool))

    @[::JSON::Field(key: "queryTimestamp", ignore_serialize: true, converter: AWS::JSON::EpochSecondsConverter)]
    @query_timestamp : ::Time? = nil
    define_field_accessors(query_timestamp, ::Time)

    @[::JSON::Field(key: "queryTimestampList", ignore_serialize: true, converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter))]
    @query_timestamp_list : ::Array(::Time)? = nil
    define_field_accessors(query_timestamp_list, ::Array(::Time))

    @[::JSON::Field(key: "queryEnum", ignore_serialize: true, converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @query_enum : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(query_enum, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "queryEnumList", ignore_serialize: true, converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @query_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(query_enum_list, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "queryIntegerEnum", ignore_serialize: true)]
    @query_integer_enum : ::Int32? = nil
    define_field_accessors(query_integer_enum, ::Int32)

    @[::JSON::Field(key: "queryIntegerEnumList", ignore_serialize: true)]
    @query_integer_enum_list : ::Array(::Int32)? = nil
    define_field_accessors(query_integer_enum_list, ::Array(::Int32))

    @[::JSON::Field(key: "queryParamsMapOfStrings", ignore_serialize: true)]
    @query_params_map_of_strings : ::Hash(::String, ::String)? = nil
    define_field_accessors(query_params_map_of_strings, ::Hash(::String, ::String))

    def initialize(
      @query_string : ::String? = nil,
      @query_string_list : ::Array(::String)? = nil,
      @query_string_set : ::Array(::String)? = nil,
      @query_byte : ::Int8? = nil,
      @query_short : ::Int16? = nil,
      @query_integer : ::Int32? = nil,
      @query_integer_list : ::Array(::Int32)? = nil,
      @query_integer_set : ::Array(::Int32)? = nil,
      @query_long : ::Int64? = nil,
      @query_float : ::Float32? = nil,
      @query_double : ::Float64? = nil,
      @query_double_list : ::Array(::Float64)? = nil,
      @query_boolean : ::Bool? = nil,
      @query_boolean_list : ::Array(::Bool)? = nil,
      @query_timestamp : ::Time? = nil,
      @query_timestamp_list : ::Array(::Time)? = nil,
      @query_enum : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @query_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @query_integer_enum : ::Int32? = nil,
      @query_integer_enum_list : ::Array(::Int32)? = nil,
      @query_params_map_of_strings : ::Hash(::String, ::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __query_string = @query_string
      params.add("String", AWS::Core::HttpField.to_query(__query_string)) unless __query_string.nil?
      __query_string_list = @query_string_list
      __query_string_list.try &.each do |__elem|
        params.add("StringList", AWS::Core::HttpField.to_query(__elem))
      end
      __query_string_set = @query_string_set
      __query_string_set.try &.each do |__elem|
        params.add("StringSet", AWS::Core::HttpField.to_query(__elem))
      end
      __query_byte = @query_byte
      params.add("Byte", AWS::Core::HttpField.to_query(__query_byte)) unless __query_byte.nil?
      __query_short = @query_short
      params.add("Short", AWS::Core::HttpField.to_query(__query_short)) unless __query_short.nil?
      __query_integer = @query_integer
      params.add("Integer", AWS::Core::HttpField.to_query(__query_integer)) unless __query_integer.nil?
      __query_integer_list = @query_integer_list
      __query_integer_list.try &.each do |__elem|
        params.add("IntegerList", AWS::Core::HttpField.to_query(__elem))
      end
      __query_integer_set = @query_integer_set
      __query_integer_set.try &.each do |__elem|
        params.add("IntegerSet", AWS::Core::HttpField.to_query(__elem))
      end
      __query_long = @query_long
      params.add("Long", AWS::Core::HttpField.to_query(__query_long)) unless __query_long.nil?
      __query_float = @query_float
      params.add("Float", AWS::Core::HttpField.to_query(__query_float)) unless __query_float.nil?
      __query_double = @query_double
      params.add("Double", AWS::Core::HttpField.to_query(__query_double)) unless __query_double.nil?
      __query_double_list = @query_double_list
      __query_double_list.try &.each do |__elem|
        params.add("DoubleList", AWS::Core::HttpField.to_query(__elem))
      end
      __query_boolean = @query_boolean
      params.add("Boolean", AWS::Core::HttpField.to_query(__query_boolean)) unless __query_boolean.nil?
      __query_boolean_list = @query_boolean_list
      __query_boolean_list.try &.each do |__elem|
        params.add("BooleanList", AWS::Core::HttpField.to_query(__elem))
      end
      __query_timestamp = @query_timestamp
      params.add("Timestamp", AWS::Core::HttpField.to_query(__query_timestamp)) unless __query_timestamp.nil?
      __query_timestamp_list = @query_timestamp_list
      __query_timestamp_list.try &.each do |__elem|
        params.add("TimestampList", AWS::Core::HttpField.to_query(__elem))
      end
      __query_enum = @query_enum
      params.add("Enum", AWS::Core::HttpField.to_query(__query_enum)) unless __query_enum.nil?
      __query_enum_list = @query_enum_list
      __query_enum_list.try &.each do |__elem|
        params.add("EnumList", AWS::Core::HttpField.to_query(__elem))
      end
      __query_integer_enum = @query_integer_enum
      params.add("IntegerEnum", AWS::Core::HttpField.to_query(__query_integer_enum)) unless __query_integer_enum.nil?
      __query_integer_enum_list = @query_integer_enum_list
      __query_integer_enum_list.try &.each do |__elem|
        params.add("IntegerEnumList", AWS::Core::HttpField.to_query(__elem))
      end
      reserved_query_keys = Set{"String", "StringList", "StringSet", "Byte", "Short", "Integer", "IntegerList", "IntegerSet", "Long", "Float", "Double", "DoubleList", "Boolean", "BooleanList", "Timestamp", "TimestampList", "Enum", "EnumList", "IntegerEnum", "IntegerEnumList"}
      __query_params_map_of_strings = @query_params_map_of_strings
      __query_params_map_of_strings.try &.each do |__key, __value|
        next if reserved_query_keys && reserved_query_keys.includes?(__key)
        params.add(__key, AWS::Core::HttpField.to_query(__value))
      end
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "AllQueryStringTypesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class BodyWithXmlNameInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested")]
    @nested : AWS::RestXmlProtocol::PayloadWithXmlName? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::PayloadWithXmlName)

    def initialize(
      @nested : AWS::RestXmlProtocol::PayloadWithXmlName? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @nested.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "Ahoy") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested : AWS::RestXmlProtocol::PayloadWithXmlName? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "nested" then __var_nested = PayloadWithXmlName.from_xml(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested.try(&.to_xml(builder, "nested"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ComplexErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "Header", ignore: true)]
    @header : ::String? = nil
    define_field_accessors(header, ::String)

    @[::JSON::Field(key: "TopLevel")]
    @top_level : ::String? = nil
    define_field_accessors(top_level, ::String)

    @[::JSON::Field(key: "Nested")]
    @nested : AWS::RestXmlProtocol::ComplexNestedErrorData? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::ComplexNestedErrorData)

    def initialize(
      @header : ::String? = nil,
      @top_level : ::String? = nil,
      @nested : AWS::RestXmlProtocol::ComplexNestedErrorData? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_top_level : ::String? = nil
      __var_nested : AWS::RestXmlProtocol::ComplexNestedErrorData? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "TopLevel" then __var_top_level = AWS::Core::XML.read_text(reader)
        when "Nested"   then __var_nested = ComplexNestedErrorData.from_xml(reader)
        else                 AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        top_level: __var_top_level,
        nested: __var_nested,
      )
    end
  end

  # This error is thrown when a request is invalid.
  class ComplexError < ServiceError
    getter payload : ComplexErrorPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = ComplexErrorPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = ComplexErrorPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = ComplexErrorPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      payload.header = AWS::Core::HttpField.from_header(response.headers["X-Header"]?, ::String)
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "ComplexError",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : ComplexErrorPayload = ComplexErrorPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class ComplexNestedErrorData
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "Foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    def initialize(
      @foo : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Foo" then __var_foo = AWS::Core::XML.read_text(reader)
        else            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("Foo") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class ConstantAndVariableQueryStringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "baz", ignore_serialize: true)]
    @baz : ::String? = nil
    define_field_accessors(baz, ::String)

    @[::JSON::Field(key: "maybeSet", ignore_serialize: true)]
    @maybe_set : ::String? = nil
    define_field_accessors(maybe_set, ::String)

    def initialize(
      @baz : ::String? = nil,
      @maybe_set : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __baz = @baz
      params.add("baz", AWS::Core::HttpField.to_query(__baz)) unless __baz.nil?
      __maybe_set = @maybe_set
      params.add("maybeSet", AWS::Core::HttpField.to_query(__maybe_set)) unless __maybe_set.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ConstantAndVariableQueryStringRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ConstantQueryStringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "hello", ignore_serialize: true)]
    @hello : ::String? = nil
    define_field_accessors(hello, ::String)

    def initialize(
      @hello : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ConstantQueryStringRequest", "hello") if @hello.nil?
    end

    def make_xml_body(root_name : ::String = "ConstantQueryStringRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ContentTypeParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "value")]
    @value : ::Int32? = nil
    define_field_accessors(value, ::Int32)

    def initialize(
      @value : ::Int32? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "ContentTypeParametersRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @value.try do |__value|
          builder.element("value") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class ContentTypeParametersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  class DatetimeOffsetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "datetime", converter: AWS::JSON::DateTimeStringConverter)]
    @datetime : ::Time? = nil
    define_field_accessors(datetime, ::Time)

    def initialize(
      @datetime : ::Time? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_datetime : ::Time? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "datetime" then __var_datetime = AWS::Core::XML.read_time(reader)
        else                 AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_datetime,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @datetime.try do |__value|
          builder.element("datetime") { builder.text(AWS::Core::XMLWriter.format_time(__value, "date-time")) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class EmptyInputAndEmptyOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "EmptyInputAndEmptyOutputRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class EmptyInputAndEmptyOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  class EndpointWithHostLabelOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "label")]
    @label : ::String? = nil
    define_field_accessors(label, ::String)

    def initialize(
      @label : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("EndpointWithHostLabelOperationRequest", "label") if @label.nil?
      raise ::AWS::MissingRequiredFieldError.new("EndpointWithHostLabelOperationRequest", "label") if @label == ""
    end

    def make_xml_body(root_name : ::String = "EndpointWithHostLabelOperationRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @label.try do |__value|
          builder.element("label") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class EnumPayloadInput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "payload", ignore_serialize: true, converter: AWS::RestXmlProtocol::Converters::StringEnum)]
    @payload : (AWS::RestXmlProtocol::StringEnum | ::String)? = nil
    define_field_accessors(payload, (AWS::RestXmlProtocol::StringEnum | ::String))

    def initialize(
      @payload : (AWS::RestXmlProtocol::StringEnum | ::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "EnumPayloadInput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_payload : (AWS::RestXmlProtocol::StringEnum | ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "payload" then __var_payload = (__enum_v = AWS::Core::XML.read_text(reader); StringEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(StringEnum, __enum_v))
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_payload,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.payload = (payload_body = response.body) && !payload_body.empty? ? (AWS::RestXmlProtocol::StringEnum.parse?(payload_body) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(AWS::RestXmlProtocol::StringEnum, payload_body)) : nil
      result
    end
  end

  class FlattenedXmlMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "myMap", converter: ::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @my_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(my_map, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))

    def initialize(
      @my_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "FlattenedXmlMapRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try &.each do |__k, __v|
          builder.element("myMap") do
            __value_2 = __k
            builder.element("key") { builder.text(__value_2.to_s) }
            __value_2 = __v
            builder.element("value") { builder.text(__value_2.to_s) }
          end
        end
      end
    end
  end

  class FlattenedXmlMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "myMap", converter: ::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @my_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(my_map, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))

    def initialize(
      @my_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_my_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "myMap" then AWS::Core::XML.read_map_entry(reader, (__var_my_map ||= ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)).new), key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) })
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_my_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try &.each do |__k, __v|
          builder.element("myMap") do
            __value_2 = __k
            builder.element("key") { builder.text(__value_2.to_s) }
            __value_2 = __v
            builder.element("value") { builder.text(__value_2.to_s) }
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class FlattenedXmlMapWithXmlNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "KVP")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "myMap")]
    @my_map : ::Hash(::String, ::String)? = nil
    define_field_accessors(my_map, ::Hash(::String, ::String))

    def initialize(
      @my_map : ::Hash(::String, ::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "FlattenedXmlMapWithXmlNameRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try &.each do |__k, __v|
          builder.element("KVP") do
            __value_2 = __k
            builder.element("K") { builder.text(__value_2.to_s) }
            __value_2 = __v
            builder.element("V") { builder.text(__value_2.to_s) }
          end
        end
      end
    end
  end

  class FlattenedXmlMapWithXmlNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "KVP")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "myMap")]
    @my_map : ::Hash(::String, ::String)? = nil
    define_field_accessors(my_map, ::Hash(::String, ::String))

    def initialize(
      @my_map : ::Hash(::String, ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_my_map : ::Hash(::String, ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "KVP" then AWS::Core::XML.read_map_entry(reader, (__var_my_map ||= ::Hash(::String, ::String).new), key_name: "K", value_name: "V", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })
        else            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_my_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try &.each do |__k, __v|
          builder.element("KVP") do
            __value_2 = __k
            builder.element("K") { builder.text(__value_2.to_s) }
            __value_2 = __v
            builder.element("V") { builder.text(__value_2.to_s) }
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class FlattenedXmlMapWithXmlNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "KVP")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "myMap")]
    @my_map : ::Hash(::String, ::String)? = nil
    define_field_accessors(my_map, ::Hash(::String, ::String))

    def initialize(
      @my_map : ::Hash(::String, ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_my_map : ::Hash(::String, ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "KVP" then AWS::Core::XML.read_map_entry(reader, (__var_my_map ||= ::Hash(::String, ::String).new), key_name: "K", value_name: "V", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })
        else            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_my_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try &.each do |__k, __v|
          builder.element("KVP", {"xmlns" => "https://the-member.example.com"} of ::String => ::String) do
            __value_2 = __k
            builder.element("K", {"xmlns" => "https://the-key.example.com"} of ::String => ::String) { builder.text(__value_2.to_s) }
            __value_2 = __v
            builder.element("V", {"xmlns" => "https://the-value.example.com"} of ::String => ::String) { builder.text(__value_2.to_s) }
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class FractionalSecondsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "datetime", converter: AWS::JSON::DateTimeStringConverter)]
    @datetime : ::Time? = nil
    define_field_accessors(datetime, ::Time)

    def initialize(
      @datetime : ::Time? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_datetime : ::Time? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "datetime" then __var_datetime = AWS::Core::XML.read_time(reader)
        else                 AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_datetime,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @datetime.try do |__value|
          builder.element("datetime") { builder.text(AWS::Core::XMLWriter.format_time(__value, "date-time")) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class GreetingWithErrorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "greeting", ignore_serialize: true)]
    @greeting : ::String? = nil
    define_field_accessors(greeting, ::String)

    def initialize(
      @greeting : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_greeting : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "greeting" then __var_greeting = AWS::Core::XML.read_text(reader)
        else                 AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_greeting,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.greeting = AWS::Core::HttpField.from_header(response.headers["X-Greeting"]?, ::String)
      result
    end
  end

  class HostLabelHeaderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "accountId", ignore_serialize: true)]
    @account_id : ::String? = nil
    define_field_accessors(account_id, ::String)

    def initialize(
      @account_id : ::String? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __account_id = @account_id
      headers.add("X-Amz-Account-Id", AWS::Core::HttpField.to_header(__account_id)) unless __account_id.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("HostLabelHeaderRequest", "account_id") if @account_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("HostLabelHeaderRequest", "account_id") if @account_id == ""
    end

    def make_xml_body(root_name : ::String = "HostLabelHeaderRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class HttpEmptyPrefixHeadersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    #
    # **Key normalization is asymmetric by design:**
    #   - **Send side:** keys are written to the wire VERBATIM. The user-
    #     supplied case is preserved on the wire and in any server-side
    #     store that retains it (S3 metadata, for example).
    #   - **Receive side:** keys are stripped of the
    #     `` prefix and lowercased per RFC 9110 §5.1
    #     (header names are case-insensitive on the wire, and Crystal's
    #     stdlib `HTTP::Headers` lowercases on parse).
    #
    # Lowercasing on send would lose the user's case in a way visible
    # via other tools, so the asymmetry is intentional.
    @[::JSON::Field(key: "prefixHeaders", ignore_serialize: true)]
    @prefix_headers : ::Hash(::String, ::String)? = nil
    define_field_accessors(prefix_headers, ::Hash(::String, ::String))

    @[::JSON::Field(key: "specificHeader", ignore_serialize: true)]
    @specific_header : ::String? = nil
    define_field_accessors(specific_header, ::String)

    def initialize(
      @prefix_headers : ::Hash(::String, ::String)? = nil,
      @specific_header : ::String? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __specific_header = @specific_header
      headers.add("hello", AWS::Core::HttpField.to_header(__specific_header)) unless __specific_header.nil?
      __prefix_headers = @prefix_headers
      __prefix_headers.try &.each do |__key, __value|
        next if headers.has_key?("" + __key)
        headers.add("" + __key, AWS::Core::HttpField.to_header(__value))
      end
      headers
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "HttpEmptyPrefixHeadersRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class HttpEmptyPrefixHeadersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    #
    # **Key normalization is asymmetric by design:**
    #   - **Send side:** keys are written to the wire VERBATIM. The user-
    #     supplied case is preserved on the wire and in any server-side
    #     store that retains it (S3 metadata, for example).
    #   - **Receive side:** keys are stripped of the
    #     `` prefix and lowercased per RFC 9110 §5.1
    #     (header names are case-insensitive on the wire, and Crystal's
    #     stdlib `HTTP::Headers` lowercases on parse).
    #
    # Lowercasing on send would lose the user's case in a way visible
    # via other tools, so the asymmetry is intentional.
    @[::JSON::Field(key: "prefixHeaders", ignore_serialize: true)]
    @prefix_headers : ::Hash(::String, ::String)? = nil
    define_field_accessors(prefix_headers, ::Hash(::String, ::String))

    @[::JSON::Field(key: "specificHeader", ignore_serialize: true)]
    @specific_header : ::String? = nil
    define_field_accessors(specific_header, ::String)

    def initialize(
      @prefix_headers : ::Hash(::String, ::String)? = nil,
      @specific_header : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_prefix_headers : ::Hash(::String, ::String)? = nil
      __var_specific_header : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "prefixHeaders"  then __var_prefix_headers = AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })
        when "specificHeader" then __var_specific_header = AWS::Core::XML.read_text(reader)
        else                       AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_prefix_headers,
        __var_specific_header,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.prefix_headers = AWS::Core::HttpField.prefix_headers(response.headers, "")
      result.specific_header = AWS::Core::HttpField.from_header(response.headers["hello"]?, ::String)
      result
    end
  end

  class HttpPayloadTraitsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "blob", ignore_serialize: true, converter: AWS::JSON::Base64Converter)]
    @blob : ::Bytes? = nil
    define_field_accessors(blob, ::Bytes)

    def initialize(
      @foo : ::String? = nil,
      @blob : ::Bytes? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __foo = @foo
      headers.add("X-Foo", AWS::Core::HttpField.to_header(__foo)) unless __foo.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HttpPayloadTraitsInputOutput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo : ::String? = nil
      __var_blob : ::Bytes? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "foo"  then __var_foo = AWS::Core::XML.read_text(reader)
        when "blob" then __var_blob = AWS::Core::XML.read_bytes(reader)
        else             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo,
        __var_blob,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.foo = AWS::Core::HttpField.from_header(response.headers["X-Foo"]?, ::String)
      result.blob = response.body.try { |__b| __b.empty? ? nil : __b.to_slice.dup }
      result
    end
  end

  class HttpPayloadTraitsWithMediaTypeInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "blob", ignore_serialize: true, converter: AWS::JSON::Base64Converter)]
    @blob : ::Bytes? = nil
    define_field_accessors(blob, ::Bytes)

    def initialize(
      @foo : ::String? = nil,
      @blob : ::Bytes? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __foo = @foo
      headers.add("X-Foo", AWS::Core::HttpField.to_header(__foo)) unless __foo.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HttpPayloadTraitsWithMediaTypeInputOutput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo : ::String? = nil
      __var_blob : ::Bytes? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "foo"  then __var_foo = AWS::Core::XML.read_text(reader)
        when "blob" then __var_blob = AWS::Core::XML.read_bytes(reader)
        else             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo,
        __var_blob,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.foo = AWS::Core::HttpField.from_header(response.headers["X-Foo"]?, ::String)
      result.blob = response.body.try { |__b| __b.empty? ? nil : __b.to_slice.dup }
      result
    end
  end

  class HttpPayloadWithMemberXmlNameInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "Hola", ignore_serialize: true)]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "nested")]
    @nested : AWS::RestXmlProtocol::PayloadWithXmlName? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::PayloadWithXmlName)

    def initialize(
      @nested : AWS::RestXmlProtocol::PayloadWithXmlName? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @nested.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HttpPayloadWithMemberXmlNameInputOutput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested : AWS::RestXmlProtocol::PayloadWithXmlName? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Hola" then __var_nested = PayloadWithXmlName.from_xml(reader)
        else             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.nested = (payload_body = response.body) && !payload_body.empty? ? AWS::Core::XML.parse_root(payload_body) { |reader| AWS::RestXmlProtocol::PayloadWithXmlName.from_xml(reader) } : nil
      result
    end
  end

  class HttpPayloadWithStructureInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested", ignore_serialize: true)]
    @nested : AWS::RestXmlProtocol::NestedPayload? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::NestedPayload)

    def initialize(
      @nested : AWS::RestXmlProtocol::NestedPayload? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @nested.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HttpPayloadWithStructureInputOutput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested : AWS::RestXmlProtocol::NestedPayload? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "nested" then __var_nested = NestedPayload.from_xml(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.nested = (payload_body = response.body) && !payload_body.empty? ? AWS::Core::XML.parse_root(payload_body) { |reader| AWS::RestXmlProtocol::NestedPayload.from_xml(reader) } : nil
      result
    end
  end

  class HttpPayloadWithUnionInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested", ignore_serialize: true, converter: AWS::RestXmlProtocol::UnionPayload)]
    @nested : AWS::RestXmlProtocol::UnionPayload::Type? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::UnionPayload::Type)

    def initialize(
      @nested : AWS::RestXmlProtocol::UnionPayload::Type? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HttpPayloadWithUnionInputOutput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested : AWS::RestXmlProtocol::UnionPayload::Type? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "nested" then __var_nested = UnionPayload.from_xml(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.nested = (payload_body = response.body) && !payload_body.empty? ? AWS::Core::XML.parse_root(payload_body) { |reader| AWS::RestXmlProtocol::UnionPayload.from_xml(reader) } : nil
      result
    end
  end

  class HttpPayloadWithXmlNameInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested", ignore_serialize: true)]
    @nested : AWS::RestXmlProtocol::PayloadWithXmlName? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::PayloadWithXmlName)

    def initialize(
      @nested : AWS::RestXmlProtocol::PayloadWithXmlName? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @nested.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HttpPayloadWithXmlNameInputOutput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested : AWS::RestXmlProtocol::PayloadWithXmlName? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "nested" then __var_nested = PayloadWithXmlName.from_xml(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.nested = (payload_body = response.body) && !payload_body.empty? ? AWS::Core::XML.parse_root(payload_body) { |reader| AWS::RestXmlProtocol::PayloadWithXmlName.from_xml(reader) } : nil
      result
    end
  end

  class HttpPayloadWithXmlNamespaceAndPrefixInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested", ignore_serialize: true)]
    @nested : AWS::RestXmlProtocol::PayloadWithXmlNamespaceAndPrefix? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::PayloadWithXmlNamespaceAndPrefix)

    def initialize(
      @nested : AWS::RestXmlProtocol::PayloadWithXmlNamespaceAndPrefix? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @nested.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HttpPayloadWithXmlNamespaceAndPrefixInputOutput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested : AWS::RestXmlProtocol::PayloadWithXmlNamespaceAndPrefix? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "nested" then __var_nested = PayloadWithXmlNamespaceAndPrefix.from_xml(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.nested = (payload_body = response.body) && !payload_body.empty? ? AWS::Core::XML.parse_root(payload_body) { |reader| AWS::RestXmlProtocol::PayloadWithXmlNamespaceAndPrefix.from_xml(reader) } : nil
      result
    end
  end

  class HttpPayloadWithXmlNamespaceInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested", ignore_serialize: true)]
    @nested : AWS::RestXmlProtocol::PayloadWithXmlNamespace? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::PayloadWithXmlNamespace)

    def initialize(
      @nested : AWS::RestXmlProtocol::PayloadWithXmlNamespace? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @nested.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HttpPayloadWithXmlNamespaceInputOutput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested : AWS::RestXmlProtocol::PayloadWithXmlNamespace? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "nested" then __var_nested = PayloadWithXmlNamespace.from_xml(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.nested = (payload_body = response.body) && !payload_body.empty? ? AWS::Core::XML.parse_root(payload_body) { |reader| AWS::RestXmlProtocol::PayloadWithXmlNamespace.from_xml(reader) } : nil
      result
    end
  end

  class HttpPrefixHeadersInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    #
    # **Key normalization is asymmetric by design:**
    #   - **Send side:** keys are written to the wire VERBATIM. The user-
    #     supplied case is preserved on the wire and in any server-side
    #     store that retains it (S3 metadata, for example).
    #   - **Receive side:** keys are stripped of the
    #     `x-foo-` prefix and lowercased per RFC 9110 §5.1
    #     (header names are case-insensitive on the wire, and Crystal's
    #     stdlib `HTTP::Headers` lowercases on parse).
    #
    # Lowercasing on send would lose the user's case in a way visible
    # via other tools, so the asymmetry is intentional.
    @[::JSON::Field(key: "fooMap", ignore_serialize: true)]
    @foo_map : ::Hash(::String, ::String)? = nil
    define_field_accessors(foo_map, ::Hash(::String, ::String))

    def initialize(
      @foo : ::String? = nil,
      @foo_map : ::Hash(::String, ::String)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __foo = @foo
      headers.add("x-foo", AWS::Core::HttpField.to_header(__foo)) unless __foo.nil?
      __foo_map = @foo_map
      __foo_map.try &.each do |__key, __value|
        next if headers.has_key?("x-foo-" + __key)
        headers.add("x-foo-" + __key, AWS::Core::HttpField.to_header(__value))
      end
      headers
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "HttpPrefixHeadersInputOutput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo : ::String? = nil
      __var_foo_map : ::Hash(::String, ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "foo"    then __var_foo = AWS::Core::XML.read_text(reader)
        when "fooMap" then __var_foo_map = AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo,
        __var_foo_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.foo = AWS::Core::HttpField.from_header(response.headers["x-foo"]?, ::String)
      result.foo_map = AWS::Core::HttpField.prefix_headers(response.headers, "x-foo-")
      result
    end
  end

  class HttpRequestWithFloatLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "float", ignore_serialize: true, converter: AWS::JSON::Float32Converter)]
    @float : ::Float32? = nil
    define_field_accessors(float, ::Float32)

    # **Required.**
    @[::JSON::Field(key: "double", ignore_serialize: true, converter: AWS::JSON::Float64Converter)]
    @double : ::Float64? = nil
    define_field_accessors(double, ::Float64)

    def initialize(
      @float : ::Float32? = nil,
      @double : ::Float64? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithFloatLabelsRequest", "float") if @float.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithFloatLabelsRequest", "double") if @double.nil?
    end

    def make_xml_body(root_name : ::String = "HttpRequestWithFloatLabelsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class HttpRequestWithGreedyLabelInPathRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    # **Required.**
    @[::JSON::Field(key: "baz", ignore_serialize: true)]
    @baz : ::String? = nil
    define_field_accessors(baz, ::String)

    def initialize(
      @foo : ::String? = nil,
      @baz : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithGreedyLabelInPathRequest", "foo") if @foo.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithGreedyLabelInPathRequest", "baz") if @baz.nil?
    end

    def make_xml_body(root_name : ::String = "HttpRequestWithGreedyLabelInPathRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class HttpRequestWithLabelsAndTimestampFormatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "memberEpochSeconds", ignore_serialize: true, converter: AWS::JSON::EpochSecondsConverter)]
    @member_epoch_seconds : ::Time? = nil
    define_field_accessors(member_epoch_seconds, ::Time)

    # **Required.**
    @[::JSON::Field(key: "memberHttpDate", ignore_serialize: true, converter: AWS::JSON::HttpDateStringConverter)]
    @member_http_date : ::Time? = nil
    define_field_accessors(member_http_date, ::Time)

    # **Required.**
    @[::JSON::Field(key: "memberDateTime", ignore_serialize: true, converter: AWS::JSON::DateTimeStringConverter)]
    @member_date_time : ::Time? = nil
    define_field_accessors(member_date_time, ::Time)

    # **Required.**
    @[::JSON::Field(key: "defaultFormat", ignore_serialize: true, converter: AWS::JSON::EpochSecondsConverter)]
    @default_format : ::Time? = nil
    define_field_accessors(default_format, ::Time)

    # **Required.**
    @[::JSON::Field(key: "targetEpochSeconds", ignore_serialize: true, converter: AWS::JSON::EpochSecondsConverter)]
    @target_epoch_seconds : ::Time? = nil
    define_field_accessors(target_epoch_seconds, ::Time)

    # **Required.**
    @[::JSON::Field(key: "targetHttpDate", ignore_serialize: true, converter: AWS::JSON::HttpDateStringConverter)]
    @target_http_date : ::Time? = nil
    define_field_accessors(target_http_date, ::Time)

    # **Required.**
    @[::JSON::Field(key: "targetDateTime", ignore_serialize: true, converter: AWS::JSON::DateTimeStringConverter)]
    @target_date_time : ::Time? = nil
    define_field_accessors(target_date_time, ::Time)

    def initialize(
      @member_epoch_seconds : ::Time? = nil,
      @member_http_date : ::Time? = nil,
      @member_date_time : ::Time? = nil,
      @default_format : ::Time? = nil,
      @target_epoch_seconds : ::Time? = nil,
      @target_http_date : ::Time? = nil,
      @target_date_time : ::Time? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsAndTimestampFormatRequest", "member_epoch_seconds") if @member_epoch_seconds.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsAndTimestampFormatRequest", "member_http_date") if @member_http_date.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsAndTimestampFormatRequest", "member_date_time") if @member_date_time.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsAndTimestampFormatRequest", "default_format") if @default_format.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsAndTimestampFormatRequest", "target_epoch_seconds") if @target_epoch_seconds.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsAndTimestampFormatRequest", "target_http_date") if @target_http_date.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsAndTimestampFormatRequest", "target_date_time") if @target_date_time.nil?
    end

    def make_xml_body(root_name : ::String = "HttpRequestWithLabelsAndTimestampFormatRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class HttpRequestWithLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "string", ignore_serialize: true)]
    @string : ::String? = nil
    define_field_accessors(string, ::String)

    # **Required.**
    @[::JSON::Field(key: "short", ignore_serialize: true)]
    @short : ::Int16? = nil
    define_field_accessors(short, ::Int16)

    # **Required.**
    @[::JSON::Field(key: "integer", ignore_serialize: true)]
    @integer : ::Int32? = nil
    define_field_accessors(integer, ::Int32)

    # **Required.**
    @[::JSON::Field(key: "long", ignore_serialize: true)]
    @long : ::Int64? = nil
    define_field_accessors(long, ::Int64)

    # **Required.**
    @[::JSON::Field(key: "float", ignore_serialize: true, converter: AWS::JSON::Float32Converter)]
    @float : ::Float32? = nil
    define_field_accessors(float, ::Float32)

    # **Required.**
    @[::JSON::Field(key: "double", ignore_serialize: true, converter: AWS::JSON::Float64Converter)]
    @double : ::Float64? = nil
    define_field_accessors(double, ::Float64)

    # **Required.**
    # Serialized in the path as true or false.
    @[::JSON::Field(key: "boolean", ignore_serialize: true)]
    @boolean : ::Bool? = nil
    define_field_accessors(boolean, ::Bool)

    # **Required.**
    # Note that this member has no format, so it's serialized as an RFC 3399
    # date-time.
    @[::JSON::Field(key: "timestamp", ignore_serialize: true, converter: AWS::JSON::EpochSecondsConverter)]
    @timestamp : ::Time? = nil
    define_field_accessors(timestamp, ::Time)

    def initialize(
      @string : ::String? = nil,
      @short : ::Int16? = nil,
      @integer : ::Int32? = nil,
      @long : ::Int64? = nil,
      @float : ::Float32? = nil,
      @double : ::Float64? = nil,
      @boolean : ::Bool? = nil,
      @timestamp : ::Time? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsRequest", "string") if @string.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsRequest", "short") if @short.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsRequest", "integer") if @integer.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsRequest", "long") if @long.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsRequest", "float") if @float.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsRequest", "double") if @double.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsRequest", "boolean") if @boolean.nil?
      raise ::AWS::MissingRequiredFieldError.new("HttpRequestWithLabelsRequest", "timestamp") if @timestamp.nil?
    end

    def make_xml_body(root_name : ::String = "HttpRequestWithLabelsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class HttpResponseCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "Status", ignore_serialize: true)]
    @status : ::Int32? = nil
    define_field_accessors(status, ::Int32)

    def initialize(
      @status : ::Int32? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_status : ::Int32? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Status" then __var_status = AWS::Core::XML.read_i32(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_status,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.status = response.status_code
      result
    end
  end

  class IgnoreQueryParamsInResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "baz", ignore_serialize: true)]
    @baz : ::String? = nil
    define_field_accessors(baz, ::String)

    def initialize(
      @baz : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_baz : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "baz" then __var_baz = AWS::Core::XML.read_text(reader)
        else            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_baz,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class InputAndOutputWithHeadersIO
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "headerString", ignore_serialize: true)]
    @header_string : ::String? = nil
    define_field_accessors(header_string, ::String)

    @[::JSON::Field(key: "headerByte", ignore_serialize: true)]
    @header_byte : ::Int8? = nil
    define_field_accessors(header_byte, ::Int8)

    @[::JSON::Field(key: "headerShort", ignore_serialize: true)]
    @header_short : ::Int16? = nil
    define_field_accessors(header_short, ::Int16)

    @[::JSON::Field(key: "headerInteger", ignore_serialize: true)]
    @header_integer : ::Int32? = nil
    define_field_accessors(header_integer, ::Int32)

    @[::JSON::Field(key: "headerLong", ignore_serialize: true)]
    @header_long : ::Int64? = nil
    define_field_accessors(header_long, ::Int64)

    @[::JSON::Field(key: "headerFloat", ignore_serialize: true, converter: AWS::JSON::Float32Converter)]
    @header_float : ::Float32? = nil
    define_field_accessors(header_float, ::Float32)

    @[::JSON::Field(key: "headerDouble", ignore_serialize: true, converter: AWS::JSON::Float64Converter)]
    @header_double : ::Float64? = nil
    define_field_accessors(header_double, ::Float64)

    @[::JSON::Field(key: "headerTrueBool", ignore_serialize: true)]
    @header_true_bool : ::Bool? = nil
    define_field_accessors(header_true_bool, ::Bool)

    @[::JSON::Field(key: "headerFalseBool", ignore_serialize: true)]
    @header_false_bool : ::Bool? = nil
    define_field_accessors(header_false_bool, ::Bool)

    @[::JSON::Field(key: "headerStringList", ignore_serialize: true)]
    @header_string_list : ::Array(::String)? = nil
    define_field_accessors(header_string_list, ::Array(::String))

    @[::JSON::Field(key: "headerStringSet", ignore_serialize: true)]
    @header_string_set : ::Array(::String)? = nil
    define_field_accessors(header_string_set, ::Array(::String))

    @[::JSON::Field(key: "headerIntegerList", ignore_serialize: true)]
    @header_integer_list : ::Array(::Int32)? = nil
    define_field_accessors(header_integer_list, ::Array(::Int32))

    @[::JSON::Field(key: "headerBooleanList", ignore_serialize: true)]
    @header_boolean_list : ::Array(::Bool)? = nil
    define_field_accessors(header_boolean_list, ::Array(::Bool))

    @[::JSON::Field(key: "headerTimestampList", ignore_serialize: true, converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter))]
    @header_timestamp_list : ::Array(::Time)? = nil
    define_field_accessors(header_timestamp_list, ::Array(::Time))

    @[::JSON::Field(key: "headerEnum", ignore_serialize: true, converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @header_enum : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(header_enum, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "headerEnumList", ignore_serialize: true, converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @header_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(header_enum_list, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    def initialize(
      @header_string : ::String? = nil,
      @header_byte : ::Int8? = nil,
      @header_short : ::Int16? = nil,
      @header_integer : ::Int32? = nil,
      @header_long : ::Int64? = nil,
      @header_float : ::Float32? = nil,
      @header_double : ::Float64? = nil,
      @header_true_bool : ::Bool? = nil,
      @header_false_bool : ::Bool? = nil,
      @header_string_list : ::Array(::String)? = nil,
      @header_string_set : ::Array(::String)? = nil,
      @header_integer_list : ::Array(::Int32)? = nil,
      @header_boolean_list : ::Array(::Bool)? = nil,
      @header_timestamp_list : ::Array(::Time)? = nil,
      @header_enum : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @header_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __header_string = @header_string
      headers.add("X-String", AWS::Core::HttpField.to_header(__header_string)) unless __header_string.nil?
      __header_byte = @header_byte
      headers.add("X-Byte", AWS::Core::HttpField.to_header(__header_byte)) unless __header_byte.nil?
      __header_short = @header_short
      headers.add("X-Short", AWS::Core::HttpField.to_header(__header_short)) unless __header_short.nil?
      __header_integer = @header_integer
      headers.add("X-Integer", AWS::Core::HttpField.to_header(__header_integer)) unless __header_integer.nil?
      __header_long = @header_long
      headers.add("X-Long", AWS::Core::HttpField.to_header(__header_long)) unless __header_long.nil?
      __header_float = @header_float
      headers.add("X-Float", AWS::Core::HttpField.to_header(__header_float)) unless __header_float.nil?
      __header_double = @header_double
      headers.add("X-Double", AWS::Core::HttpField.to_header(__header_double)) unless __header_double.nil?
      __header_true_bool = @header_true_bool
      headers.add("X-Boolean1", AWS::Core::HttpField.to_header(__header_true_bool)) unless __header_true_bool.nil?
      __header_false_bool = @header_false_bool
      headers.add("X-Boolean2", AWS::Core::HttpField.to_header(__header_false_bool)) unless __header_false_bool.nil?
      __header_string_list = @header_string_list
      unless (__l = __header_string_list).nil?
        headers.add("X-StringList", AWS::Core::HttpField.join_header_list(__l))
      end
      __header_string_set = @header_string_set
      unless (__l = __header_string_set).nil?
        headers.add("X-StringSet", AWS::Core::HttpField.join_header_list(__l))
      end
      __header_integer_list = @header_integer_list
      unless (__l = __header_integer_list).nil?
        headers.add("X-IntegerList", AWS::Core::HttpField.join_header_list(__l))
      end
      __header_boolean_list = @header_boolean_list
      unless (__l = __header_boolean_list).nil?
        headers.add("X-BooleanList", AWS::Core::HttpField.join_header_list(__l))
      end
      __header_timestamp_list = @header_timestamp_list
      unless (__l = __header_timestamp_list).nil?
        headers.add("X-TimestampList", AWS::Core::HttpField.join_header_list(__l))
      end
      __header_enum = @header_enum
      headers.add("X-Enum", AWS::Core::HttpField.to_header(__header_enum)) unless __header_enum.nil?
      __header_enum_list = @header_enum_list
      unless (__l = __header_enum_list).nil?
        headers.add("X-EnumList", AWS::Core::HttpField.join_header_list(__l))
      end
      headers
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "InputAndOutputWithHeadersIO") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_header_string : ::String? = nil
      __var_header_byte : ::Int8? = nil
      __var_header_short : ::Int16? = nil
      __var_header_integer : ::Int32? = nil
      __var_header_long : ::Int64? = nil
      __var_header_float : ::Float32? = nil
      __var_header_double : ::Float64? = nil
      __var_header_true_bool : ::Bool? = nil
      __var_header_false_bool : ::Bool? = nil
      __var_header_string_list : ::Array(::String)? = nil
      __var_header_string_set : ::Array(::String)? = nil
      __var_header_integer_list : ::Array(::Int32)? = nil
      __var_header_boolean_list : ::Array(::Bool)? = nil
      __var_header_timestamp_list : ::Array(::Time)? = nil
      __var_header_enum : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
      __var_header_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "headerString"        then __var_header_string = AWS::Core::XML.read_text(reader)
        when "headerByte"          then __var_header_byte = AWS::Core::XML.read_i8(reader)
        when "headerShort"         then __var_header_short = AWS::Core::XML.read_i16(reader)
        when "headerInteger"       then __var_header_integer = AWS::Core::XML.read_i32(reader)
        when "headerLong"          then __var_header_long = AWS::Core::XML.read_i64(reader)
        when "headerFloat"         then __var_header_float = AWS::Core::XML.read_f32(reader)
        when "headerDouble"        then __var_header_double = AWS::Core::XML.read_f64(reader)
        when "headerTrueBool"      then __var_header_true_bool = AWS::Core::XML.read_bool(reader)
        when "headerFalseBool"     then __var_header_false_bool = AWS::Core::XML.read_bool(reader)
        when "headerStringList"    then __var_header_string_list = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "headerStringSet"     then __var_header_string_set = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "headerIntegerList"   then __var_header_integer_list = (([] of ::Int32).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_i32(reader) } })
        when "headerBooleanList"   then __var_header_boolean_list = (([] of ::Bool).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_bool(reader) } })
        when "headerTimestampList" then __var_header_timestamp_list = (([] of ::Time).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_time(reader) } })
        when "headerEnum"          then __var_header_enum = (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v))
        when "headerEnumList"      then __var_header_enum_list = (([] of (FooEnum | ::String)).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) } })
        else                            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_header_string,
        __var_header_byte,
        __var_header_short,
        __var_header_integer,
        __var_header_long,
        __var_header_float,
        __var_header_double,
        __var_header_true_bool,
        __var_header_false_bool,
        __var_header_string_list,
        __var_header_string_set,
        __var_header_integer_list,
        __var_header_boolean_list,
        __var_header_timestamp_list,
        __var_header_enum,
        __var_header_enum_list,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.header_string = AWS::Core::HttpField.from_header(response.headers["X-String"]?, ::String)
      result.header_byte = AWS::Core::HttpField.from_header(response.headers["X-Byte"]?, ::Int8)
      result.header_short = AWS::Core::HttpField.from_header(response.headers["X-Short"]?, ::Int16)
      result.header_integer = AWS::Core::HttpField.from_header(response.headers["X-Integer"]?, ::Int32)
      result.header_long = AWS::Core::HttpField.from_header(response.headers["X-Long"]?, ::Int64)
      result.header_float = AWS::Core::HttpField.from_header(response.headers["X-Float"]?, ::Float32)
      result.header_double = AWS::Core::HttpField.from_header(response.headers["X-Double"]?, ::Float64)
      result.header_true_bool = AWS::Core::HttpField.from_header(response.headers["X-Boolean1"]?, ::Bool)
      result.header_false_bool = AWS::Core::HttpField.from_header(response.headers["X-Boolean2"]?, ::Bool)
      result.header_string_list = AWS::Core::HttpField.from_header_list(response.headers["X-StringList"]?, ::Array(::String))
      result.header_string_set = AWS::Core::HttpField.from_header_list(response.headers["X-StringSet"]?, ::Array(::String))
      result.header_integer_list = AWS::Core::HttpField.from_header_list(response.headers["X-IntegerList"]?, ::Array(::Int32))
      result.header_boolean_list = AWS::Core::HttpField.from_header_list(response.headers["X-BooleanList"]?, ::Array(::Bool))
      result.header_timestamp_list = AWS::Core::HttpField.from_header_list(response.headers["X-TimestampList"]?, ::Array(::Time))
      result.header_enum = AWS::Core::HttpField.from_header(response.headers["X-Enum"]?, (AWS::RestXmlProtocol::FooEnum | ::String))
      result.header_enum_list = AWS::Core::HttpField.from_header_list(response.headers["X-EnumList"]?, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))
      result
    end
  end

  class InvalidGreetingPayload
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "Message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @message : ::String? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "Message" then __var_message = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
      )
    end
  end

  # This error is thrown when an invalid greeting value is provided.
  class InvalidGreeting < ServiceError
    getter payload : InvalidGreetingPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = InvalidGreetingPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = InvalidGreetingPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = InvalidGreetingPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "InvalidGreeting",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : InvalidGreetingPayload = InvalidGreetingPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class NestedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "greeting")]
    @greeting : ::String? = nil
    define_field_accessors(greeting, ::String)

    @[::JSON::Field(key: "name")]
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    def initialize(
      @greeting : ::String? = nil,
      @name : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "NestedPayload") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_greeting : ::String? = nil
      __var_name : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "greeting" then __var_greeting = AWS::Core::XML.read_text(reader)
        when "name"     then __var_name = AWS::Core::XML.read_text(reader)
        else                 AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_greeting,
        __var_name,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @greeting.try do |__value|
          builder.element("greeting") { builder.text(__value.to_s) }
        end
        @name.try do |__value|
          builder.element("name") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class NestedXmlMapWithXmlNameInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nestedXmlMapWithXmlNameMap")]
    @nested_xml_map_with_xml_name_map : ::Hash(::String, ::Hash(::String, ::String))? = nil
    define_field_accessors(nested_xml_map_with_xml_name_map, ::Hash(::String, ::Hash(::String, ::String)))

    def initialize(
      @nested_xml_map_with_xml_name_map : ::Hash(::String, ::Hash(::String, ::String))? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested_xml_map_with_xml_name_map.try do |__map|
          builder.element("nestedXmlMapWithXmlNameMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("OuterKey") { builder.text(__value_2.to_s) }
                builder.element("value") do
                  __v.each do |__k_2, __v_2|
                    builder.element("entry") do
                      __value_3 = __k_2
                      builder.element("InnerKey") { builder.text(__value_3.to_s) }
                      __value_3 = __v_2
                      builder.element("InnerValue") { builder.text(__value_3.to_s) }
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end

  class NestedXmlMapWithXmlNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nestedXmlMapWithXmlNameMap")]
    @nested_xml_map_with_xml_name_map : ::Hash(::String, ::Hash(::String, ::String))? = nil
    define_field_accessors(nested_xml_map_with_xml_name_map, ::Hash(::String, ::Hash(::String, ::String)))

    def initialize(
      @nested_xml_map_with_xml_name_map : ::Hash(::String, ::Hash(::String, ::String))? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "NestedXmlMapWithXmlNameRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested_xml_map_with_xml_name_map.try do |__map|
          builder.element("nestedXmlMapWithXmlNameMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("OuterKey") { builder.text(__value_2.to_s) }
                builder.element("value") do
                  __v.each do |__k_2, __v_2|
                    builder.element("entry") do
                      __value_3 = __k_2
                      builder.element("InnerKey") { builder.text(__value_3.to_s) }
                      __value_3 = __v_2
                      builder.element("InnerValue") { builder.text(__value_3.to_s) }
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end

  class NestedXmlMapWithXmlNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nestedXmlMapWithXmlNameMap")]
    @nested_xml_map_with_xml_name_map : ::Hash(::String, ::Hash(::String, ::String))? = nil
    define_field_accessors(nested_xml_map_with_xml_name_map, ::Hash(::String, ::Hash(::String, ::String)))

    def initialize(
      @nested_xml_map_with_xml_name_map : ::Hash(::String, ::Hash(::String, ::String))? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested_xml_map_with_xml_name_map : ::Hash(::String, ::Hash(::String, ::String))? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "nestedXmlMapWithXmlNameMap" then __var_nested_xml_map_with_xml_name_map = AWS::Core::XML.read_map(reader, key_name: "OuterKey", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_map(reader, key_name: "InnerKey", value_name: "InnerValue", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }) })
        else                                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested_xml_map_with_xml_name_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested_xml_map_with_xml_name_map.try do |__map|
          builder.element("nestedXmlMapWithXmlNameMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("OuterKey") { builder.text(__value_2.to_s) }
                builder.element("value") do
                  __v.each do |__k_2, __v_2|
                    builder.element("entry") do
                      __value_3 = __k_2
                      builder.element("InnerKey") { builder.text(__value_3.to_s) }
                      __value_3 = __v_2
                      builder.element("InnerValue") { builder.text(__value_3.to_s) }
                    end
                  end
                end
              end
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class NestedXmlMapsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nestedMap", converter: ::JSON::HashValueConverter(::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum)))]
    @nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil
    define_field_accessors(nested_map, ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))))

    @[::JSON::Field(key: "flatNestedMap", converter: ::JSON::HashValueConverter(::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum)))]
    @flat_nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil
    define_field_accessors(flat_nested_map, ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))))

    def initialize(
      @nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil,
      @flat_nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested_map.try do |__map|
          builder.element("nestedMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                builder.element("value") do
                  __v.each do |__k_2, __v_2|
                    builder.element("entry") do
                      __value_3 = __k_2
                      builder.element("key") { builder.text(__value_3.to_s) }
                      __value_3 = __v_2
                      builder.element("value") { builder.text(__value_3.to_s) }
                    end
                  end
                end
              end
            end
          end
        end
        @flat_nested_map.try &.each do |__k, __v|
          builder.element("flatNestedMap") do
            __value_2 = __k
            builder.element("key") { builder.text(__value_2.to_s) }
            builder.element("value") do
              __v.each do |__k_2, __v_2|
                builder.element("entry") do
                  __value_3 = __k_2
                  builder.element("key") { builder.text(__value_3.to_s) }
                  __value_3 = __v_2
                  builder.element("value") { builder.text(__value_3.to_s) }
                end
              end
            end
          end
        end
      end
    end
  end

  class NestedXmlMapsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nestedMap", converter: ::JSON::HashValueConverter(::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum)))]
    @nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil
    define_field_accessors(nested_map, ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))))

    @[::JSON::Field(key: "flatNestedMap", converter: ::JSON::HashValueConverter(::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum)))]
    @flat_nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil
    define_field_accessors(flat_nested_map, ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))))

    def initialize(
      @nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil,
      @flat_nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "NestedXmlMapsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested_map.try do |__map|
          builder.element("nestedMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                builder.element("value") do
                  __v.each do |__k_2, __v_2|
                    builder.element("entry") do
                      __value_3 = __k_2
                      builder.element("key") { builder.text(__value_3.to_s) }
                      __value_3 = __v_2
                      builder.element("value") { builder.text(__value_3.to_s) }
                    end
                  end
                end
              end
            end
          end
        end
        @flat_nested_map.try &.each do |__k, __v|
          builder.element("flatNestedMap") do
            __value_2 = __k
            builder.element("key") { builder.text(__value_2.to_s) }
            builder.element("value") do
              __v.each do |__k_2, __v_2|
                builder.element("entry") do
                  __value_3 = __k_2
                  builder.element("key") { builder.text(__value_3.to_s) }
                  __value_3 = __v_2
                  builder.element("value") { builder.text(__value_3.to_s) }
                end
              end
            end
          end
        end
      end
    end
  end

  class NestedXmlMapsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nestedMap", converter: ::JSON::HashValueConverter(::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum)))]
    @nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil
    define_field_accessors(nested_map, ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))))

    @[::JSON::Field(key: "flatNestedMap", converter: ::JSON::HashValueConverter(::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum)))]
    @flat_nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil
    define_field_accessors(flat_nested_map, ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))))

    def initialize(
      @nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil,
      @flat_nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil
      __var_flat_nested_map : ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "nestedMap"     then __var_nested_map = AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) }) })
        when "flatNestedMap" then AWS::Core::XML.read_map_entry(reader, (__var_flat_nested_map ||= ::Hash(::String, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))).new), key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) }) })
        else                      AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested_map,
        __var_flat_nested_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested_map.try do |__map|
          builder.element("nestedMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                builder.element("value") do
                  __v.each do |__k_2, __v_2|
                    builder.element("entry") do
                      __value_3 = __k_2
                      builder.element("key") { builder.text(__value_3.to_s) }
                      __value_3 = __v_2
                      builder.element("value") { builder.text(__value_3.to_s) }
                    end
                  end
                end
              end
            end
          end
        end
        @flat_nested_map.try &.each do |__k, __v|
          builder.element("flatNestedMap") do
            __value_2 = __k
            builder.element("key") { builder.text(__value_2.to_s) }
            builder.element("value") do
              __v.each do |__k_2, __v_2|
                builder.element("entry") do
                  __value_3 = __k_2
                  builder.element("key") { builder.text(__value_3.to_s) }
                  __value_3 = __v_2
                  builder.element("value") { builder.text(__value_3.to_s) }
                end
              end
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class NoInputAndOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result
    end
  end

  class NullAndEmptyHeadersIO
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "a", ignore_serialize: true)]
    @a : ::String? = nil
    define_field_accessors(a, ::String)

    @[::JSON::Field(key: "b", ignore_serialize: true)]
    @b : ::String? = nil
    define_field_accessors(b, ::String)

    @[::JSON::Field(key: "c", ignore_serialize: true)]
    @c : ::Array(::String)? = nil
    define_field_accessors(c, ::Array(::String))

    def initialize(
      @a : ::String? = nil,
      @b : ::String? = nil,
      @c : ::Array(::String)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __a = @a
      headers.add("X-A", AWS::Core::HttpField.to_header(__a)) unless __a.nil?
      __b = @b
      headers.add("X-B", AWS::Core::HttpField.to_header(__b)) unless __b.nil?
      __c = @c
      unless (__l = __c).nil?
        headers.add("X-C", AWS::Core::HttpField.join_header_list(__l))
      end
      headers
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "NullAndEmptyHeadersIO") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_a : ::String? = nil
      __var_b : ::String? = nil
      __var_c : ::Array(::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "a" then __var_a = AWS::Core::XML.read_text(reader)
        when "b" then __var_b = AWS::Core::XML.read_text(reader)
        when "c" then __var_c = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        else          AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_a,
        __var_b,
        __var_c,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.a = AWS::Core::HttpField.from_header(response.headers["X-A"]?, ::String)
      result.b = AWS::Core::HttpField.from_header(response.headers["X-B"]?, ::String)
      result.c = AWS::Core::HttpField.from_header_list(response.headers["X-C"]?, ::Array(::String))
      result
    end
  end

  class OmitsNullSerializesEmptyStringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nullValue", ignore_serialize: true)]
    @null_value : ::String? = nil
    define_field_accessors(null_value, ::String)

    @[::JSON::Field(key: "emptyString", ignore_serialize: true)]
    @empty_string : ::String? = nil
    define_field_accessors(empty_string, ::String)

    def initialize(
      @null_value : ::String? = nil,
      @empty_string : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __null_value = @null_value
      params.add("Null", AWS::Core::HttpField.to_query(__null_value)) unless __null_value.nil?
      __empty_string = @empty_string
      params.add("Empty", AWS::Core::HttpField.to_query(__empty_string)) unless __empty_string.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "OmitsNullSerializesEmptyStringRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class PayloadWithXmlName
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "name")]
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    def initialize(
      @name : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "Hello") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_name : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "name" then __var_name = AWS::Core::XML.read_text(reader)
        else             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_name,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("name") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class PayloadWithXmlNamespace
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "name")]
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    def initialize(
      @name : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "PayloadWithXmlNamespace") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_name : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "name" then __var_name = AWS::Core::XML.read_text(reader)
        else             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_name,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "http://foo.com" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("name") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class PayloadWithXmlNamespaceAndPrefix
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "name")]
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    def initialize(
      @name : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "PayloadWithXmlNamespaceAndPrefix") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_name : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "name" then __var_name = AWS::Core::XML.read_text(reader)
        else             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_name,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns:baz"] = "http://foo.com" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @name.try do |__value|
          builder.element("name") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class PutWithContentEncodingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "encoding", ignore_serialize: true)]
    @encoding : ::String? = nil
    define_field_accessors(encoding, ::String)

    @[::JSON::Field(key: "data")]
    @data : ::String? = nil
    define_field_accessors(data, ::String)

    def initialize(
      @encoding : ::String? = nil,
      @data : ::String? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __encoding = @encoding
      headers.add("Content-Encoding", AWS::Core::HttpField.to_header(__encoding)) unless __encoding.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "PutWithContentEncodingRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @data.try do |__value|
          builder.element("data") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class QueryIdempotencyTokenAutoFillRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "token", ignore_serialize: true)]
    @token : ::String? = nil
    define_field_accessors(token, ::String)

    def initialize(
      @token : ::String? = nil,
    )
    end

    def refresh_idempotency_tokens! : Nil
      @token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __token = @token
      params.add("token", AWS::Core::HttpField.to_query(__token)) unless __token.nil?
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "QueryIdempotencyTokenAutoFillRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class QueryParamsAsStringListMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "qux", ignore_serialize: true)]
    @qux : ::String? = nil
    define_field_accessors(qux, ::String)

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::Hash(::String, ::Array(::String))? = nil
    define_field_accessors(foo, ::Hash(::String, ::Array(::String)))

    def initialize(
      @qux : ::String? = nil,
      @foo : ::Hash(::String, ::Array(::String))? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __qux = @qux
      params.add("corge", AWS::Core::HttpField.to_query(__qux)) unless __qux.nil?
      reserved_query_keys = Set{"corge"}
      __foo = @foo
      __foo.try &.each do |__key, __value|
        next if reserved_query_keys && reserved_query_keys.includes?(__key)
        __value.each { |__elem| params.add(__key, AWS::Core::HttpField.to_query(__elem)) }
      end
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "QueryParamsAsStringListMapRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class QueryPrecedenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "baz", ignore_serialize: true)]
    @baz : ::Hash(::String, ::String)? = nil
    define_field_accessors(baz, ::Hash(::String, ::String))

    def initialize(
      @foo : ::String? = nil,
      @baz : ::Hash(::String, ::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __foo = @foo
      params.add("bar", AWS::Core::HttpField.to_query(__foo)) unless __foo.nil?
      reserved_query_keys = Set{"bar"}
      __baz = @baz
      __baz.try &.each do |__key, __value|
        next if reserved_query_keys && reserved_query_keys.includes?(__key)
        params.add(__key, AWS::Core::HttpField.to_query(__value))
      end
      params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "QueryPrecedenceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class RecursiveShapesInputOutputNested1
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "nested")]
    @nested : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested2? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::RecursiveShapesInputOutputNested2)

    def initialize(
      @foo : ::String? = nil,
      @nested : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested2? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @nested.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "RecursiveShapesInputOutputNested1") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo : ::String? = nil
      __var_nested : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested2? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "foo"    then __var_foo = AWS::Core::XML.read_text(reader)
        when "nested" then __var_nested = RecursiveShapesInputOutputNested2.from_xml(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo,
        __var_nested,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("foo") { builder.text(__value.to_s) }
        end
        @nested.try(&.to_xml(builder, "nested"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class RecursiveShapesInputOutputNested2
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "bar")]
    @bar : ::String? = nil
    define_field_accessors(bar, ::String)

    @[::JSON::Field(key: "recursiveMember")]
    @recursive_member : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1? = nil
    define_field_accessors(recursive_member, AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1)

    def initialize(
      @bar : ::String? = nil,
      @recursive_member : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @recursive_member.try(&.validate!)
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "RecursiveShapesInputOutputNested2") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_bar : ::String? = nil
      __var_recursive_member : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "bar"             then __var_bar = AWS::Core::XML.read_text(reader)
        when "recursiveMember" then __var_recursive_member = RecursiveShapesInputOutputNested1.from_xml(reader)
        else                        AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_bar,
        __var_recursive_member,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @bar.try do |__value|
          builder.element("bar") { builder.text(__value.to_s) }
        end
        @recursive_member.try(&.to_xml(builder, "recursiveMember"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class RecursiveShapesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested")]
    @nested : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1)

    def initialize(
      @nested : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @nested.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "RecursiveShapesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested.try(&.to_xml(builder, "nested"))
      end
    end
  end

  class RecursiveShapesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested")]
    @nested : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1)

    def initialize(
      @nested : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested : AWS::RestXmlProtocol::RecursiveShapesInputOutputNested1? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "nested" then __var_nested = RecursiveShapesInputOutputNested1.from_xml(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested.try(&.to_xml(builder, "nested"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class SimpleScalarPropertiesInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "stringValue")]
    @string_value : ::String? = nil
    define_field_accessors(string_value, ::String)

    @[::JSON::Field(key: "trueBooleanValue")]
    @true_boolean_value : ::Bool? = nil
    define_field_accessors(true_boolean_value, ::Bool)

    @[::JSON::Field(key: "falseBooleanValue")]
    @false_boolean_value : ::Bool? = nil
    define_field_accessors(false_boolean_value, ::Bool)

    @[::JSON::Field(key: "byteValue")]
    @byte_value : ::Int8? = nil
    define_field_accessors(byte_value, ::Int8)

    @[::JSON::Field(key: "shortValue")]
    @short_value : ::Int16? = nil
    define_field_accessors(short_value, ::Int16)

    @[::JSON::Field(key: "integerValue")]
    @integer_value : ::Int32? = nil
    define_field_accessors(integer_value, ::Int32)

    @[::JSON::Field(key: "longValue")]
    @long_value : ::Int64? = nil
    define_field_accessors(long_value, ::Int64)

    @[::JSON::Field(key: "floatValue", converter: AWS::JSON::Float32Converter)]
    @float_value : ::Float32? = nil
    define_field_accessors(float_value, ::Float32)

    @[::JSON::Field(key: "DoubleDribble", converter: AWS::JSON::Float64Converter)]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "doubleValue")]
    @double_value : ::Float64? = nil
    define_field_accessors(double_value, ::Float64)

    def initialize(
      @foo : ::String? = nil,
      @string_value : ::String? = nil,
      @true_boolean_value : ::Bool? = nil,
      @false_boolean_value : ::Bool? = nil,
      @byte_value : ::Int8? = nil,
      @short_value : ::Int16? = nil,
      @integer_value : ::Int32? = nil,
      @long_value : ::Int64? = nil,
      @float_value : ::Float32? = nil,
      @double_value : ::Float64? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @string_value.try do |__value|
          builder.element("stringValue") { builder.text(__value.to_s) }
        end
        @true_boolean_value.try do |__value|
          builder.element("trueBooleanValue") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @false_boolean_value.try do |__value|
          builder.element("falseBooleanValue") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @byte_value.try do |__value|
          builder.element("byteValue") { builder.text(__value.to_s) }
        end
        @short_value.try do |__value|
          builder.element("shortValue") { builder.text(__value.to_s) }
        end
        @integer_value.try do |__value|
          builder.element("integerValue") { builder.text(__value.to_s) }
        end
        @long_value.try do |__value|
          builder.element("longValue") { builder.text(__value.to_s) }
        end
        @float_value.try do |__value|
          builder.element("floatValue") { builder.text(__value.to_s) }
        end
        @double_value.try do |__value|
          builder.element("DoubleDribble") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class SimpleScalarPropertiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "stringValue")]
    @string_value : ::String? = nil
    define_field_accessors(string_value, ::String)

    @[::JSON::Field(key: "trueBooleanValue")]
    @true_boolean_value : ::Bool? = nil
    define_field_accessors(true_boolean_value, ::Bool)

    @[::JSON::Field(key: "falseBooleanValue")]
    @false_boolean_value : ::Bool? = nil
    define_field_accessors(false_boolean_value, ::Bool)

    @[::JSON::Field(key: "byteValue")]
    @byte_value : ::Int8? = nil
    define_field_accessors(byte_value, ::Int8)

    @[::JSON::Field(key: "shortValue")]
    @short_value : ::Int16? = nil
    define_field_accessors(short_value, ::Int16)

    @[::JSON::Field(key: "integerValue")]
    @integer_value : ::Int32? = nil
    define_field_accessors(integer_value, ::Int32)

    @[::JSON::Field(key: "longValue")]
    @long_value : ::Int64? = nil
    define_field_accessors(long_value, ::Int64)

    @[::JSON::Field(key: "floatValue", converter: AWS::JSON::Float32Converter)]
    @float_value : ::Float32? = nil
    define_field_accessors(float_value, ::Float32)

    @[::JSON::Field(key: "DoubleDribble", converter: AWS::JSON::Float64Converter)]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "doubleValue")]
    @double_value : ::Float64? = nil
    define_field_accessors(double_value, ::Float64)

    def initialize(
      @foo : ::String? = nil,
      @string_value : ::String? = nil,
      @true_boolean_value : ::Bool? = nil,
      @false_boolean_value : ::Bool? = nil,
      @byte_value : ::Int8? = nil,
      @short_value : ::Int16? = nil,
      @integer_value : ::Int32? = nil,
      @long_value : ::Int64? = nil,
      @float_value : ::Float32? = nil,
      @double_value : ::Float64? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __foo = @foo
      headers.add("X-Foo", AWS::Core::HttpField.to_header(__foo)) unless __foo.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "SimpleScalarPropertiesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @string_value.try do |__value|
          builder.element("stringValue") { builder.text(__value.to_s) }
        end
        @true_boolean_value.try do |__value|
          builder.element("trueBooleanValue") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @false_boolean_value.try do |__value|
          builder.element("falseBooleanValue") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @byte_value.try do |__value|
          builder.element("byteValue") { builder.text(__value.to_s) }
        end
        @short_value.try do |__value|
          builder.element("shortValue") { builder.text(__value.to_s) }
        end
        @integer_value.try do |__value|
          builder.element("integerValue") { builder.text(__value.to_s) }
        end
        @long_value.try do |__value|
          builder.element("longValue") { builder.text(__value.to_s) }
        end
        @float_value.try do |__value|
          builder.element("floatValue") { builder.text(__value.to_s) }
        end
        @double_value.try do |__value|
          builder.element("DoubleDribble") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class SimpleScalarPropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "stringValue")]
    @string_value : ::String? = nil
    define_field_accessors(string_value, ::String)

    @[::JSON::Field(key: "trueBooleanValue")]
    @true_boolean_value : ::Bool? = nil
    define_field_accessors(true_boolean_value, ::Bool)

    @[::JSON::Field(key: "falseBooleanValue")]
    @false_boolean_value : ::Bool? = nil
    define_field_accessors(false_boolean_value, ::Bool)

    @[::JSON::Field(key: "byteValue")]
    @byte_value : ::Int8? = nil
    define_field_accessors(byte_value, ::Int8)

    @[::JSON::Field(key: "shortValue")]
    @short_value : ::Int16? = nil
    define_field_accessors(short_value, ::Int16)

    @[::JSON::Field(key: "integerValue")]
    @integer_value : ::Int32? = nil
    define_field_accessors(integer_value, ::Int32)

    @[::JSON::Field(key: "longValue")]
    @long_value : ::Int64? = nil
    define_field_accessors(long_value, ::Int64)

    @[::JSON::Field(key: "floatValue", converter: AWS::JSON::Float32Converter)]
    @float_value : ::Float32? = nil
    define_field_accessors(float_value, ::Float32)

    @[::JSON::Field(key: "DoubleDribble", converter: AWS::JSON::Float64Converter)]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "doubleValue")]
    @double_value : ::Float64? = nil
    define_field_accessors(double_value, ::Float64)

    def initialize(
      @foo : ::String? = nil,
      @string_value : ::String? = nil,
      @true_boolean_value : ::Bool? = nil,
      @false_boolean_value : ::Bool? = nil,
      @byte_value : ::Int8? = nil,
      @short_value : ::Int16? = nil,
      @integer_value : ::Int32? = nil,
      @long_value : ::Int64? = nil,
      @float_value : ::Float32? = nil,
      @double_value : ::Float64? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo : ::String? = nil
      __var_string_value : ::String? = nil
      __var_true_boolean_value : ::Bool? = nil
      __var_false_boolean_value : ::Bool? = nil
      __var_byte_value : ::Int8? = nil
      __var_short_value : ::Int16? = nil
      __var_integer_value : ::Int32? = nil
      __var_long_value : ::Int64? = nil
      __var_float_value : ::Float32? = nil
      __var_double_value : ::Float64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "foo"               then __var_foo = AWS::Core::XML.read_text(reader)
        when "stringValue"       then __var_string_value = AWS::Core::XML.read_text(reader)
        when "trueBooleanValue"  then __var_true_boolean_value = AWS::Core::XML.read_bool(reader)
        when "falseBooleanValue" then __var_false_boolean_value = AWS::Core::XML.read_bool(reader)
        when "byteValue"         then __var_byte_value = AWS::Core::XML.read_i8(reader)
        when "shortValue"        then __var_short_value = AWS::Core::XML.read_i16(reader)
        when "integerValue"      then __var_integer_value = AWS::Core::XML.read_i32(reader)
        when "longValue"         then __var_long_value = AWS::Core::XML.read_i64(reader)
        when "floatValue"        then __var_float_value = AWS::Core::XML.read_f32(reader)
        when "DoubleDribble"     then __var_double_value = AWS::Core::XML.read_f64(reader)
        else                          AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo,
        __var_string_value,
        __var_true_boolean_value,
        __var_false_boolean_value,
        __var_byte_value,
        __var_short_value,
        __var_integer_value,
        __var_long_value,
        __var_float_value,
        __var_double_value,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @string_value.try do |__value|
          builder.element("stringValue") { builder.text(__value.to_s) }
        end
        @true_boolean_value.try do |__value|
          builder.element("trueBooleanValue") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @false_boolean_value.try do |__value|
          builder.element("falseBooleanValue") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @byte_value.try do |__value|
          builder.element("byteValue") { builder.text(__value.to_s) }
        end
        @short_value.try do |__value|
          builder.element("shortValue") { builder.text(__value.to_s) }
        end
        @integer_value.try do |__value|
          builder.element("integerValue") { builder.text(__value.to_s) }
        end
        @long_value.try do |__value|
          builder.element("longValue") { builder.text(__value.to_s) }
        end
        @float_value.try do |__value|
          builder.element("floatValue") { builder.text(__value.to_s) }
        end
        @double_value.try do |__value|
          builder.element("DoubleDribble") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result.foo = AWS::Core::HttpField.from_header(response.headers["X-Foo"]?, ::String)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::StringEnum, StringEnum,
    {V, "enumvalue", ""},
  )

  class StringPayloadInput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "payload", ignore_serialize: true)]
    @payload : ::String? = nil
    define_field_accessors(payload, ::String)

    def initialize(
      @payload : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "StringPayloadInput") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_payload : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "payload" then __var_payload = AWS::Core::XML.read_text(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_payload,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.payload = response.body.try { |__b| __b.empty? ? nil : __b }
      result
    end
  end

  class StructureListMember
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "value")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "a")]
    @a : ::String? = nil
    define_field_accessors(a, ::String)

    @[::JSON::Field(key: "other")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "b")]
    @b : ::String? = nil
    define_field_accessors(b, ::String)

    def initialize(
      @a : ::String? = nil,
      @b : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "StructureListMember") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_a : ::String? = nil
      __var_b : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "value" then __var_a = AWS::Core::XML.read_text(reader)
        when "other" then __var_b = AWS::Core::XML.read_text(reader)
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_a,
        __var_b,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @a.try do |__value|
          builder.element("value") { builder.text(__value.to_s) }
        end
        @b.try do |__value|
          builder.element("other") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class TimestampFormatHeadersIO
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "memberEpochSeconds", ignore_serialize: true, converter: AWS::JSON::EpochSecondsConverter)]
    @member_epoch_seconds : ::Time? = nil
    define_field_accessors(member_epoch_seconds, ::Time)

    @[::JSON::Field(key: "memberHttpDate", ignore_serialize: true, converter: AWS::JSON::HttpDateStringConverter)]
    @member_http_date : ::Time? = nil
    define_field_accessors(member_http_date, ::Time)

    @[::JSON::Field(key: "memberDateTime", ignore_serialize: true, converter: AWS::JSON::DateTimeStringConverter)]
    @member_date_time : ::Time? = nil
    define_field_accessors(member_date_time, ::Time)

    @[::JSON::Field(key: "defaultFormat", ignore_serialize: true, converter: AWS::JSON::EpochSecondsConverter)]
    @default_format : ::Time? = nil
    define_field_accessors(default_format, ::Time)

    @[::JSON::Field(key: "targetEpochSeconds", ignore_serialize: true, converter: AWS::JSON::EpochSecondsConverter)]
    @target_epoch_seconds : ::Time? = nil
    define_field_accessors(target_epoch_seconds, ::Time)

    @[::JSON::Field(key: "targetHttpDate", ignore_serialize: true, converter: AWS::JSON::HttpDateStringConverter)]
    @target_http_date : ::Time? = nil
    define_field_accessors(target_http_date, ::Time)

    @[::JSON::Field(key: "targetDateTime", ignore_serialize: true, converter: AWS::JSON::DateTimeStringConverter)]
    @target_date_time : ::Time? = nil
    define_field_accessors(target_date_time, ::Time)

    def initialize(
      @member_epoch_seconds : ::Time? = nil,
      @member_http_date : ::Time? = nil,
      @member_date_time : ::Time? = nil,
      @default_format : ::Time? = nil,
      @target_epoch_seconds : ::Time? = nil,
      @target_http_date : ::Time? = nil,
      @target_date_time : ::Time? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __member_epoch_seconds = @member_epoch_seconds
      headers.add("X-memberEpochSeconds", AWS::Core::HttpField.to_header(__member_epoch_seconds, format: "epoch-seconds")) unless __member_epoch_seconds.nil?
      __member_http_date = @member_http_date
      headers.add("X-memberHttpDate", AWS::Core::HttpField.to_header(__member_http_date, format: "http-date")) unless __member_http_date.nil?
      __member_date_time = @member_date_time
      headers.add("X-memberDateTime", AWS::Core::HttpField.to_header(__member_date_time, format: "date-time")) unless __member_date_time.nil?
      __default_format = @default_format
      headers.add("X-defaultFormat", AWS::Core::HttpField.to_header(__default_format)) unless __default_format.nil?
      __target_epoch_seconds = @target_epoch_seconds
      headers.add("X-targetEpochSeconds", AWS::Core::HttpField.to_header(__target_epoch_seconds, format: "epoch-seconds")) unless __target_epoch_seconds.nil?
      __target_http_date = @target_http_date
      headers.add("X-targetHttpDate", AWS::Core::HttpField.to_header(__target_http_date, format: "http-date")) unless __target_http_date.nil?
      __target_date_time = @target_date_time
      headers.add("X-targetDateTime", AWS::Core::HttpField.to_header(__target_date_time, format: "date-time")) unless __target_date_time.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "TimestampFormatHeadersIO") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_member_epoch_seconds : ::Time? = nil
      __var_member_http_date : ::Time? = nil
      __var_member_date_time : ::Time? = nil
      __var_default_format : ::Time? = nil
      __var_target_epoch_seconds : ::Time? = nil
      __var_target_http_date : ::Time? = nil
      __var_target_date_time : ::Time? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "memberEpochSeconds" then __var_member_epoch_seconds = AWS::Core::XML.read_epoch_seconds(reader)
        when "memberHttpDate"     then __var_member_http_date = AWS::Core::XML.read_http_date(reader)
        when "memberDateTime"     then __var_member_date_time = AWS::Core::XML.read_time(reader)
        when "defaultFormat"      then __var_default_format = AWS::Core::XML.read_time(reader)
        when "targetEpochSeconds" then __var_target_epoch_seconds = AWS::Core::XML.read_epoch_seconds(reader)
        when "targetHttpDate"     then __var_target_http_date = AWS::Core::XML.read_http_date(reader)
        when "targetDateTime"     then __var_target_date_time = AWS::Core::XML.read_time(reader)
        else                           AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_member_epoch_seconds,
        __var_member_http_date,
        __var_member_date_time,
        __var_default_format,
        __var_target_epoch_seconds,
        __var_target_http_date,
        __var_target_date_time,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.member_epoch_seconds = AWS::Core::HttpField.from_header(response.headers["X-memberEpochSeconds"]?, ::Time, format: "epoch-seconds")
      result.member_http_date = AWS::Core::HttpField.from_header(response.headers["X-memberHttpDate"]?, ::Time, format: "http-date")
      result.member_date_time = AWS::Core::HttpField.from_header(response.headers["X-memberDateTime"]?, ::Time, format: "date-time")
      result.default_format = AWS::Core::HttpField.from_header(response.headers["X-defaultFormat"]?, ::Time)
      result.target_epoch_seconds = AWS::Core::HttpField.from_header(response.headers["X-targetEpochSeconds"]?, ::Time, format: "epoch-seconds")
      result.target_http_date = AWS::Core::HttpField.from_header(response.headers["X-targetHttpDate"]?, ::Time, format: "http-date")
      result.target_date_time = AWS::Core::HttpField.from_header(response.headers["X-targetDateTime"]?, ::Time, format: "date-time")
      result
    end
  end

  module UnionPayload
    module Readers
      define_variant_readers(
        {as_greeting, Variants::Greeting, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_protocol_test_form : ::JSON::Any
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      class Greeting
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_greeting, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["greeting"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::Greeting | Unknown

    define_variant_factories(
      {greeting, Greeting, ::String},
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
                 when "greeting" then Variants::Greeting.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UnionPayload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UnionPayload",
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
              in Variants::Greeting then "greeting"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestXmlProtocol::UnionPayload::Unknown"))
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
        pull.read_array { arr << ::AWS::RestXmlProtocol::UnionPayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RestXmlProtocol::UnionPayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RestXmlProtocol::UnionPayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RestXmlProtocol::UnionPayload.to_json(__v, json) } }
        end
      end
    end

    def self.to_xml(value : Type, builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil) : Nil
      if extra_attrs && !extra_attrs.empty?
        builder.element(element_name, extra_attrs) { emit_variant_xml(value, builder) }
      else
        builder.element(element_name) { emit_variant_xml(value, builder) }
      end
    end

    private def self.emit_variant_xml(value : Type, builder : ::XML::Builder) : Nil
      case value
      in ::AWS::RestXmlProtocol::UnionPayload::Variants::Greeting then builder.element("greeting") { builder.text(value.value.to_s) }
      in Unknown
        # The hook runs before the raise.
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestXmlProtocol::UnionPayload::Unknown"))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UnionPayload",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "greeting" then value = Variants::Greeting.new(AWS::Core::XML.read_text(reader))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UnionPayload",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  class XmlAttributesInMiddlePayloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "test")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "attr")]
    @attr : ::String? = nil
    define_field_accessors(attr, ::String)

    @[::JSON::Field(key: "baz")]
    @baz : ::String? = nil
    define_field_accessors(baz, ::String)

    def initialize(
      @foo : ::String? = nil,
      @attr : ::String? = nil,
      @baz : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlAttributesInMiddlePayloadRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attr = @attr
      __attrs["test"] = __attr.to_s unless __attr.nil?
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("foo") { builder.text(__value.to_s) }
        end
        @baz.try do |__value|
          builder.element("baz") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class XmlAttributesInMiddlePayloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "test")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "attr")]
    @attr : ::String? = nil
    define_field_accessors(attr, ::String)

    @[::JSON::Field(key: "baz")]
    @baz : ::String? = nil
    define_field_accessors(baz, ::String)

    def initialize(
      @foo : ::String? = nil,
      @attr : ::String? = nil,
      @baz : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo : ::String? = nil
      __var_attr : ::String? = nil
      __var_baz : ::String? = nil
      __attr_raw = reader["test"]?
      __var_attr = __attr_raw unless __attr_raw.nil?

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "foo" then __var_foo = AWS::Core::XML.read_text(reader)
        when "baz" then __var_baz = AWS::Core::XML.read_text(reader)
        else            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo,
        __var_attr,
        __var_baz,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attr = @attr
      __attrs["test"] = __attr.to_s unless __attr.nil?
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("foo") { builder.text(__value.to_s) }
        end
        @baz.try do |__value|
          builder.element("baz") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlAttributesInMiddleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "payload", ignore_serialize: true)]
    @payload : AWS::RestXmlProtocol::XmlAttributesInMiddlePayloadRequest? = nil
    define_field_accessors(payload, AWS::RestXmlProtocol::XmlAttributesInMiddlePayloadRequest)

    def initialize(
      @payload : AWS::RestXmlProtocol::XmlAttributesInMiddlePayloadRequest? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @payload.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "XmlAttributesInMiddleRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class XmlAttributesInMiddleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "payload", ignore_serialize: true)]
    @payload : AWS::RestXmlProtocol::XmlAttributesInMiddlePayloadResponse? = nil
    define_field_accessors(payload, AWS::RestXmlProtocol::XmlAttributesInMiddlePayloadResponse)

    def initialize(
      @payload : AWS::RestXmlProtocol::XmlAttributesInMiddlePayloadResponse? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_payload : AWS::RestXmlProtocol::XmlAttributesInMiddlePayloadResponse? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "payload" then __var_payload = XmlAttributesInMiddlePayloadResponse.from_xml(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_payload,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.payload = (payload_body = response.body) && !payload_body.empty? ? AWS::Core::XML.parse_root(payload_body) { |reader| AWS::RestXmlProtocol::XmlAttributesInMiddlePayloadResponse.from_xml(reader) } : nil
      result
    end
  end

  class XmlAttributesInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "test")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "attr")]
    @attr : ::String? = nil
    define_field_accessors(attr, ::String)

    def initialize(
      @foo : ::String? = nil,
      @attr : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attr = @attr
      __attrs["test"] = __attr.to_s unless __attr.nil?
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("foo") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class XmlAttributesMiddleMemberInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "test")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "attr")]
    @attr : ::String? = nil
    define_field_accessors(attr, ::String)

    @[::JSON::Field(key: "baz")]
    @baz : ::String? = nil
    define_field_accessors(baz, ::String)

    def initialize(
      @foo : ::String? = nil,
      @attr : ::String? = nil,
      @baz : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attr = @attr
      __attrs["test"] = __attr.to_s unless __attr.nil?
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("foo") { builder.text(__value.to_s) }
        end
        @baz.try do |__value|
          builder.element("baz") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class XmlAttributesOnPayloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "payload", ignore_serialize: true)]
    @payload : AWS::RestXmlProtocol::XmlAttributesPayloadRequest? = nil
    define_field_accessors(payload, AWS::RestXmlProtocol::XmlAttributesPayloadRequest)

    def initialize(
      @payload : AWS::RestXmlProtocol::XmlAttributesPayloadRequest? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @payload.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "XmlAttributesOnPayloadRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class XmlAttributesOnPayloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "payload", ignore_serialize: true)]
    @payload : AWS::RestXmlProtocol::XmlAttributesPayloadResponse? = nil
    define_field_accessors(payload, AWS::RestXmlProtocol::XmlAttributesPayloadResponse)

    def initialize(
      @payload : AWS::RestXmlProtocol::XmlAttributesPayloadResponse? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_payload : AWS::RestXmlProtocol::XmlAttributesPayloadResponse? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "payload" then __var_payload = XmlAttributesPayloadResponse.from_xml(reader)
        else                AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_payload,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.payload = (payload_body = response.body) && !payload_body.empty? ? AWS::Core::XML.parse_root(payload_body) { |reader| AWS::RestXmlProtocol::XmlAttributesPayloadResponse.from_xml(reader) } : nil
      result
    end
  end

  class XmlAttributesPayloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "test")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "attr")]
    @attr : ::String? = nil
    define_field_accessors(attr, ::String)

    def initialize(
      @foo : ::String? = nil,
      @attr : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlAttributesPayloadRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attr = @attr
      __attrs["test"] = __attr.to_s unless __attr.nil?
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("foo") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class XmlAttributesPayloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "test")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "attr")]
    @attr : ::String? = nil
    define_field_accessors(attr, ::String)

    def initialize(
      @foo : ::String? = nil,
      @attr : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo : ::String? = nil
      __var_attr : ::String? = nil
      __attr_raw = reader["test"]?
      __var_attr = __attr_raw unless __attr_raw.nil?

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "foo" then __var_foo = AWS::Core::XML.read_text(reader)
        else            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo,
        __var_attr,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attr = @attr
      __attrs["test"] = __attr.to_s unless __attr.nil?
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("foo") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "test")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "attr")]
    @attr : ::String? = nil
    define_field_accessors(attr, ::String)

    def initialize(
      @foo : ::String? = nil,
      @attr : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlAttributesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attr = @attr
      __attrs["test"] = __attr.to_s unless __attr.nil?
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("foo") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class XmlAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "test")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "attr")]
    @attr : ::String? = nil
    define_field_accessors(attr, ::String)

    def initialize(
      @foo : ::String? = nil,
      @attr : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo : ::String? = nil
      __var_attr : ::String? = nil
      __attr_raw = reader["test"]?
      __var_attr = __attr_raw unless __attr_raw.nil?

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "foo" then __var_foo = AWS::Core::XML.read_text(reader)
        else            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo,
        __var_attr,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attr = @attr
      __attrs["test"] = __attr.to_s unless __attr.nil?
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("foo") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlBlobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "data", converter: AWS::JSON::Base64Converter)]
    @data : ::Bytes? = nil
    define_field_accessors(data, ::Bytes)

    def initialize(
      @data : ::Bytes? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlBlobsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @data.try do |__value|
          builder.element("data") { builder.text(AWS::Core::XMLWriter.format_blob(__value)) }
        end
      end
    end
  end

  class XmlBlobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "data", converter: AWS::JSON::Base64Converter)]
    @data : ::Bytes? = nil
    define_field_accessors(data, ::Bytes)

    def initialize(
      @data : ::Bytes? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_data : ::Bytes? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "data" then __var_data = AWS::Core::XML.read_bytes(reader)
        else             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_data,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @data.try do |__value|
          builder.element("data") { builder.text(AWS::Core::XMLWriter.format_blob(__value)) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlEmptyBlobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "data", converter: AWS::JSON::Base64Converter)]
    @data : ::Bytes? = nil
    define_field_accessors(data, ::Bytes)

    def initialize(
      @data : ::Bytes? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlEmptyBlobsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @data.try do |__value|
          builder.element("data") { builder.text(AWS::Core::XMLWriter.format_blob(__value)) }
        end
      end
    end
  end

  class XmlEmptyBlobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "data", converter: AWS::JSON::Base64Converter)]
    @data : ::Bytes? = nil
    define_field_accessors(data, ::Bytes)

    def initialize(
      @data : ::Bytes? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_data : ::Bytes? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "data" then __var_data = AWS::Core::XML.read_bytes(reader)
        else             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_data,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @data.try do |__value|
          builder.element("data") { builder.text(AWS::Core::XMLWriter.format_blob(__value)) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlEmptyListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "stringList")]
    @string_list : ::Array(::String)? = nil
    define_field_accessors(string_list, ::Array(::String))

    @[::JSON::Field(key: "stringSet")]
    @string_set : ::Array(::String)? = nil
    define_field_accessors(string_set, ::Array(::String))

    @[::JSON::Field(key: "integerList")]
    @integer_list : ::Array(::Int32)? = nil
    define_field_accessors(integer_list, ::Array(::Int32))

    @[::JSON::Field(key: "booleanList")]
    @boolean_list : ::Array(::Bool)? = nil
    define_field_accessors(boolean_list, ::Array(::Bool))

    @[::JSON::Field(key: "timestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter))]
    @timestamp_list : ::Array(::Time)? = nil
    define_field_accessors(timestamp_list, ::Array(::Time))

    @[::JSON::Field(key: "enumList", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(enum_list, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "intEnumList")]
    @int_enum_list : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_list, ::Array(::Int32))

    @[::JSON::Field(key: "nestedStringList")]
    @nested_string_list : ::Array(::Array(::String))? = nil
    define_field_accessors(nested_string_list, ::Array(::Array(::String)))

    @[::JSON::Field(key: "renamed")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "renamedListMembers")]
    @renamed_list_members : ::Array(::String)? = nil
    define_field_accessors(renamed_list_members, ::Array(::String))

    @[::JSON::Field(key: "flattenedList")]
    @flattened_list : ::Array(::String)? = nil
    define_field_accessors(flattened_list, ::Array(::String))

    @[::JSON::Field(key: "customName")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "flattenedList2")]
    @flattened_list2 : ::Array(::String)? = nil
    define_field_accessors(flattened_list2, ::Array(::String))

    @[::JSON::Field(key: "flattenedListWithMemberNamespace")]
    @flattened_list_with_member_namespace : ::Array(::String)? = nil
    define_field_accessors(flattened_list_with_member_namespace, ::Array(::String))

    @[::JSON::Field(key: "flattenedListWithNamespace")]
    @flattened_list_with_namespace : ::Array(::String)? = nil
    define_field_accessors(flattened_list_with_namespace, ::Array(::String))

    @[::JSON::Field(key: "myStructureList")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "structureList")]
    @structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
    define_field_accessors(structure_list, ::Array(AWS::RestXmlProtocol::StructureListMember))

    @[::JSON::Field(key: "flattenedStructureList")]
    @flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
    define_field_accessors(flattened_structure_list, ::Array(AWS::RestXmlProtocol::StructureListMember))

    def initialize(
      @string_list : ::Array(::String)? = nil,
      @string_set : ::Array(::String)? = nil,
      @integer_list : ::Array(::Int32)? = nil,
      @boolean_list : ::Array(::Bool)? = nil,
      @timestamp_list : ::Array(::Time)? = nil,
      @enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @int_enum_list : ::Array(::Int32)? = nil,
      @nested_string_list : ::Array(::Array(::String))? = nil,
      @renamed_list_members : ::Array(::String)? = nil,
      @flattened_list : ::Array(::String)? = nil,
      @flattened_list2 : ::Array(::String)? = nil,
      @flattened_list_with_member_namespace : ::Array(::String)? = nil,
      @flattened_list_with_namespace : ::Array(::String)? = nil,
      @structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil,
      @flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @structure_list.try do |__v0|
        __v0.each(&.validate!)
      end
      @flattened_structure_list.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "XmlEmptyListsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @string_list.try do |__list|
          builder.element("stringList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @string_set.try do |__list|
          builder.element("stringSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @integer_list.try do |__list|
          builder.element("integerList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @boolean_list.try do |__list|
          builder.element("booleanList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(AWS::Core::XMLWriter.format_bool(__value_1)) }
            end
          end
        end
        @timestamp_list.try do |__list|
          builder.element("timestampList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(AWS::Core::XMLWriter.format_time(__value_1, nil)) }
            end
          end
        end
        @enum_list.try do |__list|
          builder.element("enumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_list.try do |__list|
          builder.element("intEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @nested_string_list.try do |__list|
          builder.element("nestedStringList") do
            __list.each do |__item|
              builder.element("member") do
                __item.each do |__item_1|
                  __value_2 = __item_1
                  builder.element("member") { builder.text(__value_2.to_s) }
                end
              end
            end
          end
        end
        @renamed_list_members.try do |__list|
          builder.element("renamed") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("item") { builder.text(__value_1.to_s) }
            end
          end
        end
        @flattened_list.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedList") { builder.text(__value_1.to_s) }
        end
        @flattened_list2.try &.each do |__item|
          __value_1 = __item
          builder.element("customName") { builder.text(__value_1.to_s) }
        end
        @flattened_list_with_member_namespace.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedListWithMemberNamespace", {"xmlns" => "https://xml-member.example.com"} of ::String => ::String) { builder.text(__value_1.to_s) }
        end
        @flattened_list_with_namespace.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedListWithNamespace") { builder.text(__value_1.to_s) }
        end
        @structure_list.try do |__list|
          builder.element("myStructureList") do
            __list.each do |__item|
              __item.to_xml(builder, "item")
            end
          end
        end
        @flattened_structure_list.try &.each do |__item|
          __item.to_xml(builder, "flattenedStructureList")
        end
      end
    end
  end

  class XmlEmptyListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "stringList")]
    @string_list : ::Array(::String)? = nil
    define_field_accessors(string_list, ::Array(::String))

    @[::JSON::Field(key: "stringSet")]
    @string_set : ::Array(::String)? = nil
    define_field_accessors(string_set, ::Array(::String))

    @[::JSON::Field(key: "integerList")]
    @integer_list : ::Array(::Int32)? = nil
    define_field_accessors(integer_list, ::Array(::Int32))

    @[::JSON::Field(key: "booleanList")]
    @boolean_list : ::Array(::Bool)? = nil
    define_field_accessors(boolean_list, ::Array(::Bool))

    @[::JSON::Field(key: "timestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter))]
    @timestamp_list : ::Array(::Time)? = nil
    define_field_accessors(timestamp_list, ::Array(::Time))

    @[::JSON::Field(key: "enumList", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(enum_list, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "intEnumList")]
    @int_enum_list : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_list, ::Array(::Int32))

    @[::JSON::Field(key: "nestedStringList")]
    @nested_string_list : ::Array(::Array(::String))? = nil
    define_field_accessors(nested_string_list, ::Array(::Array(::String)))

    @[::JSON::Field(key: "renamed")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "renamedListMembers")]
    @renamed_list_members : ::Array(::String)? = nil
    define_field_accessors(renamed_list_members, ::Array(::String))

    @[::JSON::Field(key: "flattenedList")]
    @flattened_list : ::Array(::String)? = nil
    define_field_accessors(flattened_list, ::Array(::String))

    @[::JSON::Field(key: "customName")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "flattenedList2")]
    @flattened_list2 : ::Array(::String)? = nil
    define_field_accessors(flattened_list2, ::Array(::String))

    @[::JSON::Field(key: "flattenedListWithMemberNamespace")]
    @flattened_list_with_member_namespace : ::Array(::String)? = nil
    define_field_accessors(flattened_list_with_member_namespace, ::Array(::String))

    @[::JSON::Field(key: "flattenedListWithNamespace")]
    @flattened_list_with_namespace : ::Array(::String)? = nil
    define_field_accessors(flattened_list_with_namespace, ::Array(::String))

    @[::JSON::Field(key: "myStructureList")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "structureList")]
    @structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
    define_field_accessors(structure_list, ::Array(AWS::RestXmlProtocol::StructureListMember))

    @[::JSON::Field(key: "flattenedStructureList")]
    @flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
    define_field_accessors(flattened_structure_list, ::Array(AWS::RestXmlProtocol::StructureListMember))

    def initialize(
      @string_list : ::Array(::String)? = nil,
      @string_set : ::Array(::String)? = nil,
      @integer_list : ::Array(::Int32)? = nil,
      @boolean_list : ::Array(::Bool)? = nil,
      @timestamp_list : ::Array(::Time)? = nil,
      @enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @int_enum_list : ::Array(::Int32)? = nil,
      @nested_string_list : ::Array(::Array(::String))? = nil,
      @renamed_list_members : ::Array(::String)? = nil,
      @flattened_list : ::Array(::String)? = nil,
      @flattened_list2 : ::Array(::String)? = nil,
      @flattened_list_with_member_namespace : ::Array(::String)? = nil,
      @flattened_list_with_namespace : ::Array(::String)? = nil,
      @structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil,
      @flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_string_list : ::Array(::String)? = nil
      __var_string_set : ::Array(::String)? = nil
      __var_integer_list : ::Array(::Int32)? = nil
      __var_boolean_list : ::Array(::Bool)? = nil
      __var_timestamp_list : ::Array(::Time)? = nil
      __var_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
      __var_int_enum_list : ::Array(::Int32)? = nil
      __var_nested_string_list : ::Array(::Array(::String))? = nil
      __var_renamed_list_members : ::Array(::String)? = nil
      __var_flattened_list : ::Array(::String)? = nil
      __var_flattened_list2 : ::Array(::String)? = nil
      __var_flattened_list_with_member_namespace : ::Array(::String)? = nil
      __var_flattened_list_with_namespace : ::Array(::String)? = nil
      __var_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
      __var_flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "stringList"                       then __var_string_list = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "stringSet"                        then __var_string_set = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "integerList"                      then __var_integer_list = (([] of ::Int32).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_i32(reader) } })
        when "booleanList"                      then __var_boolean_list = (([] of ::Bool).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_bool(reader) } })
        when "timestampList"                    then __var_timestamp_list = (([] of ::Time).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_time(reader) } })
        when "enumList"                         then __var_enum_list = (([] of (FooEnum | ::String)).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) } })
        when "intEnumList"                      then __var_int_enum_list = (([] of ::Int32).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_i32(reader) } })
        when "nestedStringList"                 then __var_nested_string_list = (([] of ::Array(::String)).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } }) } })
        when "renamed"                          then __var_renamed_list_members = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "flattenedList"                    then (__var_flattened_list ||= ::Array(::String).new) << (AWS::Core::XML.read_text(reader))
        when "customName"                       then (__var_flattened_list2 ||= ::Array(::String).new) << (AWS::Core::XML.read_text(reader))
        when "flattenedListWithMemberNamespace" then (__var_flattened_list_with_member_namespace ||= ::Array(::String).new) << (AWS::Core::XML.read_text(reader))
        when "flattenedListWithNamespace"       then (__var_flattened_list_with_namespace ||= ::Array(::String).new) << (AWS::Core::XML.read_text(reader))
        when "myStructureList"                  then __var_structure_list = (([] of StructureListMember).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << StructureListMember.from_xml(reader) } })
        when "flattenedStructureList"           then (__var_flattened_structure_list ||= ::Array(AWS::RestXmlProtocol::StructureListMember).new) << (StructureListMember.from_xml(reader))
        else                                         AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_string_list,
        __var_string_set,
        __var_integer_list,
        __var_boolean_list,
        __var_timestamp_list,
        __var_enum_list,
        __var_int_enum_list,
        __var_nested_string_list,
        __var_renamed_list_members,
        __var_flattened_list,
        __var_flattened_list2,
        __var_flattened_list_with_member_namespace,
        __var_flattened_list_with_namespace,
        __var_structure_list,
        __var_flattened_structure_list,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @string_list.try do |__list|
          builder.element("stringList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @string_set.try do |__list|
          builder.element("stringSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @integer_list.try do |__list|
          builder.element("integerList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @boolean_list.try do |__list|
          builder.element("booleanList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(AWS::Core::XMLWriter.format_bool(__value_1)) }
            end
          end
        end
        @timestamp_list.try do |__list|
          builder.element("timestampList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(AWS::Core::XMLWriter.format_time(__value_1, nil)) }
            end
          end
        end
        @enum_list.try do |__list|
          builder.element("enumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_list.try do |__list|
          builder.element("intEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @nested_string_list.try do |__list|
          builder.element("nestedStringList") do
            __list.each do |__item|
              builder.element("member") do
                __item.each do |__item_1|
                  __value_2 = __item_1
                  builder.element("member") { builder.text(__value_2.to_s) }
                end
              end
            end
          end
        end
        @renamed_list_members.try do |__list|
          builder.element("renamed") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("item") { builder.text(__value_1.to_s) }
            end
          end
        end
        @flattened_list.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedList") { builder.text(__value_1.to_s) }
        end
        @flattened_list2.try &.each do |__item|
          __value_1 = __item
          builder.element("customName") { builder.text(__value_1.to_s) }
        end
        @flattened_list_with_member_namespace.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedListWithMemberNamespace", {"xmlns" => "https://xml-member.example.com"} of ::String => ::String) { builder.text(__value_1.to_s) }
        end
        @flattened_list_with_namespace.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedListWithNamespace") { builder.text(__value_1.to_s) }
        end
        @structure_list.try do |__list|
          builder.element("myStructureList") do
            __list.each do |__item|
              __item.to_xml(builder, "item")
            end
          end
        end
        @flattened_structure_list.try &.each do |__item|
          __item.to_xml(builder, "flattenedStructureList")
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlEmptyMapsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "myMap")]
    @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil
    define_field_accessors(my_map, ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct))

    def initialize(
      @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @my_map.try do |__v0|
        __v0.each_value(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "XmlEmptyMapsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try do |__map|
          builder.element("myMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __v.to_xml(builder, "value")
              end
            end
          end
        end
      end
    end
  end

  class XmlEmptyMapsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "myMap")]
    @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil
    define_field_accessors(my_map, ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct))

    def initialize(
      @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "myMap" then __var_my_map = AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { GreetingStruct.from_xml(reader) })
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_my_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try do |__map|
          builder.element("myMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __v.to_xml(builder, "value")
              end
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlEmptyStringsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "emptyString")]
    @empty_string : ::String? = nil
    define_field_accessors(empty_string, ::String)

    def initialize(
      @empty_string : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlEmptyStringsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @empty_string.try do |__value|
          builder.element("emptyString") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class XmlEmptyStringsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "emptyString")]
    @empty_string : ::String? = nil
    define_field_accessors(empty_string, ::String)

    def initialize(
      @empty_string : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_empty_string : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "emptyString" then __var_empty_string = AWS::Core::XML.read_text(reader)
        else                    AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_empty_string,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @empty_string.try do |__value|
          builder.element("emptyString") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlEnumsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "fooEnum1", converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @foo_enum1 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(foo_enum1, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "fooEnum2", converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @foo_enum2 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(foo_enum2, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "fooEnum3", converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @foo_enum3 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(foo_enum3, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "fooEnumList", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @foo_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(foo_enum_list, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "fooEnumSet", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @foo_enum_set : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(foo_enum_set, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "fooEnumMap", converter: ::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @foo_enum_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(foo_enum_map, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))

    def initialize(
      @foo_enum1 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @foo_enum2 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @foo_enum3 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @foo_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @foo_enum_set : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @foo_enum_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo_enum1.try do |__value|
          builder.element("fooEnum1") { builder.text(__value.to_s) }
        end
        @foo_enum2.try do |__value|
          builder.element("fooEnum2") { builder.text(__value.to_s) }
        end
        @foo_enum3.try do |__value|
          builder.element("fooEnum3") { builder.text(__value.to_s) }
        end
        @foo_enum_list.try do |__list|
          builder.element("fooEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @foo_enum_set.try do |__list|
          builder.element("fooEnumSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @foo_enum_map.try do |__map|
          builder.element("fooEnumMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __value_2 = __v
                builder.element("value") { builder.text(__value_2.to_s) }
              end
            end
          end
        end
      end
    end
  end

  class XmlEnumsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "fooEnum1", converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @foo_enum1 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(foo_enum1, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "fooEnum2", converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @foo_enum2 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(foo_enum2, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "fooEnum3", converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @foo_enum3 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(foo_enum3, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "fooEnumList", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @foo_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(foo_enum_list, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "fooEnumSet", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @foo_enum_set : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(foo_enum_set, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "fooEnumMap", converter: ::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @foo_enum_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(foo_enum_map, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))

    def initialize(
      @foo_enum1 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @foo_enum2 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @foo_enum3 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @foo_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @foo_enum_set : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @foo_enum_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlEnumsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo_enum1.try do |__value|
          builder.element("fooEnum1") { builder.text(__value.to_s) }
        end
        @foo_enum2.try do |__value|
          builder.element("fooEnum2") { builder.text(__value.to_s) }
        end
        @foo_enum3.try do |__value|
          builder.element("fooEnum3") { builder.text(__value.to_s) }
        end
        @foo_enum_list.try do |__list|
          builder.element("fooEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @foo_enum_set.try do |__list|
          builder.element("fooEnumSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @foo_enum_map.try do |__map|
          builder.element("fooEnumMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __value_2 = __v
                builder.element("value") { builder.text(__value_2.to_s) }
              end
            end
          end
        end
      end
    end
  end

  class XmlEnumsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "fooEnum1", converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @foo_enum1 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(foo_enum1, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "fooEnum2", converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @foo_enum2 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(foo_enum2, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "fooEnum3", converter: AWS::RestXmlProtocol::Converters::FooEnum)]
    @foo_enum3 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
    define_field_accessors(foo_enum3, (AWS::RestXmlProtocol::FooEnum | ::String))

    @[::JSON::Field(key: "fooEnumList", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @foo_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(foo_enum_list, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "fooEnumSet", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @foo_enum_set : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(foo_enum_set, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "fooEnumMap", converter: ::JSON::HashValueConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @foo_enum_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(foo_enum_map, ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String)))

    def initialize(
      @foo_enum1 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @foo_enum2 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @foo_enum3 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil,
      @foo_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @foo_enum_set : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @foo_enum_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo_enum1 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
      __var_foo_enum2 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
      __var_foo_enum3 : (AWS::RestXmlProtocol::FooEnum | ::String)? = nil
      __var_foo_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
      __var_foo_enum_set : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
      __var_foo_enum_map : ::Hash(::String, (AWS::RestXmlProtocol::FooEnum | ::String))? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "fooEnum1"    then __var_foo_enum1 = (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v))
        when "fooEnum2"    then __var_foo_enum2 = (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v))
        when "fooEnum3"    then __var_foo_enum3 = (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v))
        when "fooEnumList" then __var_foo_enum_list = (([] of (FooEnum | ::String)).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) } })
        when "fooEnumSet"  then __var_foo_enum_set = (([] of (FooEnum | ::String)).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) } })
        when "fooEnumMap"  then __var_foo_enum_map = AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) })
        else                    AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo_enum1,
        __var_foo_enum2,
        __var_foo_enum3,
        __var_foo_enum_list,
        __var_foo_enum_set,
        __var_foo_enum_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo_enum1.try do |__value|
          builder.element("fooEnum1") { builder.text(__value.to_s) }
        end
        @foo_enum2.try do |__value|
          builder.element("fooEnum2") { builder.text(__value.to_s) }
        end
        @foo_enum3.try do |__value|
          builder.element("fooEnum3") { builder.text(__value.to_s) }
        end
        @foo_enum_list.try do |__list|
          builder.element("fooEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @foo_enum_set.try do |__list|
          builder.element("fooEnumSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @foo_enum_map.try do |__map|
          builder.element("fooEnumMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __value_2 = __v
                builder.element("value") { builder.text(__value_2.to_s) }
              end
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlIntEnumsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "intEnum1")]
    @int_enum1 : ::Int32? = nil
    define_field_accessors(int_enum1, ::Int32)

    @[::JSON::Field(key: "intEnum2")]
    @int_enum2 : ::Int32? = nil
    define_field_accessors(int_enum2, ::Int32)

    @[::JSON::Field(key: "intEnum3")]
    @int_enum3 : ::Int32? = nil
    define_field_accessors(int_enum3, ::Int32)

    @[::JSON::Field(key: "intEnumList")]
    @int_enum_list : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_list, ::Array(::Int32))

    @[::JSON::Field(key: "intEnumSet")]
    @int_enum_set : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_set, ::Array(::Int32))

    @[::JSON::Field(key: "intEnumMap")]
    @int_enum_map : ::Hash(::String, ::Int32)? = nil
    define_field_accessors(int_enum_map, ::Hash(::String, ::Int32))

    def initialize(
      @int_enum1 : ::Int32? = nil,
      @int_enum2 : ::Int32? = nil,
      @int_enum3 : ::Int32? = nil,
      @int_enum_list : ::Array(::Int32)? = nil,
      @int_enum_set : ::Array(::Int32)? = nil,
      @int_enum_map : ::Hash(::String, ::Int32)? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @int_enum1.try do |__value|
          builder.element("intEnum1") { builder.text(__value.to_s) }
        end
        @int_enum2.try do |__value|
          builder.element("intEnum2") { builder.text(__value.to_s) }
        end
        @int_enum3.try do |__value|
          builder.element("intEnum3") { builder.text(__value.to_s) }
        end
        @int_enum_list.try do |__list|
          builder.element("intEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_set.try do |__list|
          builder.element("intEnumSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_map.try do |__map|
          builder.element("intEnumMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __value_2 = __v
                builder.element("value") { builder.text(__value_2.to_s) }
              end
            end
          end
        end
      end
    end
  end

  class XmlIntEnumsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "intEnum1")]
    @int_enum1 : ::Int32? = nil
    define_field_accessors(int_enum1, ::Int32)

    @[::JSON::Field(key: "intEnum2")]
    @int_enum2 : ::Int32? = nil
    define_field_accessors(int_enum2, ::Int32)

    @[::JSON::Field(key: "intEnum3")]
    @int_enum3 : ::Int32? = nil
    define_field_accessors(int_enum3, ::Int32)

    @[::JSON::Field(key: "intEnumList")]
    @int_enum_list : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_list, ::Array(::Int32))

    @[::JSON::Field(key: "intEnumSet")]
    @int_enum_set : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_set, ::Array(::Int32))

    @[::JSON::Field(key: "intEnumMap")]
    @int_enum_map : ::Hash(::String, ::Int32)? = nil
    define_field_accessors(int_enum_map, ::Hash(::String, ::Int32))

    def initialize(
      @int_enum1 : ::Int32? = nil,
      @int_enum2 : ::Int32? = nil,
      @int_enum3 : ::Int32? = nil,
      @int_enum_list : ::Array(::Int32)? = nil,
      @int_enum_set : ::Array(::Int32)? = nil,
      @int_enum_map : ::Hash(::String, ::Int32)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlIntEnumsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @int_enum1.try do |__value|
          builder.element("intEnum1") { builder.text(__value.to_s) }
        end
        @int_enum2.try do |__value|
          builder.element("intEnum2") { builder.text(__value.to_s) }
        end
        @int_enum3.try do |__value|
          builder.element("intEnum3") { builder.text(__value.to_s) }
        end
        @int_enum_list.try do |__list|
          builder.element("intEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_set.try do |__list|
          builder.element("intEnumSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_map.try do |__map|
          builder.element("intEnumMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __value_2 = __v
                builder.element("value") { builder.text(__value_2.to_s) }
              end
            end
          end
        end
      end
    end
  end

  class XmlIntEnumsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "intEnum1")]
    @int_enum1 : ::Int32? = nil
    define_field_accessors(int_enum1, ::Int32)

    @[::JSON::Field(key: "intEnum2")]
    @int_enum2 : ::Int32? = nil
    define_field_accessors(int_enum2, ::Int32)

    @[::JSON::Field(key: "intEnum3")]
    @int_enum3 : ::Int32? = nil
    define_field_accessors(int_enum3, ::Int32)

    @[::JSON::Field(key: "intEnumList")]
    @int_enum_list : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_list, ::Array(::Int32))

    @[::JSON::Field(key: "intEnumSet")]
    @int_enum_set : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_set, ::Array(::Int32))

    @[::JSON::Field(key: "intEnumMap")]
    @int_enum_map : ::Hash(::String, ::Int32)? = nil
    define_field_accessors(int_enum_map, ::Hash(::String, ::Int32))

    def initialize(
      @int_enum1 : ::Int32? = nil,
      @int_enum2 : ::Int32? = nil,
      @int_enum3 : ::Int32? = nil,
      @int_enum_list : ::Array(::Int32)? = nil,
      @int_enum_set : ::Array(::Int32)? = nil,
      @int_enum_map : ::Hash(::String, ::Int32)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_int_enum1 : ::Int32? = nil
      __var_int_enum2 : ::Int32? = nil
      __var_int_enum3 : ::Int32? = nil
      __var_int_enum_list : ::Array(::Int32)? = nil
      __var_int_enum_set : ::Array(::Int32)? = nil
      __var_int_enum_map : ::Hash(::String, ::Int32)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "intEnum1"    then __var_int_enum1 = AWS::Core::XML.read_i32(reader)
        when "intEnum2"    then __var_int_enum2 = AWS::Core::XML.read_i32(reader)
        when "intEnum3"    then __var_int_enum3 = AWS::Core::XML.read_i32(reader)
        when "intEnumList" then __var_int_enum_list = (([] of ::Int32).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_i32(reader) } })
        when "intEnumSet"  then __var_int_enum_set = (([] of ::Int32).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_i32(reader) } })
        when "intEnumMap"  then __var_int_enum_map = AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_i32(reader) })
        else                    AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_int_enum1,
        __var_int_enum2,
        __var_int_enum3,
        __var_int_enum_list,
        __var_int_enum_set,
        __var_int_enum_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @int_enum1.try do |__value|
          builder.element("intEnum1") { builder.text(__value.to_s) }
        end
        @int_enum2.try do |__value|
          builder.element("intEnum2") { builder.text(__value.to_s) }
        end
        @int_enum3.try do |__value|
          builder.element("intEnum3") { builder.text(__value.to_s) }
        end
        @int_enum_list.try do |__list|
          builder.element("intEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_set.try do |__list|
          builder.element("intEnumSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_map.try do |__map|
          builder.element("intEnumMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __value_2 = __v
                builder.element("value") { builder.text(__value_2.to_s) }
              end
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlListsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "stringList")]
    @string_list : ::Array(::String)? = nil
    define_field_accessors(string_list, ::Array(::String))

    @[::JSON::Field(key: "stringSet")]
    @string_set : ::Array(::String)? = nil
    define_field_accessors(string_set, ::Array(::String))

    @[::JSON::Field(key: "integerList")]
    @integer_list : ::Array(::Int32)? = nil
    define_field_accessors(integer_list, ::Array(::Int32))

    @[::JSON::Field(key: "booleanList")]
    @boolean_list : ::Array(::Bool)? = nil
    define_field_accessors(boolean_list, ::Array(::Bool))

    @[::JSON::Field(key: "timestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter))]
    @timestamp_list : ::Array(::Time)? = nil
    define_field_accessors(timestamp_list, ::Array(::Time))

    @[::JSON::Field(key: "enumList", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(enum_list, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "intEnumList")]
    @int_enum_list : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_list, ::Array(::Int32))

    @[::JSON::Field(key: "nestedStringList")]
    @nested_string_list : ::Array(::Array(::String))? = nil
    define_field_accessors(nested_string_list, ::Array(::Array(::String)))

    @[::JSON::Field(key: "renamed")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "renamedListMembers")]
    @renamed_list_members : ::Array(::String)? = nil
    define_field_accessors(renamed_list_members, ::Array(::String))

    @[::JSON::Field(key: "flattenedList")]
    @flattened_list : ::Array(::String)? = nil
    define_field_accessors(flattened_list, ::Array(::String))

    @[::JSON::Field(key: "customName")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "flattenedList2")]
    @flattened_list2 : ::Array(::String)? = nil
    define_field_accessors(flattened_list2, ::Array(::String))

    @[::JSON::Field(key: "flattenedListWithMemberNamespace")]
    @flattened_list_with_member_namespace : ::Array(::String)? = nil
    define_field_accessors(flattened_list_with_member_namespace, ::Array(::String))

    @[::JSON::Field(key: "flattenedListWithNamespace")]
    @flattened_list_with_namespace : ::Array(::String)? = nil
    define_field_accessors(flattened_list_with_namespace, ::Array(::String))

    @[::JSON::Field(key: "myStructureList")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "structureList")]
    @structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
    define_field_accessors(structure_list, ::Array(AWS::RestXmlProtocol::StructureListMember))

    @[::JSON::Field(key: "flattenedStructureList")]
    @flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
    define_field_accessors(flattened_structure_list, ::Array(AWS::RestXmlProtocol::StructureListMember))

    def initialize(
      @string_list : ::Array(::String)? = nil,
      @string_set : ::Array(::String)? = nil,
      @integer_list : ::Array(::Int32)? = nil,
      @boolean_list : ::Array(::Bool)? = nil,
      @timestamp_list : ::Array(::Time)? = nil,
      @enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @int_enum_list : ::Array(::Int32)? = nil,
      @nested_string_list : ::Array(::Array(::String))? = nil,
      @renamed_list_members : ::Array(::String)? = nil,
      @flattened_list : ::Array(::String)? = nil,
      @flattened_list2 : ::Array(::String)? = nil,
      @flattened_list_with_member_namespace : ::Array(::String)? = nil,
      @flattened_list_with_namespace : ::Array(::String)? = nil,
      @structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil,
      @flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @string_list.try do |__list|
          builder.element("stringList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @string_set.try do |__list|
          builder.element("stringSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @integer_list.try do |__list|
          builder.element("integerList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @boolean_list.try do |__list|
          builder.element("booleanList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(AWS::Core::XMLWriter.format_bool(__value_1)) }
            end
          end
        end
        @timestamp_list.try do |__list|
          builder.element("timestampList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(AWS::Core::XMLWriter.format_time(__value_1, nil)) }
            end
          end
        end
        @enum_list.try do |__list|
          builder.element("enumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_list.try do |__list|
          builder.element("intEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @nested_string_list.try do |__list|
          builder.element("nestedStringList") do
            __list.each do |__item|
              builder.element("member") do
                __item.each do |__item_1|
                  __value_2 = __item_1
                  builder.element("member") { builder.text(__value_2.to_s) }
                end
              end
            end
          end
        end
        @renamed_list_members.try do |__list|
          builder.element("renamed") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("item") { builder.text(__value_1.to_s) }
            end
          end
        end
        @flattened_list.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedList") { builder.text(__value_1.to_s) }
        end
        @flattened_list2.try &.each do |__item|
          __value_1 = __item
          builder.element("customName") { builder.text(__value_1.to_s) }
        end
        @flattened_list_with_member_namespace.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedListWithMemberNamespace", {"xmlns" => "https://xml-member.example.com"} of ::String => ::String) { builder.text(__value_1.to_s) }
        end
        @flattened_list_with_namespace.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedListWithNamespace") { builder.text(__value_1.to_s) }
        end
        @structure_list.try do |__list|
          builder.element("myStructureList") do
            __list.each do |__item|
              __item.to_xml(builder, "item")
            end
          end
        end
        @flattened_structure_list.try &.each do |__item|
          __item.to_xml(builder, "flattenedStructureList")
        end
      end
    end
  end

  class XmlListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "stringList")]
    @string_list : ::Array(::String)? = nil
    define_field_accessors(string_list, ::Array(::String))

    @[::JSON::Field(key: "stringSet")]
    @string_set : ::Array(::String)? = nil
    define_field_accessors(string_set, ::Array(::String))

    @[::JSON::Field(key: "integerList")]
    @integer_list : ::Array(::Int32)? = nil
    define_field_accessors(integer_list, ::Array(::Int32))

    @[::JSON::Field(key: "booleanList")]
    @boolean_list : ::Array(::Bool)? = nil
    define_field_accessors(boolean_list, ::Array(::Bool))

    @[::JSON::Field(key: "timestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter))]
    @timestamp_list : ::Array(::Time)? = nil
    define_field_accessors(timestamp_list, ::Array(::Time))

    @[::JSON::Field(key: "enumList", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(enum_list, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "intEnumList")]
    @int_enum_list : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_list, ::Array(::Int32))

    @[::JSON::Field(key: "nestedStringList")]
    @nested_string_list : ::Array(::Array(::String))? = nil
    define_field_accessors(nested_string_list, ::Array(::Array(::String)))

    @[::JSON::Field(key: "renamed")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "renamedListMembers")]
    @renamed_list_members : ::Array(::String)? = nil
    define_field_accessors(renamed_list_members, ::Array(::String))

    @[::JSON::Field(key: "flattenedList")]
    @flattened_list : ::Array(::String)? = nil
    define_field_accessors(flattened_list, ::Array(::String))

    @[::JSON::Field(key: "customName")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "flattenedList2")]
    @flattened_list2 : ::Array(::String)? = nil
    define_field_accessors(flattened_list2, ::Array(::String))

    @[::JSON::Field(key: "flattenedListWithMemberNamespace")]
    @flattened_list_with_member_namespace : ::Array(::String)? = nil
    define_field_accessors(flattened_list_with_member_namespace, ::Array(::String))

    @[::JSON::Field(key: "flattenedListWithNamespace")]
    @flattened_list_with_namespace : ::Array(::String)? = nil
    define_field_accessors(flattened_list_with_namespace, ::Array(::String))

    @[::JSON::Field(key: "myStructureList")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "structureList")]
    @structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
    define_field_accessors(structure_list, ::Array(AWS::RestXmlProtocol::StructureListMember))

    @[::JSON::Field(key: "flattenedStructureList")]
    @flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
    define_field_accessors(flattened_structure_list, ::Array(AWS::RestXmlProtocol::StructureListMember))

    def initialize(
      @string_list : ::Array(::String)? = nil,
      @string_set : ::Array(::String)? = nil,
      @integer_list : ::Array(::Int32)? = nil,
      @boolean_list : ::Array(::Bool)? = nil,
      @timestamp_list : ::Array(::Time)? = nil,
      @enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @int_enum_list : ::Array(::Int32)? = nil,
      @nested_string_list : ::Array(::Array(::String))? = nil,
      @renamed_list_members : ::Array(::String)? = nil,
      @flattened_list : ::Array(::String)? = nil,
      @flattened_list2 : ::Array(::String)? = nil,
      @flattened_list_with_member_namespace : ::Array(::String)? = nil,
      @flattened_list_with_namespace : ::Array(::String)? = nil,
      @structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil,
      @flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @structure_list.try do |__v0|
        __v0.each(&.validate!)
      end
      @flattened_structure_list.try do |__v0|
        __v0.each(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "XmlListsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @string_list.try do |__list|
          builder.element("stringList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @string_set.try do |__list|
          builder.element("stringSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @integer_list.try do |__list|
          builder.element("integerList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @boolean_list.try do |__list|
          builder.element("booleanList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(AWS::Core::XMLWriter.format_bool(__value_1)) }
            end
          end
        end
        @timestamp_list.try do |__list|
          builder.element("timestampList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(AWS::Core::XMLWriter.format_time(__value_1, nil)) }
            end
          end
        end
        @enum_list.try do |__list|
          builder.element("enumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_list.try do |__list|
          builder.element("intEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @nested_string_list.try do |__list|
          builder.element("nestedStringList") do
            __list.each do |__item|
              builder.element("member") do
                __item.each do |__item_1|
                  __value_2 = __item_1
                  builder.element("member") { builder.text(__value_2.to_s) }
                end
              end
            end
          end
        end
        @renamed_list_members.try do |__list|
          builder.element("renamed") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("item") { builder.text(__value_1.to_s) }
            end
          end
        end
        @flattened_list.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedList") { builder.text(__value_1.to_s) }
        end
        @flattened_list2.try &.each do |__item|
          __value_1 = __item
          builder.element("customName") { builder.text(__value_1.to_s) }
        end
        @flattened_list_with_member_namespace.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedListWithMemberNamespace", {"xmlns" => "https://xml-member.example.com"} of ::String => ::String) { builder.text(__value_1.to_s) }
        end
        @flattened_list_with_namespace.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedListWithNamespace") { builder.text(__value_1.to_s) }
        end
        @structure_list.try do |__list|
          builder.element("myStructureList") do
            __list.each do |__item|
              __item.to_xml(builder, "item")
            end
          end
        end
        @flattened_structure_list.try &.each do |__item|
          __item.to_xml(builder, "flattenedStructureList")
        end
      end
    end
  end

  class XmlListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "stringList")]
    @string_list : ::Array(::String)? = nil
    define_field_accessors(string_list, ::Array(::String))

    @[::JSON::Field(key: "stringSet")]
    @string_set : ::Array(::String)? = nil
    define_field_accessors(string_set, ::Array(::String))

    @[::JSON::Field(key: "integerList")]
    @integer_list : ::Array(::Int32)? = nil
    define_field_accessors(integer_list, ::Array(::Int32))

    @[::JSON::Field(key: "booleanList")]
    @boolean_list : ::Array(::Bool)? = nil
    define_field_accessors(boolean_list, ::Array(::Bool))

    @[::JSON::Field(key: "timestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter))]
    @timestamp_list : ::Array(::Time)? = nil
    define_field_accessors(timestamp_list, ::Array(::Time))

    @[::JSON::Field(key: "enumList", converter: ::JSON::ArrayConverter(AWS::RestXmlProtocol::Converters::FooEnum))]
    @enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
    define_field_accessors(enum_list, ::Array((AWS::RestXmlProtocol::FooEnum | ::String)))

    @[::JSON::Field(key: "intEnumList")]
    @int_enum_list : ::Array(::Int32)? = nil
    define_field_accessors(int_enum_list, ::Array(::Int32))

    @[::JSON::Field(key: "nestedStringList")]
    @nested_string_list : ::Array(::Array(::String))? = nil
    define_field_accessors(nested_string_list, ::Array(::Array(::String)))

    @[::JSON::Field(key: "renamed")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "renamedListMembers")]
    @renamed_list_members : ::Array(::String)? = nil
    define_field_accessors(renamed_list_members, ::Array(::String))

    @[::JSON::Field(key: "flattenedList")]
    @flattened_list : ::Array(::String)? = nil
    define_field_accessors(flattened_list, ::Array(::String))

    @[::JSON::Field(key: "customName")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "flattenedList2")]
    @flattened_list2 : ::Array(::String)? = nil
    define_field_accessors(flattened_list2, ::Array(::String))

    @[::JSON::Field(key: "flattenedListWithMemberNamespace")]
    @flattened_list_with_member_namespace : ::Array(::String)? = nil
    define_field_accessors(flattened_list_with_member_namespace, ::Array(::String))

    @[::JSON::Field(key: "flattenedListWithNamespace")]
    @flattened_list_with_namespace : ::Array(::String)? = nil
    define_field_accessors(flattened_list_with_namespace, ::Array(::String))

    @[::JSON::Field(key: "myStructureList")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "structureList")]
    @structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
    define_field_accessors(structure_list, ::Array(AWS::RestXmlProtocol::StructureListMember))

    @[::JSON::Field(key: "flattenedStructureList")]
    @flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
    define_field_accessors(flattened_structure_list, ::Array(AWS::RestXmlProtocol::StructureListMember))

    def initialize(
      @string_list : ::Array(::String)? = nil,
      @string_set : ::Array(::String)? = nil,
      @integer_list : ::Array(::Int32)? = nil,
      @boolean_list : ::Array(::Bool)? = nil,
      @timestamp_list : ::Array(::Time)? = nil,
      @enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil,
      @int_enum_list : ::Array(::Int32)? = nil,
      @nested_string_list : ::Array(::Array(::String))? = nil,
      @renamed_list_members : ::Array(::String)? = nil,
      @flattened_list : ::Array(::String)? = nil,
      @flattened_list2 : ::Array(::String)? = nil,
      @flattened_list_with_member_namespace : ::Array(::String)? = nil,
      @flattened_list_with_namespace : ::Array(::String)? = nil,
      @structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil,
      @flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_string_list : ::Array(::String)? = nil
      __var_string_set : ::Array(::String)? = nil
      __var_integer_list : ::Array(::Int32)? = nil
      __var_boolean_list : ::Array(::Bool)? = nil
      __var_timestamp_list : ::Array(::Time)? = nil
      __var_enum_list : ::Array((AWS::RestXmlProtocol::FooEnum | ::String))? = nil
      __var_int_enum_list : ::Array(::Int32)? = nil
      __var_nested_string_list : ::Array(::Array(::String))? = nil
      __var_renamed_list_members : ::Array(::String)? = nil
      __var_flattened_list : ::Array(::String)? = nil
      __var_flattened_list2 : ::Array(::String)? = nil
      __var_flattened_list_with_member_namespace : ::Array(::String)? = nil
      __var_flattened_list_with_namespace : ::Array(::String)? = nil
      __var_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil
      __var_flattened_structure_list : ::Array(AWS::RestXmlProtocol::StructureListMember)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "stringList"                       then __var_string_list = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "stringSet"                        then __var_string_set = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "integerList"                      then __var_integer_list = (([] of ::Int32).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_i32(reader) } })
        when "booleanList"                      then __var_boolean_list = (([] of ::Bool).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_bool(reader) } })
        when "timestampList"                    then __var_timestamp_list = (([] of ::Time).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_time(reader) } })
        when "enumList"                         then __var_enum_list = (([] of (FooEnum | ::String)).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) } })
        when "intEnumList"                      then __var_int_enum_list = (([] of ::Int32).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_i32(reader) } })
        when "nestedStringList"                 then __var_nested_string_list = (([] of ::Array(::String)).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } }) } })
        when "renamed"                          then __var_renamed_list_members = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        when "flattenedList"                    then (__var_flattened_list ||= ::Array(::String).new) << (AWS::Core::XML.read_text(reader))
        when "customName"                       then (__var_flattened_list2 ||= ::Array(::String).new) << (AWS::Core::XML.read_text(reader))
        when "flattenedListWithMemberNamespace" then (__var_flattened_list_with_member_namespace ||= ::Array(::String).new) << (AWS::Core::XML.read_text(reader))
        when "flattenedListWithNamespace"       then (__var_flattened_list_with_namespace ||= ::Array(::String).new) << (AWS::Core::XML.read_text(reader))
        when "myStructureList"                  then __var_structure_list = (([] of StructureListMember).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << StructureListMember.from_xml(reader) } })
        when "flattenedStructureList"           then (__var_flattened_structure_list ||= ::Array(AWS::RestXmlProtocol::StructureListMember).new) << (StructureListMember.from_xml(reader))
        else                                         AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_string_list,
        __var_string_set,
        __var_integer_list,
        __var_boolean_list,
        __var_timestamp_list,
        __var_enum_list,
        __var_int_enum_list,
        __var_nested_string_list,
        __var_renamed_list_members,
        __var_flattened_list,
        __var_flattened_list2,
        __var_flattened_list_with_member_namespace,
        __var_flattened_list_with_namespace,
        __var_structure_list,
        __var_flattened_structure_list,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @string_list.try do |__list|
          builder.element("stringList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @string_set.try do |__list|
          builder.element("stringSet") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @integer_list.try do |__list|
          builder.element("integerList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @boolean_list.try do |__list|
          builder.element("booleanList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(AWS::Core::XMLWriter.format_bool(__value_1)) }
            end
          end
        end
        @timestamp_list.try do |__list|
          builder.element("timestampList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(AWS::Core::XMLWriter.format_time(__value_1, nil)) }
            end
          end
        end
        @enum_list.try do |__list|
          builder.element("enumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @int_enum_list.try do |__list|
          builder.element("intEnumList") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member") { builder.text(__value_1.to_s) }
            end
          end
        end
        @nested_string_list.try do |__list|
          builder.element("nestedStringList") do
            __list.each do |__item|
              builder.element("member") do
                __item.each do |__item_1|
                  __value_2 = __item_1
                  builder.element("member") { builder.text(__value_2.to_s) }
                end
              end
            end
          end
        end
        @renamed_list_members.try do |__list|
          builder.element("renamed") do
            __list.each do |__item|
              __value_1 = __item
              builder.element("item") { builder.text(__value_1.to_s) }
            end
          end
        end
        @flattened_list.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedList") { builder.text(__value_1.to_s) }
        end
        @flattened_list2.try &.each do |__item|
          __value_1 = __item
          builder.element("customName") { builder.text(__value_1.to_s) }
        end
        @flattened_list_with_member_namespace.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedListWithMemberNamespace", {"xmlns" => "https://xml-member.example.com"} of ::String => ::String) { builder.text(__value_1.to_s) }
        end
        @flattened_list_with_namespace.try &.each do |__item|
          __value_1 = __item
          builder.element("flattenedListWithNamespace") { builder.text(__value_1.to_s) }
        end
        @structure_list.try do |__list|
          builder.element("myStructureList") do
            __list.each do |__item|
              __item.to_xml(builder, "item")
            end
          end
        end
        @flattened_structure_list.try &.each do |__item|
          __item.to_xml(builder, "flattenedStructureList")
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlMapWithXmlNamespaceInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "KVP")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "myMap")]
    @my_map : ::Hash(::String, ::String)? = nil
    define_field_accessors(my_map, ::Hash(::String, ::String))

    def initialize(
      @my_map : ::Hash(::String, ::String)? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try do |__map|
          builder.element("KVP", {"xmlns" => "https://the-member.example.com"} of ::String => ::String) do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("K", {"xmlns" => "https://the-key.example.com"} of ::String => ::String) { builder.text(__value_2.to_s) }
                __value_2 = __v
                builder.element("V", {"xmlns" => "https://the-value.example.com"} of ::String => ::String) { builder.text(__value_2.to_s) }
              end
            end
          end
        end
      end
    end
  end

  class XmlMapWithXmlNamespaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "KVP")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "myMap")]
    @my_map : ::Hash(::String, ::String)? = nil
    define_field_accessors(my_map, ::Hash(::String, ::String))

    def initialize(
      @my_map : ::Hash(::String, ::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlMapWithXmlNamespaceRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try do |__map|
          builder.element("KVP", {"xmlns" => "https://the-member.example.com"} of ::String => ::String) do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("K", {"xmlns" => "https://the-key.example.com"} of ::String => ::String) { builder.text(__value_2.to_s) }
                __value_2 = __v
                builder.element("V", {"xmlns" => "https://the-value.example.com"} of ::String => ::String) { builder.text(__value_2.to_s) }
              end
            end
          end
        end
      end
    end
  end

  class XmlMapWithXmlNamespaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "KVP")]
    @[::AWS::Core::ProtocolTestForm::TestKey(name: "myMap")]
    @my_map : ::Hash(::String, ::String)? = nil
    define_field_accessors(my_map, ::Hash(::String, ::String))

    def initialize(
      @my_map : ::Hash(::String, ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_my_map : ::Hash(::String, ::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "KVP" then __var_my_map = AWS::Core::XML.read_map(reader, key_name: "K", value_name: "V", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })
        else            AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_my_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try do |__map|
          builder.element("KVP", {"xmlns" => "https://the-member.example.com"} of ::String => ::String) do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("K", {"xmlns" => "https://the-key.example.com"} of ::String => ::String) { builder.text(__value_2.to_s) }
                __value_2 = __v
                builder.element("V", {"xmlns" => "https://the-value.example.com"} of ::String => ::String) { builder.text(__value_2.to_s) }
              end
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlMapsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "myMap")]
    @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil
    define_field_accessors(my_map, ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct))

    def initialize(
      @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @my_map.try do |__v0|
        __v0.each_value(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "XmlMapsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try do |__map|
          builder.element("myMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __v.to_xml(builder, "value")
              end
            end
          end
        end
      end
    end
  end

  class XmlMapsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "myMap")]
    @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil
    define_field_accessors(my_map, ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct))

    def initialize(
      @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "myMap" then __var_my_map = AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { GreetingStruct.from_xml(reader) })
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_my_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try do |__map|
          builder.element("myMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("key") { builder.text(__value_2.to_s) }
                __v.to_xml(builder, "value")
              end
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlMapsXmlNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "myMap")]
    @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil
    define_field_accessors(my_map, ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct))

    def initialize(
      @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @my_map.try do |__v0|
        __v0.each_value(&.validate!)
      end
    end

    def make_xml_body(root_name : ::String = "XmlMapsXmlNameRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try do |__map|
          builder.element("myMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("Attribute") { builder.text(__value_2.to_s) }
                __v.to_xml(builder, "Setting")
              end
            end
          end
        end
      end
    end
  end

  class XmlMapsXmlNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "myMap")]
    @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil
    define_field_accessors(my_map, ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct))

    def initialize(
      @my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_my_map : ::Hash(::String, AWS::RestXmlProtocol::GreetingStruct)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "myMap" then __var_my_map = AWS::Core::XML.read_map(reader, key_name: "Attribute", value_name: "Setting", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { GreetingStruct.from_xml(reader) })
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_my_map,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @my_map.try do |__map|
          builder.element("myMap") do
            __map.each do |__k, __v|
              builder.element("entry") do
                __value_2 = __k
                builder.element("Attribute") { builder.text(__value_2.to_s) }
                __v.to_xml(builder, "Setting")
              end
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlNamespaceNested
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo")]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "values")]
    @values : ::Array(::String)? = nil
    define_field_accessors(values, ::Array(::String))

    def initialize(
      @foo : ::String? = nil,
      @values : ::Array(::String)? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlNamespaceNested") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_foo : ::String? = nil
      __var_values : ::Array(::String)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "foo"    then __var_foo = AWS::Core::XML.read_text(reader)
        when "values" then __var_values = (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } })
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_foo,
        __var_values,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "http://foo.com" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @foo.try do |__value|
          builder.element("foo", {"xmlns:baz" => "http://baz.com"} of ::String => ::String) { builder.text(__value.to_s) }
        end
        @values.try do |__list|
          builder.element("values", {"xmlns" => "http://qux.com"} of ::String => ::String) do
            __list.each do |__item|
              __value_1 = __item
              builder.element("member", {"xmlns" => "http://bux.com"} of ::String => ::String) { builder.text(__value_1.to_s) }
            end
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlNamespacesInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested")]
    @nested : AWS::RestXmlProtocol::XmlNamespaceNested? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::XmlNamespaceNested)

    def initialize(
      @nested : AWS::RestXmlProtocol::XmlNamespaceNested? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "http://foo.com" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested.try(&.to_xml(builder, "nested"))
      end
    end
  end

  class XmlNamespacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested")]
    @nested : AWS::RestXmlProtocol::XmlNamespaceNested? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::XmlNamespaceNested)

    def initialize(
      @nested : AWS::RestXmlProtocol::XmlNamespaceNested? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @nested.try(&.validate!)
    end

    def make_xml_body(root_name : ::String = "XmlNamespacesRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "http://foo.com" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested.try(&.to_xml(builder, "nested"))
      end
    end
  end

  class XmlNamespacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "nested")]
    @nested : AWS::RestXmlProtocol::XmlNamespaceNested? = nil
    define_field_accessors(nested, AWS::RestXmlProtocol::XmlNamespaceNested)

    def initialize(
      @nested : AWS::RestXmlProtocol::XmlNamespaceNested? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_nested : AWS::RestXmlProtocol::XmlNamespaceNested? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "nested" then __var_nested = XmlNamespaceNested.from_xml(reader)
        else               AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_nested,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      __attrs["xmlns"] = "http://foo.com" if top_level
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @nested.try(&.to_xml(builder, "nested"))
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlNestedUnionStruct
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "stringValue")]
    @string_value : ::String? = nil
    define_field_accessors(string_value, ::String)

    @[::JSON::Field(key: "booleanValue")]
    @boolean_value : ::Bool? = nil
    define_field_accessors(boolean_value, ::Bool)

    @[::JSON::Field(key: "byteValue")]
    @byte_value : ::Int8? = nil
    define_field_accessors(byte_value, ::Int8)

    @[::JSON::Field(key: "shortValue")]
    @short_value : ::Int16? = nil
    define_field_accessors(short_value, ::Int16)

    @[::JSON::Field(key: "integerValue")]
    @integer_value : ::Int32? = nil
    define_field_accessors(integer_value, ::Int32)

    @[::JSON::Field(key: "longValue")]
    @long_value : ::Int64? = nil
    define_field_accessors(long_value, ::Int64)

    @[::JSON::Field(key: "floatValue", converter: AWS::JSON::Float32Converter)]
    @float_value : ::Float32? = nil
    define_field_accessors(float_value, ::Float32)

    @[::JSON::Field(key: "doubleValue", converter: AWS::JSON::Float64Converter)]
    @double_value : ::Float64? = nil
    define_field_accessors(double_value, ::Float64)

    def initialize(
      @string_value : ::String? = nil,
      @boolean_value : ::Bool? = nil,
      @byte_value : ::Int8? = nil,
      @short_value : ::Int16? = nil,
      @integer_value : ::Int32? = nil,
      @long_value : ::Int64? = nil,
      @float_value : ::Float32? = nil,
      @double_value : ::Float64? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlNestedUnionStruct") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_string_value : ::String? = nil
      __var_boolean_value : ::Bool? = nil
      __var_byte_value : ::Int8? = nil
      __var_short_value : ::Int16? = nil
      __var_integer_value : ::Int32? = nil
      __var_long_value : ::Int64? = nil
      __var_float_value : ::Float32? = nil
      __var_double_value : ::Float64? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "stringValue"  then __var_string_value = AWS::Core::XML.read_text(reader)
        when "booleanValue" then __var_boolean_value = AWS::Core::XML.read_bool(reader)
        when "byteValue"    then __var_byte_value = AWS::Core::XML.read_i8(reader)
        when "shortValue"   then __var_short_value = AWS::Core::XML.read_i16(reader)
        when "integerValue" then __var_integer_value = AWS::Core::XML.read_i32(reader)
        when "longValue"    then __var_long_value = AWS::Core::XML.read_i64(reader)
        when "floatValue"   then __var_float_value = AWS::Core::XML.read_f32(reader)
        when "doubleValue"  then __var_double_value = AWS::Core::XML.read_f64(reader)
        else                     AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_string_value,
        __var_boolean_value,
        __var_byte_value,
        __var_short_value,
        __var_integer_value,
        __var_long_value,
        __var_float_value,
        __var_double_value,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @string_value.try do |__value|
          builder.element("stringValue") { builder.text(__value.to_s) }
        end
        @boolean_value.try do |__value|
          builder.element("booleanValue") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @byte_value.try do |__value|
          builder.element("byteValue") { builder.text(__value.to_s) }
        end
        @short_value.try do |__value|
          builder.element("shortValue") { builder.text(__value.to_s) }
        end
        @integer_value.try do |__value|
          builder.element("integerValue") { builder.text(__value.to_s) }
        end
        @long_value.try do |__value|
          builder.element("longValue") { builder.text(__value.to_s) }
        end
        @float_value.try do |__value|
          builder.element("floatValue") { builder.text(__value.to_s) }
        end
        @double_value.try do |__value|
          builder.element("doubleValue") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  class XmlTimestampsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "normal", converter: AWS::JSON::EpochSecondsConverter)]
    @normal : ::Time? = nil
    define_field_accessors(normal, ::Time)

    @[::JSON::Field(key: "dateTime", converter: AWS::JSON::DateTimeStringConverter)]
    @date_time : ::Time? = nil
    define_field_accessors(date_time, ::Time)

    @[::JSON::Field(key: "dateTimeOnTarget", converter: AWS::JSON::DateTimeStringConverter)]
    @date_time_on_target : ::Time? = nil
    define_field_accessors(date_time_on_target, ::Time)

    @[::JSON::Field(key: "epochSeconds", converter: AWS::JSON::EpochSecondsConverter)]
    @epoch_seconds : ::Time? = nil
    define_field_accessors(epoch_seconds, ::Time)

    @[::JSON::Field(key: "epochSecondsOnTarget", converter: AWS::JSON::EpochSecondsConverter)]
    @epoch_seconds_on_target : ::Time? = nil
    define_field_accessors(epoch_seconds_on_target, ::Time)

    @[::JSON::Field(key: "httpDate", converter: AWS::JSON::HttpDateStringConverter)]
    @http_date : ::Time? = nil
    define_field_accessors(http_date, ::Time)

    @[::JSON::Field(key: "httpDateOnTarget", converter: AWS::JSON::HttpDateStringConverter)]
    @http_date_on_target : ::Time? = nil
    define_field_accessors(http_date_on_target, ::Time)

    def initialize(
      @normal : ::Time? = nil,
      @date_time : ::Time? = nil,
      @date_time_on_target : ::Time? = nil,
      @epoch_seconds : ::Time? = nil,
      @epoch_seconds_on_target : ::Time? = nil,
      @http_date : ::Time? = nil,
      @http_date_on_target : ::Time? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @normal.try do |__value|
          builder.element("normal") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
        @date_time.try do |__value|
          builder.element("dateTime") { builder.text(AWS::Core::XMLWriter.format_time(__value, "date-time")) }
        end
        @date_time_on_target.try do |__value|
          builder.element("dateTimeOnTarget") { builder.text(AWS::Core::XMLWriter.format_time(__value, "date-time")) }
        end
        @epoch_seconds.try do |__value|
          builder.element("epochSeconds") { builder.text(AWS::Core::XMLWriter.format_time(__value, "epoch-seconds")) }
        end
        @epoch_seconds_on_target.try do |__value|
          builder.element("epochSecondsOnTarget") { builder.text(AWS::Core::XMLWriter.format_time(__value, "epoch-seconds")) }
        end
        @http_date.try do |__value|
          builder.element("httpDate") { builder.text(AWS::Core::XMLWriter.format_time(__value, "http-date")) }
        end
        @http_date_on_target.try do |__value|
          builder.element("httpDateOnTarget") { builder.text(AWS::Core::XMLWriter.format_time(__value, "http-date")) }
        end
      end
    end
  end

  class XmlTimestampsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "normal", converter: AWS::JSON::EpochSecondsConverter)]
    @normal : ::Time? = nil
    define_field_accessors(normal, ::Time)

    @[::JSON::Field(key: "dateTime", converter: AWS::JSON::DateTimeStringConverter)]
    @date_time : ::Time? = nil
    define_field_accessors(date_time, ::Time)

    @[::JSON::Field(key: "dateTimeOnTarget", converter: AWS::JSON::DateTimeStringConverter)]
    @date_time_on_target : ::Time? = nil
    define_field_accessors(date_time_on_target, ::Time)

    @[::JSON::Field(key: "epochSeconds", converter: AWS::JSON::EpochSecondsConverter)]
    @epoch_seconds : ::Time? = nil
    define_field_accessors(epoch_seconds, ::Time)

    @[::JSON::Field(key: "epochSecondsOnTarget", converter: AWS::JSON::EpochSecondsConverter)]
    @epoch_seconds_on_target : ::Time? = nil
    define_field_accessors(epoch_seconds_on_target, ::Time)

    @[::JSON::Field(key: "httpDate", converter: AWS::JSON::HttpDateStringConverter)]
    @http_date : ::Time? = nil
    define_field_accessors(http_date, ::Time)

    @[::JSON::Field(key: "httpDateOnTarget", converter: AWS::JSON::HttpDateStringConverter)]
    @http_date_on_target : ::Time? = nil
    define_field_accessors(http_date_on_target, ::Time)

    def initialize(
      @normal : ::Time? = nil,
      @date_time : ::Time? = nil,
      @date_time_on_target : ::Time? = nil,
      @epoch_seconds : ::Time? = nil,
      @epoch_seconds_on_target : ::Time? = nil,
      @http_date : ::Time? = nil,
      @http_date_on_target : ::Time? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def make_xml_body(root_name : ::String = "XmlTimestampsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @normal.try do |__value|
          builder.element("normal") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
        @date_time.try do |__value|
          builder.element("dateTime") { builder.text(AWS::Core::XMLWriter.format_time(__value, "date-time")) }
        end
        @date_time_on_target.try do |__value|
          builder.element("dateTimeOnTarget") { builder.text(AWS::Core::XMLWriter.format_time(__value, "date-time")) }
        end
        @epoch_seconds.try do |__value|
          builder.element("epochSeconds") { builder.text(AWS::Core::XMLWriter.format_time(__value, "epoch-seconds")) }
        end
        @epoch_seconds_on_target.try do |__value|
          builder.element("epochSecondsOnTarget") { builder.text(AWS::Core::XMLWriter.format_time(__value, "epoch-seconds")) }
        end
        @http_date.try do |__value|
          builder.element("httpDate") { builder.text(AWS::Core::XMLWriter.format_time(__value, "http-date")) }
        end
        @http_date_on_target.try do |__value|
          builder.element("httpDateOnTarget") { builder.text(AWS::Core::XMLWriter.format_time(__value, "http-date")) }
        end
      end
    end
  end

  class XmlTimestampsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "normal", converter: AWS::JSON::EpochSecondsConverter)]
    @normal : ::Time? = nil
    define_field_accessors(normal, ::Time)

    @[::JSON::Field(key: "dateTime", converter: AWS::JSON::DateTimeStringConverter)]
    @date_time : ::Time? = nil
    define_field_accessors(date_time, ::Time)

    @[::JSON::Field(key: "dateTimeOnTarget", converter: AWS::JSON::DateTimeStringConverter)]
    @date_time_on_target : ::Time? = nil
    define_field_accessors(date_time_on_target, ::Time)

    @[::JSON::Field(key: "epochSeconds", converter: AWS::JSON::EpochSecondsConverter)]
    @epoch_seconds : ::Time? = nil
    define_field_accessors(epoch_seconds, ::Time)

    @[::JSON::Field(key: "epochSecondsOnTarget", converter: AWS::JSON::EpochSecondsConverter)]
    @epoch_seconds_on_target : ::Time? = nil
    define_field_accessors(epoch_seconds_on_target, ::Time)

    @[::JSON::Field(key: "httpDate", converter: AWS::JSON::HttpDateStringConverter)]
    @http_date : ::Time? = nil
    define_field_accessors(http_date, ::Time)

    @[::JSON::Field(key: "httpDateOnTarget", converter: AWS::JSON::HttpDateStringConverter)]
    @http_date_on_target : ::Time? = nil
    define_field_accessors(http_date_on_target, ::Time)

    def initialize(
      @normal : ::Time? = nil,
      @date_time : ::Time? = nil,
      @date_time_on_target : ::Time? = nil,
      @epoch_seconds : ::Time? = nil,
      @epoch_seconds_on_target : ::Time? = nil,
      @http_date : ::Time? = nil,
      @http_date_on_target : ::Time? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_normal : ::Time? = nil
      __var_date_time : ::Time? = nil
      __var_date_time_on_target : ::Time? = nil
      __var_epoch_seconds : ::Time? = nil
      __var_epoch_seconds_on_target : ::Time? = nil
      __var_http_date : ::Time? = nil
      __var_http_date_on_target : ::Time? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "normal"               then __var_normal = AWS::Core::XML.read_time(reader)
        when "dateTime"             then __var_date_time = AWS::Core::XML.read_time(reader)
        when "dateTimeOnTarget"     then __var_date_time_on_target = AWS::Core::XML.read_time(reader)
        when "epochSeconds"         then __var_epoch_seconds = AWS::Core::XML.read_epoch_seconds(reader)
        when "epochSecondsOnTarget" then __var_epoch_seconds_on_target = AWS::Core::XML.read_epoch_seconds(reader)
        when "httpDate"             then __var_http_date = AWS::Core::XML.read_http_date(reader)
        when "httpDateOnTarget"     then __var_http_date_on_target = AWS::Core::XML.read_http_date(reader)
        else                             AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_normal,
        __var_date_time,
        __var_date_time_on_target,
        __var_epoch_seconds,
        __var_epoch_seconds_on_target,
        __var_http_date,
        __var_http_date_on_target,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @normal.try do |__value|
          builder.element("normal") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
        @date_time.try do |__value|
          builder.element("dateTime") { builder.text(AWS::Core::XMLWriter.format_time(__value, "date-time")) }
        end
        @date_time_on_target.try do |__value|
          builder.element("dateTimeOnTarget") { builder.text(AWS::Core::XMLWriter.format_time(__value, "date-time")) }
        end
        @epoch_seconds.try do |__value|
          builder.element("epochSeconds") { builder.text(AWS::Core::XMLWriter.format_time(__value, "epoch-seconds")) }
        end
        @epoch_seconds_on_target.try do |__value|
          builder.element("epochSecondsOnTarget") { builder.text(AWS::Core::XMLWriter.format_time(__value, "epoch-seconds")) }
        end
        @http_date.try do |__value|
          builder.element("httpDate") { builder.text(AWS::Core::XMLWriter.format_time(__value, "http-date")) }
        end
        @http_date_on_target.try do |__value|
          builder.element("httpDateOnTarget") { builder.text(AWS::Core::XMLWriter.format_time(__value, "http-date")) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  module XmlUnionShape
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_byte_value, Variants::ByteValue, ::Int8},
        {as_short_value, Variants::ShortValue, ::Int16},
        {as_integer_value, Variants::IntegerValue, ::Int32},
        {as_long_value, Variants::LongValue, ::Int64},
        {as_float_value, Variants::FloatValue, ::Float32},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_union_value, Variants::UnionValue, AWS::RestXmlProtocol::XmlUnionShape::Type},
        {as_struct_value, Variants::StructValue, AWS::RestXmlProtocol::XmlNestedUnionStruct},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_protocol_test_form : ::JSON::Any
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["stringValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["booleanValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class ByteValue
        getter value : ::Int8

        def initialize(@value : ::Int8)
        end

        include Readers
        override_variant_reader(as_byte_value, ::Int8)

        def self.new(pull : ::JSON::PullParser)
          new(::Int8.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["byteValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class ShortValue
        getter value : ::Int16

        def initialize(@value : ::Int16)
        end

        include Readers
        override_variant_reader(as_short_value, ::Int16)

        def self.new(pull : ::JSON::PullParser)
          new(::Int16.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["shortValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class IntegerValue
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_integer_value, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["integerValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class LongValue
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long_value, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["longValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class FloatValue
        getter value : ::Float32

        def initialize(@value : ::Float32)
        end

        include Readers
        override_variant_reader(as_float_value, ::Float32)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float32Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float32Converter.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["floatValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class DoubleValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["doubleValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class UnionValue
        getter value : AWS::RestXmlProtocol::XmlUnionShape::Type

        def initialize(@value : AWS::RestXmlProtocol::XmlUnionShape::Type)
        end

        include Readers
        override_variant_reader(as_union_value, AWS::RestXmlProtocol::XmlUnionShape::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RestXmlProtocol::XmlUnionShape.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::RestXmlProtocol::XmlUnionShape.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["unionValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class StructValue
        getter value : AWS::RestXmlProtocol::XmlNestedUnionStruct

        def initialize(@value : AWS::RestXmlProtocol::XmlNestedUnionStruct)
        end

        include Readers
        override_variant_reader(as_struct_value, AWS::RestXmlProtocol::XmlNestedUnionStruct)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RestXmlProtocol::XmlNestedUnionStruct.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["structValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::BooleanValue | Variants::ByteValue | Variants::ShortValue | Variants::IntegerValue | Variants::LongValue | Variants::FloatValue | Variants::DoubleValue | Variants::UnionValue | Variants::StructValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {boolean_value, BooleanValue, ::Bool},
      {byte_value, ByteValue, ::Int8},
      {short_value, ShortValue, ::Int16},
      {integer_value, IntegerValue, ::Int32},
      {long_value, LongValue, ::Int64},
      {float_value, FloatValue, ::Float32},
      {double_value, DoubleValue, ::Float64},
      {union_value, UnionValue, AWS::RestXmlProtocol::XmlUnionShape::Type},
      {struct_value, StructValue, AWS::RestXmlProtocol::XmlNestedUnionStruct},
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
                 when "stringValue"  then Variants::StringValue.new(pull)
                 when "booleanValue" then Variants::BooleanValue.new(pull)
                 when "byteValue"    then Variants::ByteValue.new(pull)
                 when "shortValue"   then Variants::ShortValue.new(pull)
                 when "integerValue" then Variants::IntegerValue.new(pull)
                 when "longValue"    then Variants::LongValue.new(pull)
                 when "floatValue"   then Variants::FloatValue.new(pull)
                 when "doubleValue"  then Variants::DoubleValue.new(pull)
                 when "unionValue"   then Variants::UnionValue.new(pull)
                 when "structValue"  then Variants::StructValue.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "XmlUnionShape",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "XmlUnionShape",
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
              in Variants::StringValue  then "stringValue"
              in Variants::BooleanValue then "booleanValue"
              in Variants::ByteValue    then "byteValue"
              in Variants::ShortValue   then "shortValue"
              in Variants::IntegerValue then "integerValue"
              in Variants::LongValue    then "longValue"
              in Variants::FloatValue   then "floatValue"
              in Variants::DoubleValue  then "doubleValue"
              in Variants::UnionValue   then "unionValue"
              in Variants::StructValue  then "structValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestXmlProtocol::XmlUnionShape::Unknown"))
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
        pull.read_array { arr << ::AWS::RestXmlProtocol::XmlUnionShape.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RestXmlProtocol::XmlUnionShape.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RestXmlProtocol::XmlUnionShape.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RestXmlProtocol::XmlUnionShape.to_json(__v, json) } }
        end
      end
    end

    def self.to_xml(value : Type, builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil) : Nil
      if extra_attrs && !extra_attrs.empty?
        builder.element(element_name, extra_attrs) { emit_variant_xml(value, builder) }
      else
        builder.element(element_name) { emit_variant_xml(value, builder) }
      end
    end

    private def self.emit_variant_xml(value : Type, builder : ::XML::Builder) : Nil
      case value
      in ::AWS::RestXmlProtocol::XmlUnionShape::Variants::StringValue  then builder.element("stringValue") { builder.text(value.value.to_s) }
      in ::AWS::RestXmlProtocol::XmlUnionShape::Variants::BooleanValue then builder.element("booleanValue") { builder.text((value.value ? "true" : "false")) }
      in ::AWS::RestXmlProtocol::XmlUnionShape::Variants::ByteValue    then builder.element("byteValue") { builder.text(value.value.to_s) }
      in ::AWS::RestXmlProtocol::XmlUnionShape::Variants::ShortValue   then builder.element("shortValue") { builder.text(value.value.to_s) }
      in ::AWS::RestXmlProtocol::XmlUnionShape::Variants::IntegerValue then builder.element("integerValue") { builder.text(value.value.to_s) }
      in ::AWS::RestXmlProtocol::XmlUnionShape::Variants::LongValue    then builder.element("longValue") { builder.text(value.value.to_s) }
      in ::AWS::RestXmlProtocol::XmlUnionShape::Variants::FloatValue   then builder.element("floatValue") { builder.text(value.value.to_s) }
      in ::AWS::RestXmlProtocol::XmlUnionShape::Variants::DoubleValue  then builder.element("doubleValue") { builder.text(value.value.to_s) }
      in ::AWS::RestXmlProtocol::XmlUnionShape::Variants::UnionValue   then AWS::RestXmlProtocol::XmlUnionShape.to_xml(value.value, builder, "unionValue")
      in ::AWS::RestXmlProtocol::XmlUnionShape::Variants::StructValue  then value.value.to_xml(builder, "structValue")
      in Unknown
        # The hook runs before the raise.
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestXmlProtocol::XmlUnionShape::Unknown"))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "XmlUnionShape",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "stringValue"  then value = Variants::StringValue.new(AWS::Core::XML.read_text(reader))
        when "booleanValue" then value = Variants::BooleanValue.new(AWS::Core::XML.read_bool(reader))
        when "byteValue"    then value = Variants::ByteValue.new(AWS::Core::XML.read_i8(reader))
        when "shortValue"   then value = Variants::ShortValue.new(AWS::Core::XML.read_i16(reader))
        when "integerValue" then value = Variants::IntegerValue.new(AWS::Core::XML.read_i32(reader))
        when "longValue"    then value = Variants::LongValue.new(AWS::Core::XML.read_i64(reader))
        when "floatValue"   then value = Variants::FloatValue.new(AWS::Core::XML.read_f32(reader))
        when "doubleValue"  then value = Variants::DoubleValue.new(AWS::Core::XML.read_f64(reader))
        when "unionValue"   then value = Variants::UnionValue.new(AWS::RestXmlProtocol::XmlUnionShape.from_xml(reader))
        when "structValue"  then value = Variants::StructValue.new(AWS::RestXmlProtocol::XmlNestedUnionStruct.from_xml(reader))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "XmlUnionShape",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  class XmlUnionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "unionValue", converter: AWS::RestXmlProtocol::XmlUnionShape)]
    @union_value : AWS::RestXmlProtocol::XmlUnionShape::Type? = nil
    define_field_accessors(union_value, AWS::RestXmlProtocol::XmlUnionShape::Type)

    def initialize(
      @union_value : AWS::RestXmlProtocol::XmlUnionShape::Type? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
      @union_value.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::RestXmlProtocol::XmlUnionShape::Variants::StructValue
            __u1.value.validate!
          end
        end
      end
    end

    def make_xml_body(root_name : ::String = "XmlUnionsRequest") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @union_value.try { |__u| AWS::RestXmlProtocol::XmlUnionShape.to_xml(__u, builder, "unionValue") }
      end
    end
  end

  class XmlUnionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "unionValue", converter: AWS::RestXmlProtocol::XmlUnionShape)]
    @union_value : AWS::RestXmlProtocol::XmlUnionShape::Type? = nil
    define_field_accessors(union_value, AWS::RestXmlProtocol::XmlUnionShape::Type)

    def initialize(
      @union_value : AWS::RestXmlProtocol::XmlUnionShape::Type? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_union_value : AWS::RestXmlProtocol::XmlUnionShape::Type? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "unionValue" then __var_union_value = XmlUnionShape.from_xml(reader)
        else                   AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_union_value,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @union_value.try { |__u| AWS::RestXmlProtocol::XmlUnionShape.to_xml(__u, builder, "unionValue") }
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::FooEnum, FooEnum,
    {Foo, "Foo", ""},
    {Baz, "Baz", ""},
    {Bar, "Bar", ""},
    {One, "1", ""},
    {Zero, "0", ""},
  )

  module FooUnion
    module Readers
      define_variant_readers(
        {as_string, Variants::String_, ::String},
        {as_integer, Variants::Integer, ::Int32},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_protocol_test_form : ::JSON::Any
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      class String_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["string"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class Integer
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_integer, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["integer"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::String_ | Variants::Integer | Unknown

    define_variant_factories(
      {string, String_, ::String},
      {integer, Integer, ::Int32},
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
                 when "string"  then Variants::String_.new(pull)
                 when "integer" then Variants::Integer.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FooUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FooUnion",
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
              in Variants::String_ then "string"
              in Variants::Integer then "integer"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestXmlProtocol::FooUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::RestXmlProtocol::FooUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RestXmlProtocol::FooUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RestXmlProtocol::FooUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RestXmlProtocol::FooUnion.to_json(__v, json) } }
        end
      end
    end

    def self.to_xml(value : Type, builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil) : Nil
      if extra_attrs && !extra_attrs.empty?
        builder.element(element_name, extra_attrs) { emit_variant_xml(value, builder) }
      else
        builder.element(element_name) { emit_variant_xml(value, builder) }
      end
    end

    private def self.emit_variant_xml(value : Type, builder : ::XML::Builder) : Nil
      case value
      in ::AWS::RestXmlProtocol::FooUnion::Variants::String_ then builder.element("string") { builder.text(value.value.to_s) }
      in ::AWS::RestXmlProtocol::FooUnion::Variants::Integer then builder.element("integer") { builder.text(value.value.to_s) }
      in Unknown
        # The hook runs before the raise.
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestXmlProtocol::FooUnion::Unknown"))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    def self.from_xml(reader : ::XML::Reader) : Type
      value : Type? = nil
      AWS::Core::XML.each_child_element(reader) do |__name|
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FooUnion",
            "multiple member elements on the wire (second element: #{__name.inspect})",
          )
        end
        case __name
        when "string"  then value = Variants::String_.new(AWS::Core::XML.read_text(reader))
        when "integer" then value = Variants::Integer.new(AWS::Core::XML.read_i32(reader))
        else
          AWS::Core::XML.skip_element(reader)
          value = Unknown.new
        end
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FooUnion",
          "no member elements on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end
  end

  class GreetingStruct
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "hi")]
    @hi : ::String? = nil
    define_field_accessors(hi, ::String)

    def initialize(
      @hi : ::String? = nil,
    )
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
    end

    def validate! : Nil
    end

    def correct_required_defaults! : Nil
    end

    def make_xml_body(root_name : ::String = "GreetingStruct") : ::String
      ::String.build do |__io|
        __builder = ::XML::Builder.new(__io)
        __builder.start_document("1.0", "UTF-8")
        to_xml(__builder, root_name, top_level: true)
        __builder.end_document
      end
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_hi : ::String? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "hi" then __var_hi = AWS::Core::XML.read_text(reader)
        else           AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_hi,
      )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @hi.try do |__value|
          builder.element("hi") { builder.text(__value.to_s) }
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      body = response.body || ""
      reader = ::XML::Reader.new(body)
      loop do
        break unless reader.read
        break if reader.node_type.element?
      end
      result = from_xml(reader)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::BucketLocationConstraint, BucketLocationConstraint,
    {UsWest2, "us-west-2", ""},
  )

  class CommonPrefix
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "Prefix")]
    @prefix : ::String? = nil
    define_field_accessors(prefix, ::String)

    def initialize(
      @prefix : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @prefix.try do |__value|
          builder.element("Prefix") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class DeleteObjectTaggingOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "VersionId", ignore_serialize: true)]
    @version_id : ::String? = nil
    define_field_accessors(version_id, ::String)

    def initialize(
      @version_id : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class DeleteObjectTaggingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "Bucket", ignore_serialize: true)]
    @bucket : ::String? = nil
    define_field_accessors(bucket, ::String)

    # **Required.**
    @[::JSON::Field(key: "Key", ignore_serialize: true)]
    @key : ::String? = nil
    define_field_accessors(key, ::String)

    @[::JSON::Field(key: "VersionId", ignore_serialize: true)]
    @version_id : ::String? = nil
    define_field_accessors(version_id, ::String)

    @[::JSON::Field(key: "ExpectedBucketOwner", ignore_serialize: true)]
    @expected_bucket_owner : ::String? = nil
    define_field_accessors(expected_bucket_owner, ::String)

    def initialize(
      @bucket : ::String? = nil,
      @key : ::String? = nil,
      @version_id : ::String? = nil,
      @expected_bucket_owner : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::EncodingType, EncodingType,
    {Url, "url", ""},
  )

  class GetBucketLocationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "LocationConstraint", converter: AWS::RestXmlProtocol::Converters::BucketLocationConstraint)]
    @location_constraint : (AWS::RestXmlProtocol::BucketLocationConstraint | ::String)? = nil
    define_field_accessors(location_constraint, (AWS::RestXmlProtocol::BucketLocationConstraint | ::String))

    def initialize(
      @location_constraint : (AWS::RestXmlProtocol::BucketLocationConstraint | ::String)? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @location_constraint.try do |__value|
          builder.element("LocationConstraint") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class GetBucketLocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "Bucket", ignore_serialize: true)]
    @bucket : ::String? = nil
    define_field_accessors(bucket, ::String)

    def initialize(
      @bucket : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class GetObjectOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class GetObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "Bucket", ignore_serialize: true)]
    @bucket : ::String? = nil
    define_field_accessors(bucket, ::String)

    # **Required.**
    @[::JSON::Field(key: "Key", ignore_serialize: true)]
    @key : ::String? = nil
    define_field_accessors(key, ::String)

    def initialize(
      @bucket : ::String? = nil,
      @key : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class ListObjectsV2Output
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "IsTruncated")]
    @is_truncated : ::Bool? = nil
    define_field_accessors(is_truncated, ::Bool)

    @[::JSON::Field(key: "Contents")]
    @contents : ::Array(AWS::RestXmlProtocol::Object)? = nil
    define_field_accessors(contents, ::Array(AWS::RestXmlProtocol::Object))

    @[::JSON::Field(key: "Name")]
    @name : ::String? = nil
    define_field_accessors(name, ::String)

    @[::JSON::Field(key: "Prefix")]
    @prefix : ::String? = nil
    define_field_accessors(prefix, ::String)

    @[::JSON::Field(key: "Delimiter")]
    @delimiter : ::String? = nil
    define_field_accessors(delimiter, ::String)

    @[::JSON::Field(key: "MaxKeys")]
    @max_keys : ::Int32? = nil
    define_field_accessors(max_keys, ::Int32)

    @[::JSON::Field(key: "CommonPrefixes")]
    @common_prefixes : ::Array(AWS::RestXmlProtocol::CommonPrefix)? = nil
    define_field_accessors(common_prefixes, ::Array(AWS::RestXmlProtocol::CommonPrefix))

    @[::JSON::Field(key: "EncodingType", converter: AWS::RestXmlProtocol::Converters::EncodingType)]
    @encoding_type : (AWS::RestXmlProtocol::EncodingType | ::String)? = nil
    define_field_accessors(encoding_type, (AWS::RestXmlProtocol::EncodingType | ::String))

    @[::JSON::Field(key: "KeyCount")]
    @key_count : ::Int32? = nil
    define_field_accessors(key_count, ::Int32)

    @[::JSON::Field(key: "ContinuationToken")]
    @continuation_token : ::String? = nil
    define_field_accessors(continuation_token, ::String)

    @[::JSON::Field(key: "NextContinuationToken")]
    @next_continuation_token : ::String? = nil
    define_field_accessors(next_continuation_token, ::String)

    @[::JSON::Field(key: "StartAfter")]
    @start_after : ::String? = nil
    define_field_accessors(start_after, ::String)

    def initialize(
      @is_truncated : ::Bool? = nil,
      @contents : ::Array(AWS::RestXmlProtocol::Object)? = nil,
      @name : ::String? = nil,
      @prefix : ::String? = nil,
      @delimiter : ::String? = nil,
      @max_keys : ::Int32? = nil,
      @common_prefixes : ::Array(AWS::RestXmlProtocol::CommonPrefix)? = nil,
      @encoding_type : (AWS::RestXmlProtocol::EncodingType | ::String)? = nil,
      @key_count : ::Int32? = nil,
      @continuation_token : ::String? = nil,
      @next_continuation_token : ::String? = nil,
      @start_after : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @is_truncated.try do |__value|
          builder.element("IsTruncated") { builder.text(AWS::Core::XMLWriter.format_bool(__value)) }
        end
        @contents.try &.each do |__item|
          __item.to_xml(builder, "Contents")
        end
        @name.try do |__value|
          builder.element("Name") { builder.text(__value.to_s) }
        end
        @prefix.try do |__value|
          builder.element("Prefix") { builder.text(__value.to_s) }
        end
        @delimiter.try do |__value|
          builder.element("Delimiter") { builder.text(__value.to_s) }
        end
        @max_keys.try do |__value|
          builder.element("MaxKeys") { builder.text(__value.to_s) }
        end
        @common_prefixes.try &.each do |__item|
          __item.to_xml(builder, "CommonPrefixes")
        end
        @encoding_type.try do |__value|
          builder.element("EncodingType") { builder.text(__value.to_s) }
        end
        @key_count.try do |__value|
          builder.element("KeyCount") { builder.text(__value.to_s) }
        end
        @continuation_token.try do |__value|
          builder.element("ContinuationToken") { builder.text(__value.to_s) }
        end
        @next_continuation_token.try do |__value|
          builder.element("NextContinuationToken") { builder.text(__value.to_s) }
        end
        @start_after.try do |__value|
          builder.element("StartAfter") { builder.text(__value.to_s) }
        end
      end
    end
  end

  class ListObjectsV2Request
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "Bucket", ignore_serialize: true)]
    @bucket : ::String? = nil
    define_field_accessors(bucket, ::String)

    @[::JSON::Field(key: "Delimiter", ignore_serialize: true)]
    @delimiter : ::String? = nil
    define_field_accessors(delimiter, ::String)

    @[::JSON::Field(key: "EncodingType", ignore_serialize: true, converter: AWS::RestXmlProtocol::Converters::EncodingType)]
    @encoding_type : (AWS::RestXmlProtocol::EncodingType | ::String)? = nil
    define_field_accessors(encoding_type, (AWS::RestXmlProtocol::EncodingType | ::String))

    @[::JSON::Field(key: "MaxKeys", ignore_serialize: true)]
    @max_keys : ::Int32? = nil
    define_field_accessors(max_keys, ::Int32)

    @[::JSON::Field(key: "Prefix", ignore_serialize: true)]
    @prefix : ::String? = nil
    define_field_accessors(prefix, ::String)

    @[::JSON::Field(key: "ContinuationToken", ignore_serialize: true)]
    @continuation_token : ::String? = nil
    define_field_accessors(continuation_token, ::String)

    @[::JSON::Field(key: "FetchOwner", ignore_serialize: true)]
    @fetch_owner : ::Bool? = nil
    define_field_accessors(fetch_owner, ::Bool)

    @[::JSON::Field(key: "StartAfter", ignore_serialize: true)]
    @start_after : ::String? = nil
    define_field_accessors(start_after, ::String)

    @[::JSON::Field(key: "RequestPayer", ignore_serialize: true, converter: AWS::RestXmlProtocol::Converters::RequestPayer)]
    @request_payer : (AWS::RestXmlProtocol::RequestPayer | ::String)? = nil
    define_field_accessors(request_payer, (AWS::RestXmlProtocol::RequestPayer | ::String))

    @[::JSON::Field(key: "ExpectedBucketOwner", ignore_serialize: true)]
    @expected_bucket_owner : ::String? = nil
    define_field_accessors(expected_bucket_owner, ::String)

    def initialize(
      @bucket : ::String? = nil,
      @delimiter : ::String? = nil,
      @encoding_type : (AWS::RestXmlProtocol::EncodingType | ::String)? = nil,
      @max_keys : ::Int32? = nil,
      @prefix : ::String? = nil,
      @continuation_token : ::String? = nil,
      @fetch_owner : ::Bool? = nil,
      @start_after : ::String? = nil,
      @request_payer : (AWS::RestXmlProtocol::RequestPayer | ::String)? = nil,
      @expected_bucket_owner : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
      end
    end
  end

  class NoSuchBucketPayload
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    def initialize
    end

    def self.from_xml(reader : ::XML::Reader) : self
      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        else AWS::Core::XML.skip_element(reader)
        end
      end

      new(
      )
    end
  end

  class NoSuchBucket < ServiceError
    getter payload : NoSuchBucketPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = NoSuchBucketPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = NoSuchBucketPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = NoSuchBucketPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "NoSuchBucket",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : NoSuchBucketPayload = NoSuchBucketPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  class Object
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "Key")]
    @key : ::String? = nil
    define_field_accessors(key, ::String)

    @[::JSON::Field(key: "LastModified", converter: AWS::JSON::EpochSecondsConverter)]
    @last_modified : ::Time? = nil
    define_field_accessors(last_modified, ::Time)

    @[::JSON::Field(key: "ETag")]
    @e_tag : ::String? = nil
    define_field_accessors(e_tag, ::String)

    @[::JSON::Field(key: "Size")]
    @size : ::Int32? = nil
    define_field_accessors(size, ::Int32)

    @[::JSON::Field(key: "StorageClass", converter: AWS::RestXmlProtocol::Converters::ObjectStorageClass)]
    @storage_class : (AWS::RestXmlProtocol::ObjectStorageClass | ::String)? = nil
    define_field_accessors(storage_class, (AWS::RestXmlProtocol::ObjectStorageClass | ::String))

    @[::JSON::Field(key: "Owner")]
    @owner : AWS::RestXmlProtocol::Owner? = nil
    define_field_accessors(owner, AWS::RestXmlProtocol::Owner)

    def initialize(
      @key : ::String? = nil,
      @last_modified : ::Time? = nil,
      @e_tag : ::String? = nil,
      @size : ::Int32? = nil,
      @storage_class : (AWS::RestXmlProtocol::ObjectStorageClass | ::String)? = nil,
      @owner : AWS::RestXmlProtocol::Owner? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @key.try do |__value|
          builder.element("Key") { builder.text(__value.to_s) }
        end
        @last_modified.try do |__value|
          builder.element("LastModified") { builder.text(AWS::Core::XMLWriter.format_time(__value, nil)) }
        end
        @e_tag.try do |__value|
          builder.element("ETag") { builder.text(__value.to_s) }
        end
        @size.try do |__value|
          builder.element("Size") { builder.text(__value.to_s) }
        end
        @storage_class.try do |__value|
          builder.element("StorageClass") { builder.text(__value.to_s) }
        end
        @owner.try(&.to_xml(builder, "Owner"))
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::ObjectStorageClass, ObjectStorageClass,
    {Standard, "STANDARD", ""},
    {ReducedRedundancy, "REDUCED_REDUNDANCY", ""},
    {Glacier, "GLACIER", ""},
    {StandardIa, "STANDARD_IA", ""},
    {OnezoneIa, "ONEZONE_IA", ""},
    {IntelligentTiering, "INTELLIGENT_TIERING", ""},
    {DeepArchive, "DEEP_ARCHIVE", ""},
    {Outposts, "OUTPOSTS", ""},
  )

  class Owner
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "DisplayName")]
    @display_name : ::String? = nil
    define_field_accessors(display_name, ::String)

    @[::JSON::Field(key: "ID")]
    @id : ::String? = nil
    define_field_accessors(id, ::String)

    def initialize(
      @display_name : ::String? = nil,
      @id : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @display_name.try do |__value|
          builder.element("DisplayName") { builder.text(__value.to_s) }
        end
        @id.try do |__value|
          builder.element("ID") { builder.text(__value.to_s) }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RestXmlProtocol::RequestPayer, RequestPayer,
    {Requester, "requester", ""},
  )

  class ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # A summary of the validation failure.
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    # A list of specific failures encountered while validating the input. A
    # member can appear in this list more than once if it failed to satisfy
    # multiple constraints.
    @[::JSON::Field(key: "fieldList")]
    @field_list : ::Array(AWS::RestXmlProtocol::ValidationExceptionField)? = nil
    define_field_accessors(field_list, ::Array(AWS::RestXmlProtocol::ValidationExceptionField))

    def initialize(
      @message : ::String? = nil,
      @field_list : ::Array(AWS::RestXmlProtocol::ValidationExceptionField)? = nil,
    )
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_message : ::String? = nil
      __var_field_list : ::Array(AWS::RestXmlProtocol::ValidationExceptionField)? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "message"   then __var_message = AWS::Core::XML.read_text(reader)
        when "fieldList" then __var_field_list = (([] of ValidationExceptionField).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << ValidationExceptionField.from_xml(reader) } })
        else                  AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        message: __var_message,
        field_list: __var_field_list,
      )
    end
  end

  # A standard error for input validation failures. This should be thrown by
  # services when a member of the input structure falls outside of the
  # modeled or documented constraints.
  class ValidationException < ServiceError
    getter payload : ValidationExceptionPayload

    def self.from_response(response : ::HTTP::Client::Response, body : ::String) : self
      payload = ValidationExceptionPayload.new
      unless body.empty?
        begin
          reader = ::XML::Reader.new(body)
          loop do
            break unless reader.read
            next unless reader.node_type.element?
            case AWS::Core::XML.local_name(reader)
            when "ErrorResponse"
              AWS::Core::XML.each_child_element(reader) do |__name|
                case __name
                when "Error" then payload = ValidationExceptionPayload.from_xml(reader)
                else              AWS::Core::XML.skip_element(reader)
                end
              end
              break
            when "Error"
              payload = ValidationExceptionPayload.from_xml(reader)
              break
            else AWS::Core::XML.skip_element(reader)
            end
          end
        rescue ::XML::Error
        end
      end
      new(payload,
        message: AWS::Core::RestXmlErrorDispatch.message_from(body),
        aws_error_code: AWS::Core::RestXmlErrorDispatch.code_from(body) || "ValidationException",
        aws_request_id: response.headers["x-amz-request-id"]? || AWS::Core::RestXmlErrorDispatch.request_id_from(body),
        aws_extended_request_id: response.headers["x-amz-id-2"]?,
        http_status_code: response.status_code,
        raw_body: body,
      )
    end

    def initialize(@payload : ValidationExceptionPayload = ValidationExceptionPayload.new,
                   *,
                   message : ::String? = nil,
                   aws_error_code : ::String? = nil,
                   aws_error_type : ::String? = nil,
                   aws_request_id : ::String? = nil,
                   aws_extended_request_id : ::String? = nil,
                   http_status_code : ::Int32? = nil,
                   raw_body : ::String? = nil)
      super(@payload.message || message,
        aws_error_code: aws_error_code,
        aws_error_type: aws_error_type,
        aws_request_id: aws_request_id,
        aws_extended_request_id: aws_extended_request_id,
        http_status_code: http_status_code,
        raw_body: raw_body,
      )
    end
  end

  # Describes one specific validation failure for an input member.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # A JSONPointer expression to the structure member whose value failed to
    # satisfy the modeled constraints.
    @[::JSON::Field(key: "path")]
    @path : ::String? = nil
    define_field_accessors(path, ::String)

    # **Required.**
    # A detailed description of the validation failure.
    @[::JSON::Field(key: "message")]
    @message : ::String? = nil
    define_field_accessors(message, ::String)

    def initialize(
      @path : ::String? = nil,
      @message : ::String? = nil,
    )
    end

    def to_xml(builder : ::XML::Builder, element_name : ::String, extra_attrs : ::Hash(::String, ::String)? = nil, *, top_level : ::Bool = false) : Nil
      __attrs = {} of ::String => ::String
      extra_attrs.try &.each { |__k, __v| __attrs[__k] = __v }
      builder.element(element_name, __attrs) do
        @path.try do |__value|
          builder.element("path") { builder.text(__value.to_s) }
        end
        @message.try do |__value|
          builder.element("message") { builder.text(__value.to_s) }
        end
      end
    end
  end
end
