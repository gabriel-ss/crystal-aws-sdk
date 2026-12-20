require "./spec_helper"

# Smithy RPC v2 CBOR (CloudWatch also offers awsJson and awsQuery; the
# SDK uses CBOR): metric data with timestamps and doubles, an alarm's
# lifecycle, and a modeled error.

if Integration.enabled?
  describe "AWS::CloudWatch integration" do
    client = AWS::CloudWatch::Client.new(Integration.config)

    it "puts metric data and lists the metric" do
      namespace = Integration.unique("CrystalSDK")
      client.put_metric_data(
        namespace: namespace,
        metric_data: [
          AWS::CloudWatch::MetricDatum.new(
            metric_name: "Latency",
            dimensions: [AWS::CloudWatch::Dimension.new(name: "Suite", value: "crystal-sdk")],
            timestamp: Time.utc - 1.minute,
            value: 12.5,
            unit: AWS::CloudWatch::StandardUnit::Milliseconds,
          ),
        ],
      )
      metrics = client.list_metrics(namespace: namespace).metrics.not_nil!
      metrics.map(&.metric_name).should eq(["Latency"])
      metrics.first.dimensions.not_nil!.first.value.should eq("crystal-sdk")
    end

    it "creates, describes and deletes an alarm" do
      name = Integration.unique("crystal-sdk-alarm")
      client.put_metric_alarm(
        alarm_name: name,
        namespace: "CrystalSDK",
        metric_name: "Latency",
        statistic: AWS::CloudWatch::Statistic::Average,
        period: 60,
        evaluation_periods: 1,
        threshold: 100.0,
        comparison_operator: AWS::CloudWatch::ComparisonOperator::GreaterThanThreshold,
      )
      begin
        alarm = client.describe_alarms(alarm_names: [name]).metric_alarms.not_nil!.first
        alarm.alarm_name.should eq(name)
        alarm.threshold.should eq(100.0)
        alarm.period.should eq(60)
      ensure
        client.delete_alarms(alarm_names: [name]) rescue nil
      end
    end

    it "raises DashboardNotFoundError for a missing dashboard (query-compatible code ResourceNotFound)" do
      expect_raises(AWS::CloudWatch::DashboardNotFoundError) do
        client.get_dashboard(dashboard_name: Integration.unique("missing"))
      end
    end
  end
end
