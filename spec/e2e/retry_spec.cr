require "../spec_helper"
require "./harness"
require "../../src/aws-sdk/s3"

# Retries through a real socket: real error responses, reconnects, and
# re-signing per attempt.
describe "retry e2e (real socket)" do
  fx = E2E::LocalHttpFixture.new
  after_all { fx.close }
  before_each { fx.reset }

  it "503 twice then 200 → retried transparently, caller sees success" do
    attempts = Atomic(Int32).new(0)
    fx.stub("GET", %r{^/b/k$}) do |ctx|
      current = attempts.add(1)
      if current < 2
        ctx.response.status_code = 503
        ctx.response.print %(<?xml version="1.0"?><Error><Code>SlowDown</Code><Message>throttled</Message></Error>)
      else
        ctx.response.headers["Content-Type"] = "application/octet-stream"
        ctx.response.print "eventual-success"
      end
    end

    client = AWS::S3::Client.new(fx.config)
    result = client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k"))
    result.body.not_nil!.gets_to_end.should eq("eventual-success")

    attempts.get.should eq(3)
    fx.requests.size.should eq(3)
    # Each attempt is signed anew.
    signatures = fx.requests.map(&.headers["Authorization"])
    signatures.uniq.size.should eq(3)
  end

  it "surfaces the terminal error after retries exhaust on repeated 503" do
    # Default max attempts is 3.
    fx.stub_status("GET", %r{^/b/k$}, 503,
      %(<?xml version="1.0"?><Error><Code>SlowDown</Code><Message>keep-throttling</Message></Error>),
      content_type: "application/xml",
    )
    client = AWS::S3::Client.new(fx.config)
    expect_raises(::AWS::ServiceError) do
      client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k"))
    end
    fx.requests.size.should eq(3)
  end
end

# Retry on a real `IO::TimeoutError`: every attempt stalls past `read_timeout`.
# Checks that `RetryMiddleware` retries a socket-level `IO::Error`, makes
# exactly `max_attempts` connections, and surfaces `AWS::NetworkError`.
describe "retry via IO error e2e" do
  fault = E2E::FaultInjector.new
  after_all { fault.close }

  it "repeated read_timeout stalls trip the retry loop and eventually surface a typed SDK error" do
    connections = Atomic(Int32).new(0)
    fault.on_connect do |sock, _attempt|
      connections.add(1)
      E2E::FaultInjector.drain_http_request(sock)
      sleep 200.milliseconds
      sock.close rescue nil
    end

    config = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
      endpoint_url: "http://127.0.0.1:#{fault.port}",
      force_path_style: true,
      max_attempts: 2,
      http: AWS::Config::HTTP.new(read_timeout: 50.milliseconds),
    )
    client = AWS::S3::Client.new(config)

    expect_raises(::AWS::NetworkError) do
      client.list_objects_v2(AWS::S3::ListObjectsV2Request.new(bucket: "b"))
    end
    connections.get.should eq(2)
  end
end
