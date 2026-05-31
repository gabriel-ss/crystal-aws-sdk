require "../../s3/shapes"
require "../../core/errors"

# Raised by `get_object_buffered(input, max_bytes: N)` before the buffered
# body would exceed `N` bytes.
class AWS::S3::OversizeBufferedResponse < AWS::Error
  getter max_bytes : UInt64
  getter bytes_seen : UInt64

  def initialize(@max_bytes : UInt64, @bytes_seen : UInt64)
    super("S3.get_object_buffered exceeded max_bytes=#{@max_bytes} (saw #{@bytes_seen} bytes before aborting). " \
          "For multi-GB objects, use the streaming `get_object(input) do |response| ... end` form instead.")
  end
end

# Buffered conveniences: `get_object_buffered` (the generated no-block
# `get_object` buffers too, but without a size limit) and `String` / `Bytes`
# setters for `PutObjectRequest#body`.
class AWS::S3::Client
  # Runs the streaming `get_object` and buffers the body into an
  # `IO::Memory` on the returned response. `max_bytes` (default unbounded)
  # raises `OversizeBufferedResponse` instead of buffering more. Use the block
  # form for large objects.
  def get_object_buffered(input : AWS::S3::GetObjectRequest, *, max_bytes : UInt64? = nil) : AWS::S3::GetObjectResponse
    result : AWS::S3::GetObjectResponse? = nil
    get_object(input) do |response|
      if io = response.body
        if cap = max_bytes
          response.body = ::IO::Memory.new(read_capped(io, cap))
        else
          response.body = ::IO::Memory.new(io.gets_to_end)
        end
      end
      result = response
    end
    result.not_nil!
  end

  # Reads `io` into a String; raises `OversizeBufferedResponse` as soon as
  # the total would exceed `cap`.
  private def read_capped(io : ::IO, cap : UInt64) : String
    buf = ::IO::Memory.new
    chunk = Bytes.new(64 * 1024)
    loop do
      n = io.read(chunk)
      break if n == 0
      if buf.bytesize.to_u64 + n.to_u64 > cap
        raise AWS::S3::OversizeBufferedResponse.new(max_bytes: cap, bytes_seen: buf.bytesize.to_u64 + n.to_u64)
      end
      buf.write(chunk[0, n])
    end
    buf.to_s
  end
end

class AWS::S3::PutObjectRequest
  # Setter-only: the generated initializer and client keyword overload still
  # take an `IO`.
  #
  #     req = AWS::S3::PutObjectRequest.new(bucket: "b", key: "k")
  #     req.body = "hello, world"
  #     client.put_object(req)
  def body=(value : ::String) : Nil
    @body = ::IO::Memory.new(value)
  end

  def body=(value : ::Bytes) : Nil
    @body = ::IO::Memory.new(value)
  end
end
