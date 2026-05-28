require "spec"
# Only `event_stream_info`: the codegen models conflict with the SDK runtime
# when both load into one spec process.
require "../../../src/codegen/render/event_stream_info.cr"

# `EventStreamInfo.lift` maps a `@streaming` union's members to dispatch
# entries. `variant_class` comes from the member name (`messageStart` →
# `MessageStart`), `exception_class` from the target shape
# (`MessageStartEvent`); models often name the two differently.

private alias R = AWS::Codegen::Render

# Like `Render.canonicalize_name` without `@rename` overrides.
private CANON = ->(id : String) { id.split('#').last }

private def member(wire : String, target : String, error : Bool = false)
  R::EventStreamInfo::MemberInfo.new(wire_name: wire, target: target, error: error)
end

describe R::EventStreamInfo do
  describe ".lift" do
    it "derives variant_class from the member NAME (camelcased), not the target shape name" do
      info = R::EventStreamInfo.lift(
        "ResponseStream",
        [member("messageStart", "com.foo#MessageStartEvent")],
        CANON,
      )
      variant = info.variants.first
      variant.variant_class.should eq("MessageStart")
      variant.variant_class.should_not eq("MessageStartEvent")
    end

    it "derives exception_class from the TARGET shape ID, not the member name" do
      info = R::EventStreamInfo.lift(
        "ResponseStream",
        [member("modelStreamErrorException", "com.foo#ModelStreamErrorException", error: true)],
        CANON,
      )
      variant = info.variants.first
      variant.exception_class.should eq("ModelStreamErrorException")
    end

    it "preserves the wire name verbatim for the :event-type/:exception-type header match" do
      # Dispatch compares the `:event-type` header against the member name as written.
      info = R::EventStreamInfo.lift(
        "Stream",
        [member("messageStart", "com.foo#X")],
        CANON,
      )
      info.variants.first.wire_name.should eq("messageStart")
    end

    it "preserves member ordering — first-declared comes first" do
      # Dispatch arms are emitted in this order; reordering causes regen churn.
      info = R::EventStreamInfo.lift(
        "Stream",
        [
          member("b", "com.foo#B"),
          member("a", "com.foo#A"),
          member("c", "com.foo#C"),
        ],
        CANON,
      )
      info.variants.map(&.wire_name).should eq(["b", "a", "c"])
    end

    it "uses the supplied canonicalize proc — applying @rename overrides, I/O suffix normalization, etc." do
      renamer = ->(id : String) {
        id == "com.foo#OriginalName" ? "RenamedAlias" : id.split('#').last
      }
      info = R::EventStreamInfo.lift(
        "Stream",
        [member("err", "com.foo#OriginalName", error: true)],
        renamer,
      )
      info.variants.first.exception_class.should eq("RenamedAlias")
    end
  end

  describe "event_variants / exception_variants split" do
    it "partitions by the `error` flag set during lift" do
      info = R::EventStreamInfo.lift(
        "Stream",
        [
          member("chunk", "com.foo#Chunk", error: false),
          member("metadata", "com.foo#Metadata", error: false),
          member("throttlingException", "com.foo#ThrottlingException", error: true),
        ],
        CANON,
      )
      info.event_variants.map(&.wire_name).should eq(["chunk", "metadata"])
      info.exception_variants.map(&.wire_name).should eq(["throttlingException"])
    end

    it "returns empty arrays when one side has no members" do
      events_only = R::EventStreamInfo.lift(
        "Stream",
        [member("chunk", "com.foo#Chunk")],
        CANON,
      )
      events_only.exception_variants.should be_empty
      events_only.event_variants.size.should eq(1)
    end
  end
end
