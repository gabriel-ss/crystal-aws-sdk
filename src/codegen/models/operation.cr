class AWS::Codegen::ServiceAPI::Shape::Operation < AWS::Codegen::ServiceAPI::Shape
  include ::JSON::Serializable

  getter input : Target
  getter output : Target
  getter errors : Array(Target)?
  # Some operations carry no traits; treated like empty traits.
  getter traits : Traits?

  class Traits
    include ::JSON::Serializable

    @[::JSON::Field(key: "smithy.api#documentation")]
    getter documentation : String?

    # https://smithy.io/2.0/spec/documentation-traits.html#deprecated-trait
    # Rendered as `@[Deprecated(...)]` plus a `**Deprecated.**` doc prefix.
    @[::JSON::Field(key: "smithy.api#deprecated")]
    getter deprecated : ::JSON::Any?

    @[::JSON::Field(key: "smithy.api#http")]
    getter http : HTTP?
    @[::JSON::Field(key: "smithy.api#paginated")]
    getter paginated : Paginated?

    # https://smithy.io/2.0/spec/endpoint-traits.html#endpoint-trait
    # `hostPrefix` (e.g. `"tenant.{label}."`) is prepended to the endpoint host;
    # `{label}`s come from `@hostLabel` input members.
    @[::JSON::Field(key: "smithy.api#endpoint")]
    getter endpoint : Endpoint?

    class Endpoint
      include ::JSON::Serializable
      @[::JSON::Field(key: "hostPrefix")]
      getter host_prefix : String
    end

    # https://smithy.io/2.0/spec/http-bindings.html#httpchecksumrequired-trait
    # Requires a `Content-MD5` header with the base64 MD5 of the request body.
    @[::JSON::Field(key: "smithy.api#httpChecksumRequired")]
    getter http_checksum_required_marker : ::JSON::Any?

    def http_checksum_required? : Bool
      !@http_checksum_required_marker.nil?
    end

    # https://smithy.io/2.0/aws/aws-core.html#aws-protocols-httpchecksum-trait
    # Request checksum configuration and the algorithms the response may be
    # validated with.
    @[::JSON::Field(key: "aws.protocols#httpChecksum")]
    getter http_checksum : HttpChecksum?

    # https://smithy.io/2.0/additional-specs/rules-engine/parameters.html#staticcontextparams
    # Literal endpoint parameters, `{"<Param>": {"value": <literal>}}` (S3
    # `WriteGetObjectResponse` sets `UseObjectLambdaEndpoint: true`).
    @[::JSON::Field(key: "smithy.rules#staticContextParams")]
    getter static_context_params : Hash(String, StaticContextParam)?

    # https://smithy.io/2.0/additional-specs/rules-engine/parameters.html#smithy-rules-operationcontextparams-trait
    # Endpoint parameters computed by JMESPath over the input (DynamoDB
    # `BatchGetItem`: `keys(RequestItems)` → `ResourceArnList`).
    @[::JSON::Field(key: "smithy.rules#operationContextParams")]
    getter operation_context_params : Hash(String, OperationContextParam)?

    class OperationContextParam
      include ::JSON::Serializable
      getter path : String
    end

    # https://docs.aws.amazon.com/smithy-aws/aws-customizations.html#aws-customizations-s3unwrappedxmloutput
    # The response's root element is the output's single member, not a
    # wrapper (`GetBucketLocation`: `<LocationConstraint>us-west-2</LocationConstraint>`).
    @[::JSON::Field(key: "aws.customizations#s3UnwrappedXmlOutput")]
    getter s3_unwrapped_xml_output_marker : ::JSON::Any?

    def s3_unwrapped_xml_output? : Bool
      !@s3_unwrapped_xml_output_marker.nil?
    end

    # https://smithy.io/2.0/spec/authentication-traits.html#smithy-api-auth-trait
    # Allowed auth schemes. nil inherits the service default; an explicit
    # empty list means the operation is unsigned (STS `AssumeRoleWithSAML`).
    @[::JSON::Field(key: "smithy.api#auth")]
    getter auth_schemes : Array(String)?

    # True for an explicit `"smithy.api#auth": []`, which makes the operation
    # unsigned. nil (absent) inherits the service's schemes.
    def auth_explicitly_empty? : Bool
      schemes = @auth_schemes
      !schemes.nil? && schemes.empty?
    end

    # https://smithy.io/2.0/aws/aws-auth.html#aws-auth-unsignedpayload-trait
    # Sign with `UNSIGNED-PAYLOAD` instead of the body hash; headers are still
    # signed (unlike `auth: []`).
    @[::JSON::Field(key: "aws.auth#unsignedPayload")]
    getter unsigned_payload_marker : ::JSON::Any?

    def unsigned_payload? : Bool
      !@unsigned_payload_marker.nil?
    end

    # https://smithy.io/2.0/aws/customizations/discovered-endpoints.html
    # Endpoint discovery opt-in. `required: true` always uses a discovered
    # endpoint (Timestream); `required: false` only when
    # `Config#endpoint_discovery_enabled?` (DynamoDB). Absent: no discovery.
    @[::JSON::Field(key: "aws.api#clientDiscoveredEndpoint")]
    getter client_discovered_endpoint : ClientDiscoveredEndpoint?

    class ClientDiscoveredEndpoint
      include ::JSON::Serializable
      getter required : Bool = false
    end

    class StaticContextParam
      include ::JSON::Serializable
      getter value : ::JSON::Any
    end

    class HttpChecksum
      include ::JSON::Serializable

      @[::JSON::Field(key: "requestChecksumRequired")]
      getter request_checksum_required : Bool?
      @[::JSON::Field(key: "requestAlgorithmMember")]
      getter request_algorithm_member : String?
      @[::JSON::Field(key: "requestValidationModeMember")]
      getter request_validation_mode_member : String?
      @[::JSON::Field(key: "responseAlgorithms")]
      getter response_algorithms : Array(String) = [] of String
    end

    # https://smithy.io/2.0/spec/behavior-traits.html#requestcompression-trait
    # The body is compressed with the first supported encoding (only `gzip`
    # is defined), appended to `Content-Encoding`.
    @[::JSON::Field(key: "smithy.api#requestCompression")]
    getter request_compression : RequestCompression?

    class RequestCompression
      include ::JSON::Serializable
      getter encodings : Array(String) = [] of String
      # Bodies smaller than this are sent uncompressed. Smithy default: 10240.
      @[::JSON::Field(key: "requestMinCompressionSizeBytes")]
      getter request_min_compression_size_bytes : Int32 = 10_240
    end

    # https://smithy.io/2.0/aws/aws-protocols.html#smithy-test-httpresponsetests-trait
    # Emitted as protocol-test specs under `spec/protocol_tests/`.
    @[::JSON::Field(key: "smithy.test#httpResponseTests")]
    getter http_response_tests : Array(HttpResponseTestCase) = [] of HttpResponseTestCase

    # https://smithy.io/2.0/aws/aws-protocols.html#smithy-test-httprequesttests-trait
    # Emitted as protocol-test specs under `spec/protocol_tests/`.
    @[::JSON::Field(key: "smithy.test#httpRequestTests")]
    getter http_request_tests : Array(HttpRequestTestCase) = [] of HttpRequestTestCase

    # https://smithy.io/2.0/additional-specs/waiters.html
    # Named waiters, emitted as `wait_until_<snake_name>` client methods.
    @[::JSON::Field(key: "smithy.waiters#waitable")]
    getter waiters : Hash(String, Waiter) = {} of String => Waiter

    # Waiter trait body: acceptors plus polling delays.
    class Waiter
      include ::JSON::Serializable

      getter acceptors : Array(Acceptor) = [] of Acceptor
      getter documentation : String?
      # Minimum delay between polls in seconds; Smithy default 2.
      @[::JSON::Field(key: "minDelay")]
      getter min_delay : Int32?
      # Maximum delay between polls in seconds; Smithy default 120.
      @[::JSON::Field(key: "maxDelay")]
      getter max_delay : Int32?
      # Deprecated waiters are still emitted, with `@[Deprecated]`.
      getter deprecated : Bool = false
    end

    class Acceptor
      include ::JSON::Serializable
      # `success` | `failure` | `retry`; the first matching acceptor wins.
      getter state : String
      getter matcher : Matcher
    end

    class Matcher
      include ::JSON::Serializable
      # Exactly one of these is set.
      getter success : Bool?
      # Error code matched against the response's error (`ResourceNotFoundException`).
      @[::JSON::Field(key: "errorType")]
      getter error_type : String?
      getter output : PathMatcher?
      # `inputOutput` is unsupported: such acceptors are dropped with a codegen warning.
      @[::JSON::Field(key: "inputOutput")]
      getter input_output : PathMatcher?
    end

    # JMESPath path, comparator (`stringEquals`, `anyStringEquals`,
    # `allStringEquals`, `booleanEquals`) and expected value; compiled by
    # `Render::WaiterPath.compile`.
    class PathMatcher
      include ::JSON::Serializable
      getter path : String
      getter expected : String
      getter comparator : String
    end

    class HTTP
      include ::JSON::Serializable

      getter method : String
      getter uri : String
      getter code : Int32?
    end

    # https://smithy.io/2.0/spec/behavior-traits.html#smithy-api-paginated-trait
    class Paginated
      include ::JSON::Serializable

      @[::JSON::Field(key: "inputToken")]
      getter input_token : String?
      @[::JSON::Field(key: "outputToken")]
      getter output_token : String?
      getter items : String?
      @[::JSON::Field(key: "pageSize")]
      getter page_size : String?
    end
  end

  # https://smithy.io/2.0/aws/aws-protocols.html#smithy-test-httpresponsetests-trait
  class HttpResponseTestCase
    include ::JSON::Serializable
    getter id : String
    getter documentation : String?
    getter protocol : String
    getter code : Int32
    getter body : String?
    @[::JSON::Field(key: "bodyMediaType")]
    getter body_media_type : String?
    getter headers : Hash(String, String) = {} of String => String
    getter params : ::JSON::Any = ::JSON::Any.new({} of String => ::JSON::Any)
    # `client`, `server`, or nil (both). Server-only tests are skipped.
    @[::JSON::Field(key: "appliesTo")]
    getter applies_to : String?
  end

  # https://smithy.io/2.0/aws/aws-protocols.html#smithy-test-httprequesttests-trait
  class HttpRequestTestCase
    include ::JSON::Serializable
    getter id : String
    getter documentation : String?
    getter protocol : String
    getter method : String
    getter uri : String
    getter host : String?
    @[::JSON::Field(key: "resolvedHost")]
    getter resolved_host : String?
    getter headers : Hash(String, String) = {} of String => String
    @[::JSON::Field(key: "forbidHeaders")]
    getter forbid_headers : Array(String) = [] of String
    @[::JSON::Field(key: "requireHeaders")]
    getter require_headers : Array(String) = [] of String
    @[::JSON::Field(key: "queryParams")]
    getter query_params : Array(String) = [] of String
    @[::JSON::Field(key: "forbidQueryParams")]
    getter forbid_query_params : Array(String) = [] of String
    @[::JSON::Field(key: "requireQueryParams")]
    getter require_query_params : Array(String) = [] of String
    getter body : String?
    @[::JSON::Field(key: "bodyMediaType")]
    getter body_media_type : String?
    getter params : ::JSON::Any = ::JSON::Any.new({} of String => ::JSON::Any)
    @[::JSON::Field(key: "appliesTo")]
    getter applies_to : String?
    @[::JSON::Field(key: "vendorParams")]
    getter vendor_params : ::JSON::Any?
  end
end
