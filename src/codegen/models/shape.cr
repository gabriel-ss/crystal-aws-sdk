require "json"

# https://smithy.io/2.0/aws/protocols/aws-json-1_0-protocol.html#shape-serialization
class AWS::Codegen::ServiceAPI::Shape
  include ::JSON::Serializable

  use_json_discriminator "type", {
    service:   Service,
    operation: Operation,
    resource:  Resource,
    blob:      Blob,
    boolean:   Boolean,
    document:  Document,
    double:    Double,
    float:     Float,
    integer:   Integer,
    list:      List,
    long:      Long,
    map:       Map,
    enum:      Enum,
    intEnum:   IntEnum,
    union:     ShapeUnion,
    string:    StringLike,
    structure: Structure,
    timestamp: Timestamp,
  }
  getter type : String

  # https://smithy.io/2.0/spec/documentation-traits.html#smithy-api-sensitive-trait
  # Overridden by every shape kind that can carry `@sensitive`.
  def sensitive? : Bool
    false
  end

  # Traits for Blob and string shapes.
  # https://smithy.io/2.0/spec/protocol-traits.html#mediatype-trait
  # Shape-level `@mediaType` sets the Content-Type when the shape is a restJson1
  # `@httpPayload`; the member-level trait wins when both are set.
  class MediaTypeTraits
    include ::JSON::Serializable
    # Keeps unmodeled traits, notably the legacy Smithy 1.0 `@enum` and `@sensitive`.
    include ::JSON::Serializable::Unmapped
    @[::JSON::Field(key: "smithy.api#mediaType")]
    getter media_type : String?
    # https://smithy.io/2.0/spec/documentation-traits.html#documentation-trait
    @[::JSON::Field(key: "smithy.api#documentation")]
    getter documentation : String?
    # https://smithy.io/2.0/spec/streaming-traits.html#smithy-api-streaming-trait
    # The payload is streamed as an IO instead of buffered; propagated to every
    # member targeting the shape.
    @[::JSON::Field(key: "smithy.api#streaming")]
    getter streaming : ::JSON::Any?

    def streaming? : Bool
      !@streaming.nil?
    end

    # https://smithy.io/2.0/spec/http-bindings.html#smithy-api-requireslength-trait
    # The bound `@httpPayload` body must have a known Content-Length
    # (Omics `ReadSetPartStreamingBlob`).
    @[::JSON::Field(key: "smithy.api#requiresLength")]
    getter requires_length : ::JSON::Any?

    def requires_length? : Bool
      !@requires_length.nil?
    end

    # True when the shape carries the legacy Smithy 1.0 `@enum` trait; such shapes
    # are rewritten into modern enum shapes before rendering.
    def legacy_enum? : Bool
      json_unmapped.has_key?("smithy.api#enum")
    end

    # https://smithy.io/2.0/spec/documentation-traits.html#smithy-api-sensitive-trait
    # Often set on the underlying String shape (`com.amazonaws.sts#accessKeySecretType`).
    def sensitive? : Bool
      json_unmapped.has_key?("smithy.api#sensitive")
    end
  end

  # Traits for Enum, IntEnum, ShapeUnion and Timestamp-like shapes that carry
  # documentation and a few markers.
  class DocumentationTraits
    include ::JSON::Serializable
    # Keeps unmodeled traits such as `@sensitive`.
    include ::JSON::Serializable::Unmapped
    @[::JSON::Field(key: "smithy.api#documentation")]
    getter documentation : String?

    # https://smithy.io/2.0/spec/documentation-traits.html#deprecated-trait
    @[::JSON::Field(key: "smithy.api#deprecated")]
    getter deprecated : ::JSON::Any?

    # https://smithy.io/2.0/spec/streaming-traits.html#smithy-api-streaming-trait
    # On a union: an AWS event stream (`application/vnd.amazon.eventstream`),
    # one variant per event type.
    @[::JSON::Field(key: "smithy.api#streaming")]
    getter streaming : ::JSON::Any?

    # https://smithy.io/2.0/spec/protocol-traits.html#smithy-api-xmlname-trait
    # Used for unions only: the root element name of a restXml `@httpPayload` union.
    @[::JSON::Field(key: "smithy.api#xmlName")]
    getter xml_name : String?

    def streaming? : Bool
      !@streaming.nil?
    end

    def sensitive? : Bool
      json_unmapped.has_key?("smithy.api#sensitive")
    end
  end

  # `@sensitive` check for shape kinds without a typed `traits` field.
  module UnmappedTraitsSensitive
    def sensitive? : Bool
      return false unless json_unmapped.has_key?("traits")
      raw = json_unmapped["traits"]
      hash = raw.as_h?
      return false if hash.nil?
      hash.has_key?("smithy.api#sensitive")
    end
  end

  class Blob < Shape
    getter traits : MediaTypeTraits?
    getter max : Int32?
    getter min : Int32?

    def sensitive? : Bool
      @traits.try(&.sensitive?) || false
    end
  end

  class Boolean < Shape
    include ::JSON::Serializable::Unmapped
    include UnmappedTraitsSensitive
  end

  class Double < Shape
    include ::JSON::Serializable::Unmapped
    include UnmappedTraitsSensitive
    getter max : Float64?
    getter min : Float64?
  end

  class Float < Shape
    include ::JSON::Serializable::Unmapped
    include UnmappedTraitsSensitive
    getter max : Float32?
    getter min : Float32?
  end

  class Integer < Shape
    include ::JSON::Serializable::Unmapped
    include UnmappedTraitsSensitive
    getter max : Int32?
    getter min : Int32?
  end

  class Long < Shape
    include ::JSON::Serializable::Unmapped
    include UnmappedTraitsSensitive
    getter max : Int64?
    getter min : Int64?
  end

  class List < Shape
    include ::JSON::Serializable::Unmapped
    include UnmappedTraitsSensitive
    getter member : Target
    # https://smithy.io/2.0/spec/type-refinement-traits.html#sparse-trait
    # Elements of a `@sparse` list are nilable.
    getter? sparse : Bool { json_unmapped.keys.includes?("traits") && (json_unmapped["traits"].as_h.keys.includes?("smithy.api#sparse")) }
  end

  class Map < Shape
    include ::JSON::Serializable::Unmapped
    include UnmappedTraitsSensitive
    getter key : Target
    getter value : Target
    getter? sparse : Bool { json_unmapped.keys.includes?("traits") && (json_unmapped["traits"].as_h.keys.includes?("smithy.api#sparse")) }
  end

  class Enum < Shape
    getter members : Hash(String, Target)
    getter traits : DocumentationTraits?

    def sensitive? : Bool
      @traits.try(&.sensitive?) || false
    end
  end

  # https://smithy.io/2.0/spec/simple-types.html#intenum
  # Rendered as `Int32`; members are parsed but not used for typing.
  class IntEnum < Shape
    getter members : Hash(String, Target)
    getter traits : DocumentationTraits?

    def sensitive? : Bool
      @traits.try(&.sensitive?) || false
    end
  end

  class ShapeUnion < Shape
    getter members : Hash(String, Target)
    getter traits : DocumentationTraits?

    def sensitive? : Bool
      @traits.try(&.sensitive?) || false
    end
  end

  class StringLike < Shape
    getter traits : MediaTypeTraits?
    getter max : Int32?
    getter min : Int32?
    getter pattern : String? # Regex

    def sensitive? : Bool
      @traits.try(&.sensitive?) || false
    end
  end

  class Structure < Shape
    class Traits
      include ::JSON::Serializable
      # Keeps unmodeled marker traits such as `@sensitive`.
      include ::JSON::Serializable::Unmapped

      # https://smithy.io/2.0/spec/documentation-traits.html#documentation-trait
      @[::JSON::Field(key: "smithy.api#documentation")]
      getter documentation : String?

      # https://smithy.io/2.0/spec/documentation-traits.html#deprecated-trait
      # Rendered as `@[Deprecated(...)]` plus a `**Deprecated.**` doc prefix,
      # also for an empty `{}` body.
      @[::JSON::Field(key: "smithy.api#deprecated")]
      getter deprecated : ::JSON::Any?

      def sensitive? : Bool
        json_unmapped.has_key?("smithy.api#sensitive")
      end

      @[::JSON::Field(key: "smithy.api#error")]
      getter error : String?

      # https://smithy.io/2.0/spec/protocol-traits.html#smithy-api-xmlname-trait
      # Renames the root element when the structure is a restXml body. Inside a
      # parent, the member-level `@xmlName` applies instead.
      @[::JSON::Field(key: "smithy.api#xmlName")]
      getter xml_name : String?

      # https://smithy.io/2.0/spec/protocol-traits.html#smithy-api-xmlnamespace-trait
      # Declared on the root element when the structure is a wire body.
      @[::JSON::Field(key: "smithy.api#xmlNamespace")]
      getter xml_namespace : XmlNamespace?

      class XmlNamespace
        include ::JSON::Serializable
        getter uri : String
        getter prefix : String?
      end

      # https://smithy.io/2.0/spec/http-bindings.html#smithy-api-httperror-trait
      # Status code for this error, overriding the protocol's 4xx/5xx default.
      @[::JSON::Field(key: "smithy.api#httpError")]
      getter http_error : Int32?

      # https://smithy.io/2.0/spec/type-refinement-traits.html#input-trait
      # Top-level members of an `@input` structure are implicitly
      # `@clientOptional`, so services can later drop `@required`.
      @[::JSON::Field(key: "smithy.api#input")]
      getter input_marker : ::JSON::Any?

      # https://smithy.io/2.0/aws/protocols/aws-query-protocol.html#aws-protocols-awsqueryerror-trait
      # Wire `<Code>` for this error in awsQuery; defaults to the shape name.
      @[::JSON::Field(key: "aws.protocols#awsQueryError")]
      getter aws_query_error : AwsQueryError?

      # https://smithy.io/2.0/aws/aws-protocols.html#smithy-test-httpresponsetests-trait
      # Response tests on an error shape cover every operation that lists it.
      @[::JSON::Field(key: "smithy.test#httpResponseTests")]
      getter http_response_tests : Array(AWS::Codegen::ServiceAPI::Shape::Operation::HttpResponseTestCase) = [] of AWS::Codegen::ServiceAPI::Shape::Operation::HttpResponseTestCase

      class AwsQueryError
        include ::JSON::Serializable
        getter code : String
        @[::JSON::Field(key: "httpResponseCode")]
        getter http_response_code : Int32
      end

      # https://smithy.io/2.0/spec/behavior-traits.html#smithy-api-retryable-trait
      # `throttling: true` errors feed the client-side rate limiter; others
      # are ordinary transient errors.
      @[::JSON::Field(key: "smithy.api#retryable")]
      getter retryable : Retryable?

      class Retryable
        include ::JSON::Serializable
        getter throttling : Bool = false
      end
    end

    getter traits : Traits?
    getter members : Hash(String, Target)
    # https://smithy.io/2.0/spec/mixins.html
    # Mixin members are merged in by `Render.flatten_mixins`.
    getter mixins : Array(Target) = [] of Target

    # https://smithy.io/2.0/spec/type-refinement-traits.html#input-trait
    def input? : Bool
      !@traits.try(&.input_marker).nil?
    end

    def sensitive? : Bool
      @traits.try(&.sensitive?) || false
    end
  end

  class Timestamp < Shape
    class Traits
      include ::JSON::Serializable
      include ::JSON::Serializable::Unmapped

      # https://smithy.io/2.0/spec/protocol-traits.html#timestampformat-trait
      # Shape-level `@timestampFormat` overrides the protocol default for every
      # member targeting the shape (Glue `Iso8601DateTime`).
      @[::JSON::Field(key: "smithy.api#timestampFormat")]
      getter timestamp_format : String?

      def sensitive? : Bool
        json_unmapped.has_key?("smithy.api#sensitive")
      end
    end

    getter traits : Traits?

    def sensitive? : Bool
      @traits.try(&.sensitive?) || false
    end
  end

  # Smithy `document`: arbitrary JSON, rendered as `::JSON::Any`. Not used by
  # XML services.
  class Document < Shape
    include ::JSON::Serializable::Unmapped
    include UnmappedTraitsSensitive
  end

  class Unit < Shape
  end

  # Smithy `resource`: groups operations, in `operations`,
  # `collectionOperations`, the lifecycle slots and nested `resources`. Some
  # services (VerifiedPermissions, Omics) declare every operation this way.
  # https://smithy.io/2.0/spec/service-types.html#resource
  class Resource < Shape
    include ::JSON::Serializable::Unmapped

    @[::JSON::Field(emit_null: false)]
    getter create : Target?
    @[::JSON::Field(emit_null: false)]
    getter read : Target?
    @[::JSON::Field(emit_null: false)]
    getter update : Target?
    @[::JSON::Field(emit_null: false)]
    getter delete : Target?
    @[::JSON::Field(emit_null: false)]
    getter put : Target?
    @[::JSON::Field(emit_null: false)]
    getter list : Target?
    @[::JSON::Field(emit_null: false)]
    getter operations : Array(Target) = [] of Target
    @[::JSON::Field(key: "collectionOperations", emit_null: false)]
    getter collection_operations : Array(Target) = [] of Target
    @[::JSON::Field(emit_null: false)]
    getter resources : Array(Target) = [] of Target
  end
end
