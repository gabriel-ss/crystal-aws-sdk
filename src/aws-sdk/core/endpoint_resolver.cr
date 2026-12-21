require "uri"
require "./config"
require "./endpoints/rule_set"
require "./endpoints/builtins"
require "./endpoints/partitions"

# Endpoint helpers shared by every generated service resolver (the rule
# set itself is lowered into each `Client.resolve_endpoint`):
#
#   * `resolve_endpoint_override`: the endpoint override from, in order,
#     `Config#endpoint_url`, `AWS_ENDPOINT_URL_<SDK_ID>`, `AWS_ENDPOINT_URL`,
#     the profile's `[services]` section, and the profile's `endpoint_url`.
#   * `resolve_base`: the URI `HostPools` anchors on (override, else the
#     partition template).
class AWS::EndpointResolver
  # Untyped endpoint params; generated clients use their own
  # `Client::EndpointParams` struct.
  alias EndpointParams = Hash(String, (String | Bool | Array(String))?)

  getter endpoint_prefix : String
  # The model's `sdkId`, which names the per-service env var
  # (`AWS_ENDPOINT_URL_<SDK_ID>`, spaces and hyphens as `_`, as the AWS CLI
  # and Go do). It differs from `endpoint_prefix` for some services:
  # "Application Auto Scaling" vs "application-autoscaling". Nil falls
  # back to `endpoint_prefix`.
  getter sdk_id : String?

  def initialize(@endpoint_prefix : String, @sdk_id : String? = nil)
  end

  # The URI `HostPools` keys on and takes its TLS decision from; the
  # per-request URL comes from `Client.resolve_endpoint`. Honors the
  # override first, so an `http://localhost:4566` override doesn't get an
  # `https` anchor (a TLS handshake against a plaintext port).
  def resolve_base(config : Config) : URI
    override_url, override_source = EndpointResolver.compute_endpoint_override(config, @sdk_id || @endpoint_prefix)
    if override_url
      return EndpointResolver.validate_endpoint_uri(override_url, override_source.not_nil!)
    end
    fallback_base_uri(config)
  end

  private def fallback_base_uri(config : Config) : URI
    fips = config.use_fips? ? "-fips" : ""
    partition = Endpoints::Partitions.for(config.region)
    suffix = config.use_dualstack? ? partition.dual_stack_dns_suffix : partition.dns_suffix
    # Empty for NeptuneGraph, whose host depends on ApiType; derive a
    # placeholder from the sdk_id.
    prefix = @endpoint_prefix.presence || (@sdk_id.try(&.downcase.gsub(/[^a-z0-9]+/, "-")) || "aws")
    URI.parse("https://#{prefix}#{fips}.#{config.region}.#{suffix}")
  end

  # `{scheme_name, signing_name, signing_region}` for the first supported
  # scheme in the endpoint's `authSchemes`, after moving those named in
  # `preference` to the front (as Go's `sortAuthOptions`). Names are
  # `sigv4`, `sigv4-s3express` or `sigv4a`; for `sigv4a` the third slot is
  # the comma-joined region set. Raises `UnsupportedAuthSchemeError` when
  # no scheme is supported.
  def self.extract_auth_scheme(auth_schemes : Array(Endpoints::AuthScheme), preference : Array(String)? = nil) : {String?, String?, String?}
    return {nil, nil, nil} if auth_schemes.empty?
    ordered = auth_schemes
    if preference && !preference.empty?
      preferred = preference.flat_map { |name| auth_schemes.select { |scheme| scheme.name == name } }
      ordered = preferred + auth_schemes.reject { |scheme| preference.includes?(scheme.name) }
    end
    ordered.each do |scheme|
      case scheme.name
      when "sigv4", "sigv4-s3express"
        return {scheme.name, scheme.signing_name, scheme.signing_region}
      when "sigv4a"
        region_set = scheme.signing_region_set.try(&.map(&.strip).reject(&.empty?).join(',').presence)
        return {scheme.name, scheme.signing_name, region_set}
      when "httpBearerAuth"
        # Skipped so a following SigV4 entry's signing overrides still
        # apply; the client chose bearer or SigV4 when it was built.
        next
      end
    end
    raise AWS::UnsupportedAuthSchemeError.new(auth_schemes.first.name)
  end

  # The validated override URL, or nil when none applies. `sdk_id_for_env`
  # names the per-service env var. AccountId is not sourced here; the
  # generated resolver fetches it only when no AccountId param was given.
  def self.resolve_endpoint_override(config : Config, sdk_id_for_env : String) : String?
    override_url, override_source = compute_endpoint_override(config, sdk_id_for_env)
    return if override_url.nil?
    validate_endpoint_uri(override_url, override_source.not_nil!).to_s
  end

  # The override precedence walk, shared by `resolve_endpoint_override`,
  # `resolve_base` and `endpoint_override?`. Returns `{url, source}`.
  protected def self.compute_endpoint_override(config : Config, sdk_id_for_env : String) : {String?, String?}
    # An empty `endpoint_url` counts as unset, like the ambient sources.
    if endpoint_url = config.endpoint_url.presence
      return {endpoint_url, "config.endpoint_url"}
    end
    # The ignore flag drops every ambient source. A set env value
    # ("true"/"false", any case) wins over the profile flag, as in Go's
    # `getIgnoreConfiguredEndpoints`; other values fall through to it.
    env_raw = ENV["AWS_IGNORE_CONFIGURED_ENDPOINT_URLS"]?.presence.try(&.strip.downcase)
    ignore = case env_raw
             when "true"  then true
             when "false" then false
             else              config.profile_ignore_configured_endpoint_urls?
             end
    unless ignore
      env_key = "AWS_ENDPOINT_URL_#{sdk_id_for_env.upcase.gsub(/[\s\-]+/, "_")}"
      if service_env = ENV[env_key]?.presence
        return {service_env, env_key}
      end
      if generic_env = ENV["AWS_ENDPOINT_URL"]?.presence
        return {generic_env, "AWS_ENDPOINT_URL"}
      end
      if per_service_profile = config.profile_service_endpoint_urls[Config.normalize_service_id(sdk_id_for_env)]?
        return {per_service_profile, "profile.services.#{sdk_id_for_env}.endpoint_url"}
      end
      if profile_url = config.profile_endpoint_url
        return {profile_url, "profile.endpoint_url"}
      end
    end
    {nil, nil}
  end

  # Parses an override, requiring an http(s) scheme and a host, and
  # rejecting userinfo (it would be signed and logged with the URL).
  # `source` names where the value came from, for the error message.
  protected def self.validate_endpoint_uri(raw : String, source : String) : URI
    uri = URI.parse(raw)
    valid_scheme = uri.scheme.in?("http", "https")
    has_host = !uri.host.nil? && !uri.host.try(&.empty?)
    has_userinfo = !uri.user.nil? || !uri.password.nil?
    if has_userinfo
      raise ::AWS::Error.new(
        "Invalid endpoint URL from #{source}: #{raw.inspect} — must not include `user:password@` userinfo. " \
        "Userinfo on the endpoint override would leak into the signed canonical request and any log " \
        "capturing request URLs. Strip the credential portion and pass keys via `credentials_provider`."
      )
    end
    return uri if valid_scheme && has_host
    raise ::AWS::Error.new(
      "Invalid endpoint URL from #{source}: #{raw.inspect} — must start with `http://` or `https://` and include a host"
    )
  end

  # Whether any endpoint override applies. Endpoint discovery is skipped
  # when one does (an error if discovery was explicitly enabled), as in Go.
  def endpoint_override?(config : Config) : Bool
    !EndpointResolver.compute_endpoint_override(config, @sdk_id || @endpoint_prefix).first.nil?
  end
end
