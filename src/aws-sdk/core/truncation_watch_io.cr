require "http/content"

# A streamed `Content-Length` body that records whether a read hit the
# connection's EOF with bytes still framed. `HTTP::FixedLengthContent`
# returns 0 there without raising, and `read_remaining` alone can't tell
# truncation from a caller that stopped reading on purpose.
class AWS::Core::TruncationWatchIO < IO
  getter source : ::HTTP::FixedLengthContent
  getter? truncated : Bool = false

  def initialize(@source : ::HTTP::FixedLengthContent)
  end

  def read(slice : Bytes) : Int32
    count = @source.read(slice)
    @truncated = true if count == 0 && !slice.empty? && @source.read_remaining > 0
    count
  end

  def write(slice : Bytes) : NoReturn
    raise ::IO::Error.new("Can't write to a response body")
  end

  def read_remaining : UInt64
    @source.read_remaining
  end

  def close : Nil
    @source.close
  end

  def closed? : Bool
    @source.closed?
  end
end
