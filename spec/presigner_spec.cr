require "./spec_helper"
require "../src/aws-sdk/cloudfront"
require "../src/aws-sdk/core/clients/pooled_client"
require "../src/aws-sdk/lambda"
require "../src/aws-sdk/presigner"
require "../src/aws-sdk/restjsonprotocol"
require "../src/aws-sdk/s3"
require "../src/aws-sdk/sts"

# One presign per protocol writer: restJson1 (Lambda), non-S3 restXml
# (CloudFront), awsQuery (STS). S3 is covered in `spec/s3/presigner_spec.cr`.

enable_presigning_for AWS::Lambda           # restJson1
enable_presigning_for AWS::CloudFront       # restXml (non-S3)
enable_presigning_for AWS::STS              # awsQuery
enable_presigning_for AWS::RestJsonProtocol # protocol-test surface with `@endpoint(hostPrefix:)`

# `AWS::S3` presigning is enabled in `spec/s3/presigner_spec.cr`, which shares
# this compilation unit; a second `enable_presigning_for` would clash.

private def static_credentials
  AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY")
end

private def sigv4_envelope_present(url : ::URI) : Bool
  query = url.query.to_s
  query.includes?("X-Amz-Algorithm=AWS4-HMAC-SHA256") && query.includes?("X-Amz-Signature=")
end

