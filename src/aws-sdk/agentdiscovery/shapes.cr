require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AgentDiscovery
  # ARD's error classification (Appendix B). Values are ARD's, uppercase on
  # the wire.
  ::AWS::Core.define_aws_enum(::AWS::AgentDiscovery::ArdErrorCode, ArdErrorCode,
    {InvalidArgument, "INVALID_ARGUMENT", ""},
    {Unauthenticated, "UNAUTHENTICATED", ""},
    {NotFound, "NOT_FOUND", ""},
    {RateLimitExceeded, "RATE_LIMIT_EXCEEDED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # A descriptor slot value (A2A card, MCP server card, skills definition,
  # custom). Content is either inline (`data`) or a reference (`source`).
  # `additionalData` carries nested sub-descriptors (e.g. mcpServer.tools,
  # agentSkillsDefinition.skillMd).
  class DescriptorEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Inline descriptor content (JSON string).
    member data : ::String, "data"

    # Descriptor type version.
    member version : ::String, "version"

    # Reference to externally-hosted descriptor content.
    member source : AWS::AgentDiscovery::DescriptorSource, "source"

    # Nested sub-descriptors keyed by slot name (e.g. `tools`, `skillMd`).
    member additional_data : ::Hash(::String, AWS::AgentDiscovery::DescriptorEntry), "additionalData"

    define_shape_methods
  end

  # Reference to descriptor content hosted at a URL.
  class DescriptorSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL that hosts the descriptor content.
    member from_url : AWS::AgentDiscovery::DescriptorSourceUrl, "fromUrl"

    define_shape_methods
  end

  # A URL that hosts descriptor content.
  class DescriptorSourceUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the externally hosted descriptor content.
    member url : ::String, "url", required: true

    define_shape_methods
  end

  # The resolvable identifier value. Discriminated union — exactly one
  # member is set.
  module Identifier
    module Readers
      define_variant_readers(
        {as_domain, Variants::Domain, ::String},
        {as_uri, Variants::Uri, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Verified domain (e.g. example.com).
      class Domain
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_domain, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Arbitrary resolvable URI (urn / url / did).
      class Uri
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_uri, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Domain | Variants::Uri | Unknown

    define_variant_factories(
      {domain, Domain, ::String},
      {uri, Uri, ::String},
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
                 when "domain" then Variants::Domain.new(pull)
                 when "uri"    then Variants::Uri.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Identifier",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Identifier",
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
              in Variants::Domain then "domain"
              in Variants::Uri    then "uri"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AgentDiscovery::Identifier::Unknown"))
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
        pull.read_array { arr << ::AWS::AgentDiscovery::Identifier.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AgentDiscovery::Identifier.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AgentDiscovery::Identifier.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AgentDiscovery::Identifier.to_json(__v, json) } }
        end
      end
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # ARD's Appendix B code on the ARD surface, `INTERNAL_ERROR`.
    member error_code : (AWS::AgentDiscovery::ArdErrorCode | ::String), "errorCode", converter: AWS::AgentDiscovery::Converters::ArdErrorCode

    define_shape_methods
  end

  # Thrown on an internal defect — a bug or malformed state, not a failed
  # dependency.
  #
  # ⚠️ Deliberately a **permanent** failure. Repeating a request that
  # failed to serialize will fail identically, so treating a 500 as
  # retryable would spin a poison message through redelivery forever instead
  # of letting it reach a dead-letter queue. Dependency failures that *are*
  # worth retrying use `ServiceUnavailableException` and its 503 instead.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Lineage of a record (AI Catalog Provenance Link Object), with only its
  # required members.
  class ProvenanceLink
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # How the contributor got the record.
    member relation : (AWS::AgentDiscovery::ProvenanceRelation | ::String), "relation", converter: AWS::AgentDiscovery::Converters::ProvenanceRelation, required: true

    # **Required.**
    # The source of the record. Not always a URI. On `publishedFrom` it's
    # the value of the record's `identifier` union member, `identifier.uri`
    # or `identifier.domain`, unchanged. On `discoveredFrom` it's the name
    # the registry gave the partner source when it was configured for
    # crawling, not a URL.
    member source_id : ::String, "sourceId", required: true

    define_shape_methods
  end

  # A provenance link's `relation`, in AI Catalog's verb-phrase style (AI
  # Catalog leaves it free text), and the value of an ARD entry's
  # `com.amazon.route53.registry.origin` extension. The `provenance` filter
  # on SearchPublicRecords and ARD takes these values or `authoritative`,
  # `discovered` and `federated`, in any case.
  ::AWS::Core.define_aws_enum(::AWS::AgentDiscovery::ProvenanceRelation, ProvenanceRelation,
    {PublishedFrom, "publishedFrom", "Published to the registry by the record's owner."},
    {DiscoveredFrom, "discoveredFrom", "Discovered by the registry at a partner source."},
    {FederatedFrom, "federatedFrom", "Received from a peer registry."},
  )

  # A public record returned by search. Only the record's public descriptors
  # are included.
  class PublicRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member identifier : AWS::AgentDiscovery::Identifier::Type, "identifier", converter: AWS::AgentDiscovery::Identifier, required: true

    # **Required.**
    # The record's display name.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The kind of resource the record describes, such as an agent, a tool,
    # or a skill.
    member record_type : (AWS::AgentDiscovery::RecordType | ::String), "recordType", converter: AWS::AgentDiscovery::Converters::RecordType, required: true

    # A description of the record.
    member description : ::String, "description"

    member domain : ::String, "domain"

    # Every PUBLIC descriptor slot the record was published with, as
    # published: each slot's `source`, inline `data`, `version` and nested
    # `additionalData`, the `custom` slot included. Absent on a record
    # discovered at a partner source; ARD serves the partner's cards.
    member descriptors : ::Hash(::String, AWS::AgentDiscovery::DescriptorEntry), "descriptors"

    # Trust Manifests (AI Catalog Trust Manifest Object), today only the
    # registry's own, `contributor` `did:web:agent-registry.global.api.aws`.
    # Its one provenance link says how the registry got the record:
    # `relation` is `publishedFrom` for a record its owner published and
    # `discoveredFrom` for one the registry discovered at a partner source,
    # with `sourceId` as `ProvenanceLink.sourceId` describes. The
    # `provenance` filter takes the same values (see `ProvenanceRelation`).
    # It's left off when the registry can't name the source: a
    # `federatedFrom` record until the index carries the peer registry, a
    # discovered record with no source, or a missing or unknown origin. The
    # manifest is unsigned, so it attributes the claim to the registry and
    # doesn't authenticate it.
    member trust_manifests : ::Array(AWS::AgentDiscovery::TrustManifest), "trustManifests"

    # The record's version string, set by its publisher. Left off when the
    # record has none, for example a discovered record whose source carries
    # no version.
    member record_version : ::String, "recordVersion"

    # When the record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the record was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AgentDiscovery::RecordType, RecordType,
    {Agent, "AGENT", ""},
    {Tool, "TOOL", ""},
    {Skill, "SKILL", ""},
    {Custom, "CUSTOM", ""},
    {Gateway, "GATEWAY", ""},
    {WebBot, "WEB_BOT", ""},
  )

  class SearchPublicRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Free-text natural-language query (ARD `text`). Drives semantic +
    # lexical ranking.
    member search_query : ::String, "query"

    # Structured filter narrowing the results, in the grammar of Agent
    # Registry's SearchDiscoverableRegistryRecords `filters`: `$eq`, `$ne`
    # and `$in` on a field, with `$and` or `$or` over single-condition
    # objects, never nested. Fields are `identifier`, `domain`,
    # `recordType`, `descriptorType`, `provenance` and `recordVersion`, and
    # `identifier` also takes `$prefix`. For example `{"recordType": {"$eq":
    # "AGENT"}}` or `{"$or": [{"recordType": {"$eq": "MCP"}}, {"domain":
    # {"$eq": "acme.com"}}]}`.
    #
    # Limits, the same ones Agent Registry applies: at most 10 conditions,
    # `$in` takes 1-25 values, values are strings of 1-512 characters, and
    # `{}` is invalid. A `document` can't carry `@length`, so the service
    # enforces these and answers a filter past them with a
    # ValidationException, as Agent Registry does.
    member filters : ::AWS::Document, "filters"

    # Max records per page. Default 20, max 100.
    member max_results : ::Int32, "maxResults"

    # Opaque composite-cursor pagination token (O-DM12).
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchPublicRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The records that match the search, most relevant first.
    member records : ::Array(AWS::AgentDiscovery::PublicRecord), "records", required: true

    # The token to pass in a later request to get the next page of results.
    # Absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member error_code : (AWS::AgentDiscovery::ArdErrorCode | ::String), "errorCode", converter: AWS::AgentDiscovery::Converters::ArdErrorCode

    define_shape_methods
  end

  # Thrown when the caller exceeds a rate/burst limit (D-9). ARD's code for
  # it is `RATE_LIMIT_EXCEEDED`.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # One contributor's trust metadata about a record (AI Catalog Trust
  # Manifest Object), with only the members the registry sets. AI Catalog's
  # other members (`subject`, `signature`, `trustSchema`, `attestations`,
  # `extensions`) are optional, so each can be added when something sets it.
  class TrustManifest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Absolute URI of the contributor these claims are attributed to.
    member contributor : ::String, "contributor", required: true

    # The record's lineage as the contributor states it: how the contributor
    # got the record, and from which source.
    member provenance : ::Array(AWS::AgentDiscovery::ProvenanceLink), "provenance"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member error_code : (AWS::AgentDiscovery::ArdErrorCode | ::String), "errorCode", converter: AWS::AgentDiscovery::Converters::ArdErrorCode

    define_shape_methods
  end

  # Thrown when a request fails input validation.
  #
  # `errorCode` carries ARD's Appendix B code, `INVALID_ARGUMENT`, which
  # ARD's OpenAPI makes a required member of every error body on the ARD
  # surface. The Amazon-shaped and internal surfaces leave it unset.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
