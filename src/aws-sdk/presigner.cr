require "./core/sigv4a_signer"
require "uri"
require "./core/clients/prepared_request"
require "./core/sigv4_signer"
require "./core/endpoint_resolver"
require "./core/auth/s3_express_identity_cache"
require "./core/middleware/s3_vhost"
require "./core/middleware/s3_express"
require "./core/middleware/endpoint_path_prefix"

# Presigned URLs, opted into per service with `enable_presigning_for`
# (pass the service module, not the Client class):
#
# ```
# require "aws-sdk/s3"
# require "aws-sdk/presigner"
#
# enable_presigning_for AWS::S3
# ```
#
# This adds a `presign_<op>(...)` method per operation, returning an
# `AWS::PresignedOperation`; `.for(span, …)` on it gives the signed URL.
#
# ```
# url = client.presign_get_object(bucket: "b", key: "k").for(1.hour)
# url = client.presign_put_object(bucket: "b", key: "k").for(
#   5.minutes,
#   at: deterministic_timestamp,
#   signing_region: "us-west-2",
# )
# ```
#
# Any SigV4 service with a REST or query protocol can be presigned; nothing
# is emitted unless a service opts in.
module AWS::Presigner
end

# Raised when presigning a non-S3 request whose body is an unbuffered IO:
# SigV4 presigning signs `SHA256(body)`, which can't be computed without
# consuming the stream. (S3 signs `UNSIGNED-PAYLOAD` instead.) Buffer the
# body into `IO::Memory` or `Bytes` first.
class AWS::PresignedStreamingBodyNotBufferable < ::AWS::Error
  def initialize(service : String, body_class : String)
    super(
      "Cannot presign #{service.inspect}: body is a non-buffered IO (#{body_class}). " \
      "SigV4 presigning requires the body to be hashable at sign time; a streaming IO " \
      "can't provide that without draining it. Buffer the body into `IO::Memory` or " \
      "`Bytes` before presigning, or presign against an S3-family service where " \
      "`UNSIGNED-PAYLOAD` sidesteps the body hash."
    )
  end
end

# Result of `PresignedOperation#request`: the signed URL, the HTTP method and
# the headers included in the signature, which the recipient must send
# unchanged. `Host` isn't listed: it is always signed and comes from the URL.
# Like Go's `PresignedHTTPRequest` and Rust's `PresignedRequest`.
struct AWS::PresignedRequest
  getter method : String
  getter uri : ::URI
  getter signed_headers : ::HTTP::Headers

  def initialize(@method : String, @uri : ::URI, @signed_headers : ::HTTP::Headers)
  end
end

