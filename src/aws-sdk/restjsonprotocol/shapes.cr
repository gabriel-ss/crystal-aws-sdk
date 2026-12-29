require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::RestJsonProtocol
  # The possible delimiters for an ARN resource segment.
  ::AWS::Core.define_aws_enum(::AWS::RestJsonProtocol::ResourceDelimiter, ResourceDelimiter,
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
    member resource_delimiter : (AWS::RestJsonProtocol::ResourceDelimiter | ::String), "resourceDelimiter", converter: AWS::RestJsonProtocol::Converters::ResourceDelimiter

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
  ::AWS::Core.define_aws_enum(::AWS::RestJsonProtocol::Data, Data,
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
    member api_config : AWS::RestJsonProtocol::TaggableApiConfig, "apiConfig"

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

  ::AWS::Core.define_aws_enum(::AWS::RestJsonProtocol::ChecksumAlgorithm, ChecksumAlgorithm,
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
    member response_algorithms : ::Array((AWS::RestJsonProtocol::ChecksumAlgorithm | ::String)), "responseAlgorithms", converter: ::JSON::ArrayConverter(AWS::RestJsonProtocol::Converters::ChecksumAlgorithm)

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

    member scoped_config : AWS::RestJsonProtocol::ScopedConfig, "scopedConfig"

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

    member s3 : AWS::RestJsonProtocol::S3Config, "s3"

    member retry_config : AWS::RestJsonProtocol::RetryConfig, "retry_config"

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

    member aws_retry_mode : (AWS::RestJsonProtocol::RetryMode | ::String), "AWS_RETRY_MODE", converter: AWS::RestJsonProtocol::Converters::RetryMode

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

    member s3 : AWS::RestJsonProtocol::S3Config, "s3"

    member retry_mode : (AWS::RestJsonProtocol::RetryMode | ::String), "retry_mode", converter: AWS::RestJsonProtocol::Converters::RetryMode

    member max_attempts : ::Int16, "max_attempts"

    define_shape_methods
  end

  # Configuration that is set for the scope of a single operation.
  class OperationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member s3 : AWS::RestJsonProtocol::S3Config, "s3"

    define_shape_methods
  end

  # Configuration specific to retries.
  class RetryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member mode : (AWS::RestJsonProtocol::RetryMode | ::String), "mode", converter: AWS::RestJsonProtocol::Converters::RetryMode

    member max_attempts : ::Int16, "max_attempts"

    define_shape_methods
  end

  # Controls the strategy used for retries.
  ::AWS::Core.define_aws_enum(::AWS::RestJsonProtocol::RetryMode, RetryMode,
    {Legacy, "legacy", ""},
    {Standard, "standard", ""},
    {Adaptive, "adaptive", ""},
  )

  # Controls the S3 addressing bucket style.
  ::AWS::Core.define_aws_enum(::AWS::RestJsonProtocol::S3AddressingStyle, S3AddressingStyle,
    {Auto, "auto", ""},
    {Path, "path", ""},
    {Virtual, "virtual", ""},
  )

  # Configuration specific to S3.
  class S3Config
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member addressing_style : (AWS::RestJsonProtocol::S3AddressingStyle | ::String), "addressing_style", converter: AWS::RestJsonProtocol::Converters::S3AddressingStyle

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

    member environment : AWS::RestJsonProtocol::EnvironmentConfig, "environment"

    member config_file : ::Hash(::String, AWS::RestJsonProtocol::FileConfigSettings), "configFile"

    member credentials_file : ::Hash(::String, AWS::RestJsonProtocol::FileConfigSettings), "credentialsFile"

    member client : AWS::RestJsonProtocol::ClientConfig, "client"

    member operation : AWS::RestJsonProtocol::OperationConfig, "operation"

    define_shape_methods
  end

  class AcceptHeaderStarServiceInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class AcceptHeaderStarServiceOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class AllQueryStringTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member query_string : ::String, "queryString", ignore_serialize: true, http: {location: :query, wire: "String"}

    member query_string_list : ::Array(::String), "queryStringList", ignore_serialize: true, http: {location: :query, wire: "StringList", list: true}

    member query_string_set : ::Array(::String), "queryStringSet", ignore_serialize: true, http: {location: :query, wire: "StringSet", list: true}

    member query_byte : ::Int8, "queryByte", ignore_serialize: true, http: {location: :query, wire: "Byte"}

    member query_short : ::Int16, "queryShort", ignore_serialize: true, http: {location: :query, wire: "Short"}

    member query_integer : ::Int32, "queryInteger", ignore_serialize: true, http: {location: :query, wire: "Integer"}

    member query_integer_list : ::Array(::Int32), "queryIntegerList", ignore_serialize: true, http: {location: :query, wire: "IntegerList", list: true}

    member query_integer_set : ::Array(::Int32), "queryIntegerSet", ignore_serialize: true, http: {location: :query, wire: "IntegerSet", list: true}

    member query_long : ::Int64, "queryLong", ignore_serialize: true, http: {location: :query, wire: "Long"}

    member query_float : ::Float32, "queryFloat", converter: AWS::JSON::Float32Converter, ignore_serialize: true, http: {location: :query, wire: "Float"}

    member query_double : ::Float64, "queryDouble", converter: AWS::JSON::Float64Converter, ignore_serialize: true, http: {location: :query, wire: "Double"}

    member query_double_list : ::Array(::Float64), "queryDoubleList", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), ignore_serialize: true, http: {location: :query, wire: "DoubleList", list: true}

    member query_boolean : ::Bool, "queryBoolean", ignore_serialize: true, http: {location: :query, wire: "Boolean"}

    member query_boolean_list : ::Array(::Bool), "queryBooleanList", ignore_serialize: true, http: {location: :query, wire: "BooleanList", list: true}

    member query_timestamp : ::Time, "queryTimestamp", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "Timestamp"}

    member query_timestamp_list : ::Array(::Time), "queryTimestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter), ignore_serialize: true, http: {location: :query, wire: "TimestampList", list: true}

    member query_enum : (AWS::RestJsonProtocol::FooEnum | ::String), "queryEnum", converter: AWS::RestJsonProtocol::Converters::FooEnum, ignore_serialize: true, http: {location: :query, wire: "Enum"}

    member query_enum_list : ::Array((AWS::RestJsonProtocol::FooEnum | ::String)), "queryEnumList", converter: ::JSON::ArrayConverter(AWS::RestJsonProtocol::Converters::FooEnum), ignore_serialize: true, http: {location: :query, wire: "EnumList", list: true}

    member query_integer_enum : ::Int32, "queryIntegerEnum", ignore_serialize: true, http: {location: :query, wire: "IntegerEnum"}

    member query_integer_enum_list : ::Array(::Int32), "queryIntegerEnumList", ignore_serialize: true, http: {location: :query, wire: "IntegerEnumList", list: true}

    member query_params_map_of_string_list : ::Hash(::String, ::Array(::String)), "queryParamsMapOfStringList", ignore_serialize: true, http: {location: :query_params, list_values: true}

    define_shape_methods
  end

  class ClientOptionalDefaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member member : ::Int32, "member"

    define_shape_methods
  end

  struct ComplexErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member header : ::String, "Header", ignore: true, http: {location: :header, wire: "X-Header"}

    member top_level : ::String, "TopLevel"

    member nested : AWS::RestJsonProtocol::ComplexNestedErrorData, "Nested"

    define_shape_methods
  end

  # This error is thrown when a request is invalid.
  class ComplexError < ServiceError
    json_error ComplexErrorPayload, http: true
  end

  class ComplexNestedErrorData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "Fooooo", test_key: "Foo"

    define_shape_methods
  end

  class ConstantAndVariableQueryStringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member baz : ::String, "baz", ignore_serialize: true, http: {location: :query, wire: "baz"}

    member maybe_set : ::String, "maybeSet", ignore_serialize: true, http: {location: :query, wire: "maybeSet"}

    define_shape_methods
  end

  class ConstantQueryStringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member hello : ::String, "hello", ignore_serialize: true, required: true, http: {location: :label, wire: "hello"}

    define_shape_methods
  end

  class ContentTypeParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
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

  class DatetimeOffsetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member datetime : ::Time, "datetime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class Defaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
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

    member default_enum : (AWS::RestJsonProtocol::TestEnum | ::String), "defaultEnum", default: AWS::RestJsonProtocol::TestEnum::Foo, converter: AWS::RestJsonProtocol::Converters::TestEnum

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

    member default_enum : (AWS::RestJsonProtocol::TestEnum | ::String), "defaultEnum", default: AWS::RestJsonProtocol::TestEnum::Foo, converter: AWS::RestJsonProtocol::Converters::TestEnum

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
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member language : ::String, "language"

    member greeting : ::String, "greeting", default: "hi"

    member farewell : AWS::RestJsonProtocol::Farewell, "farewell"

    define_shape_methods
  end

  class DocumentTypeAsMapValueInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member doc_valued_map : ::Hash(::String, ::AWS::Document), "docValuedMap"

    define_shape_methods
  end

  class DocumentTypeAsPayloadInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member document_value : ::AWS::Document, "documentValue", ignore_serialize: true, http: {location: :payload, payload: :document}

    define_shape_methods
  end

  class DocumentTypeInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member string_value : ::String, "stringValue"

    member document_value : ::AWS::Document, "documentValue"

    define_shape_methods
  end

  class EmptyInputAndEmptyOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class EmptyInputAndEmptyOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class EnumPayloadInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member payload : (AWS::RestJsonProtocol::StringEnum | ::String), "payload", converter: AWS::RestJsonProtocol::Converters::StringEnum, ignore_serialize: true, http: {location: :payload, payload: :enum}

    define_shape_methods
  end

  class Farewell
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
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

  class FractionalSecondsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member datetime : ::Time, "datetime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GreetingWithErrorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member greeting : ::String, "greeting", ignore_serialize: true, http: {location: :header, wire: "X-Greeting"}

    define_shape_methods
  end

  class HostLabelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member label : ::String, "label", required: true, host_label: true

    define_shape_methods
  end

  class HttpChecksumRequiredInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "foo"

    define_shape_methods
  end

  class HttpEmptyPrefixHeadersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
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
    member prefix_headers : ::Hash(::String, ::String), "prefixHeaders", ignore_serialize: true, http: {location: :prefix_headers, wire: ""}

    member specific_header : ::String, "specificHeader", ignore_serialize: true, http: {location: :header, wire: "hello"}

    define_shape_methods
  end

  class HttpEmptyPrefixHeadersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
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
    member prefix_headers : ::Hash(::String, ::String), "prefixHeaders", ignore_serialize: true, http: {location: :prefix_headers, wire: ""}

    member specific_header : ::String, "specificHeader", ignore_serialize: true, http: {location: :header, wire: "hello"}

    define_shape_methods
  end

  class HttpPayloadTraitsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "foo", ignore_serialize: true, http: {location: :header, wire: "X-Foo"}

    member blob : ::Bytes, "blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class HttpPayloadTraitsWithMediaTypeInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "foo", ignore_serialize: true, http: {location: :header, wire: "X-Foo"}

    member blob : ::Bytes, "blob", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class HttpPayloadWithStructureInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member nested : AWS::RestJsonProtocol::NestedPayload, "nested", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class HttpPayloadWithUnionInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member nested : AWS::RestJsonProtocol::UnionPayload::Type, "nested", converter: AWS::RestJsonProtocol::UnionPayload, ignore_serialize: true, http: {location: :payload, payload: :union, union_module: "AWS::RestJsonProtocol::UnionPayload"}

    define_shape_methods
  end

  class HttpPrefixHeadersInResponseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class HttpPrefixHeadersInResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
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
    member prefix_headers : ::Hash(::String, ::String), "prefixHeaders", ignore_serialize: true, http: {location: :prefix_headers, wire: ""}

    define_shape_methods
  end

  class HttpPrefixHeadersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "foo", ignore_serialize: true, http: {location: :header, wire: "x-foo"}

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
    member foo_map : ::Hash(::String, ::String), "fooMap", ignore_serialize: true, http: {location: :prefix_headers, wire: "x-foo-"}

    define_shape_methods
  end

  class HttpPrefixHeadersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "foo", ignore_serialize: true, http: {location: :header, wire: "x-foo"}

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
    member foo_map : ::Hash(::String, ::String), "fooMap", ignore_serialize: true, http: {location: :prefix_headers, wire: "x-foo-"}

    define_shape_methods
  end

  class HttpQueryParamsOnlyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member query_map : ::Hash(::String, ::String), "queryMap", ignore_serialize: true, http: {location: :query_params}

    define_shape_methods
  end

  class HttpRequestWithFloatLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member float : ::Float32, "float", converter: AWS::JSON::Float32Converter, ignore_serialize: true, required: true, http: {location: :label, wire: "float"}

    # **Required.**
    member double : ::Float64, "double", converter: AWS::JSON::Float64Converter, ignore_serialize: true, required: true, http: {location: :label, wire: "double"}

    define_shape_methods
  end

  class HttpRequestWithGreedyLabelInPathRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member foo : ::String, "foo", ignore_serialize: true, required: true, http: {location: :label, wire: "foo"}

    # **Required.**
    member baz : ::String, "baz", ignore_serialize: true, required: true, http: {location: :label, wire: "baz"}

    define_shape_methods
  end

  class HttpRequestWithLabelsAndTimestampFormatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member member_epoch_seconds : ::Time, "memberEpochSeconds", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "memberEpochSeconds", format: "epoch-seconds"}

    # **Required.**
    member member_http_date : ::Time, "memberHttpDate", converter: AWS::JSON::HttpDateStringConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "memberHttpDate", format: "http-date"}

    # **Required.**
    member member_date_time : ::Time, "memberDateTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "memberDateTime", format: "date-time"}

    # **Required.**
    member default_format : ::Time, "defaultFormat", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "defaultFormat"}

    # **Required.**
    member target_epoch_seconds : ::Time, "targetEpochSeconds", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "targetEpochSeconds", format: "epoch-seconds"}

    # **Required.**
    member target_http_date : ::Time, "targetHttpDate", converter: AWS::JSON::HttpDateStringConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "targetHttpDate", format: "http-date"}

    # **Required.**
    member target_date_time : ::Time, "targetDateTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "targetDateTime", format: "date-time"}

    define_shape_methods
  end

  class HttpRequestWithLabelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member string : ::String, "string", ignore_serialize: true, required: true, http: {location: :label, wire: "string"}

    # **Required.**
    member short : ::Int16, "short", ignore_serialize: true, required: true, http: {location: :label, wire: "short"}

    # **Required.**
    member integer : ::Int32, "integer", ignore_serialize: true, required: true, http: {location: :label, wire: "integer"}

    # **Required.**
    member long : ::Int64, "long", ignore_serialize: true, required: true, http: {location: :label, wire: "long"}

    # **Required.**
    member float : ::Float32, "float", converter: AWS::JSON::Float32Converter, ignore_serialize: true, required: true, http: {location: :label, wire: "float"}

    # **Required.**
    member double : ::Float64, "double", converter: AWS::JSON::Float64Converter, ignore_serialize: true, required: true, http: {location: :label, wire: "double"}

    # **Required.**
    # Serialized in the path as true or false.
    member boolean : ::Bool, "boolean", ignore_serialize: true, required: true, http: {location: :label, wire: "boolean"}

    # **Required.**
    # Note that this member has no format, so it's serialized as an RFC 3399
    # date-time.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "timestamp"}

    define_shape_methods
  end

  class HttpRequestWithRegexLiteralRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member str : ::String, "str", ignore_serialize: true, required: true, http: {location: :label, wire: "str"}

    define_shape_methods
  end

  class HttpResponseCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member status : ::Int32, "Status", ignore_serialize: true, http: {location: :status}

    define_shape_methods
  end

  class IgnoreQueryParamsInResponseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member baz : ::String, "baz", ignore_serialize: true, http: {location: :query, wire: "baz"}

    define_shape_methods
  end

  class InputAndOutputWithHeadersIO
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member header_string : ::String, "headerString", ignore_serialize: true, http: {location: :header, wire: "X-String"}

    member header_byte : ::Int8, "headerByte", ignore_serialize: true, http: {location: :header, wire: "X-Byte"}

    member header_short : ::Int16, "headerShort", ignore_serialize: true, http: {location: :header, wire: "X-Short"}

    member header_integer : ::Int32, "headerInteger", ignore_serialize: true, http: {location: :header, wire: "X-Integer"}

    member header_long : ::Int64, "headerLong", ignore_serialize: true, http: {location: :header, wire: "X-Long"}

    member header_float : ::Float32, "headerFloat", converter: AWS::JSON::Float32Converter, ignore_serialize: true, http: {location: :header, wire: "X-Float"}

    member header_double : ::Float64, "headerDouble", converter: AWS::JSON::Float64Converter, ignore_serialize: true, http: {location: :header, wire: "X-Double"}

    member header_true_bool : ::Bool, "headerTrueBool", ignore_serialize: true, http: {location: :header, wire: "X-Boolean1"}

    member header_false_bool : ::Bool, "headerFalseBool", ignore_serialize: true, http: {location: :header, wire: "X-Boolean2"}

    member header_string_list : ::Array(::String), "headerStringList", ignore_serialize: true, http: {location: :header, wire: "X-StringList", list: true}

    member header_string_set : ::Array(::String), "headerStringSet", ignore_serialize: true, http: {location: :header, wire: "X-StringSet", list: true}

    member header_integer_list : ::Array(::Int32), "headerIntegerList", ignore_serialize: true, http: {location: :header, wire: "X-IntegerList", list: true}

    member header_boolean_list : ::Array(::Bool), "headerBooleanList", ignore_serialize: true, http: {location: :header, wire: "X-BooleanList", list: true}

    member header_timestamp_list : ::Array(::Time), "headerTimestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter), ignore_serialize: true, http: {location: :header, wire: "X-TimestampList", list: true}

    member header_enum : (AWS::RestJsonProtocol::FooEnum | ::String), "headerEnum", converter: AWS::RestJsonProtocol::Converters::FooEnum, ignore_serialize: true, http: {location: :header, wire: "X-Enum"}

    member header_enum_list : ::Array((AWS::RestJsonProtocol::FooEnum | ::String)), "headerEnumList", converter: ::JSON::ArrayConverter(AWS::RestJsonProtocol::Converters::FooEnum), ignore_serialize: true, http: {location: :header, wire: "X-EnumList", list: true}

    member header_integer_enum : ::Int32, "headerIntegerEnum", ignore_serialize: true, http: {location: :header, wire: "X-IntegerEnum"}

    member header_integer_enum_list : ::Array(::Int32), "headerIntegerEnumList", ignore_serialize: true, http: {location: :header, wire: "X-IntegerEnumList", list: true}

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

  class JsonBlobsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  class JsonEnumsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member foo_enum1 : (AWS::RestJsonProtocol::FooEnum | ::String), "fooEnum1", converter: AWS::RestJsonProtocol::Converters::FooEnum

    member foo_enum2 : (AWS::RestJsonProtocol::FooEnum | ::String), "fooEnum2", converter: AWS::RestJsonProtocol::Converters::FooEnum

    member foo_enum3 : (AWS::RestJsonProtocol::FooEnum | ::String), "fooEnum3", converter: AWS::RestJsonProtocol::Converters::FooEnum

    member foo_enum_list : ::Array((AWS::RestJsonProtocol::FooEnum | ::String)), "fooEnumList", converter: ::JSON::ArrayConverter(AWS::RestJsonProtocol::Converters::FooEnum)

    member foo_enum_set : ::Array((AWS::RestJsonProtocol::FooEnum | ::String)), "fooEnumSet", converter: ::JSON::ArrayConverter(AWS::RestJsonProtocol::Converters::FooEnum)

    member foo_enum_map : ::Hash(::String, (AWS::RestJsonProtocol::FooEnum | ::String)), "fooEnumMap", converter: ::JSON::HashValueConverter(AWS::RestJsonProtocol::Converters::FooEnum)

    define_shape_methods
  end

  class JsonIntEnumsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member integer_enum1 : ::Int32, "integerEnum1"

    member integer_enum2 : ::Int32, "integerEnum2"

    member integer_enum3 : ::Int32, "integerEnum3"

    member integer_enum_list : ::Array(::Int32), "integerEnumList"

    member integer_enum_set : ::Array(::Int32), "integerEnumSet"

    member integer_enum_map : ::Hash(::String, ::Int32), "integerEnumMap"

    define_shape_methods
  end

  class JsonListsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member string_list : ::Array(::String), "stringList"

    member string_set : ::Array(::String), "stringSet"

    member integer_list : ::Array(::Int32), "integerList"

    member boolean_list : ::Array(::Bool), "booleanList"

    member timestamp_list : ::Array(::Time), "timestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter)

    member enum_list : ::Array((AWS::RestJsonProtocol::FooEnum | ::String)), "enumList", converter: ::JSON::ArrayConverter(AWS::RestJsonProtocol::Converters::FooEnum)

    member int_enum_list : ::Array(::Int32), "intEnumList"

    member nested_string_list : ::Array(::Array(::String)), "nestedStringList"

    member structure_list : ::Array(AWS::RestJsonProtocol::StructureListMember), "myStructureList", test_key: "structureList"

    define_shape_methods
  end

  class JsonMapsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member dense_struct_map : ::Hash(::String, AWS::RestJsonProtocol::GreetingStruct), "denseStructMap"

    member dense_number_map : ::Hash(::String, ::Int32), "denseNumberMap"

    member dense_boolean_map : ::Hash(::String, ::Bool), "denseBooleanMap"

    member dense_string_map : ::Hash(::String, ::String), "denseStringMap"

    member dense_set_map : ::Hash(::String, ::Array(::String)), "denseSetMap"

    define_shape_methods
  end

  class JsonTimestampsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member normal : ::Time, "normal", converter: AWS::JSON::EpochSecondsConverter

    member date_time : ::Time, "dateTime", converter: AWS::JSON::DateTimeStringConverter

    member date_time_on_target : ::Time, "dateTimeOnTarget", converter: AWS::JSON::DateTimeStringConverter

    member epoch_seconds : ::Time, "epochSeconds", converter: AWS::JSON::EpochSecondsConverter

    member epoch_seconds_on_target : ::Time, "epochSecondsOnTarget", converter: AWS::JSON::EpochSecondsConverter

    member http_date : ::Time, "httpDate", converter: AWS::JSON::HttpDateStringConverter

    member http_date_on_target : ::Time, "httpDateOnTarget", converter: AWS::JSON::HttpDateStringConverter

    define_shape_methods
  end

  class MalformedAcceptWithGenericStringResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member payload : ::String, "payload", ignore_serialize: true, http: {location: :payload, payload: :string}

    define_shape_methods
  end

  class MalformedAcceptWithPayloadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class MalformedBlobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member blob : ::Bytes, "blob", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  class MalformedBooleanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member boolean_in_path : ::Bool, "booleanInPath", ignore_serialize: true, required: true, http: {location: :label, wire: "booleanInPath"}

    member boolean_in_body : ::Bool, "booleanInBody"

    member boolean_in_query : ::Bool, "booleanInQuery", ignore_serialize: true, http: {location: :query, wire: "booleanInQuery"}

    member boolean_in_header : ::Bool, "booleanInHeader", ignore_serialize: true, http: {location: :header, wire: "booleanInHeader"}

    define_shape_methods
  end

  class MalformedByteRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member byte_in_path : ::Int8, "byteInPath", ignore_serialize: true, required: true, http: {location: :label, wire: "byteInPath"}

    member byte_in_body : ::Int8, "byteInBody"

    member byte_in_query : ::Int8, "byteInQuery", ignore_serialize: true, http: {location: :query, wire: "byteInQuery"}

    member byte_in_header : ::Int8, "byteInHeader", ignore_serialize: true, http: {location: :header, wire: "byteInHeader"}

    define_shape_methods
  end

  class MalformedContentTypeWithGenericStringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member payload : ::String, "payload", ignore_serialize: true, http: {location: :payload, payload: :string}

    define_shape_methods
  end

  class MalformedContentTypeWithPayloadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member payload : ::Bytes, "payload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class MalformedContentTypeWithoutBodyEmptyInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member header : ::String, "header", ignore_serialize: true, http: {location: :header, wire: "header"}

    define_shape_methods
  end

  class MalformedDoubleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member double_in_path : ::Float64, "doubleInPath", converter: AWS::JSON::Float64Converter, ignore_serialize: true, required: true, http: {location: :label, wire: "doubleInPath"}

    member double_in_body : ::Float64, "doubleInBody", converter: AWS::JSON::Float64Converter

    member double_in_query : ::Float64, "doubleInQuery", converter: AWS::JSON::Float64Converter, ignore_serialize: true, http: {location: :query, wire: "doubleInQuery"}

    member double_in_header : ::Float64, "doubleInHeader", converter: AWS::JSON::Float64Converter, ignore_serialize: true, http: {location: :header, wire: "doubleInHeader"}

    define_shape_methods
  end

  class MalformedFloatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member float_in_path : ::Float32, "floatInPath", converter: AWS::JSON::Float32Converter, ignore_serialize: true, required: true, http: {location: :label, wire: "floatInPath"}

    member float_in_body : ::Float32, "floatInBody", converter: AWS::JSON::Float32Converter

    member float_in_query : ::Float32, "floatInQuery", converter: AWS::JSON::Float32Converter, ignore_serialize: true, http: {location: :query, wire: "floatInQuery"}

    member float_in_header : ::Float32, "floatInHeader", converter: AWS::JSON::Float32Converter, ignore_serialize: true, http: {location: :header, wire: "floatInHeader"}

    define_shape_methods
  end

  class MalformedIntegerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member integer_in_path : ::Int32, "integerInPath", ignore_serialize: true, required: true, http: {location: :label, wire: "integerInPath"}

    member integer_in_body : ::Int32, "integerInBody"

    member integer_in_query : ::Int32, "integerInQuery", ignore_serialize: true, http: {location: :query, wire: "integerInQuery"}

    member integer_in_header : ::Int32, "integerInHeader", ignore_serialize: true, http: {location: :header, wire: "integerInHeader"}

    define_shape_methods
  end

  class MalformedListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member body_list : ::Array(::String), "bodyList"

    define_shape_methods
  end

  class MalformedLongRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member long_in_path : ::Int64, "longInPath", ignore_serialize: true, required: true, http: {location: :label, wire: "longInPath"}

    member long_in_body : ::Int64, "longInBody"

    member long_in_query : ::Int64, "longInQuery", ignore_serialize: true, http: {location: :query, wire: "longInQuery"}

    member long_in_header : ::Int64, "longInHeader", ignore_serialize: true, http: {location: :header, wire: "longInHeader"}

    define_shape_methods
  end

  class MalformedMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member body_map : ::Hash(::String, ::String), "bodyMap"

    define_shape_methods
  end

  class MalformedRequestBodyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member int : ::Int32, "int"

    member float : ::Float32, "float", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class MalformedShortRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member short_in_path : ::Int16, "shortInPath", ignore_serialize: true, required: true, http: {location: :label, wire: "shortInPath"}

    member short_in_body : ::Int16, "shortInBody"

    member short_in_query : ::Int16, "shortInQuery", ignore_serialize: true, http: {location: :query, wire: "shortInQuery"}

    member short_in_header : ::Int16, "shortInHeader", ignore_serialize: true, http: {location: :header, wire: "shortInHeader"}

    define_shape_methods
  end

  class MalformedStringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member blob : ::String, "blob", ignore_serialize: true, http: {location: :header, wire: "amz-media-typed-header", base64: true}

    define_shape_methods
  end

  class MalformedTimestampBodyDateTimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class MalformedTimestampBodyDefaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class MalformedTimestampBodyHttpDateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::HttpDateStringConverter, required: true

    define_shape_methods
  end

  class MalformedTimestampHeaderDateTimeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, required: true, http: {location: :header, wire: "timestamp", format: "date-time"}

    define_shape_methods
  end

  class MalformedTimestampHeaderDefaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :header, wire: "timestamp"}

    define_shape_methods
  end

  class MalformedTimestampHeaderEpochRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :header, wire: "timestamp", format: "epoch-seconds"}

    define_shape_methods
  end

  class MalformedTimestampPathDefaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "timestamp"}

    define_shape_methods
  end

  class MalformedTimestampPathEpochRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "timestamp", format: "epoch-seconds"}

    define_shape_methods
  end

  class MalformedTimestampPathHttpDateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::HttpDateStringConverter, ignore_serialize: true, required: true, http: {location: :label, wire: "timestamp", format: "http-date"}

    define_shape_methods
  end

  class MalformedTimestampQueryDefaultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "timestamp"}

    define_shape_methods
  end

  class MalformedTimestampQueryEpochRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "timestamp", format: "epoch-seconds"}

    define_shape_methods
  end

  class MalformedTimestampQueryHttpDateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::HttpDateStringConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "timestamp", format: "http-date"}

    define_shape_methods
  end

  class MalformedUnionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member union_ : AWS::RestJsonProtocol::SimpleUnion::Type, "union", converter: AWS::RestJsonProtocol::SimpleUnion

    define_shape_methods
  end

  class MediaTypeHeaderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member json : ::String, "json", ignore_serialize: true, http: {location: :header, wire: "X-Json", base64: true}

    define_shape_methods
  end

  class MediaTypeHeaderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member json : ::String, "json", ignore_serialize: true, http: {location: :header, wire: "X-Json", base64: true}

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
        {as_enum_value, Variants::EnumValue, (AWS::RestJsonProtocol::FooEnum | ::String)},
        {as_list_value, Variants::ListValue, ::Array(::String)},
        {as_map_value, Variants::MapValue, ::Hash(::String, ::String)},
        {as_structure_value, Variants::StructureValue, AWS::RestJsonProtocol::GreetingStruct},
        {as_renamed_structure_value, Variants::RenamedStructureValue, AWS::RestJsonProtocol::RenamedGreeting},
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
        getter value : (AWS::RestJsonProtocol::FooEnum | ::String)

        def initialize(@value : (AWS::RestJsonProtocol::FooEnum | ::String))
        end

        include Readers
        override_variant_reader(as_enum_value, (AWS::RestJsonProtocol::FooEnum | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RestJsonProtocol::Converters::FooEnum.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::RestJsonProtocol::Converters::FooEnum.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["enumValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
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
        getter value : AWS::RestJsonProtocol::GreetingStruct

        def initialize(@value : AWS::RestJsonProtocol::GreetingStruct)
        end

        include Readers
        override_variant_reader(as_structure_value, AWS::RestJsonProtocol::GreetingStruct)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RestJsonProtocol::GreetingStruct.new(pull))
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

      class RenamedStructureValue
        getter value : AWS::RestJsonProtocol::RenamedGreeting

        def initialize(@value : AWS::RestJsonProtocol::RenamedGreeting)
        end

        include Readers
        override_variant_reader(as_renamed_structure_value, AWS::RestJsonProtocol::RenamedGreeting)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RestJsonProtocol::RenamedGreeting.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["renamedStructureValue"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::BooleanValue | Variants::NumberValue | Variants::BlobValue | Variants::TimestampValue | Variants::EnumValue | Variants::ListValue | Variants::MapValue | Variants::StructureValue | Variants::RenamedStructureValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {boolean_value, BooleanValue, ::Bool},
      {number_value, NumberValue, ::Int32},
      {blob_value, BlobValue, ::Bytes},
      {timestamp_value, TimestampValue, ::Time},
      {enum_value, EnumValue, (AWS::RestJsonProtocol::FooEnum | ::String)},
      {list_value, ListValue, ::Array(::String)},
      {map_value, MapValue, ::Hash(::String, ::String)},
      {structure_value, StructureValue, AWS::RestJsonProtocol::GreetingStruct},
      {renamed_structure_value, RenamedStructureValue, AWS::RestJsonProtocol::RenamedGreeting},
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
                 when "stringValue"           then Variants::StringValue.new(pull)
                 when "booleanValue"          then Variants::BooleanValue.new(pull)
                 when "numberValue"           then Variants::NumberValue.new(pull)
                 when "blobValue"             then Variants::BlobValue.new(pull)
                 when "timestampValue"        then Variants::TimestampValue.new(pull)
                 when "enumValue"             then Variants::EnumValue.new(pull)
                 when "listValue"             then Variants::ListValue.new(pull)
                 when "mapValue"              then Variants::MapValue.new(pull)
                 when "structureValue"        then Variants::StructureValue.new(pull)
                 when "renamedStructureValue" then Variants::RenamedStructureValue.new(pull)
                 else                              Unknown.new(pull)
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
              in Variants::StringValue           then "stringValue"
              in Variants::BooleanValue          then "booleanValue"
              in Variants::NumberValue           then "numberValue"
              in Variants::BlobValue             then "blobValue"
              in Variants::TimestampValue        then "timestampValue"
              in Variants::EnumValue             then "enumValue"
              in Variants::ListValue             then "listValue"
              in Variants::MapValue              then "mapValue"
              in Variants::StructureValue        then "structureValue"
              in Variants::RenamedStructureValue then "renamedStructureValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestJsonProtocol::MyUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::RestJsonProtocol::MyUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RestJsonProtocol::MyUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RestJsonProtocol::MyUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RestJsonProtocol::MyUnion.to_json(__v, json) } }
        end
      end
    end
  end

  class NestedDefaultsMixin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member dialog : AWS::RestJsonProtocol::Dialog, "dialog", required: true

    member dialog_list : ::Array(AWS::RestJsonProtocol::Dialog), "dialogList", default: ::Array(AWS::RestJsonProtocol::Dialog).new

    member dialog_map : ::Hash(::String, AWS::RestJsonProtocol::Dialog), "dialogMap", default: ::Hash(::String, AWS::RestJsonProtocol::Dialog).new

    define_shape_methods
  end

  class NestedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member greeting : ::String, "greeting"

    member name : ::String, "name"

    define_shape_methods
  end

  class NoInputAndOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class NullAndEmptyHeadersIO
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member a : ::String, "a", ignore_serialize: true, http: {location: :header, wire: "X-A"}

    member b : ::String, "b", ignore_serialize: true, http: {location: :header, wire: "X-B"}

    member c : ::Array(::String), "c", ignore_serialize: true, http: {location: :header, wire: "X-C", list: true}

    define_shape_methods
  end

  class OmitsNullSerializesEmptyStringRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member null_value : ::String, "nullValue", ignore_serialize: true, http: {location: :query, wire: "Null"}

    member empty_string : ::String, "emptyString", ignore_serialize: true, http: {location: :query, wire: "Empty"}

    define_shape_methods
  end

  class OmitsSerializingEmptyListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member query_string_list : ::Array(::String), "queryStringList", ignore_serialize: true, http: {location: :query, wire: "StringList", list: true}

    member query_integer_list : ::Array(::Int32), "queryIntegerList", ignore_serialize: true, http: {location: :query, wire: "IntegerList", list: true}

    member query_double_list : ::Array(::Float64), "queryDoubleList", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter), ignore_serialize: true, http: {location: :query, wire: "DoubleList", list: true}

    member query_boolean_list : ::Array(::Bool), "queryBooleanList", ignore_serialize: true, http: {location: :query, wire: "BooleanList", list: true}

    member query_timestamp_list : ::Array(::Time), "queryTimestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter), ignore_serialize: true, http: {location: :query, wire: "TimestampList", list: true}

    member query_enum_list : ::Array((AWS::RestJsonProtocol::FooEnum | ::String)), "queryEnumList", converter: ::JSON::ArrayConverter(AWS::RestJsonProtocol::Converters::FooEnum), ignore_serialize: true, http: {location: :query, wire: "EnumList", list: true}

    member query_integer_enum_list : ::Array(::Int32), "queryIntegerEnumList", ignore_serialize: true, http: {location: :query, wire: "IntegerEnumList", list: true}

    define_shape_methods
  end

  class OperationWithDefaultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member defaults : AWS::RestJsonProtocol::Defaults, "defaults"

    member client_optional_defaults : AWS::RestJsonProtocol::ClientOptionalDefaults, "clientOptionalDefaults"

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

    member default_enum : (AWS::RestJsonProtocol::TestEnum | ::String), "defaultEnum", default: AWS::RestJsonProtocol::TestEnum::Foo, converter: AWS::RestJsonProtocol::Converters::TestEnum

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
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member top_level : AWS::RestJsonProtocol::TopLevel, "topLevel", required: true

    define_shape_methods
  end

  class OperationWithNestedStructureResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member dialog : AWS::RestJsonProtocol::Dialog, "dialog", required: true

    member dialog_list : ::Array(AWS::RestJsonProtocol::Dialog), "dialogList", default: ::Array(AWS::RestJsonProtocol::Dialog).new

    member dialog_map : ::Hash(::String, AWS::RestJsonProtocol::Dialog), "dialogMap", default: ::Hash(::String, AWS::RestJsonProtocol::Dialog).new

    define_shape_methods
  end

  class PayloadConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member data : ::Int32, "data"

    define_shape_methods
  end

  module PlayerAction
    module Readers
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_protocol_test_form : ::JSON::Any
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Quit the game.
      class Quit
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["quit"] = ::JSON::Any.new({} of ::String => ::JSON::Any)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::Quit | Unknown

    define_variant_factories(
      {quit, Quit, ::Nil},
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
                 when "quit" then Variants::Quit.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PlayerAction",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PlayerAction",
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
              in Variants::Quit then "quit"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestJsonProtocol::PlayerAction::Unknown"))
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
        pull.read_array { arr << ::AWS::RestJsonProtocol::PlayerAction.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RestJsonProtocol::PlayerAction.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RestJsonProtocol::PlayerAction.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RestJsonProtocol::PlayerAction.to_json(__v, json) } }
        end
      end
    end
  end

  class PostPlayerActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member action : AWS::RestJsonProtocol::PlayerAction::Type, "action", converter: AWS::RestJsonProtocol::PlayerAction

    define_shape_methods
  end

  class PostPlayerActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member action : AWS::RestJsonProtocol::PlayerAction::Type, "action", converter: AWS::RestJsonProtocol::PlayerAction, required: true

    define_shape_methods
  end

  class PostUnionWithJsonNameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::RestJsonProtocol::UnionWithJsonName::Type, "value", converter: AWS::RestJsonProtocol::UnionWithJsonName

    define_shape_methods
  end

  class PostUnionWithJsonNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member value : AWS::RestJsonProtocol::UnionWithJsonName::Type, "value", converter: AWS::RestJsonProtocol::UnionWithJsonName, required: true

    define_shape_methods
  end

  class PutWithContentEncodingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member encoding : ::String, "encoding", ignore_serialize: true, http: {location: :header, wire: "Content-Encoding"}

    member data : ::String, "data"

    define_shape_methods
  end

  class QueryIdempotencyTokenAutoFillRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member token : ::String, "token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class QueryParamsAsStringListMapRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member qux : ::String, "qux", ignore_serialize: true, http: {location: :query, wire: "corge"}

    member foo : ::Hash(::String, ::Array(::String)), "foo", ignore_serialize: true, http: {location: :query_params, list_values: true}

    define_shape_methods
  end

  class QueryPrecedenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "foo", ignore_serialize: true, http: {location: :query, wire: "bar"}

    member baz : ::Hash(::String, ::String), "baz", ignore_serialize: true, http: {location: :query_params}

    define_shape_methods
  end

  class RecursiveShapesInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member nested : AWS::RestJsonProtocol::RecursiveShapesInputOutputNested1, "nested"

    define_shape_methods
  end

  class RecursiveShapesInputOutputNested1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "foo"

    member nested : AWS::RestJsonProtocol::RecursiveShapesInputOutputNested2, "nested"

    define_shape_methods
  end

  class RecursiveShapesInputOutputNested2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member bar : ::String, "bar"

    member recursive_member : AWS::RestJsonProtocol::RecursiveShapesInputOutputNested1, "recursiveMember"

    define_shape_methods
  end

  class ResponseCodeHttpFallbackInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    define_shape_methods
  end

  class ResponseCodeRequiredResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member response_code : ::Int32, "responseCode", ignore_serialize: true, required: true, http: {location: :status}

    define_shape_methods
  end

  class SimpleScalarPropertiesInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member foo : ::String, "foo", ignore_serialize: true, http: {location: :header, wire: "X-Foo"}

    member string_value : ::String, "stringValue"

    member true_boolean_value : ::Bool, "trueBooleanValue"

    member false_boolean_value : ::Bool, "falseBooleanValue"

    member byte_value : ::Int8, "byteValue"

    member short_value : ::Int16, "shortValue"

    member integer_value : ::Int32, "integerValue"

    member long_value : ::Int64, "longValue"

    member float_value : ::Float32, "floatValue", converter: AWS::JSON::Float32Converter

    member double_value : ::Float64, "DoubleDribble", converter: AWS::JSON::Float64Converter, test_key: "doubleValue"

    define_shape_methods
  end

  module SimpleUnion
    module Readers
      define_variant_readers(
        {as_int, Variants::Int_, ::Int32},
        {as_string, Variants::String_, ::String},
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
      class Int_
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_int, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["int"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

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
    end

    alias Type = Variants::Int_ | Variants::String_ | Unknown

    define_variant_factories(
      {int, Int_, ::Int32},
      {string, String_, ::String},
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
                 when "int"    then Variants::Int_.new(pull)
                 when "string" then Variants::String_.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SimpleUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SimpleUnion",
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
              in Variants::Int_    then "int"
              in Variants::String_ then "string"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestJsonProtocol::SimpleUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::RestJsonProtocol::SimpleUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RestJsonProtocol::SimpleUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RestJsonProtocol::SimpleUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RestJsonProtocol::SimpleUnion.to_json(__v, json) } }
        end
      end
    end
  end

  class SparseJsonListsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member sparse_string_list : ::Array(::String?), "sparseStringList"

    member sparse_short_list : ::Array(::Int16?), "sparseShortList"

    define_shape_methods
  end

  class SparseJsonMapsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member sparse_struct_map : ::Hash(::String, AWS::RestJsonProtocol::GreetingStruct?), "sparseStructMap"

    member sparse_number_map : ::Hash(::String, ::Int32?), "sparseNumberMap"

    member sparse_boolean_map : ::Hash(::String, ::Bool?), "sparseBooleanMap"

    member sparse_string_map : ::Hash(::String, ::String?), "sparseStringMap"

    member sparse_set_map : ::Hash(::String, ::Array(::String)?), "sparseSetMap"

    define_shape_methods
  end

  class StreamingTraitsInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "blob", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @blob : ::IO? = nil
    define_field_accessors(blob, ::IO)

    def initialize(
      @foo : ::String? = nil,
      @blob : ::IO? = nil,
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

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.foo = AWS::Core::HttpField.from_header(response.headers["X-Foo"]?, ::String)
      result.blob = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.blob = __body_io
      result.foo = AWS::Core::HttpField.from_header(response.headers["X-Foo"]?, ::String)
      result
    end
  end

  class StreamingTraitsRequireLengthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "blob", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @blob : ::IO? = nil
    define_field_accessors(blob, ::IO)

    def initialize(
      @foo : ::String? = nil,
      @blob : ::IO? = nil,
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

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.foo = AWS::Core::HttpField.from_header(response.headers["X-Foo"]?, ::String)
      result.blob = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.blob = __body_io
      result.foo = AWS::Core::HttpField.from_header(response.headers["X-Foo"]?, ::String)
      result
    end
  end

  class StreamingTraitsWithMediaTypeInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "foo", ignore_serialize: true)]
    @foo : ::String? = nil
    define_field_accessors(foo, ::String)

    @[::JSON::Field(key: "blob", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @blob : ::IO? = nil
    define_field_accessors(blob, ::IO)

    def initialize(
      @foo : ::String? = nil,
      @blob : ::IO? = nil,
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

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.foo = AWS::Core::HttpField.from_header(response.headers["X-Foo"]?, ::String)
      result.blob = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.blob = __body_io
      result.foo = AWS::Core::HttpField.from_header(response.headers["X-Foo"]?, ::String)
      result
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::RestJsonProtocol::StringEnum, StringEnum,
    {V, "enumvalue", ""},
  )

  class StringPayloadInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member payload : ::String, "payload", ignore_serialize: true, http: {location: :payload, payload: :string}

    define_shape_methods
  end

  class StructureListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member a : ::String, "value", test_key: "a"

    member b : ::String, "other", test_key: "b"

    define_shape_methods
  end

  class TestBodyStructureInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member test_id : ::String, "testId", ignore_serialize: true, http: {location: :header, wire: "x-amz-test-id"}

    member test_config : AWS::RestJsonProtocol::TestConfig, "testConfig"

    define_shape_methods
  end

  class TestConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member timeout : ::Int32, "timeout"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RestJsonProtocol::TestEnum, TestEnum,
    {Foo, "FOO", ""},
    {Bar, "BAR", ""},
    {Baz, "BAZ", ""},
  )

  class TestNoPayloadInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member test_id : ::String, "testId", ignore_serialize: true, http: {location: :header, wire: "X-Amz-Test-Id"}

    define_shape_methods
  end

  class TestPayloadBlobInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member content_type : ::String, "contentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class TestPayloadStructureInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member test_id : ::String, "testId", ignore_serialize: true, http: {location: :header, wire: "x-amz-test-id"}

    member payload_config : AWS::RestJsonProtocol::PayloadConfig, "payloadConfig", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class TimestampFormatHeadersIO
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member member_epoch_seconds : ::Time, "memberEpochSeconds", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :header, wire: "X-memberEpochSeconds", format: "epoch-seconds"}

    member member_http_date : ::Time, "memberHttpDate", converter: AWS::JSON::HttpDateStringConverter, ignore_serialize: true, http: {location: :header, wire: "X-memberHttpDate", format: "http-date"}

    member member_date_time : ::Time, "memberDateTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :header, wire: "X-memberDateTime", format: "date-time"}

    member default_format : ::Time, "defaultFormat", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :header, wire: "X-defaultFormat"}

    member target_epoch_seconds : ::Time, "targetEpochSeconds", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :header, wire: "X-targetEpochSeconds", format: "epoch-seconds"}

    member target_http_date : ::Time, "targetHttpDate", converter: AWS::JSON::HttpDateStringConverter, ignore_serialize: true, http: {location: :header, wire: "X-targetHttpDate", format: "http-date"}

    member target_date_time : ::Time, "targetDateTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :header, wire: "X-targetDateTime", format: "date-time"}

    define_shape_methods
  end

  class TopLevel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    member dialog : AWS::RestJsonProtocol::Dialog, "dialog", required: true

    member dialog_list : ::Array(AWS::RestJsonProtocol::Dialog), "dialogList", default: ::Array(AWS::RestJsonProtocol::Dialog).new

    member dialog_map : ::Hash(::String, AWS::RestJsonProtocol::Dialog), "dialogMap", default: ::Hash(::String, AWS::RestJsonProtocol::Dialog).new

    define_shape_methods
  end

  # A shared structure that contains a single union member.
  class UnionInputOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member contents : AWS::RestJsonProtocol::MyUnion::Type, "contents", converter: AWS::RestJsonProtocol::MyUnion

    define_shape_methods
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestJsonProtocol::UnionPayload::Unknown"))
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
        pull.read_array { arr << ::AWS::RestJsonProtocol::UnionPayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RestJsonProtocol::UnionPayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RestJsonProtocol::UnionPayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RestJsonProtocol::UnionPayload.to_json(__v, json) } }
        end
      end
    end
  end

  module UnionWithJsonName
    module Readers
      define_variant_readers(
        {as_foo, Variants::Foo, ::String},
        {as_bar, Variants::Bar, ::String},
        {as_baz, Variants::Baz, ::String},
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
      class Foo
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_foo, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["foo"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class Bar
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_bar, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["bar"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class Baz
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_baz, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["baz"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::Foo | Variants::Bar | Variants::Baz | Unknown

    define_variant_factories(
      {foo, Foo, ::String},
      {bar, Bar, ::String},
      {baz, Baz, ::String},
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
                 when "FOO"  then Variants::Foo.new(pull)
                 when "bar"  then Variants::Bar.new(pull)
                 when "_baz" then Variants::Baz.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UnionWithJsonName",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UnionWithJsonName",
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
              in Variants::Foo then "FOO"
              in Variants::Bar then "bar"
              in Variants::Baz then "_baz"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestJsonProtocol::UnionWithJsonName::Unknown"))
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
        pull.read_array { arr << ::AWS::RestJsonProtocol::UnionWithJsonName.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RestJsonProtocol::UnionWithJsonName.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RestJsonProtocol::UnionWithJsonName.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RestJsonProtocol::UnionWithJsonName.to_json(__v, json) } }
        end
      end
    end
  end

  class RenamedGreeting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member salutation : ::String, "salutation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RestJsonProtocol::FooEnum, FooEnum,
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RestJsonProtocol::FooUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::RestJsonProtocol::FooUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RestJsonProtocol::FooUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RestJsonProtocol::FooUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RestJsonProtocol::FooUnion.to_json(__v, json) } }
        end
      end
    end
  end

  class GreetingStruct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member hi : ::String, "hi"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RestJsonProtocol::ApiKeySourceType, ApiKeySourceType,
    {Header, "HEADER", ""},
    {Authorizer, "AUTHORIZER", ""},
  )

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member message : ::String, "message"

    define_shape_methods
  end

  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  class EndpointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member types : ::Array((AWS::RestJsonProtocol::EndpointType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::RestJsonProtocol::Converters::EndpointType)

    member vpc_endpoint_ids : ::Array(::String), "vpcEndpointIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RestJsonProtocol::EndpointType, EndpointType,
    {Regional, "REGIONAL", ""},
    {Edge, "EDGE", ""},
    {Private, "PRIVATE", ""},
  )

  class GetRestApisRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member position : ::String, "position", ignore_serialize: true, http: {location: :query, wire: "position"}

    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    define_shape_methods
  end

  class RestApi
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member id : ::String, "id"

    member name : ::String, "name"

    member description : ::String, "description"

    member created_date : ::Time, "createdDate", converter: AWS::JSON::EpochSecondsConverter

    member version : ::String, "version"

    member warnings : ::Array(::String), "warnings"

    member binary_media_types : ::Array(::String), "binaryMediaTypes"

    member minimum_compression_size : ::Int32, "minimumCompressionSize"

    member api_key_source : (AWS::RestJsonProtocol::ApiKeySourceType | ::String), "apiKeySource", converter: AWS::RestJsonProtocol::Converters::ApiKeySourceType

    member endpoint_configuration : AWS::RestJsonProtocol::EndpointConfiguration, "endpointConfiguration"

    member policy : ::String, "policy"

    member tags : ::Hash(::String, ::String), "tags"

    member disable_execute_api_endpoint : ::Bool, "disableExecuteApiEndpoint"

    define_shape_methods
  end

  class RestApis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member items : ::Array(AWS::RestJsonProtocol::RestApi), "item", test_key: "items"

    member position : ::String, "position"

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member retry_after_seconds : ::String, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    member message : ::String, "message"

    define_shape_methods
  end

  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message", http: true
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member message : ::String, "message"

    define_shape_methods
  end

  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  class ArchiveCreationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member location : ::String, "location", ignore_serialize: true, http: {location: :header, wire: "Location"}

    member checksum : ::String, "checksum", ignore_serialize: true, http: {location: :header, wire: "x-amz-sha256-tree-hash"}

    member archive_id : ::String, "archiveId", ignore_serialize: true, http: {location: :header, wire: "x-amz-archive-id"}

    define_shape_methods
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member type_ : ::String, "type"

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "message"
  end

  struct MissingParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member type_ : ::String, "type"

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  class MissingParameterValueException < ServiceError
    json_error MissingParameterValueExceptionPayload, message: message, message_key: "message"
  end

  struct RequestTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member type_ : ::String, "type"

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  class RequestTimeoutException < ServiceError
    json_error RequestTimeoutExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member type_ : ::String, "type"

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member type_ : ::String, "type"

    member code : ::String, "code"

    member message : ::String, "message"

    define_shape_methods
  end

  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  class UploadArchiveInput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "vaultName", ignore_serialize: true)]
    @vault_name : ::String? = nil
    define_field_accessors(vault_name, ::String)

    # **Required.**
    @[::JSON::Field(key: "accountId", ignore_serialize: true)]
    @account_id : ::String? = nil
    define_field_accessors(account_id, ::String)

    @[::JSON::Field(key: "archiveDescription", ignore_serialize: true)]
    @archive_description : ::String? = nil
    define_field_accessors(archive_description, ::String)

    @[::JSON::Field(key: "checksum", ignore_serialize: true)]
    @checksum : ::String? = nil
    define_field_accessors(checksum, ::String)

    @[::JSON::Field(key: "body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    def initialize(
      @vault_name : ::String? = nil,
      @account_id : ::String? = nil,
      @archive_description : ::String? = nil,
      @checksum : ::String? = nil,
      @body : ::IO? = nil,
    )
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.archive_description = AWS::Core::HttpField.from_header(response.headers["x-amz-archive-description"]?, ::String)
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-sha256-tree-hash"]?, ::String)
      result.body = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.archive_description = AWS::Core::HttpField.from_header(response.headers["x-amz-archive-description"]?, ::String)
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-sha256-tree-hash"]?, ::String)
      result
    end
  end

  class UploadMultipartPartInput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    # **Required.**
    @[::JSON::Field(key: "accountId", ignore_serialize: true)]
    @account_id : ::String? = nil
    define_field_accessors(account_id, ::String)

    # **Required.**
    @[::JSON::Field(key: "vaultName", ignore_serialize: true)]
    @vault_name : ::String? = nil
    define_field_accessors(vault_name, ::String)

    # **Required.**
    @[::JSON::Field(key: "uploadId", ignore_serialize: true)]
    @upload_id : ::String? = nil
    define_field_accessors(upload_id, ::String)

    @[::JSON::Field(key: "checksum", ignore_serialize: true)]
    @checksum : ::String? = nil
    define_field_accessors(checksum, ::String)

    @[::JSON::Field(key: "range", ignore_serialize: true)]
    @range : ::String? = nil
    define_field_accessors(range, ::String)

    @[::JSON::Field(key: "body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    def initialize(
      @account_id : ::String? = nil,
      @vault_name : ::String? = nil,
      @upload_id : ::String? = nil,
      @checksum : ::String? = nil,
      @range : ::String? = nil,
      @body : ::IO? = nil,
    )
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-sha256-tree-hash"]?, ::String)
      result.range = AWS::Core::HttpField.from_header(response.headers["Content-Range"]?, ::String)
      result.body = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-sha256-tree-hash"]?, ::String)
      result.range = AWS::Core::HttpField.from_header(response.headers["Content-Range"]?, ::String)
      result
    end
  end

  class UploadMultipartPartOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http
    include ::AWS::Core::ProtocolTestForm

    member checksum : ::String, "checksum", ignore_serialize: true, http: {location: :header, wire: "x-amz-sha256-tree-hash"}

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
    member field_list : ::Array(AWS::RestJsonProtocol::ValidationExceptionField), "fieldList"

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
