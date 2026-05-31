require "./pipeline"
require "../retryable_file_body"

# Sets `Content-Length` from the body's size when the header is absent (S3
# answers `411 Length Required` without it). Only IO types whose size is known
# exactly are measured; other bodies go out with chunked framing unless the
# caller passes `content_length:`.
#
# Runs after compression (so the compressed size is used) and after
# `RequestChecksumMiddleware` (which sets the aws-chunked size itself), and
# before signing so the header is signed.
class AWS::ContentLengthMiddleware < AWS::Middleware::Base
  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    enforce_requires_length!(context)
    # A preset `Content-Length` wins. With a preset `Transfer-Encoding`,
    # RFC 9112 §6.2 forbids adding `Content-Length`.
    return next_call.call(context) if context.request.headers["Content-Length"]?
    return next_call.call(context) if context.request.headers["Transfer-Encoding"]?
    derive_and_set(context)
    next_call.call(context)
  end

  # `@requiresLength` operations must send `Content-Length`: fail fast when
  # the body's size can't be derived and the caller didn't set the header.
  private def enforce_requires_length!(context : AWS::Middleware::Context) : Nil
    return unless context.traits.requires_length?
    return if context.request.headers["Content-Length"]?
    body = context.request.body
    return if body.nil?
    return if body.is_a?(::String) || body.is_a?(::Bytes)
    return if body.is_a?(::IO) && self.class.size_of(body)
    raise ::AWS::RequiresLengthError.new(context.operation, body.class.name)
  end

  private def derive_and_set(context : AWS::Middleware::Context) : Nil
    request = context.request
    body = request.body
    if body.nil?
      # Crystal's serializer adds `Content-Length: 0` for nil-body POST/PUT/PATCH
      # only at write time; stamp it here so it is signed and matches the wire.
      if request.method.in?("POST", "PUT", "PATCH")
        request.headers["Content-Length"] = "0"
      end
      return
    end
    if size = size_of(body)
      request.headers["Content-Length"] = size.to_s
      return
    end
    # Unknown size: leave the header unset and let the serializer use
    # `Transfer-Encoding: chunked`. `@requiresLength` operations and
    # trailer-checksum uploads are refused before this point.
  end

  # Remaining readable bytes (`size - pos`) for IO types with a known size
  # contract, else nil. Public so `RequestChecksumMiddleware`, which runs
  # before this middleware, can compute `X-Amz-Decoded-Content-Length`.
  def self.size_of(body : ::IO) : ::Int64?
    case body
    when ::IO::Memory
      (body.size - body.pos).to_i64
    when ::File
      body.size - body.pos
    when ::AWS::Core::RetryableFileBody
      # `#size` comes from `File.info`; no open fd needed.
      body.size - body.pos
    end
  end

  private def size_of(body : ::IO) : ::Int64?
    self.class.size_of(body)
  end
end
