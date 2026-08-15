require "../spec_helper"
require "./harness"
require "../../src/aws-sdk/s3"

# `Connection: close` and mid-body truncation over a real socket. A
# `Connection: close` lease is discarded, not reused. A server close short of
# Content-Length raises (stdlib's fixed-length reader just returns EOF);
# streaming responses are not retried because the caller may have consumed bytes.
describe "connection lifecycle e2e" do
  fx = E2E::LocalHttpFixture.new
  after_all { fx.close }
  before_each { fx.reset }

  it "server sending `Connection: close` triggers pool discard on release" do
    fx.stub("GET", %r{^/b/close-req$}) do |ctx|
      ctx.response.headers["Connection"] = "close"
      ctx.response.headers["Content-Type"] = "application/octet-stream"
      ctx.response.print "one-shot"
    end
    fx.stub_ok("GET", %r{^/b/fresh-req$}, "second")
    client = AWS::S3::Client.new(fx.config)

    client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "close-req"))
    client.@connection_pool.pool_for(nil).size.should eq(0)
    result = client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "fresh-req"))
    result.body.not_nil!.gets_to_end.should eq("second")
    fx.requests.size.should eq(2)
  end

  it "streaming path: server closes mid-body → SDK raises IO::Error rather than delivering a silently-short body" do
    # `get_object` without a block still streams through `stream_dispatch`;
    # `IO::Sized` returns EOF early without raising, so the SDK checks the
    # framer's remaining length afterwards.
    fx.stub("GET", %r{^/b/truncated$}) do |ctx|
      ctx.response.headers["Content-Type"] = "application/octet-stream"
      ctx.response.content_length = 1024 * 1024
      ctx.response.upgrade do |raw|
        raw.write(Bytes.new(4096, 'x'.ord.to_u8))
        raw.flush
        raw.close
      end
    end
    client = AWS::S3::Client.new(fx.config)
    # Truncation is a transport failure, so it is wrapped as `AWS::NetworkError`;
    # an IO::Error from the caller's own sink is not.
    ex = expect_raises(AWS::NetworkError, /truncated/) do
      client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "truncated"))
    end
    ex.message.not_nil!.should contain("still framed")
    ex.underlying.should be_a(::IO::Error)
  end

  it "streaming path: server sends `Connection: close` AND closes mid-body → still raises truncation" do
    # Discarding a `Connection: close` lease skips the drain but must still run
    # the truncation check. S3 load-shedding produces this, as does
    # `disable_keepalive_for_risky_body!`.
    fx.stub("GET", %r{^/b/truncated-close$}) do |ctx|
      ctx.response.headers["Connection"] = "close"
      ctx.response.headers["Content-Type"] = "application/octet-stream"
      ctx.response.content_length = 1024 * 1024
      ctx.response.upgrade do |raw|
        raw.write(Bytes.new(4096, 'x'.ord.to_u8))
        raw.flush
        raw.close
      end
    end
    client = AWS::S3::Client.new(fx.config)
    ex = expect_raises(AWS::NetworkError, /truncated/) do
      client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "truncated-close"))
    end
    ex.message.not_nil!.should contain("still framed")
  end

  it "streaming path: a caller who stops reading early isn't told the body was truncated, with or without `Connection: close`" do
    # Unread bytes aren't a truncation. With `Connection: close` there is no drain,
    # so only the caller's reads (none hit EOF early) decide.
    [false, true].each do |close|
      key = close ? "large-close" : "large-keep-alive"
      fx.stub("GET", %r{^/b/#{key}$}) do |ctx|
        ctx.response.headers["Connection"] = "close" if close
        ctx.response.content_type = "application/octet-stream"
        ctx.response.content_length = 1024 * 1024
        ctx.response.write(Bytes.new(1024 * 1024, 'x'.ord.to_u8))
      end
      client = AWS::S3::Client.new(fx.config)
      head = Bytes.new(16)
      client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: key)) do |resp|
        resp.body.not_nil!.read_fully(head)
      end
      String.new(head).should eq("x" * 16)
    end
  end

  it "streaming path: a caller reading a `Connection: close` body to its early end is told it was truncated" do
    fx.stub("GET", %r{^/b/truncated-close-block$}) do |ctx|
      ctx.response.headers["Connection"] = "close"
      ctx.response.headers["Content-Type"] = "application/octet-stream"
      ctx.response.content_length = 1024 * 1024
      ctx.response.upgrade do |raw|
        raw.write(Bytes.new(4096, 'x'.ord.to_u8))
        raw.flush
        raw.close
      end
    end
    client = AWS::S3::Client.new(fx.config)
    sink = IO::Memory.new
    expect_raises(AWS::NetworkError, /truncated/) do
      client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "truncated-close-block")) do |resp|
        IO.copy(resp.body.not_nil!, sink)
      end
    end
    sink.size.should eq(4096)
  end
end
