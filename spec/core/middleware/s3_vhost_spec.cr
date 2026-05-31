require "../../spec_helper"
require "../../../src/aws-sdk/core/middleware/s3_vhost"
require "../../../src/aws-sdk/core/config"
require "../../../src/aws-sdk/core/credentials_resolver"
require "../../../src/aws-sdk/core/clients/pooled_client"

# `S3VhostMiddleware` only removes the `/{Bucket}` path segment when the
# endpoint rule set has put the bucket in the host; all other routing is the
# rule set's.

private def s3_config : AWS::Config
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
  )
end

private def context_for(path : String, *, endpoint : String, base_endpoint_host : String? = nil) : AWS::Middleware::Context
  AWS::Middleware::Context.new(
    request: ::HTTP::Request.new("GET", path, ::HTTP::Headers.new, nil),
    endpoint: URI.parse(endpoint),
    service: "s3",
    region: "us-east-1",
    operation: "GetObject",
    config: s3_config,
    base_endpoint_host: base_endpoint_host,
  )
end

describe AWS::S3VhostMiddleware do
  noop = ->(_ctx : AWS::Middleware::Context) { ::HTTP::Client::Response.new(200, body: "") }

  it "strips the bucket path segment when the resolved host carries the bucket prefix" do
    # The generated path template still starts with `{Bucket}`.
    ctx = context_for("/my-bucket/some/key.txt", endpoint: "https://my-bucket.s3.us-east-1.amazonaws.com")
    AWS::S3VhostMiddleware.new.call(ctx, noop)

    ctx.request.path.should eq("/some/key.txt")
  end

  it "leaves the path alone for path-style addressing (host is bare regional)" do
    ctx = context_for("/my-bucket/key.txt", endpoint: "https://s3.us-east-1.amazonaws.com")
    AWS::S3VhostMiddleware.new.call(ctx, noop)

    ctx.request.path.should eq("/my-bucket/key.txt")
  end

  it "leaves the path alone for service-level operations with no bucket segment" do
    ctx = context_for("/", endpoint: "https://s3.us-east-1.amazonaws.com")
    AWS::S3VhostMiddleware.new.call(ctx, noop)

    ctx.request.path.should eq("/")
  end

  it "strips the bucket prefix on a bucket-only path (HeadBucket etc.)" do
    ctx = context_for("/my-bucket", endpoint: "https://my-bucket.s3.us-east-1.amazonaws.com")
    AWS::S3VhostMiddleware.new.call(ctx, noop)

    ctx.request.path.should eq("/")
  end

  # A dotted bucket spans several host labels (`bucket.name.example.com`),
  # so matching only the first label would miss it.
  it "strips dotted bucket names from the path" do
    ctx = context_for("/bucket.name/key", endpoint: "http://bucket.name.example.com")
    AWS::S3VhostMiddleware.new.call(ctx, noop)
    ctx.request.path.should eq("/key")
  end

  it "strips the percent-encoded ARN segment of access points, Outposts and other partitions" do
    # The rule set turns an ARN bucket into the host, but the path still
    # holds the percent-encoded ARN, which no host label matches.
    {
      {"arn:aws:s3:us-east-1:123456789012:accesspoint/myap", "myap-123456789012.s3-accesspoint.us-east-1.amazonaws.com"},
      {"arn:aws:s3-outposts:us-east-1:123456789012:outpost/op-01ac/accesspoint/myap", "myap-123456789012.s3-outposts.us-east-1.amazonaws.com"},
      {"arn:aws-us-gov:s3:us-gov-west-1:999999999999:accesspoint/secure-ap", "secure-ap-999999999999.s3-accesspoint.us-gov-west-1.amazonaws.com"},
    }.each do |arn, host|
      ctx = context_for("/#{URI.encode_path_segment(arn)}/my/key.txt", endpoint: "https://#{host}")
      AWS::S3VhostMiddleware.new.call(ctx, noop)

      ctx.request.path.should eq("/my/key.txt")
    end
  end

  # Generated paths always start with `/`; without normalizing, `segments[1]`
  # would be the key rather than the bucket.
  it "tolerates a request path missing its leading slash" do
    ctx = context_for("my-bucket/some/key.txt", endpoint: "https://my-bucket.s3.us-east-1.amazonaws.com")
    AWS::S3VhostMiddleware.new.call(ctx, noop)
    ctx.request.path.should eq("/some/key.txt")
  end

  # Path-style with a custom endpoint: the rule set appends `/{Bucket}` to the
  # endpoint path (`http://localhost:4566/base/my-bucket`), so the op path's
  # leading bucket must go or it appears twice.
  it "strips the leading bucket from the op path when the endpoint path already ends with the bucket (path-style + custom endpoint)" do
    ctx = context_for("/my-bucket/some/key.txt", endpoint: "http://localhost:4566/base/my-bucket")
    AWS::S3VhostMiddleware.new.call(ctx, noop)
    ctx.request.path.should eq("/some/key.txt")
  end

  # Accelerate replaces the whole host, so the check is "host starts with
  # `<bucket>.` and is not the base host" rather than
  # `<bucket>.<base_endpoint_host>`.
  it "strips under Accelerate when base_endpoint_host is threaded (the production shape)" do
    ctx = context_for(
      "/my-bucket/key.txt",
      endpoint: "https://my-bucket.s3-accelerate.amazonaws.com",
      base_endpoint_host: "s3.us-east-1.amazonaws.com",
    )
    AWS::S3VhostMiddleware.new.call(ctx, noop)
    ctx.request.path.should eq("/key.txt")
  end

  # S3 Express hosts (`<name>--<az>--x-s3.s3express-<az>.<region>...`) need
  # the same wider check.
  it "strips under S3 Express when base_endpoint_host is threaded" do
    ctx = context_for(
      "/my-bucket--use1-az4--x-s3/key.txt",
      endpoint: "https://my-bucket--use1-az4--x-s3.s3express-use1-az4.us-east-1.amazonaws.com",
      base_endpoint_host: "s3.us-east-1.amazonaws.com",
    )
    AWS::S3VhostMiddleware.new.call(ctx, noop)
    ctx.request.path.should eq("/key.txt")
  end

  it "does not strip when the bucket name coincidentally equals the base host's leading label" do
    # A legal bucket named `s3.us-east-1` must not match the base host itself
    # on a path-style request.
    ctx = context_for(
      "/s3.us-east-1/key.txt",
      endpoint: "https://s3.us-east-1.amazonaws.com",
      base_endpoint_host: "s3.us-east-1.amazonaws.com",
    )
    AWS::S3VhostMiddleware.new.call(ctx, ->(_c : AWS::Middleware::Context) { ::HTTP::Client::Response.new(200, body: "") })
    ctx.request.path.should eq("/s3.us-east-1/key.txt")
  end

  it "sends a bucket-only path under a custom endpoint path without a trailing slash" do
    ctx = context_for("/my-bucket", endpoint: "http://localhost:4566/base/my-bucket")
    AWS::S3VhostMiddleware.new.call(ctx, noop)
    ctx.request.path.should eq("/base/my-bucket")
    # Emptied, so `EndpointPathPrefixMiddleware` adds nothing.
    ctx.endpoint.path.should eq("")
  end

  it "strips with the trailing-slash form of the endpoint path" do
    # `URI` keeps the trailing slash in the endpoint path.
    ctx = context_for("/my-bucket/some/key.txt", endpoint: "http://localhost:4566/base/my-bucket/")
    AWS::S3VhostMiddleware.new.call(ctx, noop)
    ctx.request.path.should eq("/some/key.txt")
  end

  describe ".strip_bucket_from_path" do
    it "does NOT strip when the endpoint path's trailing segment isn't the bucket" do
      AWS::S3VhostMiddleware
        .strip_bucket_from_path("localhost", "/my-bucket/key", "/base/other")
        .should eq("/my-bucket/key")
    end

    it "handles bucket-only paths (no key) — returns the empty sentinel" do
      # The empty result tells `S3VhostMiddleware#call` to build the wire path
      # itself; `/` would produce `/base/my-bucket/` with a trailing slash.
      AWS::S3VhostMiddleware
        .strip_bucket_from_path("localhost", "/my-bucket", "/base/my-bucket")
        .should eq("")
    end
  end
