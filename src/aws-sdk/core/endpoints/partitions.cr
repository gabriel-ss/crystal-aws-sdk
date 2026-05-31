module AWS::Endpoints
  # AWS partition data for `aws.partition`, from the `partitions.json` AWS
  # publishes for its SDKs, limited to the fields rule sets read. A region
  # maps to the first partition whose regex matches, else to `DEFAULT`.
  module Partitions
    record Partition,
      id : String,
      region_regex : Regex,
      dns_suffix : String,
      dual_stack_dns_suffix : String,
      implicit_global_region : String,
      supports_fips : Bool = true,
      supports_dual_stack : Bool = true

    PARTITIONS = [
      Partition.new(
        id: "aws-cn",
        region_regex: /^cn\-\w+\-\d+$/,
        dns_suffix: "amazonaws.com.cn",
        dual_stack_dns_suffix: "api.amazonwebservices.com.cn",
        implicit_global_region: "cn-northwest-1",
      ),
      Partition.new(
        id: "aws-us-gov",
        region_regex: /^us\-gov\-\w+\-\d+$/,
        dns_suffix: "amazonaws.com",
        dual_stack_dns_suffix: "api.aws",
        implicit_global_region: "us-gov-west-1",
      ),
      Partition.new(
        id: "aws-iso",
        region_regex: /^us\-iso\-\w+\-\d+$/,
        dns_suffix: "c2s.ic.gov",
        dual_stack_dns_suffix: "api.aws.ic.gov",
        implicit_global_region: "us-iso-east-1",
      ),
      Partition.new(
        id: "aws-iso-b",
        region_regex: /^us\-isob\-\w+\-\d+$/,
        dns_suffix: "sc2s.sgov.gov",
        dual_stack_dns_suffix: "api.aws.scloud",
        implicit_global_region: "us-isob-east-1",
      ),
      Partition.new(
        id: "aws-iso-e",
        region_regex: /^eu\-isoe\-\w+\-\d+$/,
        dns_suffix: "cloud.adc-e.uk",
        dual_stack_dns_suffix: "api.cloud-aws.adc-e.uk",
        implicit_global_region: "eu-isoe-west-1",
      ),
      Partition.new(
        id: "aws-iso-f",
        region_regex: /^us\-isof\-\w+\-\d+$/,
        dns_suffix: "csp.hci.ic.gov",
        dual_stack_dns_suffix: "api.aws.hci.ic.gov",
        implicit_global_region: "us-isof-south-1",
      ),
      Partition.new(
        id: "aws-eusc",
        # AWS European Sovereign Cloud, per the shared `partitions.json`.
        # `implicit_global_region` is assumed: AWS hasn't published one.
        region_regex: /^eusc\-(de)\-\w+\-\d+$/,
        dns_suffix: "amazonaws.eu",
        dual_stack_dns_suffix: "api.amazonwebservices.eu",
        implicit_global_region: "eusc-de-east-1",
      ),
    ]

    # The `aws` partition: any region no other partition matches. Checked
    # last so `us-gov-east-1` resolves to `aws-us-gov`.
    DEFAULT = Partition.new(
      id: "aws",
      region_regex: /^(us|eu|ap|sa|ca|me|af|il|mx)\-\w+\-\d+$/,
      dns_suffix: "amazonaws.com",
      dual_stack_dns_suffix: "api.aws",
      implicit_global_region: "us-east-1",
    )

    # Pseudo-regions without a numeric suffix, which match no regex.
    # `aws-global` isn't listed: it resolves to `DEFAULT`.
    PSEUDO_REGION_TO_PARTITION = {
      "aws-cn-global"     => "aws-cn",
      "aws-us-gov-global" => "aws-us-gov",
      "aws-iso-global"    => "aws-iso",
      "aws-iso-b-global"  => "aws-iso-b",
      "aws-iso-e-global"  => "aws-iso-e",
      "aws-iso-f-global"  => "aws-iso-f",
    } of String => String

    def self.for(region : String) : Partition
      if partition_id = PSEUDO_REGION_TO_PARTITION[region]?
        PARTITIONS.each do |p|
          return p if p.id == partition_id
        end
      end
      PARTITIONS.each do |p|
        return p if region.matches?(p.region_regex)
      end
      DEFAULT
    end
  end
end