describe "presigning across protocols" do
  it "restJson1 — Lambda Invoke" do
    client = AWS::Lambda::Client.new(AWS::Config.new(region: "us-east-1", credentials_provider: static_credentials))
    url = client.presign_invoke(function_name: "my-func").for(15.minutes)
    sigv4_envelope_present(url).should be_true
    url.path.should contain("my-func")
  end

  # Non-S3 presigned URLs sign the SHA-256 of the actual payload.

  it "Lambda Invoke presigning signs the body — different payloads produce different signatures" do
    client = AWS::Lambda::Client.new(AWS::Config.new(region: "us-east-1", credentials_provider: static_credentials))
    url_a = client.presign_invoke(
      function_name: "my-func",
      payload: %({"k":"a"}).to_slice,
    ).for(15.minutes, at: Time.utc(2026, 1, 1))
    url_b = client.presign_invoke(
      function_name: "my-func",
      payload: %({"k":"b"}).to_slice,
    ).for(15.minutes, at: Time.utc(2026, 1, 1))

    sig_a = ::URI::Params.parse(url_a.query.to_s)["X-Amz-Signature"]
    sig_b = ::URI::Params.parse(url_b.query.to_s)["X-Amz-Signature"]
    sig_a.should_not eq(sig_b)
  end

  it "Lambda Invoke presigning with no payload commits to EMPTY_PAYLOAD_HASH (matches receiver-side empty body)" do
    client = AWS::Lambda::Client.new(AWS::Config.new(region: "us-east-1", credentials_provider: static_credentials))
    url_no_payload = client.presign_invoke(function_name: "my-func").for(15.minutes, at: Time.utc(2026, 1, 1))
    url_empty_payload = client.presign_invoke(
      function_name: "my-func",
      payload: ::Bytes.empty,
    ).for(15.minutes, at: Time.utc(2026, 1, 1))

    sig_a = ::URI::Params.parse(url_no_payload.query.to_s)["X-Amz-Signature"]
    sig_b = ::URI::Params.parse(url_empty_payload.query.to_s)["X-Amz-Signature"]
    sig_a.should eq(sig_b)
  end

  it "restXml — CloudFront (non-S3 restXml service)" do
    client = AWS::CloudFront::Client.new(AWS::Config.new(region: "us-east-1", credentials_provider: static_credentials))
    url = client.presign_get_distribution(id: "E1234567890123").for(15.minutes)
    sigv4_envelope_present(url).should be_true
    url.path.should contain("E1234567890123")
  end

  it "awsQuery — STS GetCallerIdentity (RDS IAM auth shape)" do
    # RDS IAM auth presigns `GetCallerIdentity`. It takes no input, so the macro
    # emits a zero-arg `presign_<op>`.
    client = AWS::STS::Client.new(AWS::Config.new(region: "us-east-1", credentials_provider: static_credentials))
    url = client.presign_get_caller_identity.for(15.minutes)
    sigv4_envelope_present(url).should be_true
    query = url.query.not_nil!
    query.should contain("Action=GetCallerIdentity")
    query.should contain("Version=")
  end

  it "awsQuery — input fields encode into the URL query string" do
    client = AWS::STS::Client.new(AWS::Config.new(region: "us-east-1", credentials_provider: static_credentials))
    url = client.presign_assume_role(
      role_arn: "arn:aws:iam::123456789012:role/MyRole",
      role_session_name: "test-session",
    ).for(15.minutes)
    query = url.query.not_nil!
    query.should contain("Action=AssumeRole")
    query.should contain("RoleArn=")
    query.should contain("RoleSessionName=test-session")
    sigv4_envelope_present(url).should be_true
  end

  it "encodes modeled query params with RFC 3986 (space → %20) matching the dispatch path" do
    # Must match dispatch's RFC 3986 query encoding (`%20`, not `+`), or the
    # signature covers a different canonical query than the request.
    client = AWS::STS::Client.new(AWS::Config.new(region: "us-east-1", credentials_provider: static_credentials))
    url = client.presign_assume_role(
      role_arn: "arn:aws:iam::123:role/X",
      role_session_name: "user with space",
    ).for(15.minutes)
    query = url.query.not_nil!
    query.should contain("RoleSessionName=user%20with%20space")
    query.should_not contain("RoleSessionName=user+with+space")
    sigv4_envelope_present(url).should be_true
  end

  it "non-S3 presigners never strip a path segment (S3-vhost strip is gated on S3-family signing service)" do
    # The S3 vhost strip drops a path segment equal to the host's leading label;
    # for Lambda that would eat the `2015-03-31` API-version prefix.
    client = AWS::Lambda::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: static_credentials,
      endpoint_url: "https://2015-03-31.example.com",
    ))
    url = client.presign_invoke(function_name: "my-func").for(15.minutes)
    url.path.should eq("/2015-03-31/functions/my-func/invocations")
  end

  it "honors `signing_region` across protocols" do
    client = AWS::Lambda::Client.new(AWS::Config.new(region: "us-east-1", credentials_provider: static_credentials))
    url = client.presign_invoke(function_name: "my-func").for(15.minutes, signing_region: "eu-west-1")
    ::URI::Params.parse(url.query.not_nil!)["X-Amz-Credential"].split('/')[2].should eq("eu-west-1")
  end

  describe "@endpoint(hostPrefix:) substitution" do
    # The presigner applies Smithy `@endpoint(hostPrefix:)` itself, separately
    # from dispatch, so the signed host matches the one dispatch would use.
    it "prepends a static host prefix to the signed URL host" do
      client = AWS::RestJsonProtocol::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
        endpoint_url: "https://example.com",
      ))
      url = client.presign_endpoint_operation.for(15.minutes)
      url.host.should eq("foo.example.com")
      sigv4_envelope_present(url).should be_true
    end

    it "substitutes a @hostLabel-bound dynamic host prefix" do
      client = AWS::RestJsonProtocol::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
        endpoint_url: "https://example.com",
      ))
      url = client.presign_endpoint_with_host_label_operation(label: "bar").for(15.minutes)
      url.host.should eq("foo.bar.example.com")
      sigv4_envelope_present(url).should be_true
    end

    # `disable_host_prefix_injection` (LocalStack, VPC endpoints, proxies) must
    # apply to presigned URLs as it does to dispatch.
    it "skips the static host prefix when `Config#disable_host_prefix_injection` is true" do
      client = AWS::RestJsonProtocol::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
        endpoint_url: "https://example.com",
        disable_host_prefix_injection: true,
      ))
      url = client.presign_endpoint_operation.for(15.minutes)
      url.host.should eq("example.com")
      sigv4_envelope_present(url).should be_true
    end

    it "skips the @hostLabel-bound dynamic host prefix when `Config#disable_host_prefix_injection` is true" do
      client = AWS::RestJsonProtocol::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
        endpoint_url: "https://example.com",
        disable_host_prefix_injection: true,
      ))
      url = client.presign_endpoint_with_host_label_operation(label: "bar").for(15.minutes)
      url.host.should eq("example.com")
      sigv4_envelope_present(url).should be_true
    end

    # On a key collision between the endpoint URL's query and the operation's
    # params, the operation value wins and the key appears once.
    it "operation params override colliding endpoint URL query params" do
      client = AWS::RestJsonProtocol::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: static_credentials,
        endpoint_url: "https://example.com?token=baked&keep=1",
      ))
      url = client.presign_query_idempotency_token_auto_fill(token: "tok-1").for(15.minutes)
      params = ::URI::Params.parse(url.query.not_nil!)
      params.fetch_all("token").should eq(["tok-1"])
      params.fetch_all("keep").should eq(["1"])
      sigv4_envelope_present(url).should be_true
    end
  end
