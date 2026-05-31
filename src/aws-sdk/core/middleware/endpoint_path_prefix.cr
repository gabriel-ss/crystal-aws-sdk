require "./pipeline"

# Prefixes every operation's `@http.uri` with the endpoint URL's path
# (`https://example.com/custom`) and merges in the endpoint URL's query
# (Smithy `RestJsonHostWithPath` protocol tests). Runs outside the retry loop.
class AWS::EndpointPathPrefixMiddleware < AWS::Middleware::Base
  # Prepends `endpoint_path` (slashes normalized to one leading `/`) to
  # `op_path` without deduplication, like smithy-go's `JoinPath`:
  # `/v1` + `/v1/foo` is `/v1/v1/foo`. An empty op path yields `/custom/`,
  # as the Smithy `HostWithPath` tests expect. Also used by the presigner.
  def self.apply_endpoint_prefix(endpoint_path : String?, op_path : String) : String
    return op_path if endpoint_path.nil?
    stripped = endpoint_path.strip('/')
    return op_path if stripped.empty?
    prefix = "/#{stripped}"
    path = op_path.starts_with?('/') ? op_path : "/#{op_path}"
    "#{prefix}#{path}"
  end

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    endpoint_path = context.endpoint.path
    if endpoint_path
      context.request.path = self.class.apply_endpoint_prefix(endpoint_path, context.request.path)
    end
    if endpoint_query = context.endpoint.query
      unless endpoint_query.empty?
        merge_endpoint_query(context.request, endpoint_query)
      end
    end
    next_call.call(context)
  end

  # Appends endpoint-URL query params; the request's own params win on key
  # collision. Segments are copied verbatim rather than rebuilt with
  # `URI::Params` (form encoding turns `+` into a space), so the bytes match
  # what SigV4 canonicalizes under RFC 3986.
  private def merge_endpoint_query(request : ::HTTP::Request, endpoint_query : String) : Nil
    request_query = request.query
    if request_query.nil? || request_query.empty?
      request.query = endpoint_query
      return
    end
    request_keys = request_query_keys(request_query)
    kept = String.build do |io|
      first = true
      each_query_segment(endpoint_query) do |segment, key|
        next if request_keys.includes?(key)
        io << '&' unless first
        io << segment
        first = false
      end
    end
    return if kept.empty?
    request.query = "#{request_query}&#{kept}"
  end

  # Decoded keys, so `key%5Bid%5D` and `key[id]` collide.
  private def request_query_keys(query : String) : Set(String)
    keys = Set(String).new
    each_query_segment(query) { |_segment, key| keys << key }
    keys
  end

  # Yields each non-empty segment with its key decoded per RFC 3986 (`+` is
  # literal). Not `URI::Params.parse`, which form-decodes `+` to a space.
  private def each_query_segment(query : String, & : String, String -> Nil) : Nil
    query.split('&') do |segment|
      next if segment.empty?
      eq = segment.index('=')
      raw_key = eq.nil? ? segment : segment[0...eq]
      yield segment, ::URI.decode(raw_key)
    end
  end
end
