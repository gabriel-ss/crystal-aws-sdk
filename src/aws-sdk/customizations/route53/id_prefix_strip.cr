require "../../core/middleware/pipeline"

# Route53 returns IDs with a resource-type prefix (`/hostedzone/Z123`,
# `/change/C456`, `/delegationset/N789`); callers pass them straight back,
# and the service rejects the prefixed form. Like other AWS SDKs, the prefix
# is stripped before sending: here on the serialized request, from
# `@httpLabel` paths and `@httpQuery` values (percent-encoded) and from XML
# bodies.
class AWS::Route53IdPrefixStripMiddleware < AWS::Middleware::Base
  # The resource types whose IDs carry a prefix.
  RESOURCE_TYPES = ["hostedzone", "change", "delegationset"]

  # Only the encoded form (`%2Fhostedzone%2F`) is stripped from paths and
  # queries: a literal `/hostedzone/` is a real path segment.
  ENCODED_PATH_PREFIXES = RESOURCE_TYPES.to_h do |type|
    {"%2F#{type}%2F", ""}
  end

  QUERY_ENCODED_PREFIXES = ENCODED_PATH_PREFIXES

  # Stripped only inside ID elements, so other text that happens to start
  # with `/hostedzone/` (a comment, a TXT value) is untouched.
  XML_ID_ELEMENTS    = %w[Id HostedZoneId DelegationSetId ChangeId]
  XML_BODY_STRIPPERS = XML_ID_ELEMENTS.flat_map do |element|
    RESOURCE_TYPES.map do |type|
      {"<#{element}>/#{type}/", "<#{element}>"}
    end
  end.to_h

  def call(context : AWS::Middleware::Context, next_call : AWS::Middleware::Context -> HTTP::Client::Response) : HTTP::Client::Response
    context.request.path = self.class.strip_encoded_path_prefixes(context.request.path)
    if query = context.request.query
      new_query = self.class.strip_query_prefixes(query)
      context.request.query = new_query if new_query != query
    end
    self.class.strip_xml_body_prefixes!(context.request)
    next_call.call(context)
  end

  def self.strip_encoded_path_prefixes(path : String) : String
    ENCODED_PATH_PREFIXES.each do |from, to|
      path = path.gsub(from, to) if path.includes?(from)
    end
    path
  end

  def self.strip_query_prefixes(query : String) : String
    QUERY_ENCODED_PREFIXES.each do |from, to|
      query = query.gsub(from, to) if query.includes?(from)
    end
    query
  end

  # Strips prefixes inside `XML_ID_ELEMENTS`; only for XML bodies.
  def self.strip_xml_body_prefixes!(request : ::HTTP::Request) : Nil
    body = request.body
    return if body.nil?
    content_type = request.headers["Content-Type"]?
    return unless content_type && content_type.includes?("xml")
    text = case body
           when ::String     then body
           when ::IO::Memory then body.to_s
           else                   return
           end
    original = text
    XML_BODY_STRIPPERS.each do |from, to|
      text = text.gsub(from, to) if text.includes?(from)
    end
    return if text == original
    request.body = text
  end
end