end

describe "S3VhostMiddleware pipeline placement" do
  it "sits OUTSIDE the retry loop in the default pipeline" do
    # Re-running on retry would take the first key segment for the bucket.
    signer = AWS::Core::SigV4Signer.new("s3", "us-east-1", AWS::CredentialsResolver.static("AK", "SK"))
    chain = AWS::PooledClient.default_pipeline(
      signer,
      [AWS::S3VhostMiddleware.new] of AWS::Middleware::Base,
      token_bucket: AWS::RetryTokenBucket.new,
    ).middlewares
    vhost_index = chain.index! { |middleware| middleware.is_a?(AWS::S3VhostMiddleware) }
    retry_index = chain.index! { |middleware| middleware.is_a?(AWS::RetryMiddleware) }
    vhost_index.should be < retry_index
  end

  it "runs BEFORE EndpointPathPrefixMiddleware so the bucket-strip sees the bare op path" do
    # The strip must see `/bucket/key` before a prefix makes it
    # `/base/bucket/key`; the presigner uses the same order.
    signer = AWS::Core::SigV4Signer.new("s3", "us-east-1", AWS::CredentialsResolver.static("AK", "SK"))
    chain = AWS::PooledClient.default_pipeline(
      signer,
      [AWS::S3VhostMiddleware.new] of AWS::Middleware::Base,
      token_bucket: AWS::RetryTokenBucket.new,
    ).middlewares
    vhost_index = chain.index! { |middleware| middleware.is_a?(AWS::S3VhostMiddleware) }
    prefix_index = chain.index! { |middleware| middleware.is_a?(AWS::EndpointPathPrefixMiddleware) }
    vhost_index.should be < prefix_index
  end
end
