require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::UnionStressJSON
  # The possible delimiters for an ARN resource segment.
  ::AWS::Core.define_aws_enum(::AWS::UnionStressJSON::ResourceDelimiter, ResourceDelimiter,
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
    member resource_delimiter : (AWS::UnionStressJSON::ResourceDelimiter | ::String), "resourceDelimiter", converter: AWS::UnionStressJSON::Converters::ResourceDelimiter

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
  ::AWS::Core.define_aws_enum(::AWS::UnionStressJSON::Data, Data,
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
    member api_config : AWS::UnionStressJSON::TaggableApiConfig, "apiConfig"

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

  ::AWS::Core.define_aws_enum(::AWS::UnionStressJSON::ChecksumAlgorithm, ChecksumAlgorithm,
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
    member response_algorithms : ::Array((AWS::UnionStressJSON::ChecksumAlgorithm | ::String)), "responseAlgorithms", converter: ::JSON::ArrayConverter(AWS::UnionStressJSON::Converters::ChecksumAlgorithm)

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

    member scoped_config : AWS::UnionStressJSON::ScopedConfig, "scopedConfig"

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

    member s3 : AWS::UnionStressJSON::S3Config, "s3"

    member retry_config : AWS::UnionStressJSON::RetryConfig, "retry_config"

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

    member aws_retry_mode : (AWS::UnionStressJSON::RetryMode | ::String), "AWS_RETRY_MODE", converter: AWS::UnionStressJSON::Converters::RetryMode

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

    member s3 : AWS::UnionStressJSON::S3Config, "s3"

    member retry_mode : (AWS::UnionStressJSON::RetryMode | ::String), "retry_mode", converter: AWS::UnionStressJSON::Converters::RetryMode

    member max_attempts : ::Int16, "max_attempts"

    define_shape_methods
  end

  # Configuration that is set for the scope of a single operation.
  class OperationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member s3 : AWS::UnionStressJSON::S3Config, "s3"

    define_shape_methods
  end

  # Configuration specific to retries.
  class RetryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member mode : (AWS::UnionStressJSON::RetryMode | ::String), "mode", converter: AWS::UnionStressJSON::Converters::RetryMode

    member max_attempts : ::Int16, "max_attempts"

    define_shape_methods
  end

  # Controls the strategy used for retries.
  ::AWS::Core.define_aws_enum(::AWS::UnionStressJSON::RetryMode, RetryMode,
    {Legacy, "legacy", ""},
    {Standard, "standard", ""},
    {Adaptive, "adaptive", ""},
  )

  # Controls the S3 addressing bucket style.
  ::AWS::Core.define_aws_enum(::AWS::UnionStressJSON::S3AddressingStyle, S3AddressingStyle,
    {Auto, "auto", ""},
    {Path, "path", ""},
    {Virtual, "virtual", ""},
  )

  # Configuration specific to S3.
  class S3Config
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member addressing_style : (AWS::UnionStressJSON::S3AddressingStyle | ::String), "addressing_style", converter: AWS::UnionStressJSON::Converters::S3AddressingStyle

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

    member environment : AWS::UnionStressJSON::EnvironmentConfig, "environment"

    member config_file : ::Hash(::String, AWS::UnionStressJSON::FileConfigSettings), "configFile"

    member credentials_file : ::Hash(::String, AWS::UnionStressJSON::FileConfigSettings), "credentialsFile"

    member client : AWS::UnionStressJSON::ClientConfig, "client"

    member operation : AWS::UnionStressJSON::OperationConfig, "operation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::UnionStressJSON::FooEnum, FooEnum,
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::FooUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::FooUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::FooUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::FooUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::FooUnion.to_json(__v, json) } }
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

  module AggregateVariants
    module Readers
      define_variant_readers(
        {as_string_list_v, Variants::StringListV, ::Array(::String)},
        {as_struct_list_v, Variants::StructListV, ::Array(AWS::UnionStressJSON::SimpleStruct)},
        {as_union_list_v, Variants::UnionListV, ::Array(AWS::UnionStressJSON::ScalarVariants::Type)},
        {as_string_map_v, Variants::StringMapV, ::Hash(::String, ::String)},
        {as_struct_map_v, Variants::StructMapV, ::Hash(::String, AWS::UnionStressJSON::SimpleStruct)},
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
      class StringListV
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_list_v, ::Array(::String))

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
          h["stringListV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class StructListV
        getter value : ::Array(AWS::UnionStressJSON::SimpleStruct)

        def initialize(@value : ::Array(AWS::UnionStressJSON::SimpleStruct))
        end

        include Readers
        override_variant_reader(as_struct_list_v, ::Array(AWS::UnionStressJSON::SimpleStruct))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::UnionStressJSON::SimpleStruct
          pull.read_array { arr << AWS::UnionStressJSON::SimpleStruct.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["structListV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class UnionListV
        getter value : ::Array(AWS::UnionStressJSON::ScalarVariants::Type)

        def initialize(@value : ::Array(AWS::UnionStressJSON::ScalarVariants::Type))
        end

        include Readers
        override_variant_reader(as_union_list_v, ::Array(AWS::UnionStressJSON::ScalarVariants::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::UnionStressJSON::ScalarVariants::Type
          pull.read_array { arr << AWS::UnionStressJSON::ScalarVariants.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::UnionStressJSON::ScalarVariants::JSONArrayConverter.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["unionListV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class StringMapV
        getter value : ::Hash(::String, ::String)

        def initialize(@value : ::Hash(::String, ::String))
        end

        include Readers
        override_variant_reader(as_string_map_v, ::Hash(::String, ::String))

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
          h["stringMapV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class StructMapV
        getter value : ::Hash(::String, AWS::UnionStressJSON::SimpleStruct)

        def initialize(@value : ::Hash(::String, AWS::UnionStressJSON::SimpleStruct))
        end

        include Readers
        override_variant_reader(as_struct_map_v, ::Hash(::String, AWS::UnionStressJSON::SimpleStruct))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => AWS::UnionStressJSON::SimpleStruct
          pull.read_object do |__key|
            h[__key] = AWS::UnionStressJSON::SimpleStruct.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["structMapV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::StringListV | Variants::StructListV | Variants::UnionListV | Variants::StringMapV | Variants::StructMapV | Unknown

    define_variant_factories(
      {string_list_v, StringListV, ::Array(::String)},
      {struct_list_v, StructListV, ::Array(AWS::UnionStressJSON::SimpleStruct)},
      {union_list_v, UnionListV, ::Array(AWS::UnionStressJSON::ScalarVariants::Type)},
      {string_map_v, StringMapV, ::Hash(::String, ::String)},
      {struct_map_v, StructMapV, ::Hash(::String, AWS::UnionStressJSON::SimpleStruct)},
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
                 when "stringListV" then Variants::StringListV.new(pull)
                 when "structListV" then Variants::StructListV.new(pull)
                 when "unionListV"  then Variants::UnionListV.new(pull)
                 when "stringMapV"  then Variants::StringMapV.new(pull)
                 when "structMapV"  then Variants::StructMapV.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AggregateVariants",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AggregateVariants",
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
              in Variants::StringListV then "stringListV"
              in Variants::StructListV then "structListV"
              in Variants::UnionListV  then "unionListV"
              in Variants::StringMapV  then "stringMapV"
              in Variants::StructMapV  then "structMapV"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::AggregateVariants::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::AggregateVariants.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::AggregateVariants.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::AggregateVariants.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::AggregateVariants.to_json(__v, json) } }
        end
      end
    end
  end

  module CasingNames
    module Readers
      define_variant_readers(
        {as_lake_formation, Variants::LakeFormation, ::String},
        {as_s3_access_grants, Variants::S3AccessGrants, ::String},
        {as_iam_role_arn, Variants::IAMRoleArn, ::String},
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
      class LakeFormation
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_lake_formation, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["lakeFormation"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class S3AccessGrants
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_access_grants, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["s3AccessGrants"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class IAMRoleArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_iam_role_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["IAMRoleArn"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::LakeFormation | Variants::S3AccessGrants | Variants::IAMRoleArn | Unknown

    define_variant_factories(
      {lake_formation, LakeFormation, ::String},
      {s3_access_grants, S3AccessGrants, ::String},
      {iam_role_arn, IAMRoleArn, ::String},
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
                 when "lakeFormation"  then Variants::LakeFormation.new(pull)
                 when "s3AccessGrants" then Variants::S3AccessGrants.new(pull)
                 when "IAMRoleArn"     then Variants::IAMRoleArn.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CasingNames",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CasingNames",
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
              in Variants::LakeFormation  then "lakeFormation"
              in Variants::S3AccessGrants then "s3AccessGrants"
              in Variants::IAMRoleArn     then "IAMRoleArn"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::CasingNames::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::CasingNames.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::CasingNames.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::CasingNames.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::CasingNames.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::UnionStressJSON::ColorEnum, ColorEnum,
    {Red, "RED", ""},
    {Green, "GREEN", ""},
    {Blue, "BLUE", ""},
  )

  class EchoAggregateVariantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::AggregateVariants::Type, "value", converter: AWS::UnionStressJSON::AggregateVariants

    define_shape_methods
  end

  class EchoAggregateVariantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::AggregateVariants::Type, "value", converter: AWS::UnionStressJSON::AggregateVariants

    define_shape_methods
  end

  class EchoCasingNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::CasingNames::Type, "value", converter: AWS::UnionStressJSON::CasingNames

    define_shape_methods
  end

  class EchoCasingNamesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::CasingNames::Type, "value", converter: AWS::UnionStressJSON::CasingNames

    define_shape_methods
  end

  class EchoEnumVariantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::EnumVariants::Type, "value", converter: AWS::UnionStressJSON::EnumVariants

    define_shape_methods
  end

  class EchoEnumVariantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::EnumVariants::Type, "value", converter: AWS::UnionStressJSON::EnumVariants

    define_shape_methods
  end

  class EchoManyVariantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::ManyVariants::Type, "value", converter: AWS::UnionStressJSON::ManyVariants

    define_shape_methods
  end

  class EchoManyVariantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::ManyVariants::Type, "value", converter: AWS::UnionStressJSON::ManyVariants

    define_shape_methods
  end

  class EchoMutualARequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::MutualA::Type, "value", converter: AWS::UnionStressJSON::MutualA

    define_shape_methods
  end

  class EchoMutualAResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::MutualA::Type, "value", converter: AWS::UnionStressJSON::MutualA

    define_shape_methods
  end

  class EchoNestedVariantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::NestedVariants::Type, "value", converter: AWS::UnionStressJSON::NestedVariants

    define_shape_methods
  end

  class EchoNestedVariantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::NestedVariants::Type, "value", converter: AWS::UnionStressJSON::NestedVariants

    define_shape_methods
  end

  class EchoRecursiveUnionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::RecursiveUnion::Type, "value", converter: AWS::UnionStressJSON::RecursiveUnion

    define_shape_methods
  end

  class EchoRecursiveUnionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::RecursiveUnion::Type, "value", converter: AWS::UnionStressJSON::RecursiveUnion

    define_shape_methods
  end

  class EchoRenamedVariantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::RenamedVariants::Type, "value", converter: AWS::UnionStressJSON::RenamedVariants

    define_shape_methods
  end

  class EchoRenamedVariantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::RenamedVariants::Type, "value", converter: AWS::UnionStressJSON::RenamedVariants

    define_shape_methods
  end

  class EchoScalarVariantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::ScalarVariants::Type, "value", converter: AWS::UnionStressJSON::ScalarVariants

    define_shape_methods
  end

  class EchoScalarVariantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::ScalarVariants::Type, "value", converter: AWS::UnionStressJSON::ScalarVariants

    define_shape_methods
  end

  class EchoShadowedNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::ShadowedNames::Type, "value", converter: AWS::UnionStressJSON::ShadowedNames

    define_shape_methods
  end

  class EchoShadowedNamesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::ShadowedNames::Type, "value", converter: AWS::UnionStressJSON::ShadowedNames

    define_shape_methods
  end

  class EchoSingleVariantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::SingleVariant::Type, "value", converter: AWS::UnionStressJSON::SingleVariant

    define_shape_methods
  end

  class EchoSingleVariantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::SingleVariant::Type, "value", converter: AWS::UnionStressJSON::SingleVariant

    define_shape_methods
  end

  class EchoTreeUnionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::TreeUnion::Type, "value", converter: AWS::UnionStressJSON::TreeUnion

    define_shape_methods
  end

  class EchoTreeUnionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member value : AWS::UnionStressJSON::TreeUnion::Type, "value", converter: AWS::UnionStressJSON::TreeUnion

    define_shape_methods
  end

  module EnumVariants
    module Readers
      define_variant_readers(
        {as_color_v, Variants::ColorV, (AWS::UnionStressJSON::ColorEnum | ::String)},
        {as_priority_v, Variants::PriorityV, ::Int32},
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
      class ColorV
        getter value : (AWS::UnionStressJSON::ColorEnum | ::String)

        def initialize(@value : (AWS::UnionStressJSON::ColorEnum | ::String))
        end

        include Readers
        override_variant_reader(as_color_v, (AWS::UnionStressJSON::ColorEnum | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::UnionStressJSON::Converters::ColorEnum.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::UnionStressJSON::Converters::ColorEnum.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["colorV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class PriorityV
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_priority_v, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["priorityV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::ColorV | Variants::PriorityV | Unknown

    define_variant_factories(
      {color_v, ColorV, (AWS::UnionStressJSON::ColorEnum | ::String)},
      {priority_v, PriorityV, ::Int32},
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
                 when "colorV"    then Variants::ColorV.new(pull)
                 when "priorityV" then Variants::PriorityV.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EnumVariants",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EnumVariants",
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
              in Variants::ColorV    then "colorV"
              in Variants::PriorityV then "priorityV"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::EnumVariants::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::EnumVariants.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::EnumVariants.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::EnumVariants.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::EnumVariants.to_json(__v, json) } }
        end
      end
    end
  end

  module ManyVariants
    module Readers
      define_variant_readers(
        {as_v01, Variants::V01, ::String},
        {as_v02, Variants::V02, ::String},
        {as_v03, Variants::V03, ::String},
        {as_v04, Variants::V04, ::String},
        {as_v05, Variants::V05, ::String},
        {as_v06, Variants::V06, ::String},
        {as_v07, Variants::V07, ::String},
        {as_v08, Variants::V08, ::String},
        {as_v09, Variants::V09, ::String},
        {as_v10, Variants::V10, ::String},
        {as_v11, Variants::V11, ::String},
        {as_v12, Variants::V12, ::String},
        {as_v13, Variants::V13, ::String},
        {as_v14, Variants::V14, ::String},
        {as_v15, Variants::V15, ::String},
        {as_v16, Variants::V16, ::String},
        {as_v17, Variants::V17, ::String},
        {as_v18, Variants::V18, ::String},
        {as_v19, Variants::V19, ::String},
        {as_v20, Variants::V20, ::String},
        {as_v21, Variants::V21, ::String},
        {as_v22, Variants::V22, ::String},
        {as_v23, Variants::V23, ::String},
        {as_v24, Variants::V24, ::String},
        {as_v25, Variants::V25, ::String},
        {as_v26, Variants::V26, ::String},
        {as_v27, Variants::V27, ::String},
        {as_v28, Variants::V28, ::String},
        {as_v29, Variants::V29, ::String},
        {as_v30, Variants::V30, ::String},
        {as_v31, Variants::V31, ::String},
        {as_v32, Variants::V32, ::String},
        {as_v33, Variants::V33, ::String},
        {as_v34, Variants::V34, ::String},
        {as_v35, Variants::V35, ::String},
        {as_v36, Variants::V36, ::String},
        {as_v37, Variants::V37, ::String},
        {as_v38, Variants::V38, ::String},
        {as_v39, Variants::V39, ::String},
        {as_v40, Variants::V40, ::String},
        {as_v41, Variants::V41, ::String},
        {as_v42, Variants::V42, ::String},
        {as_v43, Variants::V43, ::String},
        {as_v44, Variants::V44, ::String},
        {as_v45, Variants::V45, ::String},
        {as_v46, Variants::V46, ::String},
        {as_v47, Variants::V47, ::String},
        {as_v48, Variants::V48, ::String},
        {as_v49, Variants::V49, ::String},
        {as_v50, Variants::V50, ::String},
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
      class V01
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v01, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v01"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V02
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v02, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v02"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V03
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v03, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v03"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V04
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v04, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v04"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V05
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v05, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v05"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V06
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v06, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v06"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V07
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v07, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v07"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V08
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v08, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v08"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V09
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v09, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v09"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V10
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v10, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v10"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V11
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v11, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v11"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V12
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v12, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v12"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V13
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v13, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v13"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V14
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v14, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v14"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V15
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v15, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v15"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V16
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v16, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v16"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V17
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v17, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v17"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V18
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v18, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v18"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V19
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v19, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v19"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V20
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v20, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v20"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V21
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v21, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v21"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V22
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v22, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v22"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V23
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v23, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v23"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V24
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v24, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v24"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V25
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v25, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v25"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V26
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v26, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v26"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V27
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v27, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v27"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V28
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v28, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v28"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V29
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v29, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v29"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V30
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v30, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v30"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V31
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v31, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v31"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V32
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v32, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v32"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V33
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v33, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v33"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V34
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v34, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v34"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V35
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v35, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v35"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V36
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v36, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v36"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V37
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v37, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v37"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V38
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v38, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v38"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V39
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v39, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v39"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V40
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v40, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v40"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V41
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v41, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v41"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V42
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v42, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v42"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V43
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v43, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v43"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V44
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v44, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v44"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V45
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v45, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v45"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V46
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v46, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v46"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V47
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v47, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v47"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V48
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v48, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v48"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V49
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v49, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v49"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class V50
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_v50, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["v50"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::V01 | Variants::V02 | Variants::V03 | Variants::V04 | Variants::V05 | Variants::V06 | Variants::V07 | Variants::V08 | Variants::V09 | Variants::V10 | Variants::V11 | Variants::V12 | Variants::V13 | Variants::V14 | Variants::V15 | Variants::V16 | Variants::V17 | Variants::V18 | Variants::V19 | Variants::V20 | Variants::V21 | Variants::V22 | Variants::V23 | Variants::V24 | Variants::V25 | Variants::V26 | Variants::V27 | Variants::V28 | Variants::V29 | Variants::V30 | Variants::V31 | Variants::V32 | Variants::V33 | Variants::V34 | Variants::V35 | Variants::V36 | Variants::V37 | Variants::V38 | Variants::V39 | Variants::V40 | Variants::V41 | Variants::V42 | Variants::V43 | Variants::V44 | Variants::V45 | Variants::V46 | Variants::V47 | Variants::V48 | Variants::V49 | Variants::V50 | Unknown

    define_variant_factories(
      {v01, V01, ::String},
      {v02, V02, ::String},
      {v03, V03, ::String},
      {v04, V04, ::String},
      {v05, V05, ::String},
      {v06, V06, ::String},
      {v07, V07, ::String},
      {v08, V08, ::String},
      {v09, V09, ::String},
      {v10, V10, ::String},
      {v11, V11, ::String},
      {v12, V12, ::String},
      {v13, V13, ::String},
      {v14, V14, ::String},
      {v15, V15, ::String},
      {v16, V16, ::String},
      {v17, V17, ::String},
      {v18, V18, ::String},
      {v19, V19, ::String},
      {v20, V20, ::String},
      {v21, V21, ::String},
      {v22, V22, ::String},
      {v23, V23, ::String},
      {v24, V24, ::String},
      {v25, V25, ::String},
      {v26, V26, ::String},
      {v27, V27, ::String},
      {v28, V28, ::String},
      {v29, V29, ::String},
      {v30, V30, ::String},
      {v31, V31, ::String},
      {v32, V32, ::String},
      {v33, V33, ::String},
      {v34, V34, ::String},
      {v35, V35, ::String},
      {v36, V36, ::String},
      {v37, V37, ::String},
      {v38, V38, ::String},
      {v39, V39, ::String},
      {v40, V40, ::String},
      {v41, V41, ::String},
      {v42, V42, ::String},
      {v43, V43, ::String},
      {v44, V44, ::String},
      {v45, V45, ::String},
      {v46, V46, ::String},
      {v47, V47, ::String},
      {v48, V48, ::String},
      {v49, V49, ::String},
      {v50, V50, ::String},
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
                 when "v01" then Variants::V01.new(pull)
                 when "v02" then Variants::V02.new(pull)
                 when "v03" then Variants::V03.new(pull)
                 when "v04" then Variants::V04.new(pull)
                 when "v05" then Variants::V05.new(pull)
                 when "v06" then Variants::V06.new(pull)
                 when "v07" then Variants::V07.new(pull)
                 when "v08" then Variants::V08.new(pull)
                 when "v09" then Variants::V09.new(pull)
                 when "v10" then Variants::V10.new(pull)
                 when "v11" then Variants::V11.new(pull)
                 when "v12" then Variants::V12.new(pull)
                 when "v13" then Variants::V13.new(pull)
                 when "v14" then Variants::V14.new(pull)
                 when "v15" then Variants::V15.new(pull)
                 when "v16" then Variants::V16.new(pull)
                 when "v17" then Variants::V17.new(pull)
                 when "v18" then Variants::V18.new(pull)
                 when "v19" then Variants::V19.new(pull)
                 when "v20" then Variants::V20.new(pull)
                 when "v21" then Variants::V21.new(pull)
                 when "v22" then Variants::V22.new(pull)
                 when "v23" then Variants::V23.new(pull)
                 when "v24" then Variants::V24.new(pull)
                 when "v25" then Variants::V25.new(pull)
                 when "v26" then Variants::V26.new(pull)
                 when "v27" then Variants::V27.new(pull)
                 when "v28" then Variants::V28.new(pull)
                 when "v29" then Variants::V29.new(pull)
                 when "v30" then Variants::V30.new(pull)
                 when "v31" then Variants::V31.new(pull)
                 when "v32" then Variants::V32.new(pull)
                 when "v33" then Variants::V33.new(pull)
                 when "v34" then Variants::V34.new(pull)
                 when "v35" then Variants::V35.new(pull)
                 when "v36" then Variants::V36.new(pull)
                 when "v37" then Variants::V37.new(pull)
                 when "v38" then Variants::V38.new(pull)
                 when "v39" then Variants::V39.new(pull)
                 when "v40" then Variants::V40.new(pull)
                 when "v41" then Variants::V41.new(pull)
                 when "v42" then Variants::V42.new(pull)
                 when "v43" then Variants::V43.new(pull)
                 when "v44" then Variants::V44.new(pull)
                 when "v45" then Variants::V45.new(pull)
                 when "v46" then Variants::V46.new(pull)
                 when "v47" then Variants::V47.new(pull)
                 when "v48" then Variants::V48.new(pull)
                 when "v49" then Variants::V49.new(pull)
                 when "v50" then Variants::V50.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ManyVariants",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ManyVariants",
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
              in Variants::V01 then "v01"
              in Variants::V02 then "v02"
              in Variants::V03 then "v03"
              in Variants::V04 then "v04"
              in Variants::V05 then "v05"
              in Variants::V06 then "v06"
              in Variants::V07 then "v07"
              in Variants::V08 then "v08"
              in Variants::V09 then "v09"
              in Variants::V10 then "v10"
              in Variants::V11 then "v11"
              in Variants::V12 then "v12"
              in Variants::V13 then "v13"
              in Variants::V14 then "v14"
              in Variants::V15 then "v15"
              in Variants::V16 then "v16"
              in Variants::V17 then "v17"
              in Variants::V18 then "v18"
              in Variants::V19 then "v19"
              in Variants::V20 then "v20"
              in Variants::V21 then "v21"
              in Variants::V22 then "v22"
              in Variants::V23 then "v23"
              in Variants::V24 then "v24"
              in Variants::V25 then "v25"
              in Variants::V26 then "v26"
              in Variants::V27 then "v27"
              in Variants::V28 then "v28"
              in Variants::V29 then "v29"
              in Variants::V30 then "v30"
              in Variants::V31 then "v31"
              in Variants::V32 then "v32"
              in Variants::V33 then "v33"
              in Variants::V34 then "v34"
              in Variants::V35 then "v35"
              in Variants::V36 then "v36"
              in Variants::V37 then "v37"
              in Variants::V38 then "v38"
              in Variants::V39 then "v39"
              in Variants::V40 then "v40"
              in Variants::V41 then "v41"
              in Variants::V42 then "v42"
              in Variants::V43 then "v43"
              in Variants::V44 then "v44"
              in Variants::V45 then "v45"
              in Variants::V46 then "v46"
              in Variants::V47 then "v47"
              in Variants::V48 then "v48"
              in Variants::V49 then "v49"
              in Variants::V50 then "v50"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::ManyVariants::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::ManyVariants.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::ManyVariants.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::ManyVariants.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::ManyVariants.to_json(__v, json) } }
        end
      end
    end
  end

  module MutualA
    module Readers
      define_variant_readers(
        {as_go_b, Variants::GoB, AWS::UnionStressJSON::MutualB::Type},
        {as_terminal, Variants::Terminal, ::String},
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
      class GoB
        getter value : AWS::UnionStressJSON::MutualB::Type

        def initialize(@value : AWS::UnionStressJSON::MutualB::Type)
        end

        include Readers
        override_variant_reader(as_go_b, AWS::UnionStressJSON::MutualB::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::UnionStressJSON::MutualB.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::UnionStressJSON::MutualB.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["goB"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class Terminal
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_terminal, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["terminal"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::GoB | Variants::Terminal | Unknown

    define_variant_factories(
      {go_b, GoB, AWS::UnionStressJSON::MutualB::Type},
      {terminal, Terminal, ::String},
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
                 when "goB"      then Variants::GoB.new(pull)
                 when "terminal" then Variants::Terminal.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MutualA",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MutualA",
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
              in Variants::GoB      then "goB"
              in Variants::Terminal then "terminal"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::MutualA::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::MutualA.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::MutualA.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::MutualA.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::MutualA.to_json(__v, json) } }
        end
      end
    end
  end

  module MutualB
    module Readers
      define_variant_readers(
        {as_go_a, Variants::GoA, AWS::UnionStressJSON::MutualA::Type},
        {as_terminal, Variants::Terminal, ::String},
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
      class GoA
        getter value : AWS::UnionStressJSON::MutualA::Type

        def initialize(@value : AWS::UnionStressJSON::MutualA::Type)
        end

        include Readers
        override_variant_reader(as_go_a, AWS::UnionStressJSON::MutualA::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::UnionStressJSON::MutualA.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::UnionStressJSON::MutualA.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["goA"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class Terminal
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_terminal, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["terminal"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::GoA | Variants::Terminal | Unknown

    define_variant_factories(
      {go_a, GoA, AWS::UnionStressJSON::MutualA::Type},
      {terminal, Terminal, ::String},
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
                 when "goA"      then Variants::GoA.new(pull)
                 when "terminal" then Variants::Terminal.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MutualB",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MutualB",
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
              in Variants::GoA      then "goA"
              in Variants::Terminal then "terminal"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::MutualB::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::MutualB.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::MutualB.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::MutualB.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::MutualB.to_json(__v, json) } }
        end
      end
    end
  end

  module NestedVariants
    module Readers
      define_variant_readers(
        {as_struct_v, Variants::StructV, AWS::UnionStressJSON::SimpleStruct},
        {as_inner_union_v, Variants::InnerUnionV, AWS::UnionStressJSON::ScalarVariants::Type},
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
      class StructV
        getter value : AWS::UnionStressJSON::SimpleStruct

        def initialize(@value : AWS::UnionStressJSON::SimpleStruct)
        end

        include Readers
        override_variant_reader(as_struct_v, AWS::UnionStressJSON::SimpleStruct)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::UnionStressJSON::SimpleStruct.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["structV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class InnerUnionV
        getter value : AWS::UnionStressJSON::ScalarVariants::Type

        def initialize(@value : AWS::UnionStressJSON::ScalarVariants::Type)
        end

        include Readers
        override_variant_reader(as_inner_union_v, AWS::UnionStressJSON::ScalarVariants::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::UnionStressJSON::ScalarVariants.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::UnionStressJSON::ScalarVariants.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["innerUnionV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::StructV | Variants::InnerUnionV | Unknown

    define_variant_factories(
      {struct_v, StructV, AWS::UnionStressJSON::SimpleStruct},
      {inner_union_v, InnerUnionV, AWS::UnionStressJSON::ScalarVariants::Type},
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
                 when "structV"     then Variants::StructV.new(pull)
                 when "innerUnionV" then Variants::InnerUnionV.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NestedVariants",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NestedVariants",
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
              in Variants::StructV     then "structV"
              in Variants::InnerUnionV then "innerUnionV"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::NestedVariants::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::NestedVariants.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::NestedVariants.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::NestedVariants.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::NestedVariants.to_json(__v, json) } }
        end
      end
    end
  end

  module RecursiveUnion
    module Readers
      define_variant_readers(
        {as_leaf, Variants::Leaf, ::Int32},
        {as_nested, Variants::Nested, AWS::UnionStressJSON::RecursiveUnion::Type},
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
      class Leaf
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_leaf, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["leaf"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class Nested
        getter value : AWS::UnionStressJSON::RecursiveUnion::Type

        def initialize(@value : AWS::UnionStressJSON::RecursiveUnion::Type)
        end

        include Readers
        override_variant_reader(as_nested, AWS::UnionStressJSON::RecursiveUnion::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::UnionStressJSON::RecursiveUnion.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::UnionStressJSON::RecursiveUnion.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["nested"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::Leaf | Variants::Nested | Unknown

    define_variant_factories(
      {leaf, Leaf, ::Int32},
      {nested, Nested, AWS::UnionStressJSON::RecursiveUnion::Type},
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
                 when "leaf"   then Variants::Leaf.new(pull)
                 when "nested" then Variants::Nested.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RecursiveUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RecursiveUnion",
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
              in Variants::Leaf   then "leaf"
              in Variants::Nested then "nested"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::RecursiveUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::RecursiveUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::RecursiveUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::RecursiveUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::RecursiveUnion.to_json(__v, json) } }
        end
      end
    end
  end

  module RenamedVariants
    module Readers
      define_variant_readers(
        {as_default_v, Variants::DefaultV, ::String},
        {as_xml_named_v, Variants::XmlNamedV, ::String},
        {as_flat_list_v, Variants::FlatListV, ::Array(::String)},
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
      class DefaultV
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_default_v, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["defaultV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class XmlNamedV
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_xml_named_v, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["xmlNamedV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class FlatListV
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_flat_list_v, ::Array(::String))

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
          h["flatListV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::DefaultV | Variants::XmlNamedV | Variants::FlatListV | Unknown

    define_variant_factories(
      {default_v, DefaultV, ::String},
      {xml_named_v, XmlNamedV, ::String},
      {flat_list_v, FlatListV, ::Array(::String)},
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
                 when "defaultV"  then Variants::DefaultV.new(pull)
                 when "xmlNamedV" then Variants::XmlNamedV.new(pull)
                 when "flatListV" then Variants::FlatListV.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RenamedVariants",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RenamedVariants",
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
              in Variants::DefaultV  then "defaultV"
              in Variants::XmlNamedV then "xmlNamedV"
              in Variants::FlatListV then "flatListV"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::RenamedVariants::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::RenamedVariants.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::RenamedVariants.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::RenamedVariants.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::RenamedVariants.to_json(__v, json) } }
        end
      end
    end
  end

  module ScalarVariants
    module Readers
      define_variant_readers(
        {as_string_v, Variants::StringV, ::String},
        {as_int_v, Variants::IntV, ::Int32},
        {as_long_v, Variants::LongV, ::Int64},
        {as_short_v, Variants::ShortV, ::Int16},
        {as_byte_v, Variants::ByteV, ::Int8},
        {as_float_v, Variants::FloatV, ::Float32},
        {as_double_v, Variants::DoubleV, ::Float64},
        {as_bool_v, Variants::BoolV, ::Bool},
        {as_bytes_v, Variants::BytesV, ::Bytes},
        {as_time_v, Variants::TimeV, ::Time},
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
      class StringV
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_v, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["stringV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class IntV
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_int_v, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["intV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class LongV
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long_v, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["longV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class ShortV
        getter value : ::Int16

        def initialize(@value : ::Int16)
        end

        include Readers
        override_variant_reader(as_short_v, ::Int16)

        def self.new(pull : ::JSON::PullParser)
          new(::Int16.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["shortV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class ByteV
        getter value : ::Int8

        def initialize(@value : ::Int8)
        end

        include Readers
        override_variant_reader(as_byte_v, ::Int8)

        def self.new(pull : ::JSON::PullParser)
          new(::Int8.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["byteV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class FloatV
        getter value : ::Float32

        def initialize(@value : ::Float32)
        end

        include Readers
        override_variant_reader(as_float_v, ::Float32)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float32Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float32Converter.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["floatV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class DoubleV
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_v, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["doubleV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class BoolV
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_bool_v, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["boolV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class BytesV
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_bytes_v, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["bytesV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class TimeV
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_time_v, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["timeV"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::StringV | Variants::IntV | Variants::LongV | Variants::ShortV | Variants::ByteV | Variants::FloatV | Variants::DoubleV | Variants::BoolV | Variants::BytesV | Variants::TimeV | Unknown

    define_variant_factories(
      {string_v, StringV, ::String},
      {int_v, IntV, ::Int32},
      {long_v, LongV, ::Int64},
      {short_v, ShortV, ::Int16},
      {byte_v, ByteV, ::Int8},
      {float_v, FloatV, ::Float32},
      {double_v, DoubleV, ::Float64},
      {bool_v, BoolV, ::Bool},
      {bytes_v, BytesV, ::Bytes},
      {time_v, TimeV, ::Time},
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
                 when "stringV" then Variants::StringV.new(pull)
                 when "intV"    then Variants::IntV.new(pull)
                 when "longV"   then Variants::LongV.new(pull)
                 when "shortV"  then Variants::ShortV.new(pull)
                 when "byteV"   then Variants::ByteV.new(pull)
                 when "floatV"  then Variants::FloatV.new(pull)
                 when "doubleV" then Variants::DoubleV.new(pull)
                 when "boolV"   then Variants::BoolV.new(pull)
                 when "bytesV"  then Variants::BytesV.new(pull)
                 when "timeV"   then Variants::TimeV.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ScalarVariants",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ScalarVariants",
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
              in Variants::StringV then "stringV"
              in Variants::IntV    then "intV"
              in Variants::LongV   then "longV"
              in Variants::ShortV  then "shortV"
              in Variants::ByteV   then "byteV"
              in Variants::FloatV  then "floatV"
              in Variants::DoubleV then "doubleV"
              in Variants::BoolV   then "boolV"
              in Variants::BytesV  then "bytesV"
              in Variants::TimeV   then "timeV"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::ScalarVariants::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::ScalarVariants.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::ScalarVariants.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::ScalarVariants.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::ScalarVariants.to_json(__v, json) } }
        end
      end
    end
  end

  module ShadowedNames
    module Readers
      define_variant_readers(
        {as_tag, Variants::Tag, AWS::UnionStressJSON::Tag},
        {as_other, Variants::Other, ::String},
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
      class Tag
        getter value : AWS::UnionStressJSON::Tag

        def initialize(@value : AWS::UnionStressJSON::Tag)
        end

        include Readers
        override_variant_reader(as_tag, AWS::UnionStressJSON::Tag)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::UnionStressJSON::Tag.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["tag"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class Other
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_other, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["other"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::Tag | Variants::Other | Unknown

    define_variant_factories(
      {tag, Tag, AWS::UnionStressJSON::Tag},
      {other, Other, ::String},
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
                 when "tag"   then Variants::Tag.new(pull)
                 when "other" then Variants::Other.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ShadowedNames",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ShadowedNames",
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
              in Variants::Tag   then "tag"
              in Variants::Other then "other"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::ShadowedNames::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::ShadowedNames.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::ShadowedNames.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::ShadowedNames.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::ShadowedNames.to_json(__v, json) } }
        end
      end
    end
  end

  class SimpleStruct
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member name : ::String, "name"

    member count : ::Int32, "count"

    define_shape_methods
  end

  module SingleVariant
    module Readers
      define_variant_readers(
        {as_only, Variants::Only, ::String},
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
      class Only
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_only, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["only"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::Only | Unknown

    define_variant_factories(
      {only, Only, ::String},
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
                 when "only" then Variants::Only.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SingleVariant",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SingleVariant",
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
              in Variants::Only then "only"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::SingleVariant::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::SingleVariant.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::SingleVariant.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::SingleVariant.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::SingleVariant.to_json(__v, json) } }
        end
      end
    end
  end

  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member key : ::String, "key"

    member value : ::String, "value"

    define_shape_methods
  end

  class TreeBranch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ProtocolTestForm

    member children : ::Array(AWS::UnionStressJSON::TreeUnion::Type), "children", converter: AWS::UnionStressJSON::TreeUnion::JSONArrayConverter

    define_shape_methods
  end

  module TreeUnion
    module Readers
      define_variant_readers(
        {as_leaf, Variants::Leaf, ::Int32},
        {as_branch, Variants::Branch, AWS::UnionStressJSON::TreeBranch},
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
      class Leaf
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_leaf, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["leaf"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end

      class Branch
        getter value : AWS::UnionStressJSON::TreeBranch

        def initialize(@value : AWS::UnionStressJSON::TreeBranch)
        end

        include Readers
        override_variant_reader(as_branch, AWS::UnionStressJSON::TreeBranch)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::UnionStressJSON::TreeBranch.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end

        def to_protocol_test_form : ::JSON::Any
          h = {} of ::String => ::JSON::Any
          h["branch"] = ::AWS::Core::ProtocolTestForm.convert(value)
          ::JSON::Any.new(h)
        end
      end
    end

    alias Type = Variants::Leaf | Variants::Branch | Unknown

    define_variant_factories(
      {leaf, Leaf, ::Int32},
      {branch, Branch, AWS::UnionStressJSON::TreeBranch},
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
                 when "leaf"   then Variants::Leaf.new(pull)
                 when "branch" then Variants::Branch.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TreeUnion",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TreeUnion",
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
              in Variants::Leaf   then "leaf"
              in Variants::Branch then "branch"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("UnionStressJSON::TreeUnion::Unknown"))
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
        pull.read_array { arr << ::AWS::UnionStressJSON::TreeUnion.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::UnionStressJSON::TreeUnion.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::UnionStressJSON::TreeUnion.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::UnionStressJSON::TreeUnion.to_json(__v, json) } }
        end
      end
    end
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
    member field_list : ::Array(AWS::UnionStressJSON::ValidationExceptionField), "fieldList"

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
