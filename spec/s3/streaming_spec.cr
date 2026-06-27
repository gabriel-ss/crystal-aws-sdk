require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/s3"

# S3 streaming through the generated client: `PutObject` takes
# an `IO` body, and block-form `GetObject` yields a response whose `body` is
# the live response IO.

private def s3_config
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
  )
end

describe "AWS::S3 streaming codegen" do
  it "PutObject with an IO::Memory body signs the body's hash" do
    # A replayable body is hashed even though the operation streams;
    # UNSIGNED-PAYLOAD would draw a warning over `http://` for every request.
    client = AWS::S3::Client.new(s3_config)
    payload = "x" * 1024
    body_io = ::IO::Memory.new(payload)

    captured_authorization : ::String? = nil
    captured_content_sha : ::String? = nil
    captured_body : ::String? = nil

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_authorization = request.headers["Authorization"]?
        captured_content_sha = request.headers["X-Amz-Content-Sha256"]?
        captured_body = StubHTTP.body(request)
        ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"x-amz-version-id" => "v1", "ETag" => "\"abc\""})
      end

      client.put_object(AWS::S3::PutObjectRequest.new(
        bucket: "my-bucket",
        key: "my-key",
        body: body_io,
      ))
    end

    captured_content_sha.should eq(::Digest::SHA256.hexdigest(payload))
    captured_authorization.try(&.starts_with?("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/")).should be_true
    captured_body.should eq(payload)
  end

  it "PutObject with a File body signs STREAMING-UNSIGNED-PAYLOAD-TRAILER over HTTPS" do
    # Over HTTPS a File body takes the trailer-checksum path, signed as
    # `STREAMING-UNSIGNED-PAYLOAD-TRAILER` (as botocore and Go do).
    client = AWS::S3::Client.new(s3_config)
    payload = "x" * 1024
    file_path = ::File.tempname("putobject-body", "")
    ::File.write(file_path, payload)
    begin
      captured_content_sha : ::String? = nil
      ::File.open(file_path, "r") do |file_io|
        StubHTTP.wrap do
          StubHTTP.stub(:any, /.*/).to_return do |request|
            captured_content_sha = request.headers["X-Amz-Content-Sha256"]?
            ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"ETag" => "\"x\""})
          end
          client.put_object(AWS::S3::PutObjectRequest.new(
            bucket: "my-bucket",
            key: "my-key",
            body: file_io,
          ))
        end
      end
      captured_content_sha.should eq("STREAMING-UNSIGNED-PAYLOAD-TRAILER")
    ensure
      ::File.delete(file_path) if ::File.exists?(file_path)
    end
  end

  it "GetObject yields before the body has been read" do
    client = AWS::S3::Client.new(s3_config)
    object_bytes = "the quick brown fox jumps over the lazy dog" * 10
    source = ::IO::Memory.new(object_bytes)

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(
        status: 200,
        body_io: source,
        headers: ::HTTP::Headers{"Content-Type" => "application/octet-stream", "ETag" => "\"x\""},
      )

      buf = ::IO::Memory.new
      client.get_object(AWS::S3::GetObjectRequest.new(
        bucket: "my-bucket",
        key: "my-key",
      )) do |output|
        source.pos.should eq(0)
        ::IO.copy(output.body.not_nil!, buf)
      end
      buf.to_s.should eq(object_bytes)
    end
  end

  it "GetObject no-block form buffers the body into IO::Memory on the response" do
    # The body is buffered into a rewound `IO::Memory`.
    client = AWS::S3::Client.new(s3_config)
    object_bytes = "buffered payload " * 500

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(
        status: 200,
        body: object_bytes,
        headers: ::HTTP::Headers{"Content-Type" => "application/octet-stream", "ETag" => "\"buf-etag\""},
      )

      response = client.get_object(AWS::S3::GetObjectRequest.new(
        bucket: "my-bucket",
        key: "my-key",
      ))
      response.e_tag.should eq(%("buf-etag"))
      response.body.not_nil!.gets_to_end.should eq(object_bytes)
    end
  end

  it "encodes an object key with a space exactly once on the wire and signs that form" do
    # The client sends `/my%20key.txt` and the signer must canonicalize that
    # form as is: the path is encoded exactly once end to end.
    client = AWS::S3::Client.new(s3_config)
    captured_path : ::String? = nil
    captured_host : ::String? = nil
    captured_auth : ::String? = nil

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_path = request.path
        captured_host = request.headers["Host"]?
        captured_auth = request.headers["Authorization"]?
        ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"ETag" => "\"x\""})
      end

      client.get_object(AWS::S3::GetObjectRequest.new(
        bucket: "my-bucket",
        key: "my key+plus.txt",
      )) { |_output| }
    end

    captured_path.not_nil!.split('?').first.should eq("/my%20key%2Bplus.txt")
    captured_host.should eq("my-bucket.s3.us-east-1.amazonaws.com")
    captured_auth.not_nil!.should start_with("AWS4-HMAC-SHA256 Credential=")
  end

  it "GetObject yields headers + status alongside the body IO" do
    client = AWS::S3::Client.new(s3_config)
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(
        status: 200,
        body: "payload",
        headers: ::HTTP::Headers{
          "Content-Type"     => "image/png",
          "ETag"             => "\"deadbeef\"",
          "x-amz-version-id" => "abc",
        },
      )

      seen_etag : ::String? = nil
      seen_content_type : ::String? = nil
      client.get_object(AWS::S3::GetObjectRequest.new(
        bucket: "my-bucket",
        key: "my-key",
      )) do |output|
        seen_etag = output.e_tag
        seen_content_type = output.content_type
        # Drain the body so the connection closes cleanly.
        output.body.try(&.gets_to_end)
      end

      seen_etag.should eq("\"deadbeef\"")
      seen_content_type.should eq("image/png")
    end
  end

  describe "GetObject pool drain-check on user-block exit" do
    # On leaving the user's block, a body with more than
    # `DRAIN_FOR_REUSE_BUDGET` (64 KiB) unread discards the connection; a
    # body read to EOF returns it to the idle set.
    it "GetObject with a partial read of a >64 KiB body discards the pooled connection" do
      client = AWS::S3::Client.new(s3_config)
      # 128 KiB, over the drain budget.
      body_bytes = "x" * (128 * 1024)

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return(
          status: 200,
          body_io: ::IO::Memory.new(body_bytes),
          headers: ::HTTP::Headers{"Content-Type" => "application/octet-stream", "ETag" => "\"big2\""},
        )

        client.get_object(AWS::S3::GetObjectRequest.new(
          bucket: "my-bucket",
          key: "big-key",
        )) do |output|
          # Leave ~127 KiB unread.
          body = output.body.not_nil!
          buf = Bytes.new(1024)
          body.read_fully(buf)
        end
      end

      # `size` counts idle plus checked-out connections.
      pool = client.@connection_pool.pool_for("my-bucket.s3.us-east-1.amazonaws.com")
      pool.idle_count.should eq(0)
      pool.size.should eq(0)
    end

    it "GetObject with a full read of a >64 KiB body returns the connection to idle" do
      client = AWS::S3::Client.new(s3_config)
      body_bytes = "y" * (128 * 1024)

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return(
          status: 200,
          body: body_bytes,
          headers: ::HTTP::Headers{"Content-Type" => "application/octet-stream", "ETag" => "\"big2\""},
        )

        buf = ::IO::Memory.new
        client.get_object(AWS::S3::GetObjectRequest.new(
          bucket: "my-bucket",
          key: "big-key",
        )) do |output|
          ::IO.copy(output.body.not_nil!, buf)
        end
        buf.size.should eq(body_bytes.size)
      end

      pool = client.@connection_pool.pool_for("my-bucket.s3.us-east-1.amazonaws.com")
      pool.idle_count.should eq(1)
      pool.size.should eq(1)
    end
  end
end