# An operation's request, built from its input but not yet signed, returned
# by the generated `presign_<op>` methods. `#request` signs it; `#for`
# returns just the URL.
struct AWS::PresignedOperation(T)
  # Headers never signed, because clients and intermediaries rewrite or drop
  # them (`content-length` changes under chunked transfer, ELB rewrites it).
  # `if-*` headers are dropped too, by prefix. A subset of Ruby's S3
  # presigner `BLACKLISTED_HEADERS`.
  PRESIGN_HEADER_BLACKLIST = {"content-length", "expect", "cache-control"}

  # Built by the generated `presign_<op>`, which has access to the client's
  # signer and config; `resolve_fn` wraps the client's `resolve_endpoint`.
  def initialize(
    @prepared : AWS::PreparedRequest(T),
    @signer : AWS::Core::SigV4Signer,
    @resolve_fn : ::AWS::Config, AWS::PreparedRequest(T) -> ::AWS::Endpoints::ResolvedEndpoint,
    @config : AWS::Config,
    @s3_express_identity_cache : AWS::Auth::S3ExpressIdentityCache? = nil,
    # The client's configured endpoint host, so `strip_bucket_from_path` can
    # tell a vhost host (`<bucket>.<base>`) from the base host itself. Nil
    # falls back to the prefix heuristic.
    @base_endpoint_host : String? = nil,
    # Set when the client's `auth_scheme_preference` selects SigV4a.
    @prefer_sigv4a : Bool = false,
  )
  end

  # Raises `PresignChecksumNotSupportedError` when the input sets a
  # `checksum_algorithm`. A no-op for inputs without that member.
  def self.refuse_on_checksum_algorithm!(input, operation : String) : Nil
    return unless input.responds_to?(:checksum_algorithm)
    algo = input.checksum_algorithm
    return if algo.nil?
    raise ::AWS::PresignChecksumNotSupportedError.new(operation, algo.to_s)
  end

  # Just the URL of `#request`. Only for links that need no signed headers;
  # otherwise use `#request` and send its `signed_headers`, or the server
  # returns `SignatureDoesNotMatch`.
  def for(
    expires_in : Time::Span,
    *,
    at : Time? = nil,
    signing_region : String? = nil,
    signing_service : String? = nil,
    credentials : AWS::Auth::Credentials? = nil,
  ) : URI
    request(
      expires_in,
      at: at,
      signing_region: signing_region,
      signing_service: signing_service,
      credentials: credentials,
    ).uri
  end

  # Signs the request; the recipient must send it with `signed_headers`.
  #
  # `expires_in`: validity, at most 7 days and at least one second (checked by
  # the signer). `at`: the signing time (default: now plus the clock skew).
  # `signing_region` / `signing_service`: override the SigV4 scope.
  # `credentials`: sign with these instead of the client's.
  def request(
    expires_in : Time::Span,
    *,
    at : Time? = nil,
    signing_region : String? = nil,
    signing_service : String? = nil,
    credentials : AWS::Auth::Credentials? = nil,
  ) : AWS::PresignedRequest
    # The scope comes from the caller's overrides, else the endpoint's first
    # supported auth scheme, else the signer.
    resolved = @resolve_fn.call(@config, @prepared)
    auth_scheme_name, rule_set_signing_name, rule_set_signing_region = AWS::EndpointResolver.extract_auth_scheme(resolved.auth_schemes, @config.auth_scheme_preference)
    # As on dispatch: a preferred SigV4a where the endpoint offers only
    # SigV4 signs for the configured region set or the client's region.
    if @prefer_sigv4a && (auth_scheme_name.nil? || auth_scheme_name == "sigv4")
      auth_scheme_name = "sigv4a"
      rule_set_signing_region = nil
    end
    # S3 Express (`sigv4-s3express`): the URL is signed at `s3express` scope
    # with `CreateSession` credentials, and the session token goes in
    # `X-Amz-S3session-Token`. Scope and token header apply even when the
    # caller passes `credentials:`; only then is the session cache skipped.
    express_credentials : AWS::Auth::Credentials? = nil
    session_token_header = "x-amz-security-token"
    express_signing_service : String? = nil
    if auth_scheme_name == "sigv4-s3express"
      express_signing_service = "s3express"
      session_token_header = "x-amz-s3session-token"
      if credentials.nil?
        cache = @s3_express_identity_cache
        if cache.nil?
          # Only S3 clients wire the cache; reaching here without one means
          # an Express endpoint on a client that can't serve it.
          raise AWS::Auth::S3ExpressBucketNotFoundError.new(resolved.url.to_s)
        end
        bucket = extract_express_bucket(resolved.url)
        if bucket.nil?
          raise AWS::Auth::S3ExpressBucketNotFoundError.new(resolved.url.to_s)
        end
        # CreateSession is signed at `s3express` scope, with the provider read
        # from the live config so rotations apply.
        control_plane_signer = AWS::Core::SigV4Signer.new(
          "s3express", rule_set_signing_region || @signer.region, @config.credentials_provider,
        )
        # Shares the client's clock skew so a skewed host's CreateSession
        # still signs correctly.
        control_plane_signer.clock_skew = @config.clock_skew
        # `config.http` carries the client's TLS and timeout settings.
        express_credentials = cache.credentials_for(bucket, resolved.url, control_plane_signer, config_http: @config.effective_http, clock_skew: @config.clock_skew)
      end
    end

    # No middleware pipeline runs here, so the dispatch-path URL transforms
    # (host prefix, S3 vhost bucket strip, endpoint path prefix) are applied
    # directly.
    uri = resolved.url.dup
    # `@endpoint(hostPrefix:)`, unless `disable_host_prefix_injection` is set,
    # as on dispatch.
    if (prefix = @prepared.host_prefix) && !prefix.empty? && (host = uri.host) && !@config.disable_host_prefix_injection?
      uri.host = "#{prefix}#{host}"
    end
    # Split off a query embedded in the op path (`?analytics`, `?x-id=...`)
    # first, or the vhost strip below wouldn't match the bucket segment.
    op_path = @prepared.path
    embedded_query : String? = nil
    if op_path.includes?('?')
      head, _, tail = op_path.partition('?')
      op_path = head
      embedded_query = tail
    end
    if (host = uri.host) && !host.empty? && S3_FAMILY_SERVICES.includes?(@signer.service)
      # S3 only: drop the bucket segment from the path when the host already
      # names it. Other services' paths can legitimately start with a
      # segment equal to the host's first label. The endpoint path is passed
      # for the path-style custom-endpoint case.
      op_path = AWS::S3VhostMiddleware.strip_bucket_from_path(host, op_path, uri.path, @base_endpoint_host)
    end
    final_path = AWS::EndpointPathPrefixMiddleware.apply_endpoint_prefix(uri.path, op_path)
    uri.path = final_path
    # Query: the endpoint URL's, then the op path's embedded flags, then the
    # `@httpQuery` params. Bare flags stay bare (`?analytics`, not
    # `analytics=`): S3 routes on the literal form.
    existing_query = combine_optional_query(uri.query, embedded_query)
    if !@prepared.params.empty? || !existing_query.nil?
      uri.query = AWS::PooledClient.build_rfc3986_query(existing_query, @prepared.params)
    end

    # Modeled headers (SSE-C, content-type, copy-source, ...) are signed, so
    # the recipient must send them.
    effective_service = signing_service || express_signing_service || rule_set_signing_name || @signer.service
    # S3-family services sign `UNSIGNED-PAYLOAD`. Others sign the body's
    # SHA-256 (of an empty body when there is none), as Go's and Ruby's
    # presigners do.
    payload_hash = compute_presigner_payload_hash(effective_service, @prepared.body)
    # Content-Type is signed only if the caller set it (it is then in
    # `@prepared.headers`); the protocol default in `@prepared.content_type`
    # is not, since a recipient can't know to send it (as Go and Rust omit
    # default content types).
    signed_headers = @prepared.headers.dup
    PRESIGN_HEADER_BLACKLIST.each { |name| signed_headers.delete(name) }
    if_headers = [] of String
    signed_headers.each { |name, _| if_headers << name if name.downcase.starts_with?("if-") }
    if_headers.each { |name| signed_headers.delete(name) }
    # Endpoint-rule headers (e.g. S3 Control Outposts `x-amz-outpost-id`)
    # are signed too, as dispatch sends them; modeled headers take precedence.
    resolved.headers.each do |name, values|
      next if signed_headers.has_key?(name)
      values.each { |v| signed_headers.add(name, v) }
    end
    # SigV4a (S3 Multi-Region Access Points): a signer for the same
    # service and credentials, signing for the region set.
    url_signer = @signer
    url_region = signing_region || rule_set_signing_region
    if auth_scheme_name == "sigv4a"
      url_signer = AWS::Core::SigV4aSigner.new(@signer.service, @signer.region, @signer.credentials_provider)
      url_signer.clock_skew = @signer.clock_skew
      url_region = signing_region || AWS::Core::SigV4aSigner.region_set(@config, rule_set_signing_region)
    end
    signed_uri = url_signer.presigned_url(
      method: @prepared.http_method,
      uri: uri,
      expires_in: expires_in,
      at: at || (Time.utc + @signer.clock_skew),
      service: effective_service,
      region: url_region,
      credentials: credentials || express_credentials,
      headers: signed_headers.empty? ? nil : signed_headers,
      session_token_header: session_token_header,
      payload_hash: payload_hash,
    )
    AWS::PresignedRequest.new(
      method: @prepared.http_method,
      uri: signed_uri,
      signed_headers: signed_headers,
    )
  end

  # `UNSIGNED-PAYLOAD` for S3-family services; otherwise the SHA-256 of an
  # in-memory body (empty when nil). An unbuffered IO raises
  # `PresignedStreamingBodyNotBufferable`.
  private def compute_presigner_payload_hash(service : String, body : String | Bytes | ::IO?) : String
    return ::AWS::Core::SigV4Signer::UNSIGNED_PAYLOAD if S3_FAMILY_SERVICES.includes?(service)
    case body
    when Nil
      ::AWS::Core::SigV4Signer::EMPTY_PAYLOAD_HASH
    when String
      body.empty? ? ::AWS::Core::SigV4Signer::EMPTY_PAYLOAD_HASH : ::Digest::SHA256.hexdigest(body)
    when Bytes
      body.empty? ? ::AWS::Core::SigV4Signer::EMPTY_PAYLOAD_HASH : ::Digest::SHA256.hexdigest(body)
    when ::IO::Memory
      slice = body.to_slice[body.pos..]
      slice.empty? ? ::AWS::Core::SigV4Signer::EMPTY_PAYLOAD_HASH : ::Digest::SHA256.hexdigest(slice)
    when ::IO
      raise ::AWS::PresignedStreamingBodyNotBufferable.new(service, body.class.name)
    else
      ::AWS::Core::SigV4Signer::EMPTY_PAYLOAD_HASH
    end
  end

  # Signing scopes that presign with `UNSIGNED-PAYLOAD`.
  S3_FAMILY_SERVICES = {"s3", "s3-object-lambda", "s3express", "s3-outposts"}

  # Joins the non-empty query fragments with `&`; nil if there are none.
  private def combine_optional_query(*parts : String?) : String?
    pieces = parts.compact_map { |p| p.try(&.presence) }
    return if pieces.empty?
    pieces.join('&')
  end

  # The S3 Express directory bucket (`<bucket>--<azid>--x-s3`) from the URL's
  # first host label; nil if the label lacks the `--x-s3` suffix.
  private def extract_express_bucket(uri : ::URI) : ::String?
    host = uri.host
    return if host.nil? || host.empty?
    leading = host.split('.', 2).first
    return unless leading.ends_with?(AWS::S3ExpressMiddleware::EXPRESS_BUCKET_SUFFIX)
    leading
  end
