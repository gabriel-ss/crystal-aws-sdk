require "../spec_helper"
require "../../src/aws-sdk/networkflowmonitor"

# A `@timestampFormat` on a list's element target applies to each element:
# `WorkloadInsightsTopContributorsTimestampsList` holds `date-time`
# timestamps, where the restJson1 default is epoch seconds.

describe "@timestampFormat on collection element targets" do
  json = %({"timestamps":["2026-01-02T03:04:05Z"],"values":[1.5],"label":"l"})
  time = Time.utc(2026, 1, 2, 3, 4, 5)

  it "encodes the elements in the element's format" do
    point = AWS::NetworkFlowMonitor::WorkloadInsightsTopContributorsDataPoint.new(timestamps: [time], values: [1.5], label: "l")
    point.to_json.should eq(json)
  end

  it "decodes the elements in the element's format" do
    AWS::NetworkFlowMonitor::WorkloadInsightsTopContributorsDataPoint.from_json(json).timestamps.should eq([time])
  end
end
