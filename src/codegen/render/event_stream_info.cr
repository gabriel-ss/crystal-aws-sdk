# Codegen view of a `@streaming union` event-stream output: the variants the
# client writer turns into the event dispatch table.
module AWS::Codegen::Render
  # One variant of a `@streaming union` event-stream output. `wire_name` is the
  # member name sent in the `:event-type` / `:exception-type` header.
  # `variant_class` is the event class inside the union module
  # (`<Union>::Variants::<variant_class>`, from the member name);
  # `exception_class` is the top-level service error class (from the target
  # shape ID). `exception?` says which one applies.
  record EventStreamVariant,
    wire_name : String,
    variant_class : String,
    exception_class : String,
    # Target shape ID: restXml decoding depends on the target's `@eventPayload`
    # member (raw bytes, XML parse, or an empty struct).
    target : String,
    exception : Bool do
    def exception? : Bool
      exception
    end
  end

  class EventStreamInfo
    getter union_type : String
    getter variants : Array(EventStreamVariant)

    def initialize(@union_type : String, @variants : Array(EventStreamVariant))
    end

    def event_variants : Array(EventStreamVariant)
      @variants.reject(&.exception?)
    end

    def exception_variants : Array(EventStreamVariant)
      @variants.select(&.exception?)
    end

    # Builds the view from resolved member info. The variant class comes from
    # the member name and the exception class from the target shape; they differ
    # when the names diverge (Bedrock's `messageStart: MessageStartEvent`).
    record MemberInfo, wire_name : String, target : String, error : Bool

    def self.lift(
      union_type : String,
      members : Array(MemberInfo),
      canonicalize : String -> String,
    ) : EventStreamInfo
      variants = members.map do |m|
        EventStreamVariant.new(
          wire_name: m.wire_name,
          # Same reserved-name suffixing as the regular union writer.
          variant_class: Render::Naming.variant_class_name(m.wire_name),
          exception_class: canonicalize.call(m.target),
          target: m.target,
          exception: m.error,
        )
      end
      new(union_type: union_type, variants: variants)
    end
  end
end
