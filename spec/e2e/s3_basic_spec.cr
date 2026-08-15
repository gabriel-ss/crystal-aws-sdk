require "../spec_helper"
require "./harness"
require "../../src/aws-sdk/s3"

# S3 through a real socket and an in-process `HTTP::Server`.
describe "S3 e2e (real socket)" do
  fx = E2E::LocalHttpFixture.new
  after_all { fx.close }
  before_each { fx.reset }

  it "get_object non-streaming: body round-trips over the socket" do
    fx.stub_ok("GET", %r{^/my-bucket/my-key$}, "hello-real-bytes")
    client = AWS::S3::Client.new(fx.config)
    result = client.get_object(AWS::S3::GetObjectRequest.new(bucket: "my-bucket", key: "my-key"))
    io = result.body.not_nil!
    io.gets_to_end.should eq("hello-real-bytes")

    fx.requests.size.should eq(1)
    fx.requests[0].method.should eq("GET")
    fx.requests[0].path.should eq("/my-bucket/my-key")
    fx.requests[0].headers["Authorization"]?.should_not be_nil
    fx.requests[0].headers["X-Amz-Date"]?.should_not be_nil
  end

  it "get_object streaming block: delivers body_io through the block form" do
    fx.stub_ok("GET", %r{^/my-bucket/my-key$}, "streamed-content")
    client = AWS::S3::Client.new(fx.config)
    delivered = IO::Memory.new
    client.get_object(AWS::S3::GetObjectRequest.new(bucket: "my-bucket", key: "my-key")) do |resp|
      body_io = resp.body.not_nil!
      IO.copy(body_io, delivered)
    end
    delivered.to_s.should eq("streamed-content")
  end

  it "put_object with an IO::Memory body sends the exact bytes over the wire" do
    fx.stub_status("PUT", %r{^/my-bucket/upload-key$}, 200, %(<CopyObjectResult/>))
    client = AWS::S3::Client.new(fx.config)
    payload = "put-object-payload-bytes"
    client.put_object(AWS::S3::PutObjectRequest.new(
      bucket: "my-bucket",
      key: "upload-key",
      body: ::IO::Memory.new(payload),
    ))

    fx.requests.size.should eq(1)
    fx.requests[0].method.should eq("PUT")
    fx.requests[0].body.should eq(payload)
    fx.requests[0].headers["Content-Length"]?.should eq(payload.bytesize.to_s)
  end

  it "surfaces a modeled S3 error type when the server returns an XML error envelope" do
    fx.stub_status("GET", %r{^/my-bucket/absent$}, 404,
      %(<?xml version="1.0"?><Error><Code>NoSuchKey</Code><Message>nope</Message></Error>),
      content_type: "application/xml",
    )
    client = AWS::S3::Client.new(fx.config)
    expect_raises(AWS::S3::NoSuchKey) do
      client.get_object(AWS::S3::GetObjectRequest.new(bucket: "my-bucket", key: "absent"))
    end
  end

  it "sends exactly the request that was signed" do
    # Signing the received request again must give the same signature; a header
    # changed after signing would be rejected by AWS.
    fx.stub_ok("GET", %r{^/b/k$}, "ok")
    client = AWS::S3::Client.new(fx.config)
    client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "k"))

    received = fx.requests[0]
    headers = received.headers.dup
    sent_authorization = headers["Authorization"]
    headers.delete("Authorization")
    signed_at = Time.parse_utc(headers["X-Amz-Date"], "%Y%m%dT%H%M%SZ")
    request = HTTP::Request.new(received.method, "#{received.path}?#{received.query}", headers)
    signer = AWS::Core::SigV4Signer.new("s3", "us-east-1", fx.config.credentials_provider)
    signer.sign(request, at: signed_at)

    request.headers["Authorization"].should eq(sent_authorization)
  end

  # A file body streams through the socket without being buffered whole.
  it "put_object with a File body streams the exact file contents to the wire" do
    # A distinct 96 KiB pattern exposes truncation or misaligned chunks.
    payload = Bytes.new(96 * 1024) { |i| (i % 251).to_u8 }
    tmp = ::File.tempfile("e2e-put-object")
    begin
      tmp.write(payload)
      tmp.flush
      tmp.rewind

      fx.stub_status("PUT", %r{^/bkt/obj$}, 200, %(<CopyObjectResult/>))
      client = AWS::S3::Client.new(fx.config)
      client.put_object(AWS::S3::PutObjectRequest.new(
        bucket: "bkt",
        key: "obj",
        body: tmp,
      ))

      fx.requests.size.should eq(1)
      req = fx.requests[0]
      req.method.should eq("PUT")
      req.body.bytesize.should eq(payload.size)
      req.body.to_slice.should eq(payload)
      # Derived from the file size.
      req.headers["Content-Length"]?.should eq(payload.size.to_s)
    ensure
      tmp.close rescue nil
      ::File.delete(tmp.path) rescue nil
    end
  end
end
