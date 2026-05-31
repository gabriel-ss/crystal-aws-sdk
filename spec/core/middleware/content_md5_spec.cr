require "base64"
require "digest/md5"
require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/content_md5"

# `ContentMd5Middleware` sets a base64 MD5 Content-MD5 header for
# `@httpChecksumRequired` operations. It runs after compression (hash covers the
# wire bytes) and outside retry (hashed once per operation).

private def context_for(
  body : IO?,
  compute_content_md5 : Bool = false,
  request_streaming : Bool = false,
) : AWS::Middleware::Context
  MiddlewareSpecHelpers.context(method: "PUT", body: body, traits: AWS::Middleware::OperationTraits.new(compute_content_md5: compute_content_md5, request_streaming: request_streaming))
end

private NEXT_CALL = ->(_ctx : AWS::Middleware::Context) {
  ::HTTP::Client::Response.new(200, body: "")
}

private def md5_b64(s : String) : String
  ::Base64.strict_encode(::Digest::MD5.digest(s))
end

describe AWS::ContentMd5Middleware do
  it "sets Content-MD5 to base64(MD5(body)) when traits.compute_content_md5? is true" do
    payload = "<LifecycleConfiguration/>"
    context = context_for(::IO::Memory.new(payload), compute_content_md5: true)
    AWS::ContentMd5Middleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-MD5"].should eq(md5_b64(payload))
  end

  it "no-ops when traits.compute_content_md5? is false" do
    context = context_for(::IO::Memory.new("payload"), compute_content_md5: false)
    AWS::ContentMd5Middleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-MD5"]?.should be_nil
  end

  it "short-circuits when traits.request_streaming? is true" do
    # Streaming uploads use trailer checksums instead; the IO must not be consumed.
    body = ::IO::Memory.new("would-be-hashed")
    context = context_for(body, compute_content_md5: true, request_streaming: true)
    AWS::ContentMd5Middleware.new.call(context, NEXT_CALL)
    body.pos.should eq(0)
    context.request.headers["Content-MD5"]?.should be_nil
  end

  it "computes Content-MD5 over an empty body when body is nil" do
    # `@httpChecksumRequired` applies to body-less ops too (e.g. S3Control
    # `ListAccessGrants`): MD5 of "" is "1B2M2Y8AsgTpgAmY7PhCfg==".
    context = context_for(nil, compute_content_md5: true)
    AWS::ContentMd5Middleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-MD5"]?.should eq("1B2M2Y8AsgTpgAmY7PhCfg==")
  end

  # IO::Memory bodies are hashed via `to_slice[pos..]` without reassigning the
  # body or moving its position, matching `SigV4Signer.compute_body_hash`.
  it "preserves the same IO::Memory instance and leaves pos untouched" do
    payload = "config-payload"
    body = ::IO::Memory.new(payload)
    context = context_for(body, compute_content_md5: true)
    AWS::ContentMd5Middleware.new.call(context, NEXT_CALL)
    context.request.body.should be(body)
    body.pos.should eq(0)
    body.gets_to_end.should eq(payload)
  end

  it "hashes from body_io.pos" do
    # A pre-seeked body sends bytes from `pos` on; the MD5 must cover exactly those.
    payload = "AAAA-BODY"
    body = ::IO::Memory.new(payload)
    body.pos = 5 # skip "AAAA-"
    context = context_for(body, compute_content_md5: true)
    AWS::ContentMd5Middleware.new.call(context, NEXT_CALL)
    expected = ::Base64.strict_encode(::Digest::MD5.digest("BODY"))
    context.request.headers["Content-MD5"].should eq(expected)
    body.pos.should eq(5)
  end

  it "buffers a one-shot IO so it can be hashed and still sent" do
    payload = "one-shot-body"
    reader, writer = ::IO.pipe
    writer.write(payload.to_slice)
    writer.close
    context = context_for(reader, compute_content_md5: true)
    AWS::ContentMd5Middleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-MD5"].should eq(md5_b64(payload))
    context.request.body.not_nil!.gets_to_end.should eq(payload)
  ensure
    reader.try(&.close)
  end

  it "still passes the request down the chain" do
    called = 0
    context = context_for(::IO::Memory.new("data"), compute_content_md5: true)
    AWS::ContentMd5Middleware.new.call(context, ->(_ctx : AWS::Middleware::Context) {
      called += 1
      ::HTTP::Client::Response.new(200, body: "")
    })
    called.should eq(1)
  end

  it "skips the digest work entirely on a pre-set Content-MD5 (no generic-IO buffering)" do
    # With the header pre-set, the body is not read at all, so a one-shot IO
    # stays intact for the wire send.
    payload = "streaming-body-bytes"
    pre_hash = "pre-computed-base64=="
    reader, writer = ::IO.pipe
    writer.write(payload.to_slice)
    writer.close
    context = context_for(reader, compute_content_md5: true)
    context.request.headers["Content-MD5"] = pre_hash
    AWS::ContentMd5Middleware.new.call(context, NEXT_CALL)
    context.request.headers["Content-MD5"].should eq(pre_hash)
    context.request.body.should be(reader)
    reader.gets_to_end.should eq(payload)
  end
end
