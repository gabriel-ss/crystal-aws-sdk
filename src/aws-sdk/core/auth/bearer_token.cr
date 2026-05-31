module AWS::Auth
  # A bearer token per RFC 6750. `expiration` is set for SSO-issued tokens,
  # nil for static ones. Log only `#redacted_value`, never `value`.
  struct BearerToken
    getter value : String
    getter expiration : Time?

    def initialize(@value : String, @expiration : Time? = nil)
      raise ::AWS::Error.new("bearer token value cannot be empty") if @value.empty?
    end

    # First four characters plus an ellipsis; a fixed marker for tokens
    # under 8 characters, where four characters would leak most of it.
    def redacted_value : String
      @value.size < 8 ? "[REDACTED]" : "#{@value[0, 4]}…"
    end

    # Redacts the token.
    def inspect(io : ::IO) : Nil
      io << "AWS::Auth::BearerToken(value: " << redacted_value
      io << ", expiration: " << (@expiration.try(&.to_s) || "nil") << ")"
    end

    def to_s(io : ::IO) : Nil
      inspect(io)
    end
  end

  # Counterpart of `CredentialProvider` for bearer tokens.
  module BearerTokenProvider
    abstract def token : BearerToken
  end

  # Fixed bearer token that never rotates.
  class StaticBearerToken
    include BearerTokenProvider

    def initialize(@token : BearerToken)
    end

    def initialize(value : String, expiration : Time? = nil)
      @token = BearerToken.new(value, expiration)
    end

    getter token : BearerToken
  end

  # Reads `AWS_BEARER_TOKEN_<SIGNING_NAME>`: the service's SigV4 signing name,
  # upper-cased, non-alphanumerics replaced by `_`. Keyed on the signing name,
  # not the SDK ID, as Go and JS do, so bedrock and bedrock-runtime share
  # `AWS_BEARER_TOKEN_BEDROCK`. `.resolve` returns nil when unset.
  class EnvBearerToken
    include BearerTokenProvider

    def self.resolve(signing_name : String) : BearerTokenProvider?
      raw = ENV[env_var_name(signing_name)]?.presence
      return if raw.nil?
      new(BearerToken.new(raw))
    end

    def self.env_var_name(signing_name : String) : String
      normalized = signing_name.upcase.gsub(/[^A-Z0-9]/, "_")
      "AWS_BEARER_TOKEN_#{normalized}"
    end

    def initialize(@token : BearerToken)
    end

    getter token : BearerToken
  end
end
