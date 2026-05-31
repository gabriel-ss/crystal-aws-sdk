require "../../s3/client"
require "../../core/checksums/algorithm"

# Raised when a multipart upload fails on a part; wraps the cause.
class AWS::S3::PartUploadError < AWS::Error
  getter part_number : Int32

  def initialize(@part_number : Int32, cause : ::Exception)
    super("S3 multipart upload failed on part #{@part_number}: #{cause.class.name}: #{cause.message}", cause: cause)
  end
end

# Multipart upload of a single `IO`: `CreateMultipartUpload`, concurrent
# `UploadPart`s, `CompleteMultipartUpload`.
#
# ```
# File.open("/tmp/big.bin", "r") do |file|
#   manager = AWS::S3::TransferManager.new(client)
#   manager.upload(file, bucket: "my-bucket", key: "big.bin")
# end
# ```
#
# Each part is buffered in memory, so peak memory is about
# `(concurrency + 1) * part_size` (40 MiB with the defaults). Any failure
# aborts the multipart upload, so no billed parts are left behind.
class AWS::S3::TransferManager
  # S3's minimum part size is 5 MiB (except the last part); 8 MiB is the
  # usual AWS SDK default.
  DEFAULT_PART_SIZE = 8 * 1024 * 1024
  # Parts uploaded in parallel.
  DEFAULT_CONCURRENCY = 4
  # S3's limit on parts per upload. `part_size` is scaled up for sources
  # with a known size; otherwise `pump_parts` raises at part 10,001.
  MAX_S3_PARTS = 10_000

  # Part checksums with COMPOSITE type, which `CompleteMultipartUpload`
  # verifies from the part checksums. CRC64NVME is excluded: it is
  # FULL_OBJECT only, which would need a CRC rolled across parts.
  SUPPORTED_PART_CHECKSUMS = %w[CRC32 CRC32C SHA1 SHA256]

  def initialize(
    @client : AWS::S3::Client,
    @part_size : Int32 = DEFAULT_PART_SIZE,
    @concurrency : Int32 = DEFAULT_CONCURRENCY,
  )
    raise ArgumentError.new("part_size must be at least 5 MiB (S3 minimum)") if @part_size < 5 * 1024 * 1024
    raise ArgumentError.new("concurrency must be >= 1") if @concurrency < 1
  end

  # Uploads `io` (read to EOF) to `s3://<bucket>/<key>` and returns the
  # object's ETag. One fiber reads parts sequentially; `@concurrency`
  # workers upload them.
  #
  # `checksum_algorithm` (default `CRC32C`) must be in
  # `SUPPORTED_PART_CHECKSUMS`, or nil for no checksum; anything else raises
  # `ArgumentError`. With nil the requests go through a separate client, and
  # so separate connections, unless `Config#request_checksum_calculation` is
  # already `WhenRequired`. Only `content_type` and `metadata` are forwarded to
  # `CreateMultipartUpload`; for other fields (ACL, encryption, tagging, ...)
  # drive the multipart API directly.
  def upload(
    io : IO,
    *,
    bucket : String,
    key : String,
    content_type : String? = nil,
    metadata : Hash(String, String)? = nil,
    checksum_algorithm : ::String? = "CRC32C",
  ) : String
    if (algo = checksum_algorithm) && !SUPPORTED_PART_CHECKSUMS.includes?(algo)
      raise ArgumentError.new(
        "checksum_algorithm=#{algo.inspect} is not supported by TransferManager; expected one of #{SUPPORTED_PART_CHECKSUMS} or nil to disable")
    end

    # The client adds a CRC32 of its own to a request that names no algorithm.
    if checksum_algorithm.nil? && @client.config.request_checksum_calculation.when_supported?
      client = AWS::S3::Client.new(@client.config.with(request_checksum_calculation: AWS::Config::ChecksumPolicy::WhenRequired))
      {% if ::AWS::Testing.has_constant?("LOADED") %}
        client.allow_unstubbed_calls = @client.allow_unstubbed_calls
      {% end %}
      begin
        return self.class.new(client, @part_size, @concurrency).upload(
          io, bucket: bucket, key: key, content_type: content_type, metadata: metadata, checksum_algorithm: nil)
      ensure
        client.close
      end
    end

    effective_part_size = compute_effective_part_size(io)

    upload_id = create_upload(bucket, key, content_type, metadata, checksum_algorithm)

    completed_parts = [] of AWS::S3::CompletedPart
    completed_parts_mutex = Mutex.new

    begin
      pump_parts(io, bucket, key, upload_id, completed_parts, completed_parts_mutex, checksum_algorithm, effective_part_size)
      # An empty source produced no parts, and completing with none fails:
      # abort and send a zero-byte `PutObject` instead, as other AWS SDKs do.
      if completed_parts.empty?
        @client.abort_multipart_upload(AWS::S3::AbortMultipartUploadRequest.new(
          bucket: bucket, key: key, upload_id: upload_id,
        ))
        response = @client.put_object(AWS::S3::PutObjectRequest.new(
          bucket: bucket,
          key: key,
          body: ::IO::Memory.new,
          content_length: 0_i64,
          content_type: content_type,
          metadata: metadata,
        ))
        return response.e_tag!
      end
      finalize_upload(bucket, key, upload_id, completed_parts)
    rescue ex
      # Abort even if the upload failed (incomplete uploads are billed), and
      # raise the original error, not the abort's.
      begin
        @client.abort_multipart_upload(AWS::S3::AbortMultipartUploadRequest.new(
          bucket: bucket, key: key, upload_id: upload_id,
        ))
      rescue
      end
      raise ex
    end
  end

  # `@part_size`, scaled up when `io` has a known size that would need more
  # than `MAX_S3_PARTS` parts. Public for specs.
  def compute_effective_part_size(io : IO) : Int32
    return @part_size unless io.responds_to?(:size)
    total = io.size.to_i64
    return @part_size if total <= @part_size.to_i64 * MAX_S3_PARTS
    needed = (total + MAX_S3_PARTS - 1) // MAX_S3_PARTS
    # Overflows past `Int32::MAX * MAX_S3_PARTS` (about 21.47 TB), below S3's
    # 50 TB object limit; larger uploads are unsupported.
    needed.to_i32
  end

  private def create_upload(bucket : String, key : String, content_type : String?, metadata : Hash(String, String)?, checksum_algorithm : ::String?) : String
    # The checksum algorithm must be set at creation; COMPOSITE is implied.
    response = @client.create_multipart_upload(AWS::S3::CreateMultipartUploadRequest.new(
      bucket: bucket,
      key: key,
      content_type: content_type,
      metadata: metadata,
      checksum_algorithm: checksum_algorithm,
    ))
    response.upload_id!
  end

  # A reader fiber sends parts to `@concurrency` workers through `part_chan`;
  # workers append to `completed_parts` under the mutex. Errors go to
  # `error_chan` and are raised after every fiber has finished. Part buffers
  # are recycled through `buffer_pool` (`@concurrency + 1` buffers, so the
  # reader can work one part ahead).
  private def pump_parts(
    io : IO,
    bucket : String,
    key : String,
    upload_id : String,
    completed_parts : Array(AWS::S3::CompletedPart),
    completed_parts_mutex : Mutex,
    checksum_algorithm : ::String?,
    part_size : Int32,
  ) : Nil
    part_chan = Channel({Int32, Bytes, Int32}).new(@concurrency)
    # One slot per possible sender (every worker plus the reader), so no
    # error send can block and hang the join below.
    error_chan = Channel(Exception).new(@concurrency + 1)
    buffer_pool = Channel(Bytes).new(@concurrency + 1)
    (@concurrency + 1).times { buffer_pool.send(Bytes.new(part_size)) }

    worker_dones = (1..@concurrency).map do
      spawn_worker(part_chan, error_chan, buffer_pool, bucket, key, upload_id, completed_parts, completed_parts_mutex, checksum_algorithm)
    end

    # Reader. Closes `part_chan` when done, whether by EOF, error or a closed
    # `part_chan`.
    reader_done = Channel(Nil).new
    spawn do
      part_number = 1
      begin
        loop do
          buf = buffer_pool.receive
          # The buffer goes back to the pool here unless it was handed to a
          # worker.
          buf_owned = true # ameba:disable Lint/UselessAssign
          begin
            byte_count = read_into(io, buf)
            if byte_count == 0
              break
            end
            # Without a known size, `part_size` couldn't be scaled up front.
            if part_number > MAX_S3_PARTS
              raise ArgumentError.new(
                "S3 multipart upload exceeds the 10,000-part ceiling. " \
                "Source IO exposes no `.size`, so part_size couldn't be auto-scaled at upload start. " \
                "Either supply a seekable IO (File / IO::Memory) so the TransferManager can compute " \
                "an effective part_size, or construct the manager with a larger explicit `part_size:` " \
                "(current: #{part_size} bytes)."
              )
            end
            begin
              part_chan.send({part_number, buf, byte_count})
            rescue Channel::ClosedError
              # A worker failed and closed `part_chan`; its error is already
              # queued, so just stop. Rescued around this send only: a
              # `Channel::ClosedError` from the source read must abort.
              break
            end
            buf_owned = false # worker owns it now
            part_number += 1
          ensure
            buffer_pool.send(buf) if buf_owned
          end
        end
      rescue ex
        error_chan.send(ex)
      ensure
        part_chan.close
        reader_done.send(nil)
      end
    end

    # Each worker signals `done` exactly once, in `ensure`.
    worker_dones.each(&.receive)

    # If every worker failed while the reader was blocked on `send`, this
    # close releases it; then wait for it so the IO and buffer are free
    # before raising. Closing twice is a no-op.
    part_chan.close
    reader_done.receive

    # Raise the first queued error, if any.
    select
    when err = error_chan.receive
      raise err
    else
    end
  end

  private def spawn_worker(part_chan, error_chan, buffer_pool, bucket, key, upload_id, completed_parts, completed_parts_mutex, checksum_algorithm : ::String?) : Channel(Nil)
    done = Channel(Nil).new
    spawn do
      loop do
        tuple = part_chan.receive?
        break if tuple.nil?
        part_number, buf, byte_count = tuple
        begin
          # Returning `buf` to the pool in `ensure` relies on
          # `upload_one_part` being synchronous: the body is fully sent
          # before it returns. An asynchronous upload would let the reader
          # overwrite a buffer still in flight.
          begin
            data = buf[0, byte_count]
            # The part's digest goes in `x-amz-checksum-<algo>`; S3 rejects
            # a corrupted part.
            digest = checksum_algorithm ? AWS::Core::ChecksumAlgorithm.compute(checksum_algorithm, data) : nil
            etag = upload_one_part(bucket, key, upload_id, part_number, data, checksum_algorithm, digest)
            completed_parts_mutex.synchronize do
              completed_parts << build_completed_part(part_number, etag, checksum_algorithm, digest)
            end
          rescue ex
            raise AWS::S3::PartUploadError.new(part_number, cause: ex)
          end
        ensure
          # The whole buffer, not the slice.
          buffer_pool.send(buf)
        end
      end
    rescue ex
      error_chan.send(ex)
      # Close `part_chan` so the reader and the other workers stop instead
      # of uploading parts that will be discarded.
      part_chan.close rescue nil
    ensure
      done.send(nil)

      # `rescue` runs before `ensure`, so the error is queued before `done`
      # is signalled; the orchestrator checks `error_chan` only after every
      # `done`.
    end
    done
  end

  private def upload_one_part(bucket : String, key : String, upload_id : String, part_number : Int32, data : Bytes, checksum_algorithm : ::String?, digest : ::String?) : String
    request = AWS::S3::UploadPartRequest.new(
      bucket: bucket,
      key: key,
      upload_id: upload_id,
      part_number: part_number,
      body: ::IO::Memory.new(data),
      content_length: data.size.to_i64,
      checksum_algorithm: checksum_algorithm,
    )
    assign_checksum(request, checksum_algorithm, digest) if digest
    response = @client.upload_part(request)
    response.e_tag!
  end

  # Sets the request's `checksum_<algo>` field.
  private def assign_checksum(request : AWS::S3::UploadPartRequest, algorithm : ::String?, digest : ::String?) : Nil
    return if digest.nil?
    case algorithm
    when "CRC32"  then request.checksum_crc32 = digest
    when "CRC32C" then request.checksum_crc32_c = digest
    when "SHA1"   then request.checksum_sha1 = digest
    when "SHA256" then request.checksum_sha256 = digest
    end
  end

  private def build_completed_part(part_number : Int32, etag : ::String, algorithm : ::String?, digest : ::String?) : AWS::S3::CompletedPart
    part = AWS::S3::CompletedPart.new(part_number: part_number, e_tag: etag)
    return part if digest.nil?
    case algorithm
    when "CRC32"  then part.checksum_crc32 = digest
    when "CRC32C" then part.checksum_crc32_c = digest
    when "SHA1"   then part.checksum_sha1 = digest
    when "SHA256" then part.checksum_sha256 = digest
    end
    part
  end

  # Fills `buf` from `io` as far as it can; returns the byte count (0 at
  # EOF). Only the last part may be short.
  private def read_into(io : IO, buf : Bytes) : Int32
    total = 0
    while total < buf.size
      n = io.read(buf + total)
      break if n == 0
      total += n
    end
    total
  end

  private def finalize_upload(bucket : String, key : String, upload_id : String, completed_parts : Array(AWS::S3::CompletedPart)) : String
    # Parts must be listed in ascending part-number order; workers finish
    # in any order.
    completed_parts.sort_by!(&.part_number!)

    response = @client.complete_multipart_upload(AWS::S3::CompleteMultipartUploadRequest.new(
      bucket: bucket,
      key: key,
      upload_id: upload_id,
      multipart_upload: AWS::S3::CompletedMultipartUpload.new(parts: completed_parts),
    ))
    response.e_tag!
  end
end
