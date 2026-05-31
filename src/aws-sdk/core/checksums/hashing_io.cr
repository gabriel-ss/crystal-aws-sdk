require "base64"
require "./algorithm"
require "../errors"

# Request-side hashing wrapper: folds bytes read from the source into a
# `Digest` and exposes the base64 digest via `#final_base64` after EOF. Used
# for trailing checksums: `TrailerRequest#to_io` reads through it writing
# aws-chunked frames, then emits `x-amz-checksum-<algo>:<final_base64>` as the
# trailer.
class AWS::Core::RequestHashingIO < IO
  getter algorithm : String
  getter bytes_consumed : Int64 = 0_i64
  @source : IO
  @digest : ::Digest
  @finalized : Bool = false
  @cached_digest : String?

  def initialize(@source : IO, @algorithm : String)
    @digest = AWS::Core::ChecksumAlgorithm.digest_for(@algorithm)
  end

  def read(slice : Bytes) : Int32
    return 0 if slice.empty?
    n = @source.read(slice)
    if n > 0
      @digest.update(slice[0, n])
      @bytes_consumed += n
    end
    n
  end

  def write(slice : Bytes) : Nil
    raise IO::Error.new("RequestHashingIO is read-only")
  end

  def close : Nil
    @source.close
  end

  # Base64 digest of all bytes consumed. Cached, because `Digest#final` is
  # destructive; call it only after the source is exhausted.
  def final_base64 : String
    return @cached_digest.not_nil! if @finalized
    @finalized = true
    @cached_digest = ::Base64.strict_encode(@digest.final)
    @cached_digest.not_nil!
  end
end

# Response-side checksum validation for streamed bodies: hashes bytes as they
# are read and raises `AWS::ChecksumMismatchError` from the read that observes
# EOF (a source read returning 0), or from the read that reaches
# `expected_length` when that is known. Later reads return 0.
#
# A caller that stops reading before then skips validation. On a mismatch
# the caller's sink already holds the corrupt bytes and the retry middleware
# does not retry, so write to a temp file and rename after the block returns,
# or truncate the sink using `bytes_consumed`.
#
# Only `read` and `close` are overridden: `skip` and other helpers read
# through `read` and are hashed, and `peek` returns nil rather than handing
# out unhashed source bytes.
class AWS::Core::HashingIO < IO
  getter algorithm : String
  getter expected_base64 : String
  # True once validation has run (passed or raised).
  getter? validated : Bool = false
  # Bytes read from the source and hashed; still valid after a mismatch.
  getter bytes_consumed : Int64 = 0_i64
  # The unwrapped IO, for `PooledClient`'s post-block drain (draining through
  # `read` would validate). Reading it directly bypasses validation. Public
  # only because `protected` can't cross unrelated classes.
  getter source : IO
  @digest : ::Digest
  # Fiber id of the first reader (0 = unset). The digest state is
  # single-consumer; a read from another fiber raises `MultiConsumerError`
  # instead of corrupting the digest. Atomic so two concurrent first reads
  # agree on one winner.
  @first_reader_fiber_id = ::Atomic(UInt64).new(0_u64)

  # Raised when a `HashingIO` is read from a second fiber.
  class MultiConsumerError < ::AWS::Error
  end

  # `expected_length` is the response's `Content-Length`, when known: validation
  # then runs as soon as that many bytes are read, so an exact-sized
  # `read_fully` that never reads again is still validated.
  def initialize(@source : IO, @algorithm : String, @expected_base64 : String, @expected_length : Int64? = nil)
    @digest = AWS::Core::ChecksumAlgorithm.digest_for(@algorithm)
  end

  def read(slice : Bytes) : Int32
    return 0 if @validated
    # An empty slice is not EOF (`IO#gets` can pass one); validating here
    # would check a partial digest.
    return 0 if slice.empty?
    current = ::Fiber.current.object_id
    prev, won = @first_reader_fiber_id.compare_and_set(0_u64, current)
    unless won || prev == current
      raise MultiConsumerError.new(
        "HashingIO instance is single-consumer — it was first read from fiber " \
        "#{prev} but now being read from fiber #{current}. Consuming the body IO " \
        "from two fibers concurrently would corrupt the running digest and " \
        "produce a bogus ChecksumMismatchError at EOF. If you need to fan out " \
        "the response body to multiple sinks, drain it to a buffer first, then " \
        "read the buffer from each fiber."
      )
    end
    n = @source.read(slice)
    if n == 0
      validate!
      return 0
    end
    @digest.update(slice[0, n])
    @bytes_consumed += n
    if (declared = @expected_length) && @bytes_consumed >= declared
      validate!
    end
    n
  end

  def write(slice : Bytes) : Nil
    raise IO::Error.new("HashingIO is read-only")
  end

  def close : Nil
    @source.close
  end

  private def validate! : Nil
    @validated = true
    computed = Base64.strict_encode(@digest.final)
    return if computed == @expected_base64
    raise AWS::ChecksumMismatchError.new(
      algorithm: @algorithm,
      expected: @expected_base64,
      computed: computed,
    )
  end
end
