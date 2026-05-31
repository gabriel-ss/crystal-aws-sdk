require "digest/sha256"
require "digest/sha1"
require "digest/crc32"
require "base64"
require "./crc32c"
require "./crc64nvme"
require "../errors"

# Checksum algorithm dispatch: maps an AWS algorithm name to a `Digest`
# instance and its `x-amz-checksum-<algo>` header name.
module AWS::Core::ChecksumAlgorithm
  # AWS SDK convention: fast CRCs first, then cryptographic hashes.
  #
  # The XXHASH family (modeled in `@httpChecksum.responseAlgorithms`) is not
  # implemented; codegen filters it out of `RESPONSE_CHECKSUMS_*` via
  # `SUPPORTED_ALGORITHMS`, so a response whose only checksum is an XXHASH
  # variant goes unvalidated.
  PREFERENCE_ORDER = %w[CRC64NVME CRC32C CRC32 SHA1 SHA256 SHA512 MD5]

  def self.header_name(algorithm : String) : String
    "x-amz-checksum-#{algorithm.downcase}"
  end

  # Base64 digest of `data`. Raises `UnsupportedChecksumAlgorithmError` on
  # an unknown algorithm.
  def self.compute(algorithm : String, data : String | Bytes) : String
    digest = digest_for(algorithm)
    digest.update(data)
    Base64.strict_encode(digest.final)
  end

  # Length of the base64 digest for `algorithm`, known before hashing: the
  # trailing-checksum form's `Content-Length` includes the trailer line.
  def self.base64_digest_size(algorithm : String) : Int32
    ((digest_for(algorithm).digest_size + 2) // 3) * 4
  end

  def self.digest_for(algorithm : String) : ::Digest
    case algorithm.upcase
    when "CRC64NVME" then AWS::Core::CRC64NVME.new
    when "CRC32C"    then AWS::Core::CRC32C.new
    when "CRC32"     then ::Digest::CRC32.new
    when "SHA256"    then ::Digest::SHA256.new
    when "SHA1"      then ::Digest::SHA1.new
    when "SHA512"    then ::Digest::SHA512.new
    when "MD5"       then ::Digest::MD5.new
    else                  raise ::AWS::UnsupportedChecksumAlgorithmError.new(algorithm)
    end
  end

  # Algorithms codegen keeps in an operation's `RESPONSE_CHECKSUMS_<OP>`.
  SUPPORTED_ALGORITHMS = PREFERENCE_ORDER.to_set

  # The first algorithm in PREFERENCE_ORDER that is in `allowed` and has a
  # response header, as `{algorithm, header_value}`; nil if none. Composite
  # (multipart) checksums like `AAAA-2` hash part hashes rather than the body,
  # so they are skipped, as other AWS SDKs do.
  def self.select_from_response(
    headers : ::HTTP::Headers,
    allowed : Array(String),
  ) : Tuple(String, String)?
    PREFERENCE_ORDER.each do |algorithm|
      next unless allowed.includes?(algorithm)
      value = headers[header_name(algorithm)]?
      next if value.nil? || value.empty?
      next if composite_checksum?(value)
      return {algorithm, value}
    end
    nil
  end

  # `<base64>-<part-count>`: a multipart-composite checksum.
  private def self.composite_checksum?(value : String) : Bool
    dash = value.rindex('-')
    return false if dash.nil?
    suffix = value[(dash + 1)..]
    return false if suffix.empty?
    suffix.each_char.all?(&.ascii_number?)
  end

  # Raises `AWS::ChecksumMismatchError` unless `data` hashes to `expected_base64`.
  def self.validate!(algorithm : String, expected_base64 : String, data : String | Bytes) : Nil
    computed = compute(algorithm, data)
    return if computed == expected_base64
    raise AWS::ChecksumMismatchError.new(
      algorithm: algorithm,
      expected: expected_base64,
      computed: computed,
    )
  end
end
