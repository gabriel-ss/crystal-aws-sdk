require "../../spec_helper"
require "../../../src/aws-sdk/core/endpoints/partitions"

describe AWS::Endpoints::Partitions do
  describe ".for" do
    # As in botocore's partitions.json. The `*-global` pseudo-regions match
    # no partition's region_regex.
    it "maps regions and pseudo-regions to their partition and DNS suffixes" do
      {
        {"us-east-1", "aws", "amazonaws.com", "api.aws"},
        {"eu-west-2", "aws", "amazonaws.com", "api.aws"},
        {"aws-global", "aws", "amazonaws.com", "api.aws"},
        {"cn-north-1", "aws-cn", "amazonaws.com.cn", "api.amazonwebservices.com.cn"},
        {"aws-cn-global", "aws-cn", "amazonaws.com.cn", "api.amazonwebservices.com.cn"},
        {"us-gov-east-1", "aws-us-gov", "amazonaws.com", "api.aws"},
        {"aws-us-gov-global", "aws-us-gov", "amazonaws.com", "api.aws"},
        {"us-iso-east-1", "aws-iso", "c2s.ic.gov", "api.aws.ic.gov"},
        {"aws-iso-global", "aws-iso", "c2s.ic.gov", "api.aws.ic.gov"},
        {"us-isob-east-1", "aws-iso-b", "sc2s.sgov.gov", "api.aws.scloud"},
        {"aws-iso-b-global", "aws-iso-b", "sc2s.sgov.gov", "api.aws.scloud"},
        {"eu-isoe-west-1", "aws-iso-e", "cloud.adc-e.uk", "api.cloud-aws.adc-e.uk"},
        {"aws-iso-e-global", "aws-iso-e", "cloud.adc-e.uk", "api.cloud-aws.adc-e.uk"},
        {"us-isof-south-1", "aws-iso-f", "csp.hci.ic.gov", "api.aws.hci.ic.gov"},
        {"aws-iso-f-global", "aws-iso-f", "csp.hci.ic.gov", "api.aws.hci.ic.gov"},
        {"eusc-de-east-1", "aws-eusc", "amazonaws.eu", "api.amazonwebservices.eu"},
      }.each do |region, id, dns_suffix, dual_stack_dns_suffix|
        partition = AWS::Endpoints::Partitions.for(region)
        {region, partition.id, partition.dns_suffix, partition.dual_stack_dns_suffix}
          .should eq({region, id, dns_suffix, dual_stack_dns_suffix})
      end
    end

    it "matches the EUSC regex strictly (only `de` today)" do
      AWS::Endpoints::Partitions.for("eusc-de-east-1").id.should eq("aws-eusc")
      # Other country codes default to aws until AWS publishes partition data.
      AWS::Endpoints::Partitions.for("eusc-xx-east-1").id.should eq("aws")
    end
  end
end