end

# Reopens `service_module`'s `Client` with a `presign_<op>` method (typed
# input and keyword forms) for each entry in its `OPERATIONS`. Calling it
# again for the same service does nothing.
#
# Fails at compile time for clients without the generated
# `_<op>_request_parts` helpers, i.e. awsJson1.0 / 1.1 services, whose
# requests can't be expressed as a URL.
macro enable_presigning_for(service_module)
  {%
    client_class = service_module.resolve.constant("Client")
    already_enabled = client_class.constants.map(&.stringify).includes?("PRESIGNING_ENABLED")
  %}
  {% unless already_enabled %}
  class {{ service_module }}::Client
    PRESIGNING_ENABLED = true

    {% verbatim do %}
      # The S3 Express session cache; nil except on `AWS::S3::Client`.
      # Chosen at macro time: a `responds_to?` branch would still have to
      # type-check `self.class.s3_express_identity_cache` for other clients.
      {% if @type.class.methods.map(&.name.stringify).includes?("s3_express_identity_cache") %}
        private def s3_express_identity_cache_for_presigner : ::AWS::Auth::S3ExpressIdentityCache?
          self.class.s3_express_identity_cache
        end
      {% else %}
        private def s3_express_identity_cache_for_presigner : ::AWS::Auth::S3ExpressIdentityCache?
          nil
        end
      {% end %}
      {%
        first_op = @type.constant("OPERATIONS").first
        expected_helper = "_#{first_op[:name].id}_request_parts"
        unless @type.methods.any? { |m| m.name.stringify == expected_helper }
          # The service module name, as the caller wrote it.
          service_name = @type.name.gsub(/::Client$/, "")
          raise <<-MSG
            enable_presigning_for #{service_name.id}: presigning is not supported for this service's wire protocol.

            The generated client doesn't carry the per-op `_<op>_request_parts` helper that
            the presigning macro depends on. Today restJson, restXml, awsQuery, and ec2Query
            services emit the helper; awsJson1.0 and awsJson1.1 clients don't, because those
            protocols' wire form (POST with JSON body + X-Amz-Target header) isn't
            representable as a self-contained signed URL — the body and header would have
            to travel separately from the URL.

            Sibling SDKs (boto3, aws-sdk-js-v3, aws-sdk-go-v2, aws-sdk-ruby) handle this
            case the same way: they ship bespoke per-service presigners only when a real
            use case surfaces. Across the AWS SDK family there's exactly one awsJson
            presigner — Polly's `SynthesizeSpeech`, which works only because the operation
            accepts an alternative GET-with-query-params wire form that other awsJson
            operations don't.

            If you need presigning for this specific service, write a bespoke customization
            mirroring Ruby's `Aws::Polly::Presigner` — typically ~30 lines of per-op code.
            See `src/aws-sdk/customizations/s3/` for the customization-layer pattern.
            MSG
        end
      %}

      # Wraps the generated `resolve_endpoint` so `PresignedOperation` needn't
      # know the client type.
      private def _presigner_resolve_fn
        klass = self.class
        ->(cfg : ::AWS::Config, prepared : ::AWS::PreparedRequest(EndpointParams)) {
          klass.resolve_endpoint(cfg, prepared.endpoint_params, prepared.static_endpoint_params)
        }
      end

      {% for op in @type.constant("OPERATIONS") %}
        {% kind = op[:kind].id.symbolize %}
        {% presign_unsafe = op[:presign_unsafe] %}
        {% if presign_unsafe %}
          # Not presignable: the op needs request transforms (e.g. checksums)
          # a URL can't carry, so no method is defined, as in other AWS SDKs.
        {% elsif kind == :unit_input %}
          def presign_{{ op[:name].id }} : ::AWS::PresignedOperation
            parts = _{{ op[:name].id }}_request_parts
            ::AWS::PresignedOperation.new(parts, signer, _presigner_resolve_fn, config, s3_express_identity_cache_for_presigner, base_endpoint_host: @endpoint.host, prefer_sigv4a: sigv4a_preferred?)
          end
        {% else %}
          def presign_{{ op[:name].id }}(input : {{ op[:input] }}) : ::AWS::PresignedOperation
            ::AWS::PresignedOperation.refuse_on_checksum_algorithm!(input, {{ op[:name].id.stringify }})
            parts = _{{ op[:name].id }}_request_parts(input)
            ::AWS::PresignedOperation.new(parts, signer, _presigner_resolve_fn, config, s3_express_identity_cache_for_presigner, base_endpoint_host: @endpoint.host, prefer_sigv4a: sigv4a_preferred?)
          end

          # Keyword form, like the op's `define_kwargs_overload`; zero-argument
          # when the input has no members.
          macro finished
            {% init = op[:input].resolve.methods.find do |m|
                 m.name == "initialize" &&
                   !(m.args.size == 1 &&
                     (r = m.args[0].restriction) &&
                     r.stringify =~ /JSON::PullParser/)
               end %}
            {% if init.args.empty? %}
              def presign_{{ op[:name].id }} : ::AWS::PresignedOperation
                presign_{{ op[:name].id }}({{ op[:input] }}.new)
              end
            {% else %}
              def presign_{{ op[:name].id }}(
                *,
                {% for arg in init.args %}
                  {{ arg.name }} : {{ arg.restriction }}{% unless arg.default_value.is_a?(Nop) %} = {{ arg.default_value }}{% end %},
                {% end %}
              ) : ::AWS::PresignedOperation
                presign_{{ op[:name].id }}({{ op[:input] }}.new(
                  {% for arg in init.args %}
                    {{ arg.name }}: {{ arg.name }},
                  {% end %}
                ))
              end
            {% end %}
          end
        {% end %}
      {% end %}
    {% end %}
  end
  {% end %}
end
