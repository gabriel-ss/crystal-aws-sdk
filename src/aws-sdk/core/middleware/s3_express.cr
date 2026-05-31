require "./pipeline"
require "../auth/s3_express_identity_cache"
require "../sigv4_signer"

# Resolves per-bucket S3 Express session credentials before signing when the
# endpoint selected the `sigv4-s3express` auth scheme. The bucket is read from
# the host's leading subdomain (`<bucket>--<azid>--x-s3`); `S3ExpressIdentityCache`
# returns cached session credentials or calls `CreateSession`. The request is
# then signed with those credentials and the token sent as
# `x-amz-s3session-token`.
#
# Runs after `S3VhostMiddleware`, before signing, and outside the retry loop.
class AWS::S3ExpressMiddleware < AWS::Middleware::Base
  # Directory-bucket names end with this suffix.
  EXPRESS_BUCKET_SUFFIX = "--x-s3"

  @cache : ::AWS::Auth::S3ExpressIdentityCache

  def initialize(@cache : ::AWS::Auth::S3ExpressIdentityCache)
  end

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    return next_call.call(context) unless context.auth_scheme_override == "sigv4-s3express"

    bucket = extract_bucket(context.request, context.endpoint)
    # Fail loudly rather than sign with the wrong credentials.
    if bucket.nil?
      raise ::AWS::Auth::S3ExpressBucketNotFoundError.new(context.endpoint.to_s)
    end

    # `CreateSession` is signed for `s3express` (`s3` gets SignatureDoesNotMatch)
    # in the rule set's signing region when given, which can differ from
    # `Config#region` for cross-region directory-bucket ARNs.
    sigv4 = ::AWS::Core::SigV4Signer.new(
      "s3express",
      context.signing_region_override || context.region,
      context.config.credentials_provider,
    )
    # Share the data-plane signer's learned clock skew.
    sigv4.clock_skew = context.config.clock_skew
    # `CreateSession` uses the client's HTTP settings, not the auth-path defaults.
    credentials = @cache.credentials_for(bucket, context.endpoint, sigv4, context.config.effective_http, clock_skew: context.config.clock_skew)
    context.credentials_override = credentials
    context.session_token_header_override = "x-amz-s3session-token"
    next_call.call(context)
  end

  # `Host` is normally set later by the signing middleware, so fall back to the
  # endpoint's host. Nil when the leading label isn't a directory bucket.
  private def extract_bucket(request : ::HTTP::Request, endpoint : ::URI) : ::String?
    host = request.headers["Host"]?.presence || endpoint.host
    return if host.nil?
    leading = host.split('.', 2).first
    return unless leading.ends_with?(EXPRESS_BUCKET_SUFFIX)
    leading
  end
end

# Raised when the `sigv4-s3express` auth scheme was resolved but the request
# host has no directory-bucket subdomain.
class AWS::Auth::S3ExpressBucketNotFoundError < ::AWS::Error
  def initialize(endpoint : ::String)
    super(
      "S3 Express auth scheme resolved but no directory-bucket subdomain " \
      "on the request host (#{endpoint}). The dispatcher expects the bucket " \
      "as the leading subdomain (e.g. `my-bucket--usw2-az1--x-s3.s3express-…`). " \
      "If a custom endpoint_url is in play, ensure the bucket is encoded as " \
      "the leading subdomain or omit the directory-bucket name pattern."
    )
  end
end
