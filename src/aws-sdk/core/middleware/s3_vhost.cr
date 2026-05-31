require "./pipeline"

# Removes the leading `/<bucket>` path segment when the S3 rule set already
# placed the bucket in the host (vhost style) or at the end of a custom
# endpoint's path. S3 operation URIs are `/{Bucket}/{Key+}`, so without this the
# bucket would appear twice. All addressing decisions belong to the rule set.
#
# Lives in `core/middleware/` so generated S3 clients can require it. Runs
# outside the retry loop: the strip must happen once per request.
class AWS::S3VhostMiddleware < AWS::Middleware::Base
  # Strips the leading bucket segment from `path` when:
  # 1. `host` starts with `<bucket>.` and differs from `base_endpoint_host`,
  # 2. the segment is an (encoded) access-point / Outposts ARN, or
  # 3. `endpoint_path` ends with the bucket (custom endpoint, path style).
  # Otherwise returns `path` unchanged. A class method so the presigner, which
  # runs no pipeline, applies the same rule.
  def self.strip_bucket_from_path(host : String, path : String, endpoint_path : String? = nil, base_endpoint_host : String? = nil) : String
    # Without a leading `/`, `segments[1]` would be the key, not the bucket.
    path = "/#{path}" unless path.starts_with?('/')
    segments = path.split('/', remove_empty: false)
    return path if segments.size < 2 || segments[1].empty?

    candidate = segments[1]
    # An ARN bucket (percent-encoded in the path) always resolves to a host
    # that carries it.
    decoded_candidate = URI.decode(candidate)
    # `starts_with?("<bucket>.")` handles dotted bucket names, where the leading
    # label alone wouldn't match; bucket names can't end in `.`, so it can't
    # match a different bucket. `host != base_endpoint_host` rejects a bucket
    # named like the service host's first label (`s3.us-east-1`), while still
    # matching Accelerate and S3 Express hosts that replace the base host.
    host_has_bucket_prefix = if base_endpoint_host
                               host.starts_with?("#{candidate}.") && host != base_endpoint_host
                             else
                               host.starts_with?("#{candidate}.")
                             end
    # Case 3: `endpoint_url: "http://proxy.example/base"` resolves to path
    # `/base/my-bucket`, and the operation path also starts with `/my-bucket`.
    # This SDK joins the two paths, so it needs this dedup where Go, Rust and
    # Ruby do not.
    endpoint_path_ends_with_bucket = !endpoint_path.nil? && endpoint_path_trailing_segment(endpoint_path) == candidate
    should_strip = host_has_bucket_prefix ||
                   decoded_candidate.starts_with?("arn:") ||
                   endpoint_path_ends_with_bucket
    return path unless should_strip

    # Empty (not `/`) when only the bucket was present, so the caller can tell
    # the path was fully consumed and avoid a trailing slash.
    segments.size > 2 ? "/" + segments[2..].join('/') : ""
  end

  # Last non-empty segment of an endpoint path.
  private def self.endpoint_path_trailing_segment(endpoint_path : String) : String?
    trimmed = endpoint_path.strip('/')
    return if trimmed.empty?
    idx = trimmed.rindex('/')
    idx.nil? ? trimmed : trimmed[(idx + 1)..]
  end

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    host = context.endpoint.host
    if host
      endpoint_path = context.endpoint.path
      new_path = self.class.strip_bucket_from_path(
        host,
        context.request.path,
        endpoint_path,
        context.base_endpoint_host,
      )
      # `HTTP::Request#path=` turns "" into `/`, which `EndpointPathPrefixMiddleware`
      # would join into `/<bucket>/`. Use the endpoint path as the full request
      # path instead and clear it so the prefix middleware does nothing.
      if new_path.empty? && endpoint_path && !endpoint_path.strip('/').empty?
        context.request.path = endpoint_path
        context.endpoint.path = ""
      else
        context.request.path = new_path
      end
    end
    next_call.call(context)
  end
end
