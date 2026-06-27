require "./pipeline"
require "openssl"

# Glacier customizations (Smithy Glacier customizations):
#
#   * Every request carries `X-Amz-Glacier-Version`.
#   * `UploadArchive` / `UploadMultipartPart` carry `X-Amz-Content-Sha256`
#     and `X-Amz-Sha256-Tree-Hash`, computed from the body unless the
#     caller set them.
#
# The AccountId `-` default is applied by codegen, since it goes into the URL.
class AWS::GlacierMiddleware < AWS::Middleware::Base
  # The Glacier model's service `version`.
  GLACIER_API_VERSION = "2012-06-01"

  # Operations whose body is the archive payload.
  UPLOAD_OPS = {"UploadArchive", "UploadMultipartPart"}

  # Tree-hash leaf size, per
  # https://docs.aws.amazon.com/amazonglacier/latest/dev/checksum-calculations.html
  TREE_HASH_CHUNK_SIZE = 1024 * 1024

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> ::HTTP::Client::Response) : ::HTTP::Client::Response
    context.request.headers["X-Amz-Glacier-Version"] ||= GLACIER_API_VERSION
    populate_upload_checksums(context) if UPLOAD_OPS.includes?(context.operation)
    next_call.call(context)
  end

  # Sets whichever of the two hash headers the caller didn't supply. The
  # body must be in memory or seekable, since it is read and rewound;
  # otherwise raises `UnsupportedUploadBodyError`.
  private def populate_upload_checksums(context : AWS::Middleware::Context) : Nil
    headers = context.request.headers
    needs_linear = !headers.has_key?("X-Amz-Content-Sha256")
    needs_tree = !headers.has_key?("X-Amz-Sha256-Tree-Hash")
    return if !needs_linear && !needs_tree
    body = context.request.body
    return if body.nil?

    case body
    when ::String
      data = body.to_slice
      raise ::AWS::Glacier::EmptyArchiveError.new(context.operation) if data.empty?
      headers["X-Amz-Content-Sha256"] = linear_sha256(data) if needs_linear
      headers["X-Amz-Sha256-Tree-Hash"] = tree_hash_bytes(data) if needs_tree
    when ::Bytes
      raise ::AWS::Glacier::EmptyArchiveError.new(context.operation) if body.empty?
      headers["X-Amz-Content-Sha256"] = linear_sha256(body) if needs_linear
      headers["X-Amz-Sha256-Tree-Hash"] = tree_hash_bytes(body) if needs_tree
    when ::IO::Memory
      data = body.to_slice[body.pos..]
      raise ::AWS::Glacier::EmptyArchiveError.new(context.operation) if data.empty?
      headers["X-Amz-Content-Sha256"] = linear_sha256(data) if needs_linear
      headers["X-Amz-Sha256-Tree-Hash"] = tree_hash_bytes(data) if needs_tree
    when ::IO::FileDescriptor, ::AWS::Core::RetryableFileBody
      # Pipes are `IO::FileDescriptor`s too, but `pos` raises on them.
      starting_pos =
        begin
          body.pos
        rescue ::IO::Error
          raise ::AWS::Glacier::UnsupportedUploadBodyError.new(context.operation, body.class.name)
        end
      linear = ::OpenSSL::Digest.new("SHA256")
      tree_leaves = [] of Bytes
      empty = true
      buffer = Bytes.new(TREE_HASH_CHUNK_SIZE)
      loop do
        # Fill a whole leaf: `read` may return short, and only the last
        # leaf may be under 1 MiB.
        filled = 0
        while filled < buffer.size
          n = body.read(buffer[filled, buffer.size - filled])
          break if n == 0
          filled += n
        end
        break if filled == 0
        empty = false
        slice = buffer[0, filled]
        linear.update(slice) if needs_linear
        tree_leaves << ::OpenSSL::Digest.new("SHA256").update(slice).final if needs_tree
      end
      raise ::AWS::Glacier::EmptyArchiveError.new(context.operation) if empty
      headers["X-Amz-Content-Sha256"] = linear.final.hexstring if needs_linear
      headers["X-Amz-Sha256-Tree-Hash"] = combine_tree_leaves(tree_leaves) if needs_tree
      body.pos = starting_pos
    else
      raise ::AWS::Glacier::UnsupportedUploadBodyError.new(context.operation, body.class.name)
    end
  end

  private def linear_sha256(data : Bytes) : String
    ::OpenSSL::Digest.new("SHA256").update(data).final.hexstring
  end

  private def tree_hash_bytes(data : Bytes) : String
    if data.empty?
      return linear_sha256(data)
    end
    leaves = [] of Bytes
    offset = 0
    while offset < data.size
      finish = Math.min(offset + TREE_HASH_CHUNK_SIZE, data.size)
      leaves << ::OpenSSL::Digest.new("SHA256").update(data[offset, finish - offset]).final
      offset = finish
    end
    combine_tree_leaves(leaves)
  end

  # Pairwise SHA-256 up to the root; an odd leaf is promoted unchanged.
  private def combine_tree_leaves(leaves : Array(Bytes)) : String
    raise ArgumentError.new("tree hash requires at least one leaf") if leaves.empty?
    level = leaves
    while level.size > 1
      next_level = [] of Bytes
      level.each_slice(2) do |pair|
        if pair.size == 2
          digest = ::OpenSSL::Digest.new("SHA256")
          digest.update(pair[0])
          digest.update(pair[1])
          next_level << digest.final
        else
          next_level << pair[0]
        end
      end
      level = next_level
    end
    level[0].hexstring
  end
end

# Raised before sending an empty `UploadArchive` / `UploadMultipartPart`
# body, which Glacier rejects with an unhelpful error.
class AWS::Glacier::EmptyArchiveError < ::AWS::Error
  def initialize(operation : String)
    super(
      "Glacier #{operation} requires a body of at least one byte; " \
      "an empty archive is rejected by the service. Supply a body " \
      "with at least one byte, or call the appropriate multipart " \
      "flow if you're streaming."
    )
  end
end

# Raised before sending an upload whose body can't be hashed and rewound
# (pipe, socket, other non-seekable IO) when a hash header is missing.
# Use `IO::Memory`, a File or `AWS::Core::RetryableFileBody`, or set both
# headers yourself.
class AWS::Glacier::UnsupportedUploadBodyError < ::AWS::Error
  def initialize(operation : String, body_class : String)
    super(
      "Glacier #{operation} body is a non-seekable IO (#{body_class}); " \
      "cannot compute the mandatory X-Amz-Content-Sha256 and " \
      "X-Amz-Sha256-Tree-Hash. Buffer into IO::Memory, wrap a File in " \
      "AWS::Core::RetryableFileBody, or set both headers on the request " \
      "before dispatch."
    )
  end
end
