require "./forward_compat"
require "./errors"

module AWS::Core
  # Runtime support for generated Smithy `union` shapes: the `Unknown`
  # variant fallback (a variant this SDK doesn't know) and the union
  # serialization errors. Both errors are `AWS::Error`s.
  module TaggedUnion
    class UnknownMemberSerializationAttemptException < ::AWS::Error
      def initialize
        super "Unknown members of unions can't be serialized."
      end
    end

    # Raised by the generated deserializer when a wire union has zero or
    # more than one non-null member. Smithy: "Exactly one of the members
    # of a union MUST be set."
    class MalformedUnionPayloadError < ::AWS::Error
      getter union_name : String

      def initialize(@union_name : String, message : String)
        super "Malformed union payload for #{@union_name}: #{message}"
      end
    end

    module UnknownMember
      def initialize
      end

      def self.new(pull : ::JSON::PullParser)
        pull.skip
        new
      end

      def to_json(json : ::JSON::Builder)
        # Observational hook only; the raise still happens.
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise UnknownMemberSerializationAttemptException.new
      end
    end
  end
end
