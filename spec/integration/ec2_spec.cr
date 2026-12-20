require "./spec_helper"

# ec2Query: a VPC created with tags, found again through a tag filter,
# and deleted; and an error EC2 doesn't model, which arrives as a
# `ServiceError` carrying its code.

if Integration.enabled?
  describe "AWS::EC2 integration" do
    client = AWS::EC2::Client.new(Integration.config)

    it "creates a tagged VPC, finds it by tag, and deletes it" do
      marker = Integration.unique("crystal-sdk-test")
      vpc = client.create_vpc(
        cidr_block: "10.42.0.0/16",
        tag_specifications: [AWS::EC2::TagSpecification.new(resource_type: "vpc", tags: [AWS::EC2::Tag.new(key: "suite", value: marker)])],
      ).vpc.not_nil!
      id = vpc.vpc_id.not_nil!
      begin
        found = client.describe_vpcs(filters: [AWS::EC2::Filter.new(name: "tag:suite", values: [marker])]).vpcs.not_nil!
        found.map(&.vpc_id).should eq([id])
        found.first.cidr_block.should eq("10.42.0.0/16")
      ensure
        client.delete_vpc(vpc_id: id) rescue nil
      end
    end

    it "reports the code of an unmodeled error" do
      error = expect_raises(AWS::EC2::ServiceError) do
        client.describe_vpcs(vpc_ids: ["vpc-0123456789abcdef0"])
      end
      error.aws_error_code.should eq("InvalidVpcID.NotFound")
    end
  end
end
