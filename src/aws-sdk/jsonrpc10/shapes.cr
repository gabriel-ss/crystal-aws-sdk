require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::JSONRPC10
  # The possible delimiters for an ARN resource segment.
  ::AWS::Core.define_aws_enum(::AWS::JSONRPC10::ResourceDelimiter, ResourceDelimiter,
    {ForwardSlash, "/", "The `/` character."},
    {Colon, ":", "The `:` character."},
  )

  # Structure representing the configuration of resource specific tagging
  # APIs
  class TaggableApiConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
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
    member resource_delimiter : (AWS::JSONRPC10::ResourceDelimiter | ::String), "resourceDelimiter", converter: AWS::JSONRPC10::Converters::ResourceDelimiter

    # Set to true to indicate that an ARN may be reused for different
    # instances of a resource.
    member reusable : ::Bool, "reusable"

    define_shape_methods
  end

  # Marks a string as containing an ARN.
  class ArnReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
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
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # Indicates that the target operation should use the client's endpoint
  # discovery logic.
  class ClientDiscoveredEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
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
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # Defines a service, resource, or operation as operating on the control
  # plane.
  class ControlPlane
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # Designates the target as containing data of a known classification
  # level.
  ::AWS::Core.define_aws_enum(::AWS::JSONRPC10::Data, Data,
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
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # An AWS service is defined using the `aws.api#service` trait. This trait
  # provides information about the service like the name used to generate
  # AWS SDK client classes and the namespace used in ARNs.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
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
    include ::AWS::Core::ProtocolTestForm

    # The `property` property is a string value that identifies which
    # resource property represents tags for the resource.
    member property : ::String, "property"

    # Specifies configuration for resource specific tagging APIs if the
    # resource has them.
    member api_config : AWS::JSONRPC10::TaggableApiConfig, "apiConfig"

    # Flag indicating if the resource is not able to carry AWS system level.
    # Used by service principals. Default value is `false`
    member disable_system_tags : ::Bool, "disableSystemTags"

    define_shape_methods
  end

  # Configures an Amazon Cognito User Pools auth scheme.
  class CognitoUserPools
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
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
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # Indicates the response body from S3 is not wrapped in the
  # aws-restxml-protocol operation-level XML node. Intended to only be used
  # by AWS S3.
  class S3UnwrappedXmlOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::JSONRPC10::ChecksumAlgorithm, ChecksumAlgorithm,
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
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # The priority ordered list of supported HTTP protocol versions.
    member http : ::Array(::String), "http"

    # The priority ordered list of supported HTTP protocol versions that are
    # required when using event streams with the service. If not set, this
    # value defaults to the value of the `http` member. Any entry in
    # `eventStreamHttp` MUST also appear in `http`.
    member event_stream_http : ::Array(::String), "eventStreamHttp"

    define_shape_methods
  end

  # An RPC-based protocol that sends JSON payloads. This protocol does not
  # use HTTP binding traits.
  class AwsJson1_0
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # The priority ordered list of supported HTTP protocol versions.
    member http : ::Array(::String), "http"

    # The priority ordered list of supported HTTP protocol versions that are
    # required when using event streams with the service. If not set, this
    # value defaults to the value of the `http` member. Any entry in
    # `eventStreamHttp` MUST also appear in `http`.
    member event_stream_http : ::Array(::String), "eventStreamHttp"

    define_shape_methods
  end

  # An RPC-based protocol that sends JSON payloads. This protocol does not
  # use HTTP binding traits.
  class AwsJson1_1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # The priority ordered list of supported HTTP protocol versions.
    member http : ::Array(::String), "http"

    # The priority ordered list of supported HTTP protocol versions that are
    # required when using event streams with the service. If not set, this
    # value defaults to the value of the `http` member. Any entry in
    # `eventStreamHttp` MUST also appear in `http`.
    member event_stream_http : ::Array(::String), "eventStreamHttp"

    define_shape_methods
  end

  # **Deprecated.**
  #
  # An RPC-based protocol that sends 'POST' requests in the body as
  # `x-www-form-urlencoded` strings and responses in XML documents. This
  # protocol does not use HTTP binding traits.
  class AwsQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # Enable backward compatibility when migrating from awsQuery to the
  # awsJson protocol or Smithy RPC v2 CBOR.
  class AwsQueryCompatible
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # Provides the value in the 'Code' distinguishing field and HTTP response
  # code for an operation error.
  class AwsQueryError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # The value used to distinguish this error shape during serialization.
    member code : ::String, "code", required: true

    # **Required.**
    # The HTTP response code used on a response containing this error shape.
    member http_response_code : ::Int32, "httpResponseCode", required: true

    define_shape_methods
  end

  # **Deprecated.**
  #
  # An RPC-based protocol that sends 'POST' requests in the body as Amazon
  # EC2 formatted `x-www-form-urlencoded` strings and responses in XML
  # documents. This protocol does not use HTTP binding traits.
  class Ec2Query
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # Indicates that an operation supports checksum validation.
  class HttpChecksum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # Defines a top-level operation input member that is used to configure
    # request checksum behavior.
    member request_algorithm_member : ::String, "requestAlgorithmMember"

    # Indicates an operation requires a checksum in its HTTP request.
    member request_checksum_required : ::Bool, "requestChecksumRequired"

    # Defines a top-level operation input member used to opt-in to response
    # checksum validation.
    member request_validation_mode_member : ::String, "requestValidationModeMember"

    # Defines the checksum algorithms clients should look for when
    # performing HTTP response checksum validation.
    member response_algorithms : ::Array((AWS::JSONRPC10::ChecksumAlgorithm | ::String)), "responseAlgorithms", converter: ::JSON::ArrayConverter(AWS::JSONRPC10::Converters::ChecksumAlgorithm)

    define_shape_methods
  end

  # A RESTful protocol that sends JSON in structured payloads.
  class RestJson1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # The priority ordered list of supported HTTP protocol versions.
    member http : ::Array(::String), "http"

    # The priority ordered list of supported HTTP protocol versions that are
    # required when using event streams with the service. If not set, this
    # value defaults to the value of the `http` member. Any entry in
    # `eventStreamHttp` MUST also appear in `http`.
    member event_stream_http : ::Array(::String), "eventStreamHttp"

    define_shape_methods
  end

  # **Deprecated.**
  #
  # A RESTful protocol that sends XML in structured payloads.
  class RestXml
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # The priority ordered list of supported HTTP protocol versions.
    member http : ::Array(::String), "http"

    # The priority ordered list of supported HTTP protocol versions that are
    # required when using event streams with the service. If not set, this
    # value defaults to the value of the `http` member. Any entry in
    # `eventStreamHttp` MUST also appear in `http`.
    member event_stream_http : ::Array(::String), "eventStreamHttp"

    # **Deprecated.**
    #
    # Disables the serialization wrapping of error properties in an 'Error'
    # XML element.
    member no_error_wrapping : ::Bool, "noErrorWrapping"

    define_shape_methods
  end

  class AwsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # This is the time that should be set during the course of the test.
    # This is important for things like signing where the clock time impacts
    # the result.
    member clock_time : ::Time, "clockTime", converter: AWS::JSON::EpochSecondsConverter

    member scoped_config : AWS::JSONRPC10::ScopedConfig, "scopedConfig"

    define_shape_methods
  end

  # Configuration that is set on the constructed client.
  class ClientConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member aws_access_key_id : ::String, "aws_access_key_id"

    member aws_secret_access_key : ::String, "aws_secret_access_key"

    member aws_session_token : ::String, "aws_session_token"

    member region : ::String, "region"

    member s3 : AWS::JSONRPC10::S3Config, "s3"

    member retry_config : AWS::JSONRPC10::RetryConfig, "retry_config"

    member aws_profile : ::String, "aws_profile"

    define_shape_methods
  end

  # Config settings that can be set as environment variables.
  class EnvironmentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member aws_access_key_id : ::String, "AWS_ACCESS_KEY_ID"

    member aws_secret_access_key : ::String, "AWS_SECRET_ACCESS_KEY"

    member aws_default_region : ::String, "AWS_DEFAULT_REGION"

    member aws_retry_mode : (AWS::JSONRPC10::RetryMode | ::String), "AWS_RETRY_MODE", converter: AWS::JSONRPC10::Converters::RetryMode

    member aws_session_token : ::String, "AWS_SESSION_TOKEN"

    member aws_profile : ::String, "AWS_PROFILE"

    define_shape_methods
  end

  # Vendor params to use when making assertions about error code or query
  # error type.
  class ErrorCodeParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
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
    member code : ::String, "code", required: true

    # The query error type exposed to the customer.
    #
    # If the SDK exposes the query error type to customers, this value MUST
    # be asserted to match the exposed query error type.
    #
    # This is modifiable by the awsQueryError trait. For services with
    # awsQueryCompatible, it will be exposed in the `x-amzn-query-error`
    # header which takes the form `Code;Fault`. This value represents the
    # `Fault` portion.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # Config settings that can be set in the AWS config / credentials file as
  # part of a profile.
  class FileConfigSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member aws_access_key_id : ::String, "aws_access_key_id"

    member aws_secret_access_key : ::String, "aws_secret_access_key"

    member aws_session_token : ::String, "aws_session_token"

    member region : ::String, "region"

    member s3 : AWS::JSONRPC10::S3Config, "s3"

    member retry_mode : (AWS::JSONRPC10::RetryMode | ::String), "retry_mode", converter: AWS::JSONRPC10::Converters::RetryMode

    member max_attempts : ::Int16, "max_attempts"

    define_shape_methods
  end

  # Configuration that is set for the scope of a single operation.
  class OperationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member s3 : AWS::JSONRPC10::S3Config, "s3"

    define_shape_methods
  end

  # Configuration specific to retries.
  class RetryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member mode : (AWS::JSONRPC10::RetryMode | ::String), "mode", converter: AWS::JSONRPC10::Converters::RetryMode

    member max_attempts : ::Int16, "max_attempts"

    define_shape_methods
  end

  # Controls the strategy used for retries.
  ::AWS::Core.define_aws_enum(::AWS::JSONRPC10::RetryMode, RetryMode,
    {Legacy, "legacy", ""},
    {Standard, "standard", ""},
    {Adaptive, "adaptive", ""},
  )

  # Controls the S3 addressing bucket style.
  ::AWS::Core.define_aws_enum(::AWS::JSONRPC10::S3AddressingStyle, S3AddressingStyle,
    {Auto, "auto", ""},
    {Path, "path", ""},
    {Virtual, "virtual", ""},
  )

  # Configuration specific to S3.
  class S3Config
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member addressing_style : (AWS::JSONRPC10::S3AddressingStyle | ::String), "addressing_style", converter: AWS::JSONRPC10::Converters::S3AddressingStyle

    member use_accelerate_endpoint : ::Bool, "use_accelerate_endpoint"

    member use_dualstack_endpoint : ::Bool, "use_dualstack_endpoint"

    define_shape_methods
  end

  # Config settings that are scoped to different sources, such as
  # environment variables or the AWS config file.
  class ScopedConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member environment : AWS::JSONRPC10::EnvironmentConfig, "environment"

    member config_file : ::Hash(::String, AWS::JSONRPC10::FileConfigSettings), "configFile"

    member credentials_file : ::Hash(::String, AWS::JSONRPC10::FileConfigSettings), "credentialsFile"

    member client : AWS::JSONRPC10::ClientConfig, "client"

    member operation : AWS::JSONRPC10::OperationConfig, "operation"

    define_shape_methods
  end

  class ClientOptionalDefaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member member : ::Int32, "member"

    define_shape_methods
  end

  struct ComplexErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member top_level : ::String, "TopLevel"

    member nested : AWS::JSONRPC10::ComplexNestedErrorData, "Nested"

    define_shape_methods
  end

  # This error is thrown when a request is invalid.
  class ComplexError < ServiceError
    json_error ComplexErrorPayload
  end

  class ComplexNestedErrorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "Foo"

    define_shape_methods
  end

  class ContentTypeParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : ::Int32, "value"

    define_shape_methods
  end

  class ContentTypeParametersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  struct CustomCodeErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member message : ::String, "message"

    define_shape_methods
  end

  class CustomCodeError < ServiceError
    json_error CustomCodeErrorPayload, message: message, message_key: "message"
  end

  class Defaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member default_string : ::String, "defaultString", default: "hi"

    member default_boolean : ::Bool, "defaultBoolean", default: true

    member default_list : ::Array(::String), "defaultList", default: ::Array(::String).new

    member default_document_map : ::AWS::Document, "defaultDocumentMap", default: ::AWS::Document.new({} of ::String => ::AWS::Document)

    member default_document_string : ::AWS::Document, "defaultDocumentString", default: ::AWS::Document.new("hi")

    member default_document_boolean : ::AWS::Document, "defaultDocumentBoolean", default: ::AWS::Document.from_json("true")

    member default_document_list : ::AWS::Document, "defaultDocumentList", default: ::AWS::Document.new([] of ::AWS::Document)

    member default_null_document : ::AWS::Document, "defaultNullDocument"

    member default_timestamp : ::Time, "defaultTimestamp", default: ::Time.unix(0), converter: AWS::JSON::EpochSecondsConverter

    member default_blob : ::Bytes, "defaultBlob", default: ::Bytes[97, 98, 99], converter: AWS::JSON::Base64Converter

    member default_byte : ::Int8, "defaultByte", default: 1_i8

    member default_short : ::Int16, "defaultShort", default: 1_i16

    member default_integer : ::Int32, "defaultInteger", default: 10

    member default_long : ::Int64, "defaultLong", default: 100_i64

    member default_float : ::Float32, "defaultFloat", default: 1.0_f32, converter: AWS::JSON::Float32Converter

    member default_double : ::Float64, "defaultDouble", default: 1.0, converter: AWS::JSON::Float64Converter

    member default_map : ::Hash(::String, ::String), "defaultMap", default: ::Hash(::String, ::String).new

    member default_enum : (AWS::JSONRPC10::TestEnum | ::String), "defaultEnum", default: AWS::JSONRPC10::TestEnum::Foo, converter: AWS::JSONRPC10::Converters::TestEnum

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
    include ::AWS::Core::ProtocolTestForm

    member default_string : ::String, "defaultString", default: "hi"

    member default_boolean : ::Bool, "defaultBoolean", default: true

    member default_list : ::Array(::String), "defaultList", default: ::Array(::String).new

    member default_document_map : ::AWS::Document, "defaultDocumentMap", default: ::AWS::Document.new({} of ::String => ::AWS::Document)

    member default_document_string : ::AWS::Document, "defaultDocumentString", default: ::AWS::Document.new("hi")

    member default_document_boolean : ::AWS::Document, "defaultDocumentBoolean", default: ::AWS::Document.from_json("true")

    member default_document_list : ::AWS::Document, "defaultDocumentList", default: ::AWS::Document.new([] of ::AWS::Document)

    member default_null_document : ::AWS::Document, "defaultNullDocument"

    member default_timestamp : ::Time, "defaultTimestamp", default: ::Time.unix(0), converter: AWS::JSON::EpochSecondsConverter

    member default_blob : ::Bytes, "defaultBlob", default: ::Bytes[97, 98, 99], converter: AWS::JSON::Base64Converter

    member default_byte : ::Int8, "defaultByte", default: 1_i8

    member default_short : ::Int16, "defaultShort", default: 1_i16

    member default_integer : ::Int32, "defaultInteger", default: 10

    member default_long : ::Int64, "defaultLong", default: 100_i64

    member default_float : ::Float32, "defaultFloat", default: 1.0_f32, converter: AWS::JSON::Float32Converter

    member default_double : ::Float64, "defaultDouble", default: 1.0, converter: AWS::JSON::Float64Converter

    member default_map : ::Hash(::String, ::String), "defaultMap", default: ::Hash(::String, ::String).new

    member default_enum : (AWS::JSONRPC10::TestEnum | ::String), "defaultEnum", default: AWS::JSONRPC10::TestEnum::Foo, converter: AWS::JSONRPC10::Converters::TestEnum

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

  class Dialog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member language : ::String, "language"

    member greeting : ::String, "greeting", default: "hi"

    member farewell : AWS::JSONRPC10::Farewell, "farewell"

    define_shape_methods
  end

  class EmptyInputAndEmptyOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class EmptyInputAndEmptyOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class EndpointWithHostLabelOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member label : ::String, "label", required: true, host_label: true

    define_shape_methods
  end

  class Farewell
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member phrase : ::String, "phrase", default: "bye"

    define_shape_methods
  end

  struct FooErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  # This error has test cases that test some of the dark corners of Amazon
  # service framework history. It should only be implemented by clients.
  class FooError < ServiceError
    json_error FooErrorPayload
  end

  class GreetingWithErrorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member greeting : ::String, "greeting"

    define_shape_methods
  end

  class GreetingWithErrorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member greeting : ::String, "greeting"

    define_shape_methods
  end

  struct InvalidGreetingPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member message : ::String, "Message"

    define_shape_methods
  end

  # This error is thrown when an invalid greeting value is provided.
  class InvalidGreeting < ServiceError
    json_error InvalidGreetingPayload, message: message, message_key: "Message"
  end

  class JsonUnionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member contents : AWS::JSONRPC10::MyUnion::Type, "contents", converter: AWS::JSONRPC10::MyUnion

    define_shape_methods
  end

  class JsonUnionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member contents : AWS::JSONRPC10::MyUnion::Type, "contents", converter: AWS::JSONRPC10::MyUnion

    define_shape_methods
  end

  # A union with a representative set of types for members.
  module MyUnion
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_number_value, Variants::NumberValue, ::Int32},
        {as_blob_value, Variants::BlobValue, ::Bytes},
        {as_timestamp_value, Variants::TimestampValue, ::Time},
        {as_enum_value, Variants::EnumValue, (AWS::JSONRPC10::FooEnum | ::String)},
        {as_int_enum_value, Variants::IntEnumValue, ::Int32},
        {as_list_value, Variants::ListValue, ::Array(::String)},
        {as_map_value, Variants::MapValue, ::Hash(::String, ::String)},
        {as_structure_value, Variants::StructureValue, AWS::JSONRPC10::GreetingStruct},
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

      class NumberValue
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_number_value, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["numberValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class BlobValue
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_blob_value, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["blobValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class TimestampValue
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_timestamp_value, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["timestampValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class EnumValue
        getter value : (AWS::JSONRPC10::FooEnum | ::String)

        def initialize(@value : (AWS::JSONRPC10::FooEnum | ::String))
        end

        include Readers
        override_variant_reader(as_enum_value, (AWS::JSONRPC10::FooEnum | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSONRPC10::Converters::FooEnum.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSONRPC10::Converters::FooEnum.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["enumValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class IntEnumValue
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_int_enum_value, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["intEnumValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class ListValue
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_list_value, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["listValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class MapValue
        getter value : ::Hash(::String, ::String)

        def initialize(@value : ::Hash(::String, ::String))
        end

        include Readers
        override_variant_reader(as_map_value, ::Hash(::String, ::String))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => ::String
          pull.read_object do |__key|
            h[__key] = ::String.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["mapValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class StructureValue
        getter value : AWS::JSONRPC10::GreetingStruct

        def initialize(@value : AWS::JSONRPC10::GreetingStruct)
        end

        include Readers
        override_variant_reader(as_structure_value, AWS::JSONRPC10::GreetingStruct)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSONRPC10::GreetingStruct.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["structureValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::BooleanValue | Variants::NumberValue | Variants::BlobValue | Variants::TimestampValue | Variants::EnumValue | Variants::IntEnumValue | Variants::ListValue | Variants::MapValue | Variants::StructureValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {boolean_value, BooleanValue, ::Bool},
      {number_value, NumberValue, ::Int32},
      {blob_value, BlobValue, ::Bytes},
      {timestamp_value, TimestampValue, ::Time},
      {enum_value, EnumValue, (AWS::JSONRPC10::FooEnum | ::String)},
      {int_enum_value, IntEnumValue, ::Int32},
      {list_value, ListValue, ::Array(::String)},
      {map_value, MapValue, ::Hash(::String, ::String)},
      {structure_value, StructureValue, AWS::JSONRPC10::GreetingStruct},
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
                 when "stringValue"    then Variants::StringValue.new(pull)
                 when "booleanValue"   then Variants::BooleanValue.new(pull)
                 when "numberValue"    then Variants::NumberValue.new(pull)
                 when "blobValue"      then Variants::BlobValue.new(pull)
                 when "timestampValue" then Variants::TimestampValue.new(pull)
                 when "enumValue"      then Variants::EnumValue.new(pull)
                 when "intEnumValue"   then Variants::IntEnumValue.new(pull)
                 when "listValue"      then Variants::ListValue.new(pull)
                 when "mapValue"       then Variants::MapValue.new(pull)
                 when "structureValue" then Variants::StructureValue.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MyUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MyUnion",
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
              in Variants::StringValue    then "stringValue"
              in Variants::BooleanValue   then "booleanValue"
              in Variants::NumberValue    then "numberValue"
              in Variants::BlobValue      then "blobValue"
              in Variants::TimestampValue then "timestampValue"
              in Variants::EnumValue      then "enumValue"
              in Variants::IntEnumValue   then "intEnumValue"
              in Variants::ListValue      then "listValue"
              in Variants::MapValue       then "mapValue"
              in Variants::StructureValue then "structureValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("JSONRPC10::MyUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::JSONRPC10::MyUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::JSONRPC10::MyUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::JSONRPC10::MyUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::JSONRPC10::MyUnion.to_json(__v, json) } }
        end
      end
    end
  end

  class NestedDefaultsMixin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member dialog : AWS::JSONRPC10::Dialog, "dialog", required: true

    member dialog_list : ::Array(AWS::JSONRPC10::Dialog), "dialogList", default: ::Array(AWS::JSONRPC10::Dialog).new

    member dialog_map : ::Hash(::String, AWS::JSONRPC10::Dialog), "dialogMap", default: ::Hash(::String, AWS::JSONRPC10::Dialog).new

    define_shape_methods
  end

  struct NoCustomCodeErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member message : ::String, "message"

    define_shape_methods
  end

  class NoCustomCodeError < ServiceError
    json_error NoCustomCodeErrorPayload, message: message, message_key: "message"
  end

  class NoInputAndOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class OperationWithDefaultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member defaults : AWS::JSONRPC10::Defaults, "defaults"

    member client_optional_defaults : AWS::JSONRPC10::ClientOptionalDefaults, "clientOptionalDefaults"

    member top_level_default : ::String, "topLevelDefault"

    member other_top_level_default : ::Int32, "otherTopLevelDefault"

    define_shape_methods
  end

  class OperationWithDefaultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member default_string : ::String, "defaultString", default: "hi"

    member default_boolean : ::Bool, "defaultBoolean", default: true

    member default_list : ::Array(::String), "defaultList", default: ::Array(::String).new

    member default_document_map : ::AWS::Document, "defaultDocumentMap", default: ::AWS::Document.new({} of ::String => ::AWS::Document)

    member default_document_string : ::AWS::Document, "defaultDocumentString", default: ::AWS::Document.new("hi")

    member default_document_boolean : ::AWS::Document, "defaultDocumentBoolean", default: ::AWS::Document.from_json("true")

    member default_document_list : ::AWS::Document, "defaultDocumentList", default: ::AWS::Document.new([] of ::AWS::Document)

    member default_null_document : ::AWS::Document, "defaultNullDocument"

    member default_timestamp : ::Time, "defaultTimestamp", default: ::Time.unix(0), converter: AWS::JSON::EpochSecondsConverter

    member default_blob : ::Bytes, "defaultBlob", default: ::Bytes[97, 98, 99], converter: AWS::JSON::Base64Converter

    member default_byte : ::Int8, "defaultByte", default: 1_i8

    member default_short : ::Int16, "defaultShort", default: 1_i16

    member default_integer : ::Int32, "defaultInteger", default: 10

    member default_long : ::Int64, "defaultLong", default: 100_i64

    member default_float : ::Float32, "defaultFloat", default: 1.0_f32, converter: AWS::JSON::Float32Converter

    member default_double : ::Float64, "defaultDouble", default: 1.0, converter: AWS::JSON::Float64Converter

    member default_map : ::Hash(::String, ::String), "defaultMap", default: ::Hash(::String, ::String).new

    member default_enum : (AWS::JSONRPC10::TestEnum | ::String), "defaultEnum", default: AWS::JSONRPC10::TestEnum::Foo, converter: AWS::JSONRPC10::Converters::TestEnum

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

  class OperationWithNestedStructureRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member top_level : AWS::JSONRPC10::TopLevel, "topLevel", required: true

    define_shape_methods
  end

  class OperationWithNestedStructureResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member dialog : AWS::JSONRPC10::Dialog, "dialog", required: true

    member dialog_list : ::Array(AWS::JSONRPC10::Dialog), "dialogList", default: ::Array(AWS::JSONRPC10::Dialog).new

    member dialog_map : ::Hash(::String, AWS::JSONRPC10::Dialog), "dialogMap", default: ::Hash(::String, AWS::JSONRPC10::Dialog).new

    define_shape_methods
  end

  class OperationWithRequiredMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member required_string : ::String, "requiredString", required: true

    # **Required.**
    member required_boolean : ::Bool, "requiredBoolean", required: true

    # **Required.**
    member required_list : ::Array(::String), "requiredList", required: true

    # **Required.**
    member required_timestamp : ::Time, "requiredTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    member required_blob : ::Bytes, "requiredBlob", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    member required_byte : ::Int8, "requiredByte", required: true

    # **Required.**
    member required_short : ::Int16, "requiredShort", required: true

    # **Required.**
    member required_integer : ::Int32, "requiredInteger", required: true

    # **Required.**
    member required_long : ::Int64, "requiredLong", required: true

    # **Required.**
    member required_float : ::Float32, "requiredFloat", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    member required_double : ::Float64, "requiredDouble", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    member required_map : ::Hash(::String, ::String), "requiredMap", required: true

    define_shape_methods
  end

  class OperationWithRequiredMembersWithDefaultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member required_string : ::String, "requiredString", default: "hi", required: true

    # **Required.**
    member required_boolean : ::Bool, "requiredBoolean", default: true, required: true

    # **Required.**
    member required_list : ::Array(::String), "requiredList", default: ::Array(::String).new, required: true

    # **Required.**
    member required_timestamp : ::Time, "requiredTimestamp", default: ::Time.unix(1), converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    member required_blob : ::Bytes, "requiredBlob", default: ::Bytes[98, 108, 111, 98], converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    member required_byte : ::Int8, "requiredByte", default: 1_i8, required: true

    # **Required.**
    member required_short : ::Int16, "requiredShort", default: 1_i16, required: true

    # **Required.**
    member required_integer : ::Int32, "requiredInteger", default: 10, required: true

    # **Required.**
    member required_long : ::Int64, "requiredLong", default: 100_i64, required: true

    # **Required.**
    member required_float : ::Float32, "requiredFloat", default: 1.0_f32, converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    member required_double : ::Float64, "requiredDouble", default: 1.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    member required_map : ::Hash(::String, ::String), "requiredMap", default: ::Hash(::String, ::String).new, required: true

    # **Required.**
    member required_enum : (AWS::JSONRPC10::RequiredEnum | ::String), "requiredEnum", default: AWS::JSONRPC10::RequiredEnum::Foo, converter: AWS::JSONRPC10::Converters::RequiredEnum, required: true

    # **Required.**
    member required_int_enum : ::Int32, "requiredIntEnum", default: 1, required: true

    define_shape_methods
  end

  class PutWithContentEncodingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member encoding : ::String, "encoding"

    member data : ::String, "data"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::JSONRPC10::RequiredEnum, RequiredEnum,
    {Foo, "FOO", ""},
    {Bar, "BAR", ""},
    {Baz, "BAZ", ""},
  )

  class RequiredMembersMixin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member required_string : ::String, "requiredString", required: true

    # **Required.**
    member required_boolean : ::Bool, "requiredBoolean", required: true

    # **Required.**
    member required_list : ::Array(::String), "requiredList", required: true

    # **Required.**
    member required_timestamp : ::Time, "requiredTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    member required_blob : ::Bytes, "requiredBlob", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    member required_byte : ::Int8, "requiredByte", required: true

    # **Required.**
    member required_short : ::Int16, "requiredShort", required: true

    # **Required.**
    member required_integer : ::Int32, "requiredInteger", required: true

    # **Required.**
    member required_long : ::Int64, "requiredLong", required: true

    # **Required.**
    member required_float : ::Float32, "requiredFloat", converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    member required_double : ::Float64, "requiredDouble", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    member required_map : ::Hash(::String, ::String), "requiredMap", required: true

    define_shape_methods
  end

  class RequiredMembersWithDefaultsMixin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member required_string : ::String, "requiredString", default: "hi", required: true

    # **Required.**
    member required_boolean : ::Bool, "requiredBoolean", default: true, required: true

    # **Required.**
    member required_list : ::Array(::String), "requiredList", default: ::Array(::String).new, required: true

    # **Required.**
    member required_timestamp : ::Time, "requiredTimestamp", default: ::Time.unix(1), converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    member required_blob : ::Bytes, "requiredBlob", default: ::Bytes[98, 108, 111, 98], converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    member required_byte : ::Int8, "requiredByte", default: 1_i8, required: true

    # **Required.**
    member required_short : ::Int16, "requiredShort", default: 1_i16, required: true

    # **Required.**
    member required_integer : ::Int32, "requiredInteger", default: 10, required: true

    # **Required.**
    member required_long : ::Int64, "requiredLong", default: 100_i64, required: true

    # **Required.**
    member required_float : ::Float32, "requiredFloat", default: 1.0_f32, converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    member required_double : ::Float64, "requiredDouble", default: 1.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    member required_map : ::Hash(::String, ::String), "requiredMap", default: ::Hash(::String, ::String).new, required: true

    # **Required.**
    member required_enum : (AWS::JSONRPC10::RequiredEnum | ::String), "requiredEnum", default: AWS::JSONRPC10::RequiredEnum::Foo, converter: AWS::JSONRPC10::Converters::RequiredEnum, required: true

    # **Required.**
    member required_int_enum : ::Int32, "requiredIntEnum", default: 1, required: true

    define_shape_methods
  end

  class SimpleScalarPropertiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member float_value : ::Float32, "floatValue", converter: AWS::JSON::Float32Converter

    member double_value : ::Float64, "doubleValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class SimpleScalarPropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member float_value : ::Float32, "floatValue", converter: AWS::JSON::Float32Converter

    member double_value : ::Float64, "doubleValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::JSONRPC10::TestEnum, TestEnum,
    {Foo, "FOO", ""},
    {Bar, "BAR", ""},
    {Baz, "BAZ", ""},
  )

  class TopLevel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member dialog : AWS::JSONRPC10::Dialog, "dialog", required: true

    member dialog_list : ::Array(AWS::JSONRPC10::Dialog), "dialogList", default: ::Array(AWS::JSONRPC10::Dialog).new

    member dialog_map : ::Hash(::String, AWS::JSONRPC10::Dialog), "dialogMap", default: ::Hash(::String, AWS::JSONRPC10::Dialog).new

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::JSONRPC10::FooEnum, FooEnum,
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("JSONRPC10::FooUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::JSONRPC10::FooUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::JSONRPC10::FooUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::JSONRPC10::FooUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::JSONRPC10::FooUnion.to_json(__v, json) } }
        end
      end
    end
  end

  class GreetingStruct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member hi : ::String, "hi"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    # A summary of the validation failure.
    member message : ::String, "message"

    # A list of specific failures encountered while validating the input. A
    # member can appear in this list more than once if it failed to satisfy
    # multiple constraints.
    member field_list : ::Array(AWS::JSONRPC10::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # A standard error for input validation failures. This should be thrown by
  # services when a member of the input structure falls outside of the
  # modeled or documented constraints.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes one specific validation failure for an input member.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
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
end
