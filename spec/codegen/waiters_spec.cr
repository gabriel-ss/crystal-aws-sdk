require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/ecs"
require "../../src/aws-sdk/elasticloadbalancingv2"
require "../../src/aws-sdk/iam"
require "../../src/aws-sdk/rds"
require "../../src/aws-sdk/s3"

# ELBv2 `wait_until_target_deregistered` succeeds either on an
# `InvalidTarget` error (no output) or on every target being `unused`
# (output present). A waiter with both errorType and output-predicate success
# acceptors returns `T?`: nil means the errorType acceptor matched.

describe "mixed-acceptor waiter" do
  it "wait_until_target_deregistered returns T? (nilable response struct)" do
    return_type = {{ AWS::ElasticLoadBalancingV2::Client.methods.find { |m| m.name.stringify == "wait_until_target_deregistered" }.return_type.stringify }}
    # `T?` stringifies as `T | ::Nil`.
    return_type.should contain("DescribeTargetHealthResponse | ::Nil")
  end

  it "returns nil when the success acceptor matches via InvalidTarget errorType" do
    client = AWS::ElasticLoadBalancingV2::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |_request|
        ::HTTP::Client::Response.new(
          400,
          body: "<ErrorResponse><Error><Code>InvalidTarget</Code><Message>not found</Message></Error></ErrorResponse>",
          headers: ::HTTP::Headers{"Content-Type" => "application/xml"},
        )
      end

      result = client.wait_until_target_deregistered(
        AWS::ElasticLoadBalancingV2::DescribeTargetHealthRequest.new(target_group_arn: "arn"),
        max_wait: 5.seconds,
      )
      result.should be_nil
    end
  end

  it "returns the response struct when the success acceptor matches via output predicate" do
    client = AWS::ElasticLoadBalancingV2::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))

    success_body = <<-XML
      <DescribeTargetHealthResponse>
        <DescribeTargetHealthResult>
          <TargetHealthDescriptions>
            <member>
              <TargetHealth><State>unused</State></TargetHealth>
            </member>
          </TargetHealthDescriptions>
        </DescribeTargetHealthResult>
      </DescribeTargetHealthResponse>
      XML

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: 200, body: success_body)

      result = client.wait_until_target_deregistered(
        AWS::ElasticLoadBalancingV2::DescribeTargetHealthRequest.new(target_group_arn: "arn"),
        max_wait: 5.seconds,
      )
      result.should_not be_nil
    end
  end
end

# `errorType` acceptors match both the Smithy shape name and the
# `@awsQueryError` code, since AWS waiters use either spelling:
#   * IAM `InstanceProfileExists` names `NoSuchEntityException`; the wire
#     code is `NoSuchEntity`.
#   * RDS `DBInstanceDeleted` names `DBInstanceNotFound`; the shape is
#     `DBInstanceNotFoundFault`.

