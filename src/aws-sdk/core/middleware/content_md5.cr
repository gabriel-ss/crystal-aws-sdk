require "base64"
require "digest/md5"
require "./pipeline"

# Sets `Content-MD5` (base64 MD5 of the body) for operations with
# `@httpChecksumRequired`. Runs after compression so it covers the wire bytes.
#
# https://smithy.io/2.0/spec/http-bindings.html#httpchecksumrequired-trait
class AWS::ContentMd5Middleware < AWS::Middleware::Base
  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    # Streaming bodies are skipped: hashing them would require buffering.
    if context.traits.compute_content_md5? && !context.traits.request_streaming?
      # A caller-supplied `Content-MD5` is kept and skips the hashing.
      return next_call.call(context) if context.request.headers.has_key?("Content-MD5")
      body_io = context.request.body
      # `IO::Memory` is hashed from `pos` without moving it, so retry rewinds
      # still line up; other IOs are drained and replaced with the buffer.
      # A nil body still gets the header (MD5 of ""): bodyless
      # `@httpChecksumRequired` operations such as S3 Control
      # `ListAccessGrants` are rejected without it.
      digest = case body_io
               in Nil
                 ::Digest::MD5.digest("")
               in ::IO::Memory
                 slice = body_io.to_slice[body_io.pos..]
                 ::Digest::MD5.digest(slice)
               in ::IO
                 buffered = body_io.gets_to_end
                 context.request.body = buffered
                 ::Digest::MD5.digest(buffered)
               in ::String
                 ::Digest::MD5.digest(body_io)
               in ::Bytes
                 ::Digest::MD5.digest(body_io)
               end
      context.request.headers["Content-MD5"] ||= ::Base64.strict_encode(digest)
    end
    next_call.call(context)
  end
end
