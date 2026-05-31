require "socket"

module AWS::Auth
  class ECSCredentials
    include CredentialProviderWithRefresh

    class CredentialResponse
      include ::JSON::Serializable

      @[::JSON::Field(key: "AccessKeyId")]
      getter access_key_id : String
      @[::JSON::Field(key: "Expiration")]
      getter expiration : Time?
      # `RoleArn` and `Token` are optional: static responses omit the token,
      # and non-ECS credential servers omit the role ARN.
      @[::JSON::Field(key: "RoleArn")]
      getter role_arn : String? = nil
      @[::JSON::Field(key: "SecretAccessKey")]
      getter secret_access_key : String
      @[::JSON::Field(key: "Token")]
      getter token : String? = nil
      @[::JSON::Field(key: "AccountId")]
      getter account_id : String? = nil
    end

    # Serves expired credentials for up to this long while the endpoint is failing.
    STATIC_STABILITY_WINDOW = 15.minutes

    def static_stability_window : Time::Span?
      STATIC_STABILITY_WINDOW
    end

    DEFAULT_LINK_LOCAL_HOST = "169.254.170.2"

    # Plain-http hosts allowed in `AWS_CONTAINER_CREDENTIALS_FULL_URI`, besides
    # loopback: the ECS task and EKS Pod Identity endpoints, without brackets.
    # https://aws.amazon.com/blogs/security/announcing-the-amazon-ecs-credential-provider-security-update/
    # https://docs.aws.amazon.com/eks/latest/userguide/pod-id-agent-setup.html
    private ECS_LINK_LOCAL_HOSTS = {"169.254.170.2", "169.254.170.23", "fd00:ec2::23"}

    private ECS_CONNECT_TIMEOUT = 1.seconds
    private ECS_READ_TIMEOUT    = 5.seconds

    def self.resolve(*, ca_bundle : String? = nil) : CredentialProvider?
      # Empty values count as unset.
      return unless {"AWS_CONTAINER_CREDENTIALS_RELATIVE_URI", "AWS_CONTAINER_CREDENTIALS_FULL_URI"}.any? { |env| ENV[env]?.presence }
      new(ca_bundle: ca_bundle)
    end

    # `ca_bundle` (`Config::HTTP#ca_bundle`) verifies an https
    # `AWS_CONTAINER_CREDENTIALS_FULL_URI`; the http endpoints ignore
    # it.
    def initialize(*, @ca_bundle : String? = nil)
      relative_path = ENV["AWS_CONTAINER_CREDENTIALS_RELATIVE_URI"]?.presence
      full_path = ENV["AWS_CONTAINER_CREDENTIALS_FULL_URI"]?.presence

      @credentials_uri = if !relative_path.nil?
                           unless relative_path.starts_with?('/')
                             raise ECSCredentialsConfigurationError.new(
                               "AWS_CONTAINER_CREDENTIALS_RELATIVE_URI=#{relative_path.inspect}: must begin with `/`"
                             )
                           end
                           URI.new("http", DEFAULT_LINK_LOCAL_HOST, 80, relative_path)
                         else
                           raise ECSCredentialsConfigurationError.new if full_path.nil?
                           parsed = URI.parse(full_path)
                           validate_full_uri!(parsed, full_path)
                           parsed
                         end
    end

    # Allows https to any host; plain http only to loopback, the link-local
    # endpoints, or names resolving only to loopback.
    private def validate_full_uri!(uri : URI, raw : String) : Nil
      scheme = uri.scheme.try(&.downcase)
      host = uri.host
      if host.nil?
        raise ECSCredentialsFullURIInvalidError.new(raw, "no host")
      end
      return if scheme == "https"
      if scheme == "http"
        # `uri.host` keeps IPv6 brackets.
        stripped_host = host.starts_with?('[') && host.ends_with?(']') ? host[1..-2] : host
        return if ECS_LINK_LOCAL_HOSTS.includes?(stripped_host)
        return if loopback?(host)
        return if hostname_resolves_to_loopback_only?(stripped_host)
        raise ECSCredentialsFullURIInvalidError.new(
          raw,
          "host #{host.inspect} is not loopback / link-local / HTTPS / DNS-resolvable to loopback — " \
          "permitted hosts are 127.0.0.0/8 + ::1, " \
          "169.254.170.2 (ECS task), 169.254.170.23 (EKS Pod Identity), " \
          "names that resolve only to loopback (e.g. `localhost`), " \
          "or any host accessed via https://"
        )
      end
      raise ECSCredentialsFullURIInvalidError.new(raw, "unsupported scheme #{scheme.inspect}")
    end

    # `127.0.0.0/8` (RFC 1122 §3.2.1.3) or `::1`.
    private def loopback?(host : String) : Bool
      stripped = host.starts_with?('[') && host.ends_with?(']') ? host[1..-2] : host
      return true if stripped == "::1"
      # `valid_v4?` keeps hostnames like `127.example.com` out.
      ::Socket::IPAddress.valid_v4?(stripped) && stripped.starts_with?("127.")
    end

    # True for a hostname (e.g. `localhost`) that resolves to loopback
    # addresses only, as Go's `isLoopbackHost`. False for IP literals and on
    # resolution failure.
    private def hostname_resolves_to_loopback_only?(host : String) : Bool
      return false if ::Socket::IPAddress.valid_v4?(host) || ::Socket::IPAddress.valid_v6?(host)
      return false if host.empty?
      addrs = ::Socket::Addrinfo.resolve(host, 0, type: ::Socket::Type::STREAM)
      !addrs.empty? && addrs.all?(&.ip_address.loopback?)
    rescue ::Socket::Addrinfo::Error
      false
    end

    def refresh
      # The token is re-read per attempt in case its file was rotated.
      response = AWS::Auth.with_retry do
        token = fetch_token
        headers = token.nil? ? nil : HTTP::Headers{"Authorization" => token}
        fetch_credentials(headers)
      end
      unless response.success?
        raise CredentialMetadataFetchError.new("ECS", response.status_code, response.body)
      end
      # The body is left out of the error: it may contain the secret key.
      parsed = begin
        CredentialResponse.from_json(response.body)
      rescue ex : ::JSON::SerializableError | ::JSON::ParseException
        raise CredentialMetadataFetchError.new(
          "ECS",
          response.status_code,
          "credentials body failed to parse (#{ex.class.name}: #{ex.message})"
        )
      end
      @credentials = Credentials.new(
        access_key_id: parsed.access_key_id,
        secret_access_key: parsed.secret_access_key,
        session_token: parsed.token,
        expiration: parsed.expiration,
        account_id: parsed.account_id,
      )
    end

    # An in-flight read is bounded by `ECS_READ_TIMEOUT`, not by the caller's
    # cancellation.
    private def fetch_credentials(headers : HTTP::Headers?) : HTTP::Client::Response
      AWS::Auth.with_aws_http_client(
        @credentials_uri,
        connect_timeout: ECS_CONNECT_TIMEOUT,
        read_timeout: ECS_READ_TIMEOUT,
        ca_bundle: @ca_bundle,
      ) do |client|
        client.get(@credentials_uri.request_target, headers)
      end
    end

    def fetch_token
      # Empty values count as unset.
      if path = ENV["AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE"]?.presence
        return reject_crlf(File.read(path).strip)
      end
      ENV["AWS_CONTAINER_AUTHORIZATION_TOKEN"]?.presence.try { |t| reject_crlf(t) }
    end

    # CR/LF in the token would inject headers into the request.
    private def reject_crlf(token : String) : String
      if token.includes?('\r') || token.includes?('\n')
        raise ECSCredentialsConfigurationError.new(
          "ECS authorization token contains CR/LF — refusing to forward (HTTP header injection)"
        )
      end
      token
    end
  end
end