describe "errorType acceptor accepts both shape name and awsQueryError alias" do
  it "IAM InstanceProfileExists retries when the wire delivers NoSuchEntity (model wrote NoSuchEntityException)" do
    # First poll returns the wire-code error the retry acceptor must match;
    # the second succeeds.
    responses = [
      ::HTTP::Client::Response.new(
        404,
        body: "<ErrorResponse><Error><Code>NoSuchEntity</Code><Message>gone</Message></Error></ErrorResponse>",
        headers: ::HTTP::Headers{"Content-Type" => "application/xml"},
      ),
      ::HTTP::Client::Response.new(
        200,
        body: <<-XML,
          <GetInstanceProfileResponse>
            <GetInstanceProfileResult>
              <InstanceProfile>
                <InstanceProfileId>id</InstanceProfileId>
                <InstanceProfileName>ip</InstanceProfileName>
                <Arn>arn:aws:iam::0:instance-profile/ip</Arn>
                <Path>/</Path>
                <CreateDate>2020-01-01T00:00:00Z</CreateDate>
                <Roles/>
              </InstanceProfile>
            </GetInstanceProfileResult>
          </GetInstanceProfileResponse>
          XML
        headers: ::HTTP::Headers{"Content-Type" => "application/xml"},
      ),
    ]

    client = AWS::IAM::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))

    StubHTTP.wrap do
      idx = 0
      StubHTTP.stub(:any, /.*/).to_return do |_request|
        resp = responses[idx]
        idx += 1
        resp
      end

      result = client.wait_until_instance_profile_exists(
        AWS::IAM::GetInstanceProfileRequest.new(instance_profile_name: "ip"),
        max_wait: 5.seconds,
      )
      result.instance_profile.not_nil!.instance_profile_name.should eq("ip")
      idx.should eq(2) # first-poll retry consumed, second-poll success returned
    end
  end

  it "RDS DBInstanceDeleted succeeds when the wire delivers DBInstanceNotFound (model already used the wire spelling)" do
    # The model uses the wire spelling here; the acceptor must also match the
    # shape name.
    body = "<ErrorResponse><Error><Code>DBInstanceNotFound</Code><Message>gone</Message></Error></ErrorResponse>"

    client = AWS::RDS::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"),
    ))

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |_request|
        ::HTTP::Client::Response.new(404, body: body, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
      end

      # Mixed-acceptor waiter: nil means the errorType success matched.
      result = client.wait_until_db_instance_deleted(
        AWS::RDS::DescribeDBInstancesMessage.new(db_instance_identifier: "db-x"),
        max_wait: 5.seconds,
      )
      result.should be_nil
    end
  end
end

# `ServicesStable` succeeds when no service fails
# `length(deployments) == 1 && runningCount == desiredCount`. A response
# without `services` makes `length(null)` an error, which is no match.
describe "a waiter with nested length() and a negated filter" do
  it "ECS ServicesStable polls until every service has settled" do
    settling = AWS::ECS::Service.new(deployments: [AWS::ECS::Deployment.new], running_count: 1, desired_count: 2)
    rolling = AWS::ECS::Service.new(deployments: [AWS::ECS::Deployment.new, AWS::ECS::Deployment.new], running_count: 2, desired_count: 2)
    stable = AWS::ECS::Service.new(deployments: [AWS::ECS::Deployment.new], running_count: 2, desired_count: 2)
    responses = [
      AWS::ECS::DescribeServicesResponse.new,
      AWS::ECS::DescribeServicesResponse.new(services: [stable, settling]),
      AWS::ECS::DescribeServicesResponse.new(services: [rolling]),
      AWS::ECS::DescribeServicesResponse.new(services: [stable]),
    ]
    calls = 0
    AWS::ECS::Client.stub_describe_services do |_|
      calls += 1
      responses[calls - 1]
    end

    prior_sleep_fn = AWS::Waiters.sleep_fn
    AWS::Waiters.sleep_fn = ->(_d : Time::Span) { nil }
    begin
      client = AWS::ECS::Client.new(AWS::Testing.config)
      client.wait_until_services_stable(services: ["s"], max_attempts: 4, max_wait: 1.hour)
      calls.should eq(4)
    ensure
      AWS::Waiters.sleep_fn = prior_sleep_fn
    end
  end
end

private def not_found : AWS::S3::NotFound
  AWS::S3::NotFound.new(AWS::S3::NotFoundPayload.new, aws_error_code: "NotFound")
end

describe "waiter keyword forms" do
  client = AWS::S3::Client.new(AWS::Testing.config)

  around_each do |example|
    prior_sleep_fn = AWS::Waiters.sleep_fn
    AWS::Waiters.sleep_fn = ->(_d : Time::Span) { nil }
    begin
      example.run
    ensure
      AWS::Waiters.sleep_fn = prior_sleep_fn
    end
  end

  it "wait_until_<name> passes the keywords to the operation" do
    AWS::S3::Client.stub_head_bucket { |_| AWS::S3::HeadBucketResponse.new }
    client.wait_until_bucket_exists(bucket: "b", max_wait: 5.seconds).should be_a(AWS::S3::HeadBucketResponse)
    AWS::S3::Client.head_bucket_calls.map(&.bucket).should eq(["b"])
  end

  it "wait_until_<name> honors max_attempts" do
    calls = 0
    AWS::S3::Client.stub_head_bucket do |_|
      calls += 1
      raise not_found if calls <= 3
      AWS::S3::HeadBucketResponse.new
    end
    error = expect_raises(AWS::Waiters::WaiterFailed) do
      client.wait_until_bucket_exists(bucket: "b", max_attempts: 3, max_wait: 1.hour)
    end
    error.reason.max_attempts_exhausted?.should be_true
    calls.should eq(3)
  end

  # Like the typed method: `max_wait` alone bounds the loop, so long waits
  # (CloudFormation stacks) don't end early.
  it "wait_until_<name> has no attempt limit by default" do
    calls = 0
    AWS::S3::Client.stub_head_bucket do |_|
      calls += 1
      raise not_found if calls <= 25
      AWS::S3::HeadBucketResponse.new
    end
    client.wait_until_bucket_exists(bucket: "b", max_wait: 10.hours).should be_a(AWS::S3::HeadBucketResponse)
    calls.should eq(26)
  end
end
