require "compress/gzip"
require "./pipeline"

# Gzip-compresses the request body and appends `gzip` to `Content-Encoding`
# for operations with the Smithy `@requestCompression` trait. Runs before
# signing and the checksum middlewares, which must cover the bytes on the wire,
# and outside retry, so attempts reuse the compressed body.
#
# https://smithy.io/2.0/spec/behavior-traits.html#requestcompression-trait
class AWS::CompressionMiddleware < AWS::Middleware::Base
  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    # Streaming bodies are never compressed (`@requestCompression` on a
    # `@streaming` member is invalid). `disable_request_compression` is
    # tri-state; only `true` disables.
    if context.config.disable_request_compression == true
      return next_call.call(context)
    end
    if context.traits.compress? && !context.traits.request_streaming? && !already_gzipped?(context.request)
      body_io = context.request.body
      unless body_io.nil?
        # A user-set `request_min_compression_size_bytes` overrides the trait
        # threshold. `IO::Memory#size` lets a small body skip without draining.
        threshold = context.config.request_min_compression_size_bytes || context.traits.request_min_compression_size
        if body_io.is_a?(::IO::Memory) && body_io.size < threshold
          return next_call.call(context)
        end
        # Non-streaming bodies are always `IO::Memory`; refuse anything else
        # rather than drain it with no way to rewind.
        ::AWS.raise_unsupported_body_io("CompressionMiddleware.call", body_io) unless body_io.is_a?(::IO::Memory)
        body = body_io.gets_to_end
        # The spec forbids compressing below the threshold. Re-checked here
        # because `gets_to_end` reads from `pos`, which `#size` above ignores.
        if !body.empty? && body.bytesize >= threshold
          gzipped = gzip(body, context.request.headers)
          context.request.body = gzipped
        elsif !body.empty?
          # Write the drained bytes back for downstream middleware.
          context.request.body = body
        end
        # An empty body needs no writeback: the drained IO still reads "".
      end
    end
    next_call.call(context)
  end

  # The spec forbids re-compressing a body whose `Content-Encoding` already
  # lists a supported encoding. Any other encoding gets gzip layered on top
  # (`custom, gzip`), as the `SDKAppendedGzipAfterProvidedEncoding_*` protocol
  # tests require.
  private def already_gzipped?(request : ::HTTP::Request) : Bool
    existing = request.headers["Content-Encoding"]?
    return false if existing.nil? || existing.empty?
    existing.split(',').any? { |e| e.strip.downcase == "gzip" }
  end

  # Appends `gzip` to any existing `Content-Encoding` (restJson1 may bind one
  # from an `@httpHeader` member).
  private def gzip(body : String, headers : ::HTTP::Headers) : String
    io = ::IO::Memory.new
    ::Compress::Gzip::Writer.open(io) { |gz| gz << body }
    existing = headers["Content-Encoding"]?
    headers["Content-Encoding"] = existing.nil? || existing.empty? ? "gzip" : "#{existing}, gzip"
    io.to_s
  end
end
