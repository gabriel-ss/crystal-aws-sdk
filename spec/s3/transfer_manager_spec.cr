require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/testing"
require "../../src/aws-sdk/s3"

# S3 `TransferManager` multipart uploads: one
# CreateMultipartUpload, then concurrent UploadParts, then a
# CompleteMultipartUpload listing parts in ascending order; on failure, an
# AbortMultipartUpload and the original error.

# Reports a claimed `.size`, so part-size auto-scaling runs on a small
# payload.
private class SizedIO < ::IO
  def initialize(@inner : ::IO, @size : Int64)
  end

  getter size : Int64

  def read(slice : Bytes) : Int32
    @inner.read(slice)
  end

  def write(slice : Bytes) : Nil
    raise ::IO::Error.new("read-only")
  end
end

# Counts bytes read through it, to bound how far the reader got.
private class ByteCountingIO < ::IO
  getter bytes_read : Int64 = 0_i64

  def initialize(@inner : ::IO)
  end

  def read(slice : Bytes) : Int32
    n = @inner.read(slice)
    @bytes_read += n.to_i64
    n
  end

  def write(slice : Bytes) : Nil
    raise ::IO::Error.new("read-only")
  end
end

# Serves `good` bytes, then raises `error`, like a source fed through a
# channel whose producer gave up (`Channel::ClosedError`).
private class FailingSourceIO < ::IO
  def initialize(@good : Int32, @error : ::Exception)
    @served = 0
  end

  def read(slice : Bytes) : Int32
    raise @error if @served >= @good
    n = {slice.size, @good - @served, 64 * 1024}.min
    slice[0, n].fill(0x61_u8)
    @served += n
    n
  end

  def write(slice : Bytes) : Nil
    raise ::IO::Error.new("read-only")
  end
end

# The requests a multipart upload sends against stubs that accept every
# part, by kind: "create", "part", "complete", "put" or "abort".
private def multipart_calls(& : -> _) : Array(String)
  multipart_requests { yield }.map(&.first)
end

# The same, each with its request.
private def multipart_requests(& : -> _) : Array({String, ::HTTP::Request})
  calls = [] of {String, ::HTTP::Request}
  calls_mutex = Mutex.new
  StubHTTP.wrap do
    StubHTTP.stub(:any, /.*/).to_return do |request|
      kind = case
             when request.method == "POST" && request.resource.includes?("?uploads")   then "create"
             when request.method == "PUT" && request.resource.includes?("partNumber=") then "part"
             when request.method == "PUT"                                              then "put"
             when request.method == "POST"                                             then "complete"
             else                                                                           "abort"
             end
      calls_mutex.synchronize { calls << {kind, request} }
      case kind
      when "create"   then ::HTTP::Client::Response.new(200, body: CREATE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
      when "complete" then ::HTTP::Client::Response.new(200, body: COMPLETE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
      when "abort"    then ::HTTP::Client::Response.new(204)
      else                 ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"ETag" => %("etag")})
      end
    end
    yield
  end
  calls
end

# Reports full reads forever without filling the buffer.
private class EndlessIO < ::IO
  def read(slice : Bytes) : Int32
    slice.size
  end

  def write(slice : Bytes) : Nil
    raise ::IO::Error.new("read-only")
  end
end

private def transfer_config
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
    # Keeps the bucket out of the host, so stubs match predictable URLs.
    force_path_style: true,
    # A failed part isn't retried, so nothing sleeps.
    max_attempts: 1,
  )
end

private CREATE_XML = <<-XML
  <?xml version="1.0" encoding="UTF-8"?>
  <InitiateMultipartUploadResult>
    <Bucket>my-bucket</Bucket>
    <Key>big.bin</Key>
    <UploadId>test-upload-id</UploadId>
  </InitiateMultipartUploadResult>
  XML

