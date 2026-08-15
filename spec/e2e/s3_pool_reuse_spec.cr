require "../spec_helper"
require "./harness"
require "../../src/aws-sdk/s3"

# On block exit the pooled client drains the response to reuse the
# connection, or discards it when the rest exceeds
# `DRAIN_FOR_REUSE_BUDGET`. The peer address
# tells whether two requests shared a socket.
describe "S3 pool discard/reuse e2e" do
  fx = E2E::LocalHttpFixture.new
  after_all { fx.close }
  before_each { fx.reset }

  it "partial user-block read of a large body discards the connection (the next op opens a fresh socket)" do
    # 128 KiB exceeds the 64 KiB budget, so the lease is discarded.
    big_body = Bytes.new(128 * 1024, 'x'.ord.to_u8)
    fx.stub_fixed_body("GET", %r{^/b/large$}, big_body)
    fx.stub_ok("GET", %r{^/b/small$}, "second-req")
    client = AWS::S3::Client.new(fx.config)

    client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "large")) do |resp|
      resp.body.not_nil!.read(Bytes.new(16)) # read a tiny prefix, exit block
    end

    client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "small"))

    fx.requests.size.should eq(2)
    fx.requests[0].path.should eq("/b/large")
    fx.requests[1].path.should eq("/b/small")
    fx.requests[0].peer.should_not be_nil
    fx.requests[1].peer.should_not eq(fx.requests[0].peer)
  end

  it "full user-block read to EOF lets the next op reuse the socket" do
    # Under budget and read to EOF: the socket goes back to the idle set.
    body = "small-body-well-under-budget"
    fx.stub_fixed_body("GET", %r{^/b/reuse-.$}, body.to_slice)
    client = AWS::S3::Client.new(fx.config)

    client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "reuse-a")) do |resp|
      resp.body.not_nil!.gets_to_end.should eq(body)
    end
    client.get_object(AWS::S3::GetObjectRequest.new(bucket: "b", key: "reuse-b")) do |resp|
      resp.body.not_nil!.gets_to_end.should eq(body)
    end
    fx.requests.size.should eq(2)
    fx.requests[0].peer.should_not be_nil
    fx.requests[1].peer.should eq(fx.requests[0].peer)
  end
end