end

# Non-S3 presigning signs SHA256(body), which a non-buffered IO can't provide
# without draining it, so it raises `PresignedStreamingBodyNotBufferable`.
# S3 signs `UNSIGNED-PAYLOAD` instead.

private class UnseekableIO < IO
  def initialize(@source : IO::Memory)
  end

  def read(slice : Bytes)
    @source.read(slice)
  end

  def write(slice : Bytes) : Nil
    raise "read-only"
  end
end

# Stands in for the generated `Client.resolve_endpoint`: the partition host.
private def resolve_fn_for(prefix : String)
  ->(cfg : AWS::Config, _prepared : AWS::PreparedRequest(AWS::Lambda::Client::EndpointParams)) {
    AWS::Endpoints::ResolvedEndpoint.new(url: AWS::EndpointResolver.new(prefix).resolve_base(cfg))
  }
end

private def make_prepared(body : HTTP::Client::BodyType) : AWS::PreparedRequest(AWS::Lambda::Client::EndpointParams)
  AWS::PreparedRequest.new(
    http_method: "POST",
    operation_name: "Invoke",
    path: "/2015-03-31/functions/f/invocations",
    headers: HTTP::Headers.new,
    params: URI::Params.new,
    endpoint_params: AWS::Lambda::Client::EndpointParams.new,
    static_endpoint_params: AWS::Lambda::Client::EndpointParams.new,
    body: body,
  )
end

private def make_presigner(body : HTTP::Client::BodyType)
  config = AWS::Config.new(region: "us-east-1", credentials_provider: static_credentials)
  AWS::PresignedOperation.new(
    prepared: make_prepared(body),
    signer: AWS::Core::SigV4Signer.new("lambda", "us-east-1", static_credentials),
    resolve_fn: resolve_fn_for("lambda"),
    config: config,
  )
end

describe "presigner streaming-body refusal" do
  it "raises PresignedStreamingBodyNotBufferable for a non-buffered IO on a non-S3 service" do
    body = UnseekableIO.new(IO::Memory.new("data"))
    ex = expect_raises(AWS::PresignedStreamingBodyNotBufferable) do
      make_presigner(body).for(1.minute)
    end
    ex.message.not_nil!.should contain("lambda")
    ex.message.not_nil!.should contain("Buffer the body")
  end

  it "accepts a buffered IO::Memory body on the same shape (the recommended workaround)" do
    url = make_presigner(IO::Memory.new("data")).for(1.minute)
    url.query.not_nil!.should contain("X-Amz-Signature=")
  end

  it "S3-family presigning bypasses the refusal (UNSIGNED-PAYLOAD sentinel)" do
    config = AWS::Config.new(region: "us-east-1", credentials_provider: static_credentials)
    body = UnseekableIO.new(IO::Memory.new("data"))
    s3_resolve_fn = ->(cfg : AWS::Config, _prepared : AWS::PreparedRequest(AWS::S3::Client::EndpointParams)) {
      AWS::Endpoints::ResolvedEndpoint.new(url: AWS::EndpointResolver.new("s3").resolve_base(cfg))
    }
    presigner = AWS::PresignedOperation.new(
      prepared: AWS::PreparedRequest.new(
        http_method: "PUT",
        operation_name: "PutObject",
        path: "/bucket/key",
        headers: HTTP::Headers.new,
        params: URI::Params.new,
        endpoint_params: AWS::S3::Client::EndpointParams.new,
        static_endpoint_params: AWS::S3::Client::EndpointParams.new,
        body: body,
      ),
      signer: AWS::Core::SigV4Signer.new("s3", "us-east-1", static_credentials),
      resolve_fn: s3_resolve_fn,
      config: config,
    )
    url = presigner.for(1.minute)
    url.query.not_nil!.should contain("X-Amz-Signature=")
  end
end
