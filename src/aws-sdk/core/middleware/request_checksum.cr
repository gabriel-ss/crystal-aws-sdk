require "./pipeline"
require "./content_length"
require "../checksums/algorithm"
require "../clients/trailer_request"
require "../retryable_file_body"

# Request checksums for `aws.protocols#httpChecksum` operations: sets
# `x-amz-checksum-<algo>` and `x-amz-sdk-checksum-algorithm`, or a trailer.
#
# * Inline header: String, Bytes and `IO::Memory` bodies, and seekable IO
#   over HTTP, are hashed up front.
# * Trailing checksum: non-seekable IO, and seekable IO over HTTPS (one
#   read instead of two). The headers and context flags are set here; the
#   terminal in `PooledClient` builds a fresh `RequestHashingIO` and
#   `TrailerRequest` per attempt, so `context.request.body` stays the
#   original body for `RetryMiddleware` to rewind.
#
# Runs after `CompressionMiddleware` (hash the bytes sent), before
# `ContentLengthMiddleware` (which keeps the encoded length set here) and
# outside `RetryMiddleware`.
class AWS::RequestChecksumMiddleware < AWS::Middleware::Base
  # Used when the caller picked no algorithm, as in the other AWS SDKs.
  DEFAULT_ALGORITHM = "CRC32"

  REWIND_HASH_BLOCK_SIZE = 64 * 1024

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    trait_required = context.traits.request_checksum_required?
    user_choice = context.traits.request_checksum_algorithm
    return next_call.call(context) unless trait_required || user_choice || context.traits.request_checksum_algorithm_modeled?

    algorithm = resolve_algorithm(context.config, user_choice, trait_required)
    return next_call.call(context) if algorithm.nil?
    # A caller-supplied checksum header of any algorithm is sent as is, with
    # no second checksum alongside it.
    if caller_supplied_checksum?(context.request.headers)
      return next_call.call(context)
    end
    header_name = ::AWS::Core::ChecksumAlgorithm.header_name(algorithm)

    body = context.request.body
    digest = compute_inline_digest(body, algorithm, context.endpoint.scheme)
    if digest
      context.request.headers[header_name] = digest
      context.request.headers["x-amz-sdk-checksum-algorithm"] = algorithm
      return next_call.call(context)
    end

    # Trailers are refused over plain HTTP, as in Go: neither body nor
    # trailer is covered by the signature, so only TLS protects them.
    if context.endpoint.scheme != "https"
      raise ::AWS::TrailerChecksumNotSupportedError.new(context.endpoint.to_s)
    end
    enable_trailer_mode(context, algorithm, header_name)
    next_call.call(context)
  end

  private def caller_supplied_checksum?(headers : ::HTTP::Headers) : Bool
    # Header names keep the caller's casing.
    headers.each do |name, _|
      return true if name.downcase.starts_with?("x-amz-checksum-")
    end
    false
  end

  # The caller's choice, else CRC32 when the trait requires a checksum or
  # `Config#request_checksum_calculation` is `when_supported`, else nil.
  private def resolve_algorithm(config : AWS::Config, user_choice : String?, trait_required : Bool) : String?
    return user_choice.upcase if user_choice
    return DEFAULT_ALGORITHM if trait_required
    return DEFAULT_ALGORITHM if config.request_checksum_calculation == ::AWS::Config::ChecksumPolicy::WhenSupported
    nil
  end

  # Base64 digest, or nil to use a trailer: for non-seekable IO, and for any
  # IO over HTTPS (saves a second read), as Go's SDK does. Over HTTP an IO
  # is hashed and rewound so the signature covers the body.
  private def compute_inline_digest(body, algorithm : String, scheme : String?) : String?
    case body
    when Nil
      ::AWS::Core::ChecksumAlgorithm.compute(algorithm, "")
    when String
      ::AWS::Core::ChecksumAlgorithm.compute(algorithm, body)
    when Bytes
      ::AWS::Core::ChecksumAlgorithm.compute(algorithm, body)
    when ::IO::Memory
      # Leaves `pos` alone, so the bytes sent are the bytes hashed.
      ::AWS::Core::ChecksumAlgorithm.compute(algorithm, body.to_slice[body.pos..])
    when ::IO::FileDescriptor
      # Pipes raise on `pos`; `hash_and_rewind` then returns nil.
      return if scheme == "https"
      hash_and_rewind(body, algorithm)
    when ::AWS::Core::RetryableFileBody
      return if scheme == "https"
      hash_and_rewind(body, algorithm)
    when ::IO
      return if scheme == "https"
      hash_and_rewind(body, algorithm)
    end
  end

  private def hash_and_rewind(body : ::IO, algorithm : String) : String?
    starting_pos = begin
      body.pos
    rescue ::IO::Error
      return
    end
    digest = ::AWS::Core::ChecksumAlgorithm.digest_for(algorithm)
    buffer = Bytes.new(REWIND_HASH_BLOCK_SIZE)
    loop do
      n = body.read(buffer)
      break if n == 0
      digest.update(buffer[0, n])
    end
    body.pos = starting_pos
    ::Base64.strict_encode(digest.final)
  end

  # Sets the trailer headers and context flags; the body is left untouched.
  private def enable_trailer_mode(context : AWS::Middleware::Context, algorithm : String, trailer_header_name : String) : Nil
    headers = context.request.headers
    # Both `X-Amz-Decoded-Content-Length` and the encoded `Content-Length`
    # need the body size; without it the request can't be framed (Go
    # refuses likewise). Unbounded streams need multipart.
    decoded_content_length = derive_decoded_content_length(headers, context.request.body)
    if decoded_content_length.nil?
      raise ::AWS::TrailerChecksumLengthRequiredError.new(
        context.operation, context.request.body.class.name
      )
    end

    # `Content-Encoding: aws-chunked` with a fixed `Content-Length` for the
    # framed body, as Go and Rust send it. Not `Transfer-Encoding: chunked`:
    # the server strips that hop-by-hop coding and S3 then sees the payload
    # without framing or trailer. `aws-chunked` is appended so a caller's
    # `gzip` coding is kept.
    headers["Content-Encoding"] = append_aws_chunked(headers["Content-Encoding"]?)
    headers["x-amz-trailer"] = trailer_header_name
    headers["x-amz-sdk-checksum-algorithm"] = algorithm
    headers["X-Amz-Decoded-Content-Length"] = decoded_content_length.to_s
    # Signed; `TrailerRequest#to_io` writes exactly this many bytes.
    headers["Content-Length"] = ::AWS::Core::TrailerRequest.encoded_length(
      decoded_content_length, trailer_header_name, algorithm
    ).to_s

    context.trailing_checksum_mode = true
    context.trailing_checksum_algorithm = algorithm
  end

  # A numeric caller-set `Content-Length`, else the IO's size per
  # `ContentLengthMiddleware.size_of`, else nil.
  private def derive_decoded_content_length(headers : ::HTTP::Headers, body) : ::Int64?
    if explicit = headers["Content-Length"]?.try(&.to_i64?)
      return explicit
    end
    return unless body.is_a?(::IO)
    AWS::ContentLengthMiddleware.size_of(body)
  end

  # `aws-chunked` is the last (outermost) coding, per RFC 9110 §8.4.
  private def append_aws_chunked(existing : ::String?) : ::String
    return "aws-chunked" if existing.nil? || existing.empty?
    return existing if existing.split(',').map(&.strip.downcase).includes?("aws-chunked")
    "#{existing},aws-chunked"
  end
end