private COMPLETE_XML = <<-XML
  <?xml version="1.0" encoding="UTF-8"?>
  <CompleteMultipartUploadResult>
    <Location>http://my-bucket.s3.amazonaws.com/big.bin</Location>
    <Bucket>my-bucket</Bucket>
    <Key>big.bin</Key>
    <ETag>"final-etag"</ETag>
  </CompleteMultipartUploadResult>
  XML

# Stubs create → parts → complete and returns the captured requests in order.
private def stub_multipart_success(part_count : Int32, &) : Array(::HTTP::Request)
  captured = [] of ::HTTP::Request
  captured_mutex = Mutex.new
  StubHTTP.wrap do
    StubHTTP.stub(:any, /.*/).to_return do |request|
      captured_mutex.synchronize { captured << ::HTTP::Request.new(request.method, request.resource, request.headers.dup, StubHTTP.body(request)) }
      case
      when request.resource.includes?("?uploads") && request.method == "POST"
        ::HTTP::Client::Response.new(200, body: CREATE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
      when request.method == "PUT" && request.resource.includes?("partNumber=")
        part_num = request.resource.match!(/partNumber=(\d+)/)[1]
        ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"ETag" => "\"etag-part-#{part_num}\""})
      when request.method == "POST" && request.resource.includes?("uploadId=")
        ::HTTP::Client::Response.new(200, body: COMPLETE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
      else
        ::HTTP::Client::Response.new(404, body: "")
      end
    end
    yield
  end
  captured
end

describe AWS::S3::TransferManager do
  it "rejects part_size below the S3 5 MiB minimum at construction" do
    # S3 rejects non-final parts under 5 MiB; fail before uploading anything.
    client = AWS::S3::Client.new(transfer_config)
    expect_raises(ArgumentError, /5 MiB/) do
      AWS::S3::TransferManager.new(client, part_size: 1024)
    end
  end

  it "rejects concurrency < 1 at construction" do
    client = AWS::S3::Client.new(transfer_config)
    expect_raises(ArgumentError, /concurrency must be >= 1/) do
      AWS::S3::TransferManager.new(client, concurrency: 0)
    end
  end

  it "uploads via CreateMultipartUpload → UploadPart × N → CompleteMultipartUpload" do
    client = AWS::S3::Client.new(transfer_config)
    # 2 full 8 MiB parts + a 2 MiB tail.
    payload_size = 18 * 1024 * 1024
    body = ::IO::Memory.new(Bytes.new(payload_size, 0xCD_u8))
    manager = AWS::S3::TransferManager.new(client, concurrency: 1)

    captured = stub_multipart_success(3) do
      etag = manager.upload(body, bucket: "my-bucket", key: "big.bin")
      etag.should eq("\"final-etag\"")
    end

    captured.size.should eq(5)

    create_req = captured.find { |r| r.resource.includes?("uploads") && !r.resource.includes?("uploadId=") }
    create_req.should_not be_nil
    create_req.not_nil!.method.should eq("POST")

    part_reqs = captured.select { |r| r.method == "PUT" && r.resource.includes?("partNumber=") }
    part_reqs.size.should eq(3)
    total_bytes = part_reqs.sum { |r| (r.body.try(&.gets_to_end) || "").bytesize }
    total_bytes.should eq(payload_size)

    complete_req = captured.find { |r| r.method == "POST" && r.resource.includes?("uploadId=") }
    complete_req.should_not be_nil
    body_str = complete_req.not_nil!.body.try(&.gets_to_end) || ""
    body_str.should contain("<PartNumber>1</PartNumber>")
    body_str.should contain("<PartNumber>2</PartNumber>")
    body_str.should contain("<PartNumber>3</PartNumber>")
    body_str.index!("<PartNumber>1").should be < body_str.index!("<PartNumber>2")
    body_str.index!("<PartNumber>2").should be < body_str.index!("<PartNumber>3")
  end

  it "sorts the parts list by part_number before CompleteMultipartUpload (concurrent completion order)" do
    # CompleteMultipartUpload rejects parts out of order (`InvalidPartOrder`)
    # and workers finish in any order, so the manager sorts. Responses here
    # are staggered so parts complete in reverse.
    client = AWS::S3::Client.new(transfer_config)
    payload_size = 18 * 1024 * 1024
    body = ::IO::Memory.new(Bytes.new(payload_size, 0xCD_u8))
    manager = AWS::S3::TransferManager.new(client, concurrency: 3)

    captured = [] of ::HTTP::Request
    captured_mutex = Mutex.new
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_mutex.synchronize { captured << ::HTTP::Request.new(request.method, request.resource, request.headers.dup, StubHTTP.body(request)) }
        case
        when request.resource.includes?("?uploads") && request.method == "POST"
          ::HTTP::Client::Response.new(200, body: CREATE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        when request.method == "PUT" && request.resource.includes?("partNumber=")
          part_num = request.resource.match!(/partNumber=(\d+)/)[1].to_i
          (4 - part_num).times { Fiber.yield }
          ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"ETag" => "\"etag-part-#{part_num}\""})
        when request.method == "POST" && request.resource.includes?("uploadId=")
          ::HTTP::Client::Response.new(200, body: COMPLETE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        else
          ::HTTP::Client::Response.new(404, body: "")
        end
      end
      manager.upload(body, bucket: "my-bucket", key: "big.bin")
    end

    complete_req = captured.find! { |r| r.method == "POST" && r.resource.includes?("uploadId=") }
    body_str = complete_req.body.try(&.gets_to_end) || ""
    idx_1 = body_str.index!("<PartNumber>1</PartNumber>")
    idx_2 = body_str.index!("<PartNumber>2</PartNumber>")
    idx_3 = body_str.index!("<PartNumber>3</PartNumber>")
    idx_1.should be < idx_2
    idx_2.should be < idx_3
  end

  it "handles a single-part upload (payload smaller than part_size)" do
    client = AWS::S3::Client.new(transfer_config)
    # Under 5 MiB is fine as the only (last) part.
    body = ::IO::Memory.new("hello world")
    manager = AWS::S3::TransferManager.new(client)

    captured = stub_multipart_success(1) do
      manager.upload(body, bucket: "my-bucket", key: "small.txt")
    end

    part_reqs = captured.select { |r| r.method == "PUT" && r.resource.includes?("partNumber=") }
    part_reqs.size.should eq(1)
    (part_reqs.first.body.try(&.gets_to_end) || "").should eq("hello world")
  end

  it "never overwrites a part that is still being sent" do
    # Part buffers are reused. The stub lets the reader run before it reads
    # each part's body.
    parts_data = Array.new(5) { |i| Bytes.new(i == 4 ? 4 * 1024 * 1024 : 5 * 1024 * 1024, (i + 1).to_u8) }
    combined = ::IO::Memory.new
    parts_data.each { |part| combined.write(part) }
    combined.rewind
    manager = AWS::S3::TransferManager.new(AWS::S3::Client.new(transfer_config), concurrency: 3, part_size: 5 * 1024 * 1024)

    sent = {} of Int32 => ::String?
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        case
        when request.resource.includes?("?uploads")
          ::HTTP::Client::Response.new(200, body: CREATE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        when match = request.resource.match(/partNumber=(\d+)/)
          5.times { Fiber.yield }
          sent[match[1].to_i] = StubHTTP.body(request)
          ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"ETag" => %("etag")})
        else
          ::HTTP::Client::Response.new(200, body: COMPLETE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        end
      end
      manager.upload(combined, bucket: "my-bucket", key: "buffered.bin")
    end

    sent.size.should eq(parts_data.size)
    parts_data.each_with_index do |part, i|
      # Not `eq`, which would print megabytes on a failure.
      (sent[i + 1].not_nil!.to_slice == part).should be_true
    end
  end

  it "surfaces a malformed CreateMultipartUpload response as MissingRequiredFieldError (typed, in AWS::Error hierarchy)" do
    # A 200 without `<UploadId>` raises the typed error, inside the
    # `AWS::Error` hierarchy, rather than `NilAssertionError`.
    client = AWS::S3::Client.new(transfer_config)
    body = ::IO::Memory.new(Bytes.new(10 * 1024 * 1024, 0xAA_u8))
    manager = AWS::S3::TransferManager.new(client, concurrency: 1)

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        case
        when request.resource.includes?("?uploads") && request.method == "POST"
          malformed = <<-XML
            <?xml version="1.0" encoding="UTF-8"?>
            <InitiateMultipartUploadResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
              <Bucket>my-bucket</Bucket>
              <Key>malformed.bin</Key>
            </InitiateMultipartUploadResult>
            XML
          ::HTTP::Client::Response.new(200, body: malformed, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        else
          ::HTTP::Client::Response.new(404, body: "")
        end
      end

      err = expect_raises(AWS::MissingRequiredFieldError) do
        manager.upload(body, bucket: "my-bucket", key: "malformed.bin")
      end
      err.field.should eq("upload_id")
    end
  end

  it "wraps a per-part failure with PartUploadError carrying the part_number" do
    # The part number is added; the original error stays on `#cause`.
    client = AWS::S3::Client.new(transfer_config)
    body = ::IO::Memory.new(Bytes.new(10 * 1024 * 1024, 0xCC_u8)) # two parts
    manager = AWS::S3::TransferManager.new(client, concurrency: 1)

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        case
        when request.resource.includes?("?uploads") && request.method == "POST"
          ::HTTP::Client::Response.new(200, body: CREATE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        when request.method == "PUT" && request.resource.includes?("partNumber=2")
          ::HTTP::Client::Response.new(500, body: "internal error", headers: ::HTTP::Headers{"Content-Type" => "text/plain"})
        when request.method == "PUT" && request.resource.includes?("partNumber=")
          ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"ETag" => "\"etag-ok\""})
        when request.method == "DELETE"
          ::HTTP::Client::Response.new(204)
        else
          ::HTTP::Client::Response.new(404, body: "")
        end
      end

      ex = expect_raises(AWS::S3::PartUploadError) do
        manager.upload(body, bucket: "my-bucket", key: "flaky.bin")
      end
      ex.part_number.should eq(2)
      ex.cause.should be_a(AWS::ServiceError)
      ex.message.not_nil!.should contain("part 2")
    end
  end

  it "aborts the upload and re-raises on a mid-upload error" do
    client = AWS::S3::Client.new(transfer_config)
    # More parts than one worker and the channel hold, so the reader is still
    # running when the worker fails.
    body = ::IO::Memory.new(Bytes.new(20 * 1024 * 1024, 0x00_u8))
    manager = AWS::S3::TransferManager.new(client, concurrency: 1)

    abort_called = false

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        case
        when request.resource.includes?("?uploads") && request.method == "POST"
          ::HTTP::Client::Response.new(200, body: CREATE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        when request.method == "PUT" && request.resource.includes?("partNumber=")
          ::HTTP::Client::Response.new(500, body: "internal server error", headers: ::HTTP::Headers{"Content-Type" => "text/plain"})
        when request.method == "DELETE"
          abort_called = true
          ::HTTP::Client::Response.new(204)
        else
          ::HTTP::Client::Response.new(404, body: "")
        end
      end

      # `rescue AWS::ServiceError` does not catch it; unwrap via `#cause`.
      ex = expect_raises(AWS::S3::PartUploadError) do
        manager.upload(body, bucket: "my-bucket", key: "doomed.bin")
      end
      ex.cause.should be_a(AWS::ServiceError)
    end

    abort_called.should be_true
  end

  it "aborts when the source fails partway, whatever it raises, instead of completing what it read" do
    part = 5 * 1024 * 1024
    [::IO::Error.new("source failed"), Channel::ClosedError.new].each do |error|
      [{part, 1}, {part + part // 2, 4}, {2 * part + 1, 2}].each do |good, concurrency|
        manager = AWS::S3::TransferManager.new(AWS::S3::Client.new(transfer_config), concurrency: concurrency)
        calls = multipart_calls do
          expect_raises(error.class) do
            manager.upload(FailingSourceIO.new(good, error), bucket: "my-bucket", key: "partial.bin")
          end
        end
        calls.should_not contain("complete")
        calls.should contain("abort")
      end
    end
  end

  it "doesn't fall back to an empty object when the source fails before any data" do
    [::IO::Error.new("source failed"), Channel::ClosedError.new].each do |error|
      manager = AWS::S3::TransferManager.new(AWS::S3::Client.new(transfer_config))
      calls = multipart_calls do
        expect_raises(error.class) do
          manager.upload(FailingSourceIO.new(0, error), bucket: "my-bucket", key: "empty.bin")
        end
      end
      calls.should_not contain("put")
      calls.should_not contain("complete")
      calls.should contain("abort")
    end
  end

  it "stops reading the source once a part has failed" do
    # The second worker could go on uploading: only the failed one closing
    # the channel stops it and the reader.
    part_size = 5 * 1024 * 1024
    source = ByteCountingIO.new(::IO::Memory.new(Bytes.new(part_size * 20, 0xAA_u8)))
    manager = AWS::S3::TransferManager.new(AWS::S3::Client.new(transfer_config), concurrency: 2, part_size: part_size)

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        case
        when request.resource.includes?("?uploads")
          ::HTTP::Client::Response.new(200, body: CREATE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        when request.method == "DELETE"
          ::HTTP::Client::Response.new(204)
        when request.resource.matches?(/partNumber=2(&|$)/)
          ::HTTP::Client::Response.new(500, body: "abort me", headers: ::HTTP::Headers{"Content-Type" => "text/plain"})
        else
          ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"ETag" => %("etag")})
        end
      end

      error = expect_raises(AWS::S3::PartUploadError) do
        manager.upload(source, bucket: "b", key: "k")
      end
      error.part_number.should eq(2)
    end

    # The parts in flight when it failed, not the whole source.
    source.bytes_read.should be < part_size.to_i64 * 10
  end

  it "computes and sends a per-part CRC32C by default (end-to-end integrity)" do
    # CRC32C by default: CreateMultipartUpload names the algorithm, each
    # UploadPart carries its part's CRC32C, and the Complete body lists
    # them per part.
    client = AWS::S3::Client.new(transfer_config)
    parts_data = [
      Bytes.new(6 * 1024 * 1024, 0x11_u8),
      Bytes.new(6 * 1024 * 1024, 0x22_u8),
      Bytes.new(2 * 1024 * 1024, 0x33_u8),
    ]
    combined = ::IO::Memory.new
    parts_data.each { |p| combined.write(p) }
    combined.rewind
    manager = AWS::S3::TransferManager.new(client, concurrency: 1, part_size: 6 * 1024 * 1024)

    captured = stub_multipart_success(parts_data.size) do
      manager.upload(combined, bucket: "my-bucket", key: "integrity.bin")
    end

    create_req = captured.find! { |r| r.resource.includes?("?uploads") && !r.resource.includes?("uploadId=") }
    create_req.headers["x-amz-checksum-algorithm"]?.should eq("CRC32C")

    part_reqs = captured.select { |r| r.method == "PUT" && r.resource.includes?("partNumber=") }
    part_reqs.sort_by!(&.resource).each_with_index do |req, i|
      expected = AWS::Core::ChecksumAlgorithm.compute("CRC32C", parts_data[i])
      req.headers["x-amz-checksum-crc32c"]?.should eq(expected)
    end

    complete_req = captured.find! { |r| r.method == "POST" && r.resource.includes?("uploadId=") }
    complete_body = complete_req.body.try(&.gets_to_end) || ""
    parts_data.each do |chunk|
      expected = AWS::Core::ChecksumAlgorithm.compute("CRC32C", chunk)
      complete_body.should contain("<ChecksumCRC32C>#{expected}</ChecksumCRC32C>")
    end
  end

  it "sends no checksum on any request when checksum_algorithm: nil is passed" do
    client = AWS::S3::Client.new(transfer_config)
    manager = AWS::S3::TransferManager.new(client, concurrency: 1)

    [Bytes.new(8 * 1024 * 1024, 0xAA_u8), Bytes.empty].each do |payload|
      requests = multipart_requests do
        manager.upload(::IO::Memory.new(payload), bucket: "my-bucket", key: "no-checksum.bin", checksum_algorithm: nil)
      end

      requests.map(&.first).should contain(payload.empty? ? "put" : "part")
      requests.flat_map(&.last.headers.to_a.map(&.[0].downcase)).select(&.includes?("checksum")).should be_empty
    end
  end

  it "uploads without checksums as the manager and client are set up, and closes its connections" do
    client = AWS::S3::Client.new(transfer_config)
    manager = AWS::S3::TransferManager.new(client, part_size: 5 * 1024 * 1024, concurrency: 2)
    open_after = nil
    requests = multipart_requests do
      manager.upload(::IO::Memory.new(Bytes.new(16 * 1024 * 1024)), bucket: "b", key: "k", checksum_algorithm: nil)
      open_after = StubHTTP.open_connections
    end
    requests.count(&.first.==("part")).should eq(4)
    open_after.should eq(0)

    client.allow_unstubbed_calls = false
    expect_raises(AWS::Testing::UnstubbedOperationError) do
      manager.upload(::IO::Memory.new("x"), bucket: "b", key: "k", checksum_algorithm: nil)
    end
  end

  it "sends each supported checksum with its part and lists it in the Complete body" do
    manager = AWS::S3::TransferManager.new(AWS::S3::Client.new(transfer_config))
    %w[CRC32 CRC32C SHA1 SHA256].each do |algorithm|
      captured = stub_multipart_success(1) do
        manager.upload(::IO::Memory.new("hello world"), bucket: "my-bucket", key: "k", checksum_algorithm: algorithm)
      end
      digest = AWS::Core::ChecksumAlgorithm.compute(algorithm, "hello world")
      part = captured.find!(&.resource.includes?("partNumber="))
      part.headers["x-amz-checksum-#{algorithm.downcase}"]?.should eq(digest)
      complete = captured.find! { |r| r.method == "POST" && r.resource.includes?("uploadId=") }
      complete.body.not_nil!.gets_to_end.should contain("<Checksum#{algorithm}>#{digest}</Checksum#{algorithm}>")
    end
  end

  it "forwards content_type and metadata to CreateMultipartUpload" do
    manager = AWS::S3::TransferManager.new(AWS::S3::Client.new(transfer_config))
    captured = stub_multipart_success(1) do
      manager.upload(::IO::Memory.new("x"), bucket: "my-bucket", key: "k", content_type: "image/png", metadata: {"owner" => "me"})
    end
    create = captured.find!(&.resource.includes?("?uploads"))
    create.headers["Content-Type"]?.should eq("image/png")
    create.headers["x-amz-meta-owner"]?.should eq("me")
  end

  it "auto-scales part_size when a seekable IO would exceed S3's 10k-part cap" do
    # The claimed size is 60 GiB: ceil(60 GiB / 10_000) is about 6.1 MiB. The
    # real payload is 6 MiB, two parts at the configured size.
    payload = Bytes.new(6 * 1024 * 1024, 0xAB_u8)
    sized_io = SizedIO.new(::IO::Memory.new(payload), 60_i64 * 1024 * 1024 * 1024)
    client = AWS::S3::Client.new(transfer_config)
    manager = AWS::S3::TransferManager.new(client, part_size: 5 * 1024 * 1024)
    manager.compute_effective_part_size(sized_io).should eq(6_442_451)

    captured = stub_multipart_success(1) do
      manager.upload(sized_io, bucket: "my-bucket", key: "huge.bin")
    end

    part_reqs = captured.select { |r| r.method == "PUT" && r.resource.includes?("partNumber=") }
    part_reqs.size.should eq(1)
    (part_reqs.first.body.try(&.gets_to_end) || "").bytesize.should eq(payload.bytesize)
  end

  it "raises an ArgumentError, and aborts, when a source without a size passes 10,000 parts" do
    # Client stubs rather than StubHTTP: nothing signs or copies the 50 GiB
    # that `EndlessIO` claims to serve.
    AWS::S3::Client.reset_stubs
    AWS::S3::Client.stub_create_multipart_upload { |_input| AWS::S3::CreateMultipartUploadResponse.new(upload_id: "u") }
    AWS::S3::Client.stub_upload_part { |_input| AWS::S3::UploadPartResponse.new(e_tag: "e") }
    AWS::S3::Client.stub_abort_multipart_upload { |_input| AWS::S3::AbortMultipartUploadResponse.new }
    begin
      manager = AWS::S3::TransferManager.new(AWS::S3::Client.new(transfer_config), part_size: 5 * 1024 * 1024)
      expect_raises(ArgumentError, /10,000-part ceiling/) do
        manager.upload(EndlessIO.new, bucket: "b", key: "k", checksum_algorithm: nil)
      end
      AWS::S3::Client.upload_part_calls.size.should eq(10_000)
      AWS::S3::Client.abort_multipart_upload_calls.size.should eq(1)
      AWS::S3::Client.complete_multipart_upload_calls.should be_empty
    ensure
      AWS::S3::Client.reset_stubs
    end
  end

  it "falls back to a single PutObject when the source IO is empty" do
    # Completing with no parts fails (`You must specify at least one part`),
    # so an empty source aborts and sends one empty PutObject instead.
    client = AWS::S3::Client.new(transfer_config)
    body = ::IO::Memory.new # empty
    manager = AWS::S3::TransferManager.new(client)

    captured = [] of ::HTTP::Request
    captured_mutex = Mutex.new
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured_mutex.synchronize { captured << ::HTTP::Request.new(request.method, request.resource, request.headers.dup, StubHTTP.body(request)) }
        case
        when request.resource.includes?("?uploads") && request.method == "POST"
          ::HTTP::Client::Response.new(200, body: CREATE_XML, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        when request.method == "DELETE"
          ::HTTP::Client::Response.new(204)
        when request.method == "PUT" && !request.resource.includes?("partNumber=") && !request.resource.includes?("uploadId=")
          ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"ETag" => "\"empty-etag\""})
        else
          ::HTTP::Client::Response.new(404, body: "")
        end
      end

      etag = manager.upload(body, bucket: "my-bucket", key: "empty.bin", content_type: "image/png", metadata: {"owner" => "me"})
      etag.should eq("\"empty-etag\"")
    end
    put = captured.find!(&.method.==("PUT"))
    put.headers["Content-Type"]?.should eq("image/png")
    put.headers["x-amz-meta-owner"]?.should eq("me")

    # Create, then Abort, then PutObject; never Complete.
    methods_seen = captured.map { |r| {r.method, r.resource} }
    methods_seen.any? { |m, r| m == "POST" && r.includes?("?uploads") }.should be_true
    methods_seen.any? { |m, _| m == "DELETE" }.should be_true
    methods_seen.any? { |m, r| m == "PUT" && !r.includes?("partNumber=") && !r.includes?("uploadId=") }.should be_true
    methods_seen.none? { |m, r| m == "POST" && r.includes?("uploadId=") }.should be_true
  end

  it "rejects unsupported checksum algorithms with a clear ArgumentError" do
    client = AWS::S3::Client.new(transfer_config)
    body = ::IO::Memory.new("anything")
    manager = AWS::S3::TransferManager.new(client)
    # CRC64NVME needs full-object checksums; parts here are composite.
    expect_raises(ArgumentError, /CRC64NVME.*not supported/) do
      manager.upload(body, bucket: "my-bucket", key: "k", checksum_algorithm: "CRC64NVME")
    end
  end
end
