require "openssl/hmac"
require "./errors"

# HMAC-SHA256 that raises when OpenSSL fails, for keys and nonces. The
# standard library's `OpenSSL::HMAC.digest` ignores the failure and
# returns an unfilled buffer.
module AWS::Core::HMACSHA256
  SIZE = 32

  # The 32-byte HMAC-SHA256 of *data* under *key*.
  def self.digest(key : Bytes, data : Bytes) : Bytes
    digest(LibCrypto.evp_sha256, key, data)
  end

  # :nodoc:
  # With the digest algorithm given, so that a spec can make OpenSSL
  # fail.
  def self.digest(algorithm : LibCrypto::EVP_MD, key : Bytes, data : Bytes) : Bytes
    # As large as any digest OpenSSL can write (EVP_MAX_MD_SIZE).
    buffer = Bytes.new(64)
    size = 0_u32
    result = LibCrypto.hmac(algorithm, key, key.size, data, data.size, buffer, pointerof(size))
    raise ::AWS::Error.new("OpenSSL failed to compute an HMAC-SHA256") if result.null? || size != SIZE
    buffer[0, SIZE]
  end
end
