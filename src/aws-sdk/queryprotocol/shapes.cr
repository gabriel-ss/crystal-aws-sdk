require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::QueryProtocol
  # The possible delimiters for an ARN resource segment.
  ::AWS::Core.define_aws_enum(::AWS::QueryProtocol::ResourceDelimiter, ResourceDelimiter,
    {ForwardSlash, "/", "The `/` character."},
    {Colon, ":", "The `:` character."},
  )

  # Structure representing the configuration of resource specific tagging
  # APIs
  class TaggableApiConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    member resource_delimiter : (AWS::QueryProtocol::ResourceDelimiter | ::String), "resourceDelimiter", converter: AWS::QueryProtocol::Converters::ResourceDelimiter

    # Set to true to indicate that an ARN may be reused for different
    # instances of a resource.
    member reusable : ::Bool, "reusable"

    define_shape_methods
  end

  # Marks a string as containing an ARN.
  class ArnReference
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Indicates that the target operation should use the client's endpoint
  # discovery logic.
  class ClientDiscoveredEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Defines a service, resource, or operation as operating on the control
  # plane.
  class ControlPlane
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Designates the target as containing data of a known classification
  # level.
  ::AWS::Core.define_aws_enum(::AWS::QueryProtocol::Data, Data,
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
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An AWS service is defined using the `aws.api#service` trait. This trait
  # provides information about the service like the name used to generate
  # AWS SDK client classes and the namespace used in ARNs.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    # The `property` property is a string value that identifies which
    # resource property represents tags for the resource.
    member property : ::String, "property"

    # Specifies configuration for resource specific tagging APIs if the
    # resource has them.
    member api_config : AWS::QueryProtocol::TaggableApiConfig, "apiConfig"

    # Flag indicating if the resource is not able to carry AWS system level.
    # Used by service principals. Default value is `false`
    member disable_system_tags : ::Bool, "disableSystemTags"

    define_shape_methods
  end

  # Configures an Amazon Cognito User Pools auth scheme.
  class CognitoUserPools
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Indicates the response body from S3 is not wrapped in the
  # aws-restxml-protocol operation-level XML node. Intended to only be used
  # by AWS S3.
  class S3UnwrappedXmlOutput
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QueryProtocol::ChecksumAlgorithm, ChecksumAlgorithm,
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
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Enable backward compatibility when migrating from awsQuery to the
  # awsJson protocol or Smithy RPC v2 CBOR.
  class AwsQueryCompatible
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides the value in the 'Code' distinguishing field and HTTP response
  # code for an operation error.
  class AwsQueryError
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Indicates that an operation supports checksum validation.
  class HttpChecksum
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    member response_algorithms : ::Array((AWS::QueryProtocol::ChecksumAlgorithm | ::String)), "responseAlgorithms", converter: ::JSON::ArrayConverter(AWS::QueryProtocol::Converters::ChecksumAlgorithm)

    define_shape_methods
  end

  # A RESTful protocol that sends JSON in structured payloads.
  class RestJson1
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    # This is the time that should be set during the course of the test.
    # This is important for things like signing where the clock time impacts
    # the result.
    member clock_time : ::Time, "clockTime", converter: AWS::JSON::EpochSecondsConverter

    member scoped_config : AWS::QueryProtocol::ScopedConfig, "scopedConfig"

    define_shape_methods
  end

  # Configuration that is set on the constructed client.
  class ClientConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    member aws_access_key_id : ::String, "aws_access_key_id"

    member aws_secret_access_key : ::String, "aws_secret_access_key"

    member aws_session_token : ::String, "aws_session_token"

    member region : ::String, "region"

    member s3 : AWS::QueryProtocol::S3Config, "s3"

    member retry_config : AWS::QueryProtocol::RetryConfig, "retry_config"

    member aws_profile : ::String, "aws_profile"

    define_shape_methods
  end

  # Config settings that can be set as environment variables.
  class EnvironmentConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    member aws_access_key_id : ::String, "AWS_ACCESS_KEY_ID"

    member aws_secret_access_key : ::String, "AWS_SECRET_ACCESS_KEY"

    member aws_default_region : ::String, "AWS_DEFAULT_REGION"

    member aws_retry_mode : (AWS::QueryProtocol::RetryMode | ::String), "AWS_RETRY_MODE", converter: AWS::QueryProtocol::Converters::RetryMode

    member aws_session_token : ::String, "AWS_SESSION_TOKEN"

    member aws_profile : ::String, "AWS_PROFILE"

    define_shape_methods
  end

  # Vendor params to use when making assertions about error code or query
  # error type.
  class ErrorCodeParams
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    member aws_access_key_id : ::String, "aws_access_key_id"

    member aws_secret_access_key : ::String, "aws_secret_access_key"

    member aws_session_token : ::String, "aws_session_token"

    member region : ::String, "region"

    member s3 : AWS::QueryProtocol::S3Config, "s3"

    member retry_mode : (AWS::QueryProtocol::RetryMode | ::String), "retry_mode", converter: AWS::QueryProtocol::Converters::RetryMode

    member max_attempts : ::Int16, "max_attempts"

    define_shape_methods
  end

  # Configuration that is set for the scope of a single operation.
  class OperationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    member s3 : AWS::QueryProtocol::S3Config, "s3"

    define_shape_methods
  end

  # Configuration specific to retries.
  class RetryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    member mode : (AWS::QueryProtocol::RetryMode | ::String), "mode", converter: AWS::QueryProtocol::Converters::RetryMode

    member max_attempts : ::Int16, "max_attempts"

    define_shape_methods
  end

  # Controls the strategy used for retries.
  ::AWS::Core.define_aws_enum(::AWS::QueryProtocol::RetryMode, RetryMode,
    {Legacy, "legacy", ""},
    {Standard, "standard", ""},
    {Adaptive, "adaptive", ""},
  )

  # Controls the S3 addressing bucket style.
  ::AWS::Core.define_aws_enum(::AWS::QueryProtocol::S3AddressingStyle, S3AddressingStyle,
    {Auto, "auto", ""},
    {Path, "path", ""},
    {Virtual, "virtual", ""},
  )

  # Configuration specific to S3.
  class S3Config
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    member addressing_style : (AWS::QueryProtocol::S3AddressingStyle | ::String), "addressing_style", converter: AWS::QueryProtocol::Converters::S3AddressingStyle

    member use_accelerate_endpoint : ::Bool, "use_accelerate_endpoint"

    member use_dualstack_endpoint : ::Bool, "use_dualstack_endpoint"

    define_shape_methods
  end

  # Config settings that are scoped to different sources, such as
  # environment variables or the AWS config file.
  class ScopedConfig
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

    member environment : AWS::QueryProtocol::EnvironmentConfig, "environment"

    member config_file : ::Hash(::String, AWS::QueryProtocol::FileConfigSettings), "configFile"

    member credentials_file : ::Hash(::String, AWS::QueryProtocol::FileConfigSettings), "credentialsFile"

    member client : AWS::QueryProtocol::ClientConfig, "client"

    member operation : AWS::QueryProtocol::OperationConfig, "operation"

    define_shape_methods
  end

  class ComplexErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding
    include ::AWS::Core::ProtocolTestForm

    member top_level : ::String, "TopLevel",
      xml_read: {name: "TopLevel", kind: :read_text}

    member nested : AWS::QueryProtocol::ComplexNestedErrorData, "Nested",
      xml_read: {name: "Nested", kind: :struct}

    define_shape_methods
  end

  # This error is thrown when a request is invalid.
  class ComplexError < ServiceError
    query_error ComplexErrorPayload
  end

  class ComplexNestedErrorData
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member foo : ::String, "Foo",
      xml_read: {name: "Foo", kind: :read_text}

    define_shape_methods
  end

  class CustomCodeError < ServiceError
    query_error
  end

  class DatetimeOffsetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member datetime : ::Time, "datetime", converter: AWS::JSON::DateTimeStringConverter,
      xml_read: {name: "datetime", kind: :read_time}

    define_shape_methods
  end

  class EmptyInputAndEmptyOutputRequest
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class EmptyInputAndEmptyOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class FlattenedXmlMapResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm

    @[::JSON::Field(key: "myMap", converter: ::JSON::HashValueConverter(AWS::QueryProtocol::Converters::FooEnum))]
    @my_map : ::Hash(::String, (AWS::QueryProtocol::FooEnum | ::String))? = nil
    define_field_accessors(my_map, ::Hash(::String, (AWS::QueryProtocol::FooEnum | ::String)))

    def initialize(
      @my_map : ::Hash(::String, (AWS::QueryProtocol::FooEnum | ::String))? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_xml(reader : ::XML::Reader) : self
      __var_my_map : ::Hash(::String, (AWS::QueryProtocol::FooEnum | ::String))? = nil

      AWS::Core::XML.each_child_element(reader) do |__name|
        case __name
        when "myMap" then AWS::Core::XML.read_map_entry(reader, (__var_my_map ||= ::Hash(::String, (AWS::QueryProtocol::FooEnum | ::String)).new), key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) })
        else              AWS::Core::XML.skip_element(reader)
        end
      end

      new(
        __var_my_map,
      )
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
  end

  class FractionalSecondsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member datetime : ::Time, "datetime", converter: AWS::JSON::DateTimeStringConverter,
      xml_read: {name: "datetime", kind: :read_time}

    define_shape_methods
  end

  class GreetingWithErrorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member greeting : ::String, "greeting",
      xml_read: {name: "greeting", kind: :read_text}

    define_shape_methods
  end

  class HostLabelRequest
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member label : ::String, "label", required: true, host_label: true,
      query: {key: "label", kind: :scalar}

    define_shape_methods
  end

  class IgnoresWrappingXmlNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member foo : ::String, "foo",
      xml_read: {name: "foo", kind: :read_text}

    define_shape_methods
  end

  # This error is thrown when an invalid greeting value is provided.
  class InvalidGreeting < ServiceError
    query_error
  end

  class NestedStructWithList
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    member list_arg : ::Array(::String), "ListArg",
      query: {key: "ListArg", kind: :list}

    define_shape_methods
  end

  class NestedStructWithMap
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    member map_arg : ::Hash(::String, ::String), "MapArg",
      query: {key: "MapArg", kind: :map}

    define_shape_methods
  end

  class NestedStructuresRequest
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    member nested : AWS::QueryProtocol::StructArg, "Nested",
      query: {key: "Nested", kind: :nested}

    define_shape_methods
  end

  class NoInputAndOutputRequest
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  class NoInputAndOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class PutWithContentEncodingRequest
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    member encoding : ::String, "encoding",
      query: {key: "encoding", kind: :scalar}

    member data : ::String, "data",
      query: {key: "data", kind: :scalar}

    define_shape_methods
  end

  class QueryIdempotencyTokenAutoFillRequest
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    member token : ::String, "token",
      query: {key: "token", kind: :scalar}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class QueryListsRequest
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    member list_arg : ::Array(::String), "ListArg",
      query: {key: "ListArg", kind: :list}

    member complex_list_arg : ::Array(AWS::QueryProtocol::GreetingStruct), "ComplexListArg",
      query: {key: "ComplexListArg", kind: :list}

    member flattened_list_arg : ::Array(::String), "FlattenedListArg",
      query: {key: "FlattenedListArg", kind: :list, flattened: true}

    member list_arg_with_xml_name_member : ::Array(::String), "ListArgWithXmlNameMember",
      query: {key: "ListArgWithXmlNameMember", kind: :list, member_name: "item"}

    member flattened_list_arg_with_xml_name : ::Array(::String), "Hi", test_key: "FlattenedListArgWithXmlName",
      query: {key: "Hi", kind: :list, member_name: "item", flattened: true}

    member nested_with_list : AWS::QueryProtocol::NestedStructWithList, "NestedWithList",
      query: {key: "NestedWithList", kind: :nested}

    define_shape_methods
  end

  class QueryMapsRequest
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    member map_arg : ::Hash(::String, ::String), "MapArg",
      query: {key: "MapArg", kind: :map}

    member renamed_map_arg : ::Hash(::String, ::String), "Foo", test_key: "RenamedMapArg",
      query: {key: "Foo", kind: :map}

    member complex_map_arg : ::Hash(::String, AWS::QueryProtocol::GreetingStruct), "ComplexMapArg",
      query: {key: "ComplexMapArg", kind: :map}

    member map_with_xml_member_name : ::Hash(::String, ::String), "MapWithXmlMemberName",
      query: {key: "MapWithXmlMemberName", kind: :map, key_name: "K", value_name: "V"}

    member flattened_map : ::Hash(::String, ::String), "FlattenedMap",
      query: {key: "FlattenedMap", kind: :map, flattened: true}

    member flattened_map_with_xml_name : ::Hash(::String, ::String), "Hi", test_key: "FlattenedMapWithXmlName",
      query: {key: "Hi", kind: :map, key_name: "K", value_name: "V", flattened: true}

    member map_of_lists : ::Hash(::String, ::Array(::String)), "MapOfLists",
      query: {key: "MapOfLists", kind: :map}

    member nested_struct_with_map : AWS::QueryProtocol::NestedStructWithMap, "NestedStructWithMap",
      query: {key: "NestedStructWithMap", kind: :nested}

    define_shape_methods
  end

  class QueryTimestampsRequest
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    member normal_format : ::Time, "normalFormat", converter: AWS::JSON::EpochSecondsConverter,
      query: {key: "normalFormat", kind: :scalar}

    member epoch_member : ::Time, "epochMember", converter: AWS::JSON::EpochSecondsConverter,
      query: {key: "epochMember", kind: :scalar, format: "epoch-seconds"}

    member epoch_target : ::Time, "epochTarget", converter: AWS::JSON::EpochSecondsConverter,
      query: {key: "epochTarget", kind: :scalar, format: "epoch-seconds"}

    define_shape_methods
  end

  class RecursiveXmlShapesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member nested : AWS::QueryProtocol::RecursiveXmlShapesOutputNested1, "nested",
      xml_read: {name: "nested", kind: :struct}

    define_shape_methods
  end

  class RecursiveXmlShapesOutputNested1
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member foo : ::String, "foo",
      xml_read: {name: "foo", kind: :read_text}

    member nested : AWS::QueryProtocol::RecursiveXmlShapesOutputNested2, "nested",
      xml_read: {name: "nested", kind: :struct}

    define_shape_methods
  end

  class RecursiveXmlShapesOutputNested2
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member bar : ::String, "bar",
      xml_read: {name: "bar", kind: :read_text}

    member recursive_member : AWS::QueryProtocol::RecursiveXmlShapesOutputNested1, "recursiveMember",
      xml_read: {name: "recursiveMember", kind: :struct}

    define_shape_methods
  end

  class SimpleInputParamsRequest
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    member foo : ::String, "Foo",
      query: {key: "Foo", kind: :scalar}

    member bar : ::String, "Bar",
      query: {key: "Bar", kind: :scalar}

    member baz : ::Bool, "Baz",
      query: {key: "Baz", kind: :scalar}

    member bam : ::Int32, "Bam",
      query: {key: "Bam", kind: :scalar}

    member float_value : ::Float32, "FloatValue", converter: AWS::JSON::Float32Converter,
      query: {key: "FloatValue", kind: :scalar}

    member boo : ::Float64, "Boo", converter: AWS::JSON::Float64Converter,
      query: {key: "Boo", kind: :scalar}

    member qux : ::Bytes, "Qux", converter: AWS::JSON::Base64Converter,
      query: {key: "Qux", kind: :scalar}

    member foo_enum : (AWS::QueryProtocol::FooEnum | ::String), "FooEnum", converter: AWS::QueryProtocol::Converters::FooEnum,
      query: {key: "FooEnum", kind: :scalar}

    member integer_enum : ::Int32, "IntegerEnum",
      query: {key: "IntegerEnum", kind: :scalar}

    define_shape_methods
  end

  class SimpleScalarXmlPropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member string_value : ::String, "stringValue",
      xml_read: {name: "stringValue", kind: :read_text}

    member empty_string_value : ::String, "emptyStringValue",
      xml_read: {name: "emptyStringValue", kind: :read_text}

    member true_boolean_value : ::Bool, "trueBooleanValue",
      xml_read: {name: "trueBooleanValue", kind: :read_bool}

    member false_boolean_value : ::Bool, "falseBooleanValue",
      xml_read: {name: "falseBooleanValue", kind: :read_bool}

    member byte_value : ::Int8, "byteValue",
      xml_read: {name: "byteValue", kind: :read_i8}

    member short_value : ::Int16, "shortValue",
      xml_read: {name: "shortValue", kind: :read_i16}

    member integer_value : ::Int32, "integerValue",
      xml_read: {name: "integerValue", kind: :read_i32}

    member long_value : ::Int64, "longValue",
      xml_read: {name: "longValue", kind: :read_i64}

    member float_value : ::Float32, "floatValue", converter: AWS::JSON::Float32Converter,
      xml_read: {name: "floatValue", kind: :read_f32}

    member double_value : ::Float64, "DoubleDribble", converter: AWS::JSON::Float64Converter, test_key: "doubleValue",
      xml_read: {name: "DoubleDribble", kind: :read_f64}

    define_shape_methods
  end

  class StructArg
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    member string_arg : ::String, "StringArg",
      query: {key: "StringArg", kind: :scalar}

    member other_arg : ::Bool, "OtherArg",
      query: {key: "OtherArg", kind: :scalar}

    member recursive_arg : AWS::QueryProtocol::StructArg, "RecursiveArg",
      query: {key: "RecursiveArg", kind: :nested}

    define_shape_methods
  end

  class StructureListMember
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member a : ::String, "value", test_key: "a",
      xml_read: {name: "value", kind: :read_text}

    member b : ::String, "other", test_key: "b",
      xml_read: {name: "other", kind: :read_text}

    define_shape_methods
  end

  class XmlBlobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter,
      xml_read: {name: "data", kind: :read_bytes}

    define_shape_methods
  end

  class XmlEnumsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member foo_enum1 : (AWS::QueryProtocol::FooEnum | ::String), "fooEnum1", converter: AWS::QueryProtocol::Converters::FooEnum,
      xml_read: {name: "fooEnum1", kind: :enum}

    member foo_enum2 : (AWS::QueryProtocol::FooEnum | ::String), "fooEnum2", converter: AWS::QueryProtocol::Converters::FooEnum,
      xml_read: {name: "fooEnum2", kind: :enum}

    member foo_enum3 : (AWS::QueryProtocol::FooEnum | ::String), "fooEnum3", converter: AWS::QueryProtocol::Converters::FooEnum,
      xml_read: {name: "fooEnum3", kind: :enum}

    member foo_enum_list : ::Array((AWS::QueryProtocol::FooEnum | ::String)), "fooEnumList", converter: ::JSON::ArrayConverter(AWS::QueryProtocol::Converters::FooEnum),
      xml_read: {name: "fooEnumList", kind: :list, elem: :enum}

    member foo_enum_set : ::Array((AWS::QueryProtocol::FooEnum | ::String)), "fooEnumSet", converter: ::JSON::ArrayConverter(AWS::QueryProtocol::Converters::FooEnum),
      xml_read: {name: "fooEnumSet", kind: :list, elem: :enum}

    member foo_enum_map : ::Hash(::String, (AWS::QueryProtocol::FooEnum | ::String)), "fooEnumMap", converter: ::JSON::HashValueConverter(AWS::QueryProtocol::Converters::FooEnum),
      xml_read: {name: "fooEnumMap", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { (__enum_v = AWS::Core::XML.read_text(reader); FooEnum.parse?(__enum_v) || ::AWS::Core::ForwardCompat.unknown_enum_fallback(FooEnum, __enum_v)) })}

    define_shape_methods
  end

  class XmlIntEnumsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member int_enum1 : ::Int32, "intEnum1",
      xml_read: {name: "intEnum1", kind: :read_i32}

    member int_enum2 : ::Int32, "intEnum2",
      xml_read: {name: "intEnum2", kind: :read_i32}

    member int_enum3 : ::Int32, "intEnum3",
      xml_read: {name: "intEnum3", kind: :read_i32}

    member int_enum_list : ::Array(::Int32), "intEnumList",
      xml_read: {name: "intEnumList", kind: :list, elem: :read_i32}

    member int_enum_set : ::Array(::Int32), "intEnumSet",
      xml_read: {name: "intEnumSet", kind: :list, elem: :read_i32}

    member int_enum_map : ::Hash(::String, ::Int32), "intEnumMap",
      xml_read: {name: "intEnumMap", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_i32(reader) })}

    define_shape_methods
  end

  class XmlListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member string_list : ::Array(::String), "stringList",
      xml_read: {name: "stringList", kind: :list, elem: :read_text}

    member string_set : ::Array(::String), "stringSet",
      xml_read: {name: "stringSet", kind: :list, elem: :read_text}

    member integer_list : ::Array(::Int32), "integerList",
      xml_read: {name: "integerList", kind: :list, elem: :read_i32}

    member boolean_list : ::Array(::Bool), "booleanList",
      xml_read: {name: "booleanList", kind: :list, elem: :read_bool}

    member timestamp_list : ::Array(::Time), "timestampList", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter),
      xml_read: {name: "timestampList", kind: :list, elem: :read_time}

    member enum_list : ::Array((AWS::QueryProtocol::FooEnum | ::String)), "enumList", converter: ::JSON::ArrayConverter(AWS::QueryProtocol::Converters::FooEnum),
      xml_read: {name: "enumList", kind: :list, elem: :enum}

    member int_enum_list : ::Array(::Int32), "intEnumList",
      xml_read: {name: "intEnumList", kind: :list, elem: :read_i32}

    member nested_string_list : ::Array(::Array(::String)), "nestedStringList",
      xml_read: {name: "nestedStringList", kind: :expr, expr: (([] of ::Array(::String)).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << (([] of ::String).tap { |__arr| AWS::Core::XML.each_child_element(reader) { __arr << AWS::Core::XML.read_text(reader) } }) } })}

    member renamed_list_members : ::Array(::String), "renamed", test_key: "renamedListMembers",
      xml_read: {name: "renamed", kind: :list, elem: :read_text}

    member flattened_list : ::Array(::String), "flattenedList",
      xml_read: {name: "flattenedList", flattened: true, elem: :read_text}

    member flattened_list2 : ::Array(::String), "customName", test_key: "flattenedList2",
      xml_read: {name: "customName", flattened: true, elem: :read_text}

    member flattened_list_with_member_namespace : ::Array(::String), "flattenedListWithMemberNamespace",
      xml_read: {name: "flattenedListWithMemberNamespace", flattened: true, elem: :read_text}

    member flattened_list_with_namespace : ::Array(::String), "flattenedListWithNamespace",
      xml_read: {name: "flattenedListWithNamespace", flattened: true, elem: :read_text}

    member structure_list : ::Array(AWS::QueryProtocol::StructureListMember), "myStructureList", test_key: "structureList",
      xml_read: {name: "myStructureList", kind: :list, elem: :struct}

    define_shape_methods
  end

  class XmlMapsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member my_map : ::Hash(::String, AWS::QueryProtocol::GreetingStruct), "myMap",
      xml_read: {name: "myMap", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { GreetingStruct.from_xml(reader) })}

    define_shape_methods
  end

  class XmlMapsXmlNameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member my_map : ::Hash(::String, AWS::QueryProtocol::GreetingStruct), "myMap",
      xml_read: {name: "myMap", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "Attribute", value_name: "Setting", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { GreetingStruct.from_xml(reader) })}

    define_shape_methods
  end

  class XmlNamespaceNested
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member foo : ::String, "foo",
      xml_read: {name: "foo", kind: :read_text}

    member values : ::Array(::String), "values",
      xml_read: {name: "values", kind: :list, elem: :read_text}

    define_shape_methods
  end

  class XmlNamespacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member nested : AWS::QueryProtocol::XmlNamespaceNested, "nested",
      xml_read: {name: "nested", kind: :struct}

    define_shape_methods
  end

  class XmlTimestampsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member normal : ::Time, "normal", converter: AWS::JSON::EpochSecondsConverter,
      xml_read: {name: "normal", kind: :read_time}

    member date_time : ::Time, "dateTime", converter: AWS::JSON::DateTimeStringConverter,
      xml_read: {name: "dateTime", kind: :read_time}

    member date_time_on_target : ::Time, "dateTimeOnTarget", converter: AWS::JSON::DateTimeStringConverter,
      xml_read: {name: "dateTimeOnTarget", kind: :read_time}

    member epoch_seconds : ::Time, "epochSeconds", converter: AWS::JSON::EpochSecondsConverter,
      xml_read: {name: "epochSeconds", kind: :read_epoch_seconds}

    member epoch_seconds_on_target : ::Time, "epochSecondsOnTarget", converter: AWS::JSON::EpochSecondsConverter,
      xml_read: {name: "epochSecondsOnTarget", kind: :read_epoch_seconds}

    member http_date : ::Time, "httpDate", converter: AWS::JSON::HttpDateStringConverter,
      xml_read: {name: "httpDate", kind: :read_http_date}

    member http_date_on_target : ::Time, "httpDateOnTarget", converter: AWS::JSON::HttpDateStringConverter,
      xml_read: {name: "httpDateOnTarget", kind: :read_http_date}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QueryProtocol::FooEnum, FooEnum,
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
      include ::AWS::Core::QueryEncodable

      def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end

      def to_protocol_test_form : ::JSON::Any
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      class String_
        include ::AWS::Core::QueryEncodable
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

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "string"])
        end
      end

      class Integer
        include ::AWS::Core::QueryEncodable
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

        def encode_query_into(params : ::URI::Params, key_path : ::Array(::String)) : ::Nil
          ::AWS::Core::QueryEncoder.encode(value, params, [*key_path, "integer"])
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QueryProtocol::FooUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::QueryProtocol::FooUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QueryProtocol::FooUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QueryProtocol::FooUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QueryProtocol::FooUnion.to_json(__v, json) } }
        end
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
    include ::AWS::Core::QueryEncodable
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member hi : ::String, "hi",
      query: {key: "hi", kind: :scalar},
      xml_read: {name: "hi", kind: :read_text}

    define_shape_methods
  end

  class ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding
    include ::AWS::Core::ProtocolTestForm

    # A list of specific failures encountered while validating the input. A
    # member can appear in this list more than once if it failed to satisfy
    # multiple constraints.
    member field_list : ::Array(AWS::QueryProtocol::ValidationExceptionField), "fieldList",
      xml_read: {name: "fieldList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # A standard error for input validation failures. This should be thrown by
  # services when a member of the input structure falls outside of the
  # modeled or documented constraints.
  class ValidationException < ServiceError
    query_error ValidationExceptionPayload
  end

  # Describes one specific validation failure for an input member.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ProtocolTestForm
    include ::AWS::Core::ShapeDSL::Lazy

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
