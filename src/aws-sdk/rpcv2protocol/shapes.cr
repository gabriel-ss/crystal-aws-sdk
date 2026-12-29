require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::RpcV2Protocol
  # The possible delimiters for an ARN resource segment.
  ::AWS::Core.define_aws_enum(::AWS::RpcV2Protocol::ResourceDelimiter, ResourceDelimiter,
    {ForwardSlash, "/", "The `/` character."},
    {Colon, ":", "The `:` character."},
  )

  # Structure representing the configuration of resource specific tagging
  # APIs
  class TaggableApiConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The `tagApi` property is a string value that references a non-instance
    # or create operation that creates or updates tags on the resource.
    member tag_api : ::String, "tagApi", required: true

    # **Required.**
    # The `untagApi` property is a string value that references a
    # non-instance operation that removes tags on the resource.
    member untag_api : ::String, "untagApi", required: true

    # **Required.**
    # The `listTagsApi` property is a string value that references a non-
    # instance operation which gets the current tags on the resource.
    member list_tags_api : ::String, "listTagsApi", required: true

    define_shape_methods
  end

  # Specifies an ARN template for the resource.
  class Arn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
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
    member template : ::String, "template", required: true

    # Set to true to indicate that the ARN template contains a fully-formed
    # ARN that does not need to be merged with the service. This type of ARN
    # MUST be used when the identifier of a resource is an ARN or is based
    # on the ARN identifier of a parent resource.
    member absolute : ::Bool, "absolute"

    # Set to true to specify that the ARN does not contain a region. If not
    # set, or if set to false, the resolved ARN will contain a placeholder
    # for the region. This can only be set to true if `absolute` is not set
    # or is false.
    member no_region : ::Bool, "noRegion"

    # Set to true to specify that the ARN does not contain an account ID. If
    # not set, or if set to false, the resolved ARN will contain a
    # placeholder for the customer account ID. This can only be set to true
    # if absolute is not set or is false.
    member no_account : ::Bool, "noAccount"

    # Defines which character is used to delimit sections of the resource
    # segment of an ARN. This can only be set if absolute is set to true.
    member resource_delimiter : (AWS::RpcV2Protocol::ResourceDelimiter | ::String), "resourceDelimiter", converter: AWS::RpcV2Protocol::Converters::ResourceDelimiter

    # Set to true to indicate that an ARN may be reused for different
    # instances of a resource.
    member reusable : ::Bool, "reusable"

    define_shape_methods
  end

  # Marks a string as containing an ARN.
  class ArnReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # The AWS CloudFormation resource type contained in the ARN.
    member type_ : ::String, "type"

    # An absolute shape ID that references the Smithy resource type
    # contained in the ARN (e.g., `com.foo#SomeResource`). The targeted
    # resource is not required to be found in the model, allowing for
    # external shapes to be referenced without needing to take on an
    # additional dependency. If the shape is found in the model, it MUST
    # target a resource shape, and the resource MUST be found within the
    # closure of the referenced service shape.
    member resource : ::String, "resource"

    # The Smithy service absolute shape ID that is referenced by the ARN.
    # The targeted service is not required to be found in the model,
    # allowing for external shapes to be referenced without needing to take
    # on an additional dependency.
    member service : ::String, "service"

    define_shape_methods
  end

  # Indicates that the streaming blob supports aws-chunked content encoding.
  #
  # When present, SDKs MUST aws-chunk encode the underlying data stream.
  # aws-chunked encoding is a series of data blocks followed by a final
  # block that contains metadata about the content transferred (e.g.,
  # checksums).
  class AwsChunked
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # Indicates that the target operation should use the client's endpoint
  # discovery logic.
  class ClientDiscoveredEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # This field denotes whether or not this operation requires the use of a
    # specific endpoint. If this field is false, the standard regional
    # endpoint for a service can handle this request. The client will start
    # sending requests to the standard regional endpoint while working to
    # discover a more specific endpoint.
    member required : ::Bool, "required", required: true

    define_shape_methods
  end

  # Configures endpoint discovery for the service.
  class ClientEndpointDiscovery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # Indicates the operation that clients should use to discover endpoints
    # for the service.
    member operation : ::String, "operation", required: true

    # Indicates the error that tells clients that the endpoint they are
    # using is no longer valid. This error MUST be bound to any operation
    # bound to the service which is marked with the
    # aws.api#clientDiscoveredEndpoint trait.
    member error : ::String, "error"

    define_shape_methods
  end

  # Indicates members of the operation input which should be use to discover
  # endpoints.
  class ClientEndpointDiscoveryId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # Defines a service, resource, or operation as operating on the control
  # plane.
  class ControlPlane
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # Designates the target as containing data of a known classification
  # level.
  ::AWS::Core.define_aws_enum(::AWS::RpcV2Protocol::Data, Data,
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
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # An AWS service is defined using the `aws.api#service` trait. This trait
  # provides information about the service like the name used to generate
  # AWS SDK client classes and the namespace used in ARNs.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The `sdkId` property is a required string value that specifies the AWS
    # SDK service ID (e.g., "API Gateway"). This value is used for
    # generating client names in SDKs and for linking between services.
    member sdk_id : ::String, "sdkId", required: true

    # The `arnNamespace` property is a string value that defines the ARN
    # service namespace of the service (e.g., "apigateway"). This value is
    # used in ARNs assigned to resources in the service. If not set, this
    # value defaults to the lowercase name of the service shape.
    member arn_namespace : ::String, "arnNamespace"

    # The `cloudFormationName` property is a string value that specifies the
    # AWS CloudFormation service name (e.g., `ApiGateway`). When not set,
    # this value defaults to the name of the service shape. This value is
    # part of the CloudFormation resource type name that is automatically
    # assigned to resources in the service (e.g., `AWS::::resourceName`).
    member cloud_formation_name : ::String, "cloudFormationName"

    # The `cloudTrailEventSource` property is a string value that defines
    # the AWS customer-facing eventSource property contained in CloudTrail
    # event records emitted by the service. If not specified, this value
    # defaults to the `arnNamespace` plus `.amazonaws.com`.
    member cloud_trail_event_source : ::String, "cloudTrailEventSource"

    # The `docId` property is a string value that defines the identifier
    # used to implement linking between service and SDK documentation for
    # AWS services. If not specified, this value defaults to the `sdkId` in
    # lower case plus the service `version` property, separated by dashes.
    member doc_id : ::String, "docId"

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
    member endpoint_prefix : ::String, "endpointPrefix"

    # The `cloudWatchNamespace` property is a string value that defines the
    # AWS customer-facing namespace of most metrics emitted by the service.
    member cloud_watch_namespace : ::String, "cloudWatchNamespace"

    define_shape_methods
  end

  # Annotates a service as having tagging on 1 or more resources and
  # associated APIs to perform CRUD operations on those tags
  class TagEnabled
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # The `disableDefaultOperations` property is a boolean value that
    # specifies if the service does not have the standard tag operations
    # supporting all resources on the service. Default value is `false`
    member disable_default_operations : ::Bool, "disableDefaultOperations"

    define_shape_methods
  end

  # Indicates a resource supports CRUD operations for tags. Either through
  # resource lifecycle or instance operations or tagging operations on the
  # service.
  class Taggable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # The `property` property is a string value that identifies which
    # resource property represents tags for the resource.
    member property : ::String, "property"

    # Specifies configuration for resource specific tagging APIs if the
    # resource has them.
    member api_config : AWS::RpcV2Protocol::TaggableApiConfig, "apiConfig"

    # Flag indicating if the resource is not able to carry AWS system level.
    # Used by service principals. Default value is `false`
    member disable_system_tags : ::Bool, "disableSystemTags"

    define_shape_methods
  end

  # Configures an Amazon Cognito User Pools auth scheme.
  class CognitoUserPools
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # A list of the Amazon Cognito user pool ARNs. Each element is of this
    # format:
    # `arn:aws:cognito-idp:{region}:{account_id}:userpool/{user_pool_id}`.
    member provider_arns : ::Array(::String), "providerArns", required: true

    define_shape_methods
  end

  # [Signature Version
  # 4](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html)
  # is the process to add authentication information to AWS requests sent by
  # HTTP. For security, most requests to AWS must be signed with an access
  # key, which consists of an access key ID and secret access key. These two
  # keys are commonly referred to as your security credentials.
  class Sigv4
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The signature version 4 service signing name to use in the credential
    # scope when signing requests. This value SHOULD match the
    # `arnNamespace` property of the `aws.api#service` trait if present and
    # the `name` property of the `aws.api#sigv4a` trait if present.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Signature Version 4 Asymmetric (SigV4A), an extension of Signature
  # Version 4 (SigV4), is the process to add authentication information to
  # AWS requests sent by HTTP. SigV4A is nearly identical to SigV4, but also
  # uses public-private keys and asymmetric cryptographic signatures for
  # every request. Most notably, SigV4A supports signatures for multi-region
  # API requests.
  class Sigv4a
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The signature version 4a service signing name to use in the credential
    # scope when signing requests. This value SHOULD match the
    # `arnNamespace` property of the `aws.api#service` trait if present and
    # the `name` property of the `aws.api#sigv4` trait.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Indicates that the request payload of a signed request is not to be used
  # as part of the signature.
  class UnsignedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # A summary of the validation failure.
    member message : ::String, "message"

    # A list of specific failures encountered while validating the input. A
    # member can appear in this list more than once if it failed to satisfy
    # multiple constraints.
    member field_list : ::Array(AWS::RpcV2Protocol::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # A standard error for input validation failures. This should be thrown by
  # services when a member of the input structure falls outside of the
  # modeled or documented constraints.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # Describes one specific validation failure for an input member.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # A JSONPointer expression to the structure member whose value failed to
    # satisfy the modeled constraints.
    member path : ::String, "path", required: true

    # **Required.**
    # A detailed description of the validation failure.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # An RPC-based protocol that serializes CBOR payloads.
  class Rpcv2Cbor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # Priority ordered list of supported HTTP protocol versions.
    member http : ::Array(::String), "http"

    # Priority ordered list of supported HTTP protocol versions that are
    # required when using event streams.
    member event_stream_http : ::Array(::String), "eventStreamHttp"

    define_shape_methods
  end

  # An RPC-based protocol that serializes JSON payloads.
  class Rpcv2Json
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    # Priority ordered list of supported HTTP protocol versions.
    member http : ::Array(::String), "http"

    # Priority ordered list of supported HTTP protocol versions that are
    # required when using event streams.
    member event_stream_http : ::Array(::String), "eventStreamHttp"

    define_shape_methods
  end

  class ClientOptionalDefaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member member : ::Int32, "member"

    define_shape_methods
  end

  struct ComplexErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member top_level : ::String, "TopLevel"

    member nested : AWS::RpcV2Protocol::ComplexNestedErrorData, "Nested"

    define_shape_methods
  end

  # This error is thrown when a request is invalid.
  class ComplexError < ServiceError
    cbor_error ComplexErrorPayload
  end

  class ComplexNestedErrorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "Foo"

    define_shape_methods
  end

  class Defaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member default_string : ::String, "defaultString", default: "hi"

    member default_boolean : ::Bool, "defaultBoolean", default: true

    member default_list : ::Array(::String), "defaultList", default: ::Array(::String).new

    member default_timestamp : ::Time, "defaultTimestamp", default: ::Time.unix(0), converter: AWS::JSON::EpochSecondsConverter

    member default_blob : ::Bytes, "defaultBlob", default: ::Bytes[97, 98, 99], converter: AWS::JSON::Base64Converter

    member default_byte : ::Int8, "defaultByte", default: 1_i8

    member default_short : ::Int16, "defaultShort", default: 1_i16

    member default_integer : ::Int32, "defaultInteger", default: 10

    member default_long : ::Int64, "defaultLong", default: 100_i64

    member default_float : ::Float32, "defaultFloat", default: 1.0_f32, converter: AWS::JSON::Float32Converter

    member default_double : ::Float64, "defaultDouble", default: 1.0, converter: AWS::JSON::Float64Converter

    member default_map : ::Hash(::String, ::String), "defaultMap", default: ::Hash(::String, ::String).new

    member default_enum : (AWS::RpcV2Protocol::TestEnum | ::String), "defaultEnum", default: AWS::RpcV2Protocol::TestEnum::Foo, converter: AWS::RpcV2Protocol::Converters::TestEnum

    member default_int_enum : ::Int32, "defaultIntEnum", default: 1

    member empty_string : ::String, "emptyString", default: ""

    member false_boolean : ::Bool, "falseBoolean", default: false

    member empty_blob : ::Bytes, "emptyBlob", default: ::Bytes.empty, converter: AWS::JSON::Base64Converter

    member zero_byte : ::Int8, "zeroByte", default: 0_i8

    member zero_short : ::Int16, "zeroShort", default: 0_i16

    member zero_integer : ::Int32, "zeroInteger", default: 0

    member zero_long : ::Int64, "zeroLong", default: 0_i64

    member zero_float : ::Float32, "zeroFloat", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    member zero_double : ::Float64, "zeroDouble", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class DefaultsMixin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member default_string : ::String, "defaultString", default: "hi"

    member default_boolean : ::Bool, "defaultBoolean", default: true

    member default_list : ::Array(::String), "defaultList", default: ::Array(::String).new

    member default_timestamp : ::Time, "defaultTimestamp", default: ::Time.unix(0), converter: AWS::JSON::EpochSecondsConverter

    member default_blob : ::Bytes, "defaultBlob", default: ::Bytes[97, 98, 99], converter: AWS::JSON::Base64Converter

    member default_byte : ::Int8, "defaultByte", default: 1_i8

    member default_short : ::Int16, "defaultShort", default: 1_i16

    member default_integer : ::Int32, "defaultInteger", default: 10

    member default_long : ::Int64, "defaultLong", default: 100_i64

    member default_float : ::Float32, "defaultFloat", default: 1.0_f32, converter: AWS::JSON::Float32Converter

    member default_double : ::Float64, "defaultDouble", default: 1.0, converter: AWS::JSON::Float64Converter

    member default_map : ::Hash(::String, ::String), "defaultMap", default: ::Hash(::String, ::String).new

    member default_enum : (AWS::RpcV2Protocol::TestEnum | ::String), "defaultEnum", default: AWS::RpcV2Protocol::TestEnum::Foo, converter: AWS::RpcV2Protocol::Converters::TestEnum

    member default_int_enum : ::Int32, "defaultIntEnum", default: 1

    member empty_string : ::String, "emptyString", default: ""

    member false_boolean : ::Bool, "falseBoolean", default: false

    member empty_blob : ::Bytes, "emptyBlob", default: ::Bytes.empty, converter: AWS::JSON::Base64Converter

    member zero_byte : ::Int8, "zeroByte", default: 0_i8

    member zero_short : ::Int16, "zeroShort", default: 0_i16

    member zero_integer : ::Int32, "zeroInteger", default: 0

    member zero_long : ::Int64, "zeroLong", default: 0_i64

    member zero_float : ::Float32, "zeroFloat", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    member zero_double : ::Float64, "zeroDouble", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class EmptyStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class Float16Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class FractionalSecondsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member datetime : ::Time, "datetime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GreetingWithErrorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member greeting : ::String, "greeting"

    define_shape_methods
  end

  struct InvalidGreetingPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member message : ::String, "Message"

    define_shape_methods
  end

  # This error is thrown when an invalid greeting value is provided.
  class InvalidGreeting < ServiceError
    cbor_error InvalidGreetingPayload, message: message
  end

  class OperationWithDefaultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member defaults : AWS::RpcV2Protocol::Defaults, "defaults"

    member client_optional_defaults : AWS::RpcV2Protocol::ClientOptionalDefaults, "clientOptionalDefaults"

    member top_level_default : ::String, "topLevelDefault"

    member other_top_level_default : ::Int32, "otherTopLevelDefault"

    define_shape_methods
  end

  class OperationWithDefaultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member default_string : ::String, "defaultString", default: "hi"

    member default_boolean : ::Bool, "defaultBoolean", default: true

    member default_list : ::Array(::String), "defaultList", default: ::Array(::String).new

    member default_timestamp : ::Time, "defaultTimestamp", default: ::Time.unix(0), converter: AWS::JSON::EpochSecondsConverter

    member default_blob : ::Bytes, "defaultBlob", default: ::Bytes[97, 98, 99], converter: AWS::JSON::Base64Converter

    member default_byte : ::Int8, "defaultByte", default: 1_i8

    member default_short : ::Int16, "defaultShort", default: 1_i16

    member default_integer : ::Int32, "defaultInteger", default: 10

    member default_long : ::Int64, "defaultLong", default: 100_i64

    member default_float : ::Float32, "defaultFloat", default: 1.0_f32, converter: AWS::JSON::Float32Converter

    member default_double : ::Float64, "defaultDouble", default: 1.0, converter: AWS::JSON::Float64Converter

    member default_map : ::Hash(::String, ::String), "defaultMap", default: ::Hash(::String, ::String).new

    member default_enum : (AWS::RpcV2Protocol::TestEnum | ::String), "defaultEnum", default: AWS::RpcV2Protocol::TestEnum::Foo, converter: AWS::RpcV2Protocol::Converters::TestEnum

    member default_int_enum : ::Int32, "defaultIntEnum", default: 1

    member empty_string : ::String, "emptyString", default: ""

    member false_boolean : ::Bool, "falseBoolean", default: false

    member empty_blob : ::Bytes, "emptyBlob", default: ::Bytes.empty, converter: AWS::JSON::Base64Converter

    member zero_byte : ::Int8, "zeroByte", default: 0_i8

    member zero_short : ::Int16, "zeroShort", default: 0_i16

    member zero_integer : ::Int32, "zeroInteger", default: 0

    member zero_long : ::Int64, "zeroLong", default: 0_i64

    member zero_float : ::Float32, "zeroFloat", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    member zero_double : ::Float64, "zeroDouble", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class RecursiveShapesInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member nested : AWS::RpcV2Protocol::RecursiveShapesInputOutputNested1, "nested"

    define_shape_methods
  end

  class RecursiveShapesInputOutputNested1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "foo"

    member nested : AWS::RpcV2Protocol::RecursiveShapesInputOutputNested2, "nested"

    define_shape_methods
  end

  class RecursiveShapesInputOutputNested2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member bar : ::String, "bar"

    member recursive_member : AWS::RpcV2Protocol::RecursiveShapesInputOutputNested1, "recursiveMember"

    define_shape_methods
  end

  class RpcV2CborDenseMapsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member dense_struct_map : ::Hash(::String, AWS::RpcV2Protocol::GreetingStruct), "denseStructMap"

    member dense_number_map : ::Hash(::String, ::Int32), "denseNumberMap"

    member dense_boolean_map : ::Hash(::String, ::Bool), "denseBooleanMap"

    member dense_string_map : ::Hash(::String, ::String), "denseStringMap"

    member dense_set_map : ::Hash(::String, ::Array(::String)), "denseSetMap"

    define_shape_methods
  end

  class RpcV2CborListInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member string_list : ::Array(::String), "stringList"

    member string_set : ::Array(::String), "stringSet"

    member integer_list : ::Array(::Int32), "integerList"

    member boolean_list : ::Array(::Bool), "booleanList"

    member timestamp_list : ::Array(::Time), "timestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter)

    member enum_list : ::Array((AWS::RpcV2Protocol::FooEnum | ::String)), "enumList", converter: ::JSON::ArrayConverter(AWS::RpcV2Protocol::Converters::FooEnum)

    member int_enum_list : ::Array(::Int32), "intEnumList"

    member nested_string_list : ::Array(::Array(::String)), "nestedStringList"

    member structure_list : ::Array(AWS::RpcV2Protocol::StructureListMember), "structureList"

    member blob_list : ::Array(::Bytes), "blobList", converter: ::JSON::ArrayConverter(AWS::JSON::Base64Converter)

    define_shape_methods
  end

  class RpcV2CborSparseMapsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member sparse_struct_map : ::Hash(::String, AWS::RpcV2Protocol::GreetingStruct?), "sparseStructMap"

    member sparse_number_map : ::Hash(::String, ::Int32?), "sparseNumberMap"

    member sparse_boolean_map : ::Hash(::String, ::Bool?), "sparseBooleanMap"

    member sparse_string_map : ::Hash(::String, ::String?), "sparseStringMap"

    member sparse_set_map : ::Hash(::String, ::Array(::String)?), "sparseSetMap"

    define_shape_methods
  end

  class SimpleScalarStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member true_boolean_value : ::Bool, "trueBooleanValue"

    member false_boolean_value : ::Bool, "falseBooleanValue"

    member byte_value : ::Int8, "byteValue"

    member double_value : ::Float64, "doubleValue", converter: AWS::JSON::Float64Converter

    member float_value : ::Float32, "floatValue", converter: AWS::JSON::Float32Converter

    member integer_value : ::Int32, "integerValue"

    member long_value : ::Int64, "longValue"

    member short_value : ::Int16, "shortValue"

    member string_value : ::String, "stringValue"

    member blob_value : ::Bytes, "blobValue", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  class SimpleStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member value : ::String, "value"

    define_shape_methods
  end

  class SparseNullsOperationInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member sparse_string_list : ::Array(::String?), "sparseStringList"

    member sparse_string_map : ::Hash(::String, ::String?), "sparseStringMap"

    define_shape_methods
  end

  class StructureListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member a : ::String, "a"

    member b : ::String, "b"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RpcV2Protocol::TestEnum, TestEnum,
    {Foo, "FOO", ""},
    {Bar, "BAR", ""},
    {Baz, "BAZ", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RpcV2Protocol::FooEnum, FooEnum,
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

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end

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

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("string")
          ::AWS::Core::CBOR.write_value(encoder, value)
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

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("integer")
          ::AWS::Core::CBOR.write_value(encoder, value)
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RpcV2Protocol::FooUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::RpcV2Protocol::FooUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RpcV2Protocol::FooUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RpcV2Protocol::FooUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RpcV2Protocol::FooUnion.to_json(__v, json) } }
        end
      end
    end

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "string"  then Variants::String_.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "integer" then Variants::Integer.new(::AWS::Core::CBOR.read_value(decoder, ::Int32))
                 else                (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("FooUnion", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("FooUnion", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  class GreetingStruct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding
    include ::AWS::Core::ProtocolTestForm

    member hi : ::String, "hi"

    define_shape_methods
  end
end
