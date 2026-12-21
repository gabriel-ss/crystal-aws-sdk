require "./hmac_sha256"
require "./sigv4_signer"
require "./p256"
require "./config"

module AWS::Core
  # Signature Version 4a: SigV4's canonical request signed with an ECDSA
  # P-256 key derived from the secret access key, scoped to a region set
  # (`X-Amz-Region-Set`) rather than one region. Used by S3 Multi-Region
  # Access Points, EventBridge global endpoints and CloudFront
  # KeyValueStore.
  #
  # Differences from `SigV4Signer`: the algorithm, a credential scope
  # without a region, the region set as a signed header (a query parameter
  # when presigning), and a hex DER ECDSA signature over SHA-256 of the
  # string to sign. `region` arguments carry the region set: names joined
  # with commas, or `*`.
  class SigV4aSigner < SigV4Signer
    ALGORITHM_V4A = "AWS4-ECDSA-P256-SHA256"

    def initialize(service : String, region_set : String, credentials_provider : Auth::CredentialProvider)
      super(service, region_set, credentials_provider)
    end

    protected def algorithm : String
      ALGORITHM_V4A
    end

    # The region set to sign for: the config's `sigv4a_signing_region_set`,
    # then the endpoint's `signingRegionSet` (`endpoint_set`, comma-joined),
    # then the config's region (as Go's SDK; botocore signs for `*`).
    def self.region_set(config : ::AWS::Config, endpoint_set : String?) : String
      config.sigv4a_signing_region_set.try(&.join(',')) || endpoint_set || config.region
    end

    def sign(
      request : ::HTTP::Request,
      at : ::Time = ::Time.utc + clock_skew,
      *,
      service : String? = nil,
      region : String? = nil,
      credentials : Auth::Credentials? = nil,
      session_token_header : String? = nil,
    ) : Nil
      request.headers["X-Amz-Region-Set"] = region || @region
      super
    end

    protected def presign_extra_params(region : String) : Array({String, String})
      [{"X-Amz-Region-Set", region}]
    end

    # Derives the key each time: that is one HMAC, a small fraction of
    # the cost of signing, and leaves no key material behind to expire.
    def signature(string_to_sign : String, at : ::Time, credentials : Auth::Credentials, *, service : String = @service, region : String = @region) : String
      SigV4aSigner.derive_private_key(credentials.access_key_id, credentials.secret_access_key).sign(string_to_sign.to_slice).to_der.hexstring
    end

    private def credential_scope(at : ::Time, *, service : String = @service, region : String = @region) : String
      "#{format_date(at)}/#{service}/aws4_request"
    end

    # The P-256 private key for a credential pair: NIST SP 800-108
    # counter-mode KDF with HMAC-SHA256 (FIPS 186-4 B.4.2 candidate method),
    # as Go's SDK and aws-c-auth do. A candidate must be below n - 2; the
    # scalar is candidate + 1. Constant-time in the candidate, except for
    # whether it was accepted.
    def self.derive_private_key(access_key_id : String, secret_access_key : String) : P256::PrivateKey
      input_key = "AWS4A#{secret_access_key}"
      limit, _ = P256.sub(P256::SCALAR.m, P256.limbs(2_u64))
      (1..255).each do |counter|
        fixed_input = IO::Memory.new
        fixed_input.write_bytes(1_u32, IO::ByteFormat::BigEndian) # KDF iteration
        fixed_input << ALGORITHM_V4A                              # label
        fixed_input.write_byte(0_u8)
        fixed_input << access_key_id # context: access key and counter
        fixed_input.write_byte(counter.to_u8)
        fixed_input.write_bytes(256_u32, IO::ByteFormat::BigEndian) # output length, bits
        candidate = P256.limbs(HMACSHA256.digest(input_key.to_slice, fixed_input.to_slice))
        # `candidate - (n - 2)` borrows when the candidate is below n - 2.
        _, below_limit = P256.sub(candidate, limit)
        next if below_limit == 0
        scalar, _ = P256.add(candidate, P256.limbs(1_u64))
        return P256::PrivateKey.new(scalar)
      end
      raise ::AWS::Error.new("SigV4a: no valid key candidate in 255 attempts (unreachable for real credentials)")
    end
  end
end
