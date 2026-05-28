require "../../spec_helper"
require "../../../src/aws-sdk/core/codecs/xml_writer"

private alias W = AWS::Core::XMLWriter

# Formatters `XML::Builder` lacks: timestamps, blob base64, booleans.

describe W do
  describe ".format_bool" do
    it "emits lowercase `true`" do
      W.format_bool(true).should eq("true")
    end

    it "emits lowercase `false`" do
      # Lowercase is the only valid restXml boolean spelling.
      W.format_bool(false).should eq("false")
    end
  end

  describe ".format_time" do
    it "defaults to date-time (Smithy restXml default)" do
      ts = Time.utc(2024, 1, 2, 3, 4, 5)
      W.format_time(ts).should eq("2024-01-02T03:04:05Z")
    end

    it "renders epoch-seconds as an integer string (no .0 suffix)" do
      ts = Time.unix(1576540098)
      W.format_time(ts, "epoch-seconds").should eq("1576540098")
    end

    it "renders http-date" do
      ts = Time.utc(2024, 1, 2, 3, 4, 5)
      W.format_time(ts, "http-date").should eq("Tue, 02 Jan 2024 03:04:05 GMT")
    end

    it "treats unknown formats as date-time (the spec default fallback)" do
      ts = Time.utc(2024, 1, 2, 3, 4, 5)
      W.format_time(ts, "made-up").should eq("2024-01-02T03:04:05Z")
    end

    it "normalizes to UTC before rendering date-time" do
      # restXml timestamps always end in `Z`.
      ts = Time.local(2024, 1, 2, 3, 4, 5, location: Time::Location.fixed(7200))
      W.format_time(ts).should eq("2024-01-02T01:04:05Z")
    end
  end

  describe ".format_blob" do
    it "base64-encodes raw bytes (strict, no line wrapping)" do
      # Strict: no newlines, which headers can't carry and XML parsers may
      # normalize.
      W.format_blob("hello".to_slice).should eq("aGVsbG8=")
    end

    it "accepts a String form (codegen-emitted @default(\"\") on a blob)" do
      # Codegen emits `""` for `@default("")` on a Blob member.
      W.format_blob("").should eq("")
    end

    it "round-trips bytes that include null and high-bit values" do
      bytes = Bytes[0x00, 0xFF, 0x7F, 0x80]
      encoded = W.format_blob(bytes)
      ::Base64.decode(encoded).should eq(bytes)
    end
  end
end
