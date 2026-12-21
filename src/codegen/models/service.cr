require "json"

module ScopedString
  def self.to_json(value : String, json : ::JSON::Builder) : Nil
    json.string(value)
  end

  def self.from_json(pull : ::JSON::PullParser)
    pull.read_string.sub(/.*?#/, "")
  end
end

class AWS::Codegen::ServiceAPI::Shape::Service < AWS::Codegen::ServiceAPI::Shape
  include ::JSON::Serializable

  enum Protocol
    AwsQuery
    Ec2Query
    AwsJson1_0
    AwsJson1_1
    RestJson1
    RestXml
    # Smithy RPC v2 CBOR (`smithy.protocols#rpcv2Cbor`).
    RpcV2Cbor
  end

  getter type : String
  getter version : String

  getter traits : Traits
  # Empty for a service that exposes operations only through `resources`.
  @[::JSON::Field(emit_null: false)]
  getter operations : Array(Target) = [] of Target
  @[::JSON::Field(emit_null: false)]
  getter resources : Array(Target) = [] of Target
  # Errors any of the service's operations can return, in addition to
  # each operation's own.
  # https://smithy.io/2.0/spec/service-types.html#service
  @[::JSON::Field(emit_null: false)]
  getter errors : Array(Target) = [] of Target
  # https://smithy.io/2.0/spec/service-types.html#service-rename
  # Fully-qualified shape ID → service-local alias used in generated names.
  @[::JSON::Field(emit_null: false)]
  getter rename : Hash(String, String) = {} of String => String

  class Traits
    include ::JSON::Serializable
    include ::JSON::Serializable::Unmapped

    @[::JSON::Field(key: "smithy.api#title")]
    getter title : String? = nil
    # Optional: protocol-test services and the example services they reuse omit it.
    @[::JSON::Field(key: "smithy.api#documentation")]
    getter documentation : String? = nil

    getter(signer_version : String) { json_unmapped.keys.find!(&.starts_with? "aws.auth#").lchop "aws.auth#" }
    getter(signer_name : String) { json_unmapped.find!(&.first.starts_with? "aws.auth#").last["name"].as_s }
    # Picks the wire protocol among the `aws.protocols#` keys (SQS also carries
    # the auxiliary `awsQueryCompatible`). RPC v2 CBOR wins when offered, as in
    # Go, botocore, Java and Rust.
    getter protocol : Protocol do
      if json_unmapped.has_key?(RPC_V2_CBOR_TRAIT)
        Protocol::RpcV2Cbor
      else
        key = json_unmapped.keys
          .select(&.starts_with? "aws.protocols#")
          .find! { |k| Protocol.parse?(k.lchop("aws.protocols#")) }
        Protocol.parse(key.lchop("aws.protocols#"))
      end
    end

    RPC_V2_CBOR_TRAIT = "smithy.protocols#rpcv2Cbor"
    # https://smithy.io/2.0/aws/protocols/aws-query-protocol.html#aws-protocols-awsquerycompatible-trait
    # awsJson services migrated from awsQuery (SQS) report the legacy error
    # code in an `x-amzn-query-error` response header.
    getter? aws_query_compatible : Bool { json_unmapped.keys.includes?("aws.protocols#awsQueryCompatible") }

    # Service-level `@paginated` defaults, merged into each operation's own
    # `@paginated` (Lambda's `ListAliases` declares only `items`).
    getter paginated_defaults : ::AWS::Codegen::ServiceAPI::Shape::Operation::Traits::Paginated? do
      raw = json_unmapped["smithy.api#paginated"]?
      if raw.nil?
        nil
      else
        ::AWS::Codegen::ServiceAPI::Shape::Operation::Traits::Paginated.from_json(raw.to_json)
      end
    end

    # https://smithy.io/2.0/additional-specs/rules-engine/specification.html
    # Endpoint rule set; nil for the few (mostly protocol-test) services
    # without one, which fall back to the endpoint-prefix template.
    getter(endpoint_rule_set : ::JSON::Any?) { json_unmapped["smithy.rules#endpointRuleSet"]? }

    # Endpoint test cases (`{testCases: [...]}`), emitted as endpoint specs.
    getter(endpoint_tests : ::JSON::Any?) { json_unmapped["smithy.rules#endpointTests"]? }

    @[::JSON::Field(key: "aws.api#service")]
    getter service : Service

    # Service-level `@xmlNamespace`: the default for root XML elements whose
    # shape declares no namespace (S3's `http://s3.amazonaws.com/doc/2006-03-01/`).
    @[::JSON::Field(key: "smithy.api#xmlNamespace")]
    getter xml_namespace : AWS::Codegen::ServiceAPI::Shape::Structure::Traits::XmlNamespace? = nil

    # https://smithy.io/2.0/aws/aws-auth.html#aws-auth-sigv4-trait
    # SigV4 signing name when it differs from `endpointPrefix`
    # (Bedrock Runtime → `bedrock`).
    @[::JSON::Field(key: "aws.auth#sigv4")]
    getter sigv4 : SigV4?

    class SigV4
      include ::JSON::Serializable
      getter name : String?
    end

    # https://smithy.io/2.0/spec/authentication-traits.html#smithy-api-auth-trait
    # Auth schemes any operation may use; nil means SigV4. Used to detect
    # bearer-only services (CodeCatalyst).
    @[::JSON::Field(key: "smithy.api#auth")]
    getter auth_schemes : Array(String)?

    # Marks RFC 6750 bearer tokens as an accepted scheme. On its own it does
    # not make the service bearer-only; see `auth_schemes`.
    @[::JSON::Field(key: "smithy.api#httpBearerAuth")]
    getter http_bearer_auth_marker : ::JSON::Any?

    def http_bearer_auth? : Bool
      !@http_bearer_auth_marker.nil?
    end

    # https://smithy.io/2.0/aws/customizations/discovered-endpoints.html
    # Endpoint-discovery declaration; its presence installs the discovery
    # middleware on the client.
    @[::JSON::Field(key: "aws.api#clientEndpointDiscovery")]
    getter client_endpoint_discovery : ClientEndpointDiscovery?

    class ClientEndpointDiscovery
      include ::JSON::Serializable
      # Discovery operation shape ID (`com.amazonaws.dynamodb#DescribeEndpoints`).
      getter operation : String
      # Error code that marks a discovered endpoint stale (`InvalidEndpointException`).
      getter error : String
    end

    class Service
      include ::JSON::Serializable

      @[::JSON::Field(key: "sdkId")]
      getter sdk_id : String
      @[::JSON::Field(key: "arnNamespace")]
      getter arn_namespace : String?
      @[::JSON::Field(key: "cloudFormationName")]
      getter cloud_formation_name : String?
      @[::JSON::Field(key: "cloudTrailEventSource")]
      getter cloud_trail_event_source : String?
      @[::JSON::Field(key: "endpointPrefix")]
      getter endpoint_prefix : String?
    end
  end
end
