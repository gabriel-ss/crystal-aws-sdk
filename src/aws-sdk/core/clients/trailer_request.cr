require "http/request"
require "../checksums/algorithm"
require "../checksums/hashing_io"

# `HTTP::Request` whose body is written in aws-chunked framing with a
# trailing checksum (`STREAMING-UNSIGNED-PAYLOAD-TRAILER`), for streaming
# uploads whose checksum is known only after the body is read:
#
# ```
# <size-hex>\r\n<chunk-bytes>\r\n
# …
# 0\r\n
# x-amz-checksum-<algo>:<base64-of-final-digest>\r\n
# \r\n
# ```
#
# Sent with `Content-Length`, not `Transfer-Encoding: chunked`: the server
# strips a transfer coding before S3 sees the body, and unsigned
# aws-chunked framing is byte-identical to HTTP/1.1 chunking, so S3 would
# receive a bare payload with no trailer. Go and Rust send it this way.
#
# `Content-Length` is computed by `.encoded_length` before any byte is
# read and is signed, so `#to_io` must write exactly that many bytes:
# every chunk but the last is exactly `CHUNK_SIZE`, and the trailer
# separator is a bare `:`. Change both methods together.
#
# `#to_io` is overridden because the stdlib's version reinterprets the
# headers to choose a body framing; the signed headers must go out verbatim.
class AWS::Core::TrailerRequest < ::HTTP::Request
  # Hashes the body as it is read. Read once; not rewound.
  getter hashing_body : ::AWS::Core::RequestHashingIO
  # Trailer header name, e.g. `x-amz-checksum-crc32`.
  getter trailer_header_name : String

  # Payload size of every chunk but the last; fixed so the encoded length
  # is computable upfront. 64 KiB, as AWS recommends and Go uses.
  CHUNK_SIZE = 64 * 1024

  # Byte count `#to_io` writes for a body of `decoded_length` bytes; the
  # `Content-Length` `RequestChecksumMiddleware` sets and signs.
  def self.encoded_length(decoded_length : Int64, trailer_header_name : String, algorithm : String) : Int64
    total = 0_i64
    remaining = decoded_length
    while remaining > 0
      chunk = Math.min(remaining, CHUNK_SIZE.to_i64)
      total += chunk.to_s(16).bytesize + 2 + chunk + 2
      remaining -= chunk
    end
    total + 3 +                          # "0\r\n"
      trailer_header_name.bytesize + 1 + # "<name>:"
      ::AWS::Core::ChecksumAlgorithm.base64_digest_size(algorithm) +
      2 + # trailer line CRLF
      2   # closing CRLF
  end

  def initialize(
    method : String,
    resource : String,
    headers : ::HTTP::Headers,
    @hashing_body : ::AWS::Core::RequestHashingIO,
    @trailer_header_name : String,
  )
    # Re-asserted after `super`, which may stamp `Content-Length: 0` on a
    # body-less POST/PUT.
    encoded_content_length = headers["Content-Length"]?
    # The private initializer (`internal:`) keeps the caller's headers
    # object instead of the factory's copy.
    super(method, resource, headers, body: nil, internal: nil)
    if encoded_content_length
      @headers["Content-Length"] = encoded_content_length
    else
      @headers.delete("Content-Length")
    end
  end

  def to_io(io : ::IO) : Nil
    io << @method << ' ' << resource << ' ' << @version << "\r\n"
    cookies = @cookies
    out_headers = cookies ? cookies.add_request_headers(@headers) : @headers
    out_headers.serialize(io)
    io << "\r\n"
    write_chunked_body_with_trailer(io)
  end

  private def write_chunked_body_with_trailer(io : ::IO) : Nil
    # A source whose size changed since it was measured would break the
    # signed framing; raise instead.
    declared = @headers["X-Amz-Decoded-Content-Length"]?.try(&.to_i64?)
    buffer = Bytes.new(CHUNK_SIZE)
    loop do
      n = fill_buffer(buffer)
      break if n == 0
      if declared && @hashing_body.bytes_consumed > declared
        raise ::IO::Error.new(
          "streaming body yielded more than the #{declared} bytes declared in " \
          "x-amz-decoded-content-length (did the source change during the upload?)"
        )
      end
      io << n.to_s(16) << "\r\n"
      io.write(buffer[0, n])
      io << "\r\n"
    end
    if declared && @hashing_body.bytes_consumed != declared
      raise ::IO::Error.new(
        "streaming body ended after #{@hashing_body.bytes_consumed} bytes but " \
        "x-amz-decoded-content-length declared #{declared} (did the source change " \
        "during the upload?)"
      )
    end
    io << "0\r\n"
    io << @trailer_header_name << ':' << @hashing_body.final_base64 << "\r\n"
    io << "\r\n"
  end

  # Reads until `buffer` is full or EOF: a short read emitted as its own
  # chunk would break the precomputed `Content-Length`.
  private def fill_buffer(buffer : Bytes) : Int32
    filled = 0
    while filled < buffer.size
      n = @hashing_body.read(buffer[filled..])
      break if n == 0
      filled += n
    end
    filled
  end
end
