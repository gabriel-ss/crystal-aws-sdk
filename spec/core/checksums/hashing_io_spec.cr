require "../../spec_helper"
require "../../support/mt_stress"
require "../../../src/aws-sdk/core/checksums/hashing_io"
require "../../../src/aws-sdk/core/checksums/algorithm"

# `HashingIO` folds each read into a running digest and validates when a
# read hits EOF, or when `bytes_consumed` reaches `expected_length` if one
# was given. A caller that stops early never triggers validation.

describe AWS::Core::HashingIO do
  it "validates on EOF when the running digest matches the expected base64" do
    body = "hello world"
    expected = AWS::Core::ChecksumAlgorithm.compute("CRC32C", body)
    stream = AWS::Core::HashingIO.new(::IO::Memory.new(body), "CRC32C", expected)
    sink = ::IO::Memory.new
    ::IO.copy(stream, sink)
    sink.to_s.should eq(body)
    stream.validated?.should be_true
    stream.bytes_consumed.should eq(body.bytesize.to_i64)
    # A second EOF neither validates again nor raises.
    stream.read(Bytes.new(4)).should eq(0)
  end

  it "raises ChecksumMismatchError from the EOF read when the digest disagrees" do
    body = "hello world"
    wrong = AWS::Core::ChecksumAlgorithm.compute("CRC32C", "DIFFERENT")
    stream = AWS::Core::HashingIO.new(::IO::Memory.new(body), "CRC32C", wrong)
    sink = ::IO::Memory.new
    expect_raises(AWS::ChecksumMismatchError) do
      ::IO.copy(stream, sink)
    end
    # Validation ran, though it failed.
    stream.validated?.should be_true
    # Every delivered byte is counted, so the caller can truncate its sink.
    stream.bytes_consumed.should eq(body.bytesize.to_i64)
  end

  it "leaves `validated?` false when the caller aborts the read loop early" do
    # A caller that stops before EOF (e.g. `IO.copy` with a short `limit:`)
    # never validates; `validated?` reports that.
    body = "a" * 1024
    # A wrong digest, so validating would raise.
    wrong = AWS::Core::ChecksumAlgorithm.compute("CRC32C", "different")
    stream = AWS::Core::HashingIO.new(::IO::Memory.new(body), "CRC32C", wrong)
    partial = Bytes.new(256)
    stream.read_fully(partial)
    stream.validated?.should be_false
    stream.bytes_consumed.should eq(256_i64)
  end

  it "exposes incremental bytes_consumed for sink truncation on mid-stream errors" do
    # Counts bytes the source delivered, so a caller can truncate its sink on
    # ChecksumMismatchError.
    body = "abcdefghij"
    expected = AWS::Core::ChecksumAlgorithm.compute("CRC32C", "DIFFERENT")
    stream = AWS::Core::HashingIO.new(::IO::Memory.new(body), "CRC32C", expected)
    buf = Bytes.new(3)
    stream.read_fully(buf) # 3 bytes consumed
    stream.bytes_consumed.should eq(3_i64)
    stream.read_fully(buf) # 6 bytes consumed
    stream.bytes_consumed.should eq(6_i64)
    expect_raises(AWS::ChecksumMismatchError) do
      ::IO.copy(stream, ::IO::Memory.new)
    end
    stream.bytes_consumed.should eq(body.bytesize.to_i64)
  end

  # `#source` lets the pool drain the connection for reuse without going
  # through HashingIO, which would validate at EOF.
  it "exposes the wrapped source IO via #source" do
    src = ::IO::Memory.new("payload")
    expected = AWS::Core::ChecksumAlgorithm.compute("CRC32", "payload")
    stream = AWS::Core::HashingIO.new(src, "CRC32", expected)
    stream.source.should be(src)
  end

  it "validates on last-byte reach when `expected_length` is known (exact-sized read)" do
    # An exact-sized `read_fully` never makes the zero-byte read, so with a
    # known `Content-Length` validation fires once `expected_length` bytes are
    # consumed.
    body = "abcdef"
    wrong = AWS::Core::ChecksumAlgorithm.compute("CRC32", "different")
    stream = AWS::Core::HashingIO.new(::IO::Memory.new(body), "CRC32", wrong, body.bytesize.to_i64)
    buf = Bytes.new(body.bytesize)
    expect_raises(AWS::ChecksumMismatchError) { stream.read_fully(buf) }
  end

  it "validates on last-byte reach and passes when the checksum matches" do
    body = "abcdef"
    right = AWS::Core::ChecksumAlgorithm.compute("CRC32", body)
    stream = AWS::Core::HashingIO.new(::IO::Memory.new(body), "CRC32", right, body.bytesize.to_i64)
    buf = Bytes.new(body.bytesize)
    stream.read_fully(buf)
    stream.validated?.should be_true
  end

  it "validates across multiple partial reads" do
    source = IO::Memory.new("hello world")
    expected = AWS::Core::ChecksumAlgorithm.compute("SHA256", "hello world")
    io = AWS::Core::HashingIO.new(source, "SHA256", expected)
    buf = Bytes.new(3)
    accumulated = ""
    loop do
      n = io.read(buf)
      break if n == 0
      accumulated += String.new(buf[0, n])
    end
    accumulated.should eq("hello world")
  end

  it "is read-only" do
    io = AWS::Core::HashingIO.new(IO::Memory.new("x"), "CRC32C", "AAAA")
    expect_raises(IO::Error, /read-only/) do
      io.write("nope".to_slice)
    end
  end

  it "returns 0 for an empty-slice read without consuming or validating" do
    # `IO#read(Bytes.empty)` returns 0 but is not EOF; validating then would
    # check a partial digest.
    source = IO::Memory.new("hello world")
    expected = AWS::Core::ChecksumAlgorithm.compute("CRC32C", "hello world")
    io = AWS::Core::HashingIO.new(source, "CRC32C", expected)
    io.read(Bytes.empty).should eq(0)
    io.gets_to_end.should eq("hello world")
  end

  # Single-consumer: the first reading fiber owns the digest state and a
  # read from any other fiber raises `MultiConsumerError`.
  describe "reads from several fibers" do
    it "raises MultiConsumerError when a second fiber reads the same instance" do
      payload = "abcdefghij" * 200
      expected = AWS::Core::ChecksumAlgorithm.compute("CRC32", payload)
      io = AWS::Core::HashingIO.new(::IO::Memory.new(payload), "CRC32", expected)
      io.read_fully(Bytes.new(64))

      raised = ::Channel(Exception?).new
      spawn do
        io.read(Bytes.new(64))
        raised.send(nil)
      rescue ex
        raised.send(ex)
      end
      raised.receive.should be_a(AWS::Core::HashingIO::MultiConsumerError)
    end

    # The first-reader id is installed by compare-and-set, so concurrent
    # first reads have exactly one winner.
    it "HashingIO CAS-installs the first-reader id: concurrent first reads yield exactly one owner" do
      ios = Array.new(200) { AWS::Core::HashingIO.new(::IO::Memory.new("abcdefghij" * 100), "CRC32", "unused") }
      owned = Array.new(8) { [] of Int32 }
      AWS::Spec.mt_stress(fibers: 8, iterations: 1) do |i|
        ios.each_with_index do |io, round|
          io.read(Bytes.new(16))
          owned[i] << round
        rescue AWS::Core::HashingIO::MultiConsumerError
        end
      end
      owned.flatten.sort!.should eq((0...200).to_a)
    end
  end
end
