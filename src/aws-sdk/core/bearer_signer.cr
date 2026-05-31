require "./auth/bearer_token"
require "./errors"

module AWS::Core
  # Signs a request with `Authorization: Bearer <token>` (RFC 6750).
  # Refuses plaintext HTTP: a bearer token is a session-equivalent
  # credential (the same guard Go, Java and Rust apply).
  class BearerSigner
    @provider : ::AWS::Auth::BearerTokenProvider

    def initialize(@provider : ::AWS::Auth::BearerTokenProvider)
    end

    def sign(request : ::HTTP::Request, endpoint : ::URI) : Nil
      scheme = endpoint.scheme.try(&.downcase)
      unless scheme == "https"
        raise ::AWS::Error.new(
          "bearer authentication requires https; refusing to sign #{request.method} against #{endpoint} — a bearer token on the wire under http:// is session-equivalent credential exposure"
        )
      end
      # Not signed, but the request framer requires it.
      request.headers["Host"] ||= ::AWS::Core::SigV4Signer.canonical_host(endpoint)
      request.headers["Authorization"] = "Bearer #{@provider.token.value}"
    end
  end
end
