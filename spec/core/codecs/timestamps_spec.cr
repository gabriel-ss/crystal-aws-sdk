require "../../spec_helper"
require "../../../src/aws-sdk/core/codecs/timestamps"

# `format_date_time` emits Smithy `date-time`: milliseconds when the value
# has any, plain seconds otherwise (as boto3 does).
describe AWS::Core::Timestamps do
  describe ".format_date_time" do
    it "emits `.NNN` for sub-second precision" do
      t = Time.utc(2026, 6, 19, 12, 30, 45, nanosecond: 123_000_000)
      AWS::Core::Timestamps.format_date_time(t).should eq("2026-06-19T12:30:45.123Z")
    end

    it "omits fractional digits for whole-second values" do
      t = Time.utc(2026, 6, 19, 12, 30, 45)
      AWS::Core::Timestamps.format_date_time(t).should eq("2026-06-19T12:30:45Z")
    end

    it "omits fractional digits for sub-millisecond ns (no whole ms to advertise)" do
      # 999µs truncates to 0 ms, so no `.000` is emitted.
      t = Time.utc(2026, 6, 19, 12, 30, 45, nanosecond: 999_000)
      AWS::Core::Timestamps.format_date_time(t).should eq("2026-06-19T12:30:45Z")
    end
  end

  # Smithy epoch-seconds truncates sub-millisecond precision; `Time#to_unix_f`
  # would keep nanoseconds and can round across a second boundary.
  describe ".format_epoch_seconds" do
    it "emits bare seconds for an exact-second value (no trailing `.0`)" do
      AWS::Core::Timestamps.format_epoch_seconds(Time.unix(1_576_540_098)).should eq("1576540098")
    end

    it "emits `.<ms>` for millisecond-precision values" do
      t = Time.unix_ms(1_576_540_098_123)
      AWS::Core::Timestamps.format_epoch_seconds(t).should eq("1576540098.123")
    end

    it "TRUNCATES (not rounds) sub-millisecond ns into the previous ms" do
      # 1.234567 ms truncates to `0.001`.
      t = Time.unix(0) + 1_234_567.nanoseconds
      AWS::Core::Timestamps.format_epoch_seconds(t).should eq("0.001")
    end

    it "does NOT round up across a second boundary" do
      # 999_999_999 ns truncates to .999, not the next second.
      t = Time.utc(2026, 1, 1) + 999_999_999.nanoseconds
      AWS::Core::Timestamps.format_epoch_seconds(t).should eq("1767225600.999")
    end

    it "pads the fractional with leading zeros for ms < 100" do
      t = Time.unix_ms(5)
      AWS::Core::Timestamps.format_epoch_seconds(t).should eq("0.005")
    end

    # 1 ms before the epoch is `-0.001`, not floor seconds plus a positive
    # remainder (`-1.999`).

    it "handles -1ms (1 millisecond before epoch) as `-0.001`" do
      AWS::Core::Timestamps.format_epoch_seconds(Time.unix_ms(-1)).should eq("-0.001")
    end

    it "handles -1001ms as `-1.001`" do
      AWS::Core::Timestamps.format_epoch_seconds(Time.unix_ms(-1001)).should eq("-1.001")
    end

    it "handles a whole negative second as bare `-N` (no trailing `.0`)" do
      AWS::Core::Timestamps.format_epoch_seconds(Time.unix_ms(-2000)).should eq("-2")
    end

    it "handles negative subsecond pad < 100ms" do
      AWS::Core::Timestamps.format_epoch_seconds(Time.unix_ms(-5)).should eq("-0.005")
    end
  end

  describe ".emit_epoch_seconds_json" do
    it "emits integer for exact-second values" do
      json = JSON.build do |b|
        AWS::Core::Timestamps.emit_epoch_seconds_json(Time.unix(1_576_540_098), b)
      end
      json.should eq("1576540098")
    end

    it "emits float for millisecond-precision values" do
      json = JSON.build do |b|
        AWS::Core::Timestamps.emit_epoch_seconds_json(Time.unix_ms(1_576_540_098_123), b)
      end
      json.should eq("1576540098.123")
    end

    it "TRUNCATES sub-millisecond ns" do
      json = JSON.build do |b|
        AWS::Core::Timestamps.emit_epoch_seconds_json(Time.unix(0) + 1_234_567.nanoseconds, b)
      end
      json.should eq("0.001")
    end

    # Float arithmetic yields artifacts on negatives (`-0.0010000000000000009`),
    # so the truncated decimal is written via `JSON::Builder#raw`, matching the
    # string formatter.

    it "emits -1ms as `-0.001`" do
      json = JSON.build do |b|
        AWS::Core::Timestamps.emit_epoch_seconds_json(Time.unix_ms(-1), b)
      end
      json.should eq("-0.001")
    end

    it "emits a whole negative second as bare `-N`" do
      json = JSON.build do |b|
        AWS::Core::Timestamps.emit_epoch_seconds_json(Time.unix_ms(-2000), b)
      end
      json.should eq("-2")
    end

    it "emits a negative subsecond value as `-<sec>.<ms>`" do
      json = JSON.build do |b|
        AWS::Core::Timestamps.emit_epoch_seconds_json(Time.unix_ms(-1500), b)
      end
      json.should eq("-1.500")
    end
  end
end
