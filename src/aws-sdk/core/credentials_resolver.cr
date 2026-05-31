require "./auth"
require "./region_resolver"

module AWS::CredentialsResolver
  extend self

  # Every factory returns an `Auth::CredentialProvider` (pass it to
  # `Config#credentials_provider`); the name says where the credentials
  # come from.

  # The default chain; the first provider that resolves wins:
  #
  #   env vars                → `EnvCredentials`
  #   web-identity env vars   → `WebIdentityCredentials`
  #   profile (incl. SSO)     → see `wrap_shared`
  #   ECS container metadata  → `ECSCredentials`
  #   EC2 instance metadata   → `EC2Credentials`
  #
  # When nothing resolves it returns an `UnresolvedCredentials` marker
  # that raises `CredentialsNotFoundError` on first use, so unsigned and
  # bearer-only clients can still be built. Misconfiguration (a selected
  # profile that doesn't exist, a malformed profile, a `source_profile`
  # cycle) raises here.
  #
  # An explicit `profile:` argument skips the env-driven providers, as
  # boto3 and Go do; a profile chosen through `AWS_PROFILE` does not, so
  # env keys still beat it.
  def default_chain(profile : String? = nil, *, before_refresh : Proc(Auth::AssumeRoleCredentials, Nil)? = nil) : Auth::CredentialProvider
    explicit_profile = !profile.nil? && !profile.empty?
    # Empty values count as unset.
    env_selected_profile = ENV["AWS_PROFILE"]?.presence || ENV["AWS_DEFAULT_PROFILE"]?.presence
    resolved_profile = profile.presence || env_selected_profile || "default"
    # A selected profile (argument or env) that is missing or can't sign
    # raises instead of falling through to the host's ECS/EC2 identity,
    # as Go does. Only the implicit "default" falls through.
    profile_was_selected = explicit_profile || !env_selected_profile.nil?

    # `WebIdentityCredentials.resolve` is env-driven too: on an IRSA pod,
    # `default_chain(profile: "prod")` must not assume the pod's role.
    # Matches Go's `resolveCredentialChain`.
    unless explicit_profile
      if env = Auth::EnvCredentials.resolve
        return env
      end

      if web_identity = Auth::WebIdentityCredentials.resolve
        return web_identity
      end
    end

    shared_data = Auth::SharedCredentials.load_profile(resolved_profile)
    if shared_data.nil?
      raise Auth::ProfileNotFoundError.new(resolved_profile) if profile_was_selected
    elsif credentials_profile?(shared_data, resolved_profile)
      return wrap_shared(shared_data, resolved_profile, before_refresh: before_refresh, ca_bundle: Auth.resolve_ca_bundle(shared_data))
    elsif profile_was_selected && bearer_only_profile_shape?(shared_data)
      # A selected bearer-only profile stops here; only the implicit
      # default walks past it to ECS / IMDS.
      return Auth::BearerOnlyProfileCredentials.new(resolved_profile)
    end

    # Failures of providers that were configured but couldn't produce
    # credentials (e.g. IMDS answering 500), replayed in the final error.
    metadata_failures = [] of ::Exception

    if ecs = Auth::ECSCredentials.resolve(ca_bundle: Auth.resolve_ca_bundle(shared_data))
      return ecs
    end

    if ec2 = Auth::EC2Credentials.resolve(metadata_failures, resolved_profile)
      return ec2
    end

    # Nothing resolved. If the implicit default profile is bearer-only and
    # no metadata provider failed, that profile is the best explanation.
    if shared_data && metadata_failures.empty? && bearer_only_profile_shape?(shared_data)
      return Auth::BearerOnlyProfileCredentials.new(resolved_profile)
    end

    Auth::UnresolvedCredentials.new(metadata_failures)
  end

  # An `sso_session` with neither `sso_account_id` nor `sso_role_name`:
  # a bearer session with no role, which can never yield SigV4
  # credentials. `credentials_profile?`, `default_chain` and `wrap_shared`
  # must agree on this shape.
  private def bearer_only_profile_shape?(data : Hash(String, String)) : Bool
    data.has_key?("sso_session") &&
      !data.has_key?("sso_account_id") && !data.has_key?("sso_role_name")
  end

  # Inline static credentials. Not part of `default_chain`.
  def static(
    access_key : String,
    secret_key : String,
    session_token : String? = nil,
  ) : Auth::CredentialProvider
    Auth::StaticCredentials.new(access_key, secret_key, session_token)
  end

  # Credentials from the named profile. Raises `ProfileNotFoundError` if
  # it's missing, and applies the same shape validation as
  # `default_chain` (`MalformedProfileError` etc.).
  def profile(name : String, *, before_refresh : Proc(Auth::AssumeRoleCredentials, Nil)? = nil) : Auth::CredentialProvider
    data = Auth::SharedCredentials.load_profile(name) || raise Auth::ProfileNotFoundError.new(name)
    credentials_profile?(data, name)
    wrap_shared(data, name, before_refresh: before_refresh, ca_bundle: Auth.resolve_ca_bundle(data))
  end

  # At most one of these may appear in a profile, as Go's
  # `validateCredentialType` enforces. Static keys and `sso_*` are
  # outside the set: merged profiles written by two tools (e.g.
  # `credential_process` + `sso_session`) are accepted, as in other SDKs.
  ROLE_SOURCE_KEYS = %w[source_profile credential_source credential_process web_identity_token_file]

  # Every credential-source key present, for `MultiSourceProfileError`.
  private def detect_profile_sources(data : Hash(String, String)) : Array(String)
    keys = [] of String
    keys << "aws_access_key_id" if data.has_key?("aws_access_key_id")
    ROLE_SOURCE_KEYS.each { |key| keys << key if data.has_key?(key) }
    ["sso_session", "sso_account_id", "sso_start_url"].each { |key| keys << key if data.has_key?(key) }
    keys
  end

  private SSO_KEYS = %w[sso_account_id sso_session sso_start_url sso_region sso_role_name]

  # Only the outermost AssumeRole receives before_refresh. The selected
  # profile's CA bundle is passed through to every source profile.
  private def wrap_shared(
    data : Hash(String, String),
    profile_name : String,
    visited : Set(String) = Set(String).new,
    *,
    before_refresh : Proc(Auth::AssumeRoleCredentials, Nil)? = nil,
    ca_bundle : String? = nil,
  ) : Auth::CredentialProvider
    if ROLE_SOURCE_KEYS.count { |key| data.has_key?(key) } > 1
      raise Auth::MultiSourceProfileError.new(profile_name, detect_profile_sources(data))
    end

    source_profile = data["source_profile"]?
    if source_profile || data.has_key?("credential_source")
      if source_profile && visited.includes?(profile_name)
        raise Auth::ProfileChainCycleError.new(profile_name, visited.to_a)
      end
      # Check the target before resolving a possibly broken source.
      role_arn = data["role_arn"]? || raise Auth::ProfileMissingFieldError.new("role_arn", profile_name)
      if source_profile
        source, source_region = resolve_source_profile(data, profile_name, source_profile, visited, ca_bundle)
      else
        source = build_credential_source_provider(data["credential_source"], profile_name, ca_bundle)
      end
      return assume_role(data, profile_name, role_arn, source, before_refresh, ca_bundle, source_region)
    end

    # Merged profiles can contain both cached static keys and the directive
    # that produced them. The keys take precedence.
    if data.has_key?("aws_access_key_id")
      return Auth::SharedCredentials.from_data(data, profile_name: profile_name)
    end

    # Web identity takes precedence over SSO, which beats credential_process.
    # Partial SSO profiles reach SSOCredentials so it can name the missing field.
    if !data.has_key?("web_identity_token_file") && SSO_KEYS.any? { |key| data.has_key?(key) }
      return Auth::BearerOnlyProfileCredentials.new(profile_name) if bearer_only_profile_shape?(data)
      return Auth::SSOCredentials.new(profile_name, data, ca_bundle: ca_bundle)
    end

    if login_arn = data["login_session"]?.presence
      raise Auth::LoginSessionNotSupportedError.new(profile_name, login_arn)
    end

    if directive = data["credential_process"]?
      process = Auth::ProcessCredentials.new(directive)
      role_arn = data["role_arn"]?.presence
      return process unless role_arn
      return assume_role(data, profile_name, role_arn, process, before_refresh, ca_bundle)
    end

    if (token_file = data["web_identity_token_file"]?.presence) && (role_arn = data["role_arn"]?.presence)
      return Auth::WebIdentityCredentials.new(
        **Auth.sts_provider_options(data, role_arn, ca_bundle),
        token_file: token_file,
        role_session_name: data["role_session_name"]?.presence,
      )
    end

    Auth::SharedCredentials.from_data(data, profile_name: profile_name)
  end

  private def resolve_source_profile(data, name, source_name, visited, ca_bundle) : {Auth::CredentialProvider, String?}
    # Self-reference means this profile's static keys are the source.
    if source_name == name
      return {Auth::SharedCredentials.from_data(data, profile_name: name), data["region"]?}
    end

    source_data = Auth::SharedCredentials.load_profile(source_name) || raise Auth::ProfileNotFoundError.new(source_name)
    validate_role_arn_shape!(source_data, source_name)
    source = wrap_shared(source_data, source_name, visited.dup << name, ca_bundle: ca_bundle)
    {source, source_data["region"]?}
  end

  private def assume_role(data, profile_name, role_arn, source, before_refresh, ca_bundle, source_region = nil) : Auth::AssumeRoleCredentials
    duration = parse_duration_seconds(data, profile_name)
    Auth::AssumeRoleCredentials.new(
      **Auth.sts_provider_options(data, role_arn, ca_bundle, source_region),
      source_credential_provider: source,
      role_session_name: data["role_session_name"]?,
      external_id: data["external_id"]?,
      mfa_serial: data["mfa_serial"]?,
      duration: duration,
      before_refresh: before_refresh,
    )
  end

  # `duration_seconds`, validated here so the error names the profile.
  private def parse_duration_seconds(data : Hash(String, String), profile_name : String) : Time::Span?
    raw = data["duration_seconds"]?
    return if raw.nil?
    parsed = raw.to_i?
    if parsed.nil?
      raise ::AWS::Error.new(
        "Profile #{profile_name.inspect}: `duration_seconds = #{raw.inspect}` " \
        "is not a valid integer. Expected a non-negative integer count of seconds " \
        "(e.g. `duration_seconds = 3600` for 1 hour)."
      )
    end
    # STS's AssumeRole minimum; below it STS returns an opaque error.
    if parsed < 900
      raise ::AWS::Error.new(
        "Profile #{profile_name.inspect}: `duration_seconds = #{raw.inspect}` " \
        "must be at least 900 (the STS AssumeRole minimum is 15 minutes). " \
        "STS would reject this with an opaque `ValidationError`; failing at " \
        "config-load with profile context instead."
      )
    end
    parsed.seconds
  end

  # `role_arn` must come with `source_profile`, `credential_source`,
  # `credential_process` or `web_identity_token_file`. Any other pairing is
  # ambiguous, so it raises (as Ruby's `NoSourceProfileError`) rather
  # than signing with the profile's own identity. Also applied to source
  # profiles in a `source_profile` chain.
  private def validate_role_arn_shape!(data : Hash(String, String), profile_name : String) : Nil
    return unless data.has_key?("role_arn")
    return if ROLE_SOURCE_KEYS.any? { |key| data.has_key?(key) }
    raise Auth::MalformedProfileError.new(
      profile_name,
      "`role_arn` requires one of `source_profile`, `credential_source`, `credential_process`, or `web_identity_token_file` in the same profile",
    )
  end

  # Whether the profile holds credentials (vs. only settings like
  # `region`), raising `MalformedProfileError` on partial shapes (as Go
  # rejects them) so they can't fall through to the host identity.
  private def credentials_profile?(data : Hash(String, String), profile_name : String) : Bool
    validate_role_arn_shape!(data, profile_name)

    has_access_id = data.has_key?("aws_access_key_id")
    has_secret = data.has_key?("aws_secret_access_key")
    if has_access_id || has_secret
      if !has_access_id || !has_secret
        raise Auth::MalformedProfileError.new(
          profile_name,
          "static credentials require BOTH `aws_access_key_id` AND `aws_secret_access_key`; profile has only #{has_access_id ? "aws_access_key_id" : "aws_secret_access_key"}",
        )
      end
      return true
    end

    return true if data.has_key?("source_profile")
    return true if data.has_key?("credential_source")
    return true if data.has_key?("credential_process")
    # Unsupported, but counts as intent so `wrap_shared` can raise.
    return true if data.has_key?("login_session")

    if data.has_key?("web_identity_token_file") && !data.has_key?("role_arn")
      raise Auth::MalformedProfileError.new(
        profile_name,
        "`web_identity_token_file` requires `role_arn` in the same profile",
      )
    end
    return true if data.has_key?("web_identity_token_file") && data.has_key?("role_arn")

    # Bearer-only: not credentials, so the implicit default chain walks on
    # to ECS / IMDS (a stray dev `sso_session` in a container image must
    # not hide the container's identity). Go and JS fail on the SSO
    # resolver instead; here only an unselected default profile falls
    # through.
    return false if bearer_only_profile_shape?(data)
    SSO_KEYS.any? { |key| data.has_key?(key) }
  end

  private def build_credential_source_provider(source : String, profile_name : String, ca_bundle : String?) : Auth::CredentialProvider
    case source
    when "Environment"
      Auth::EnvCredentials.new
    when "Ec2InstanceMetadata"
      # Same kill switch the default chain's IMDS provider honors.
      if ENV["AWS_EC2_METADATA_DISABLED"]?.try(&.downcase) == "true"
        raise ::AWS::Error.new(
          "Profile #{profile_name.inspect}: `credential_source = Ec2InstanceMetadata` " \
          "but AWS_EC2_METADATA_DISABLED=true. Clear the env var or remove the profile's " \
          "credential_source key."
        )
      end
      # IMDS settings come from this profile, not `AWS_PROFILE`.
      Auth::EC2Credentials.new(profile: profile_name)
    when "EcsContainer"
      Auth::ECSCredentials.new(ca_bundle: ca_bundle)
    else
      raise ::AWS::Error.new(
        "Profile #{profile_name.inspect}: unknown `credential_source = #{source.inspect}`. " \
        "Expected one of: \"Environment\", \"Ec2InstanceMetadata\", \"EcsContainer\" " \
        "(case-sensitive, per the AWS SDK config reference)."
      )
    end
  end
end
