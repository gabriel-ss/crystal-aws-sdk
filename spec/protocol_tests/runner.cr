require "json"
require "spec"
require "http/client"
require "uri"
require "base64"
require "../../src/aws-sdk/core/codecs/cbor"
require "../support/stub_http"

# Helpers for the generated protocol-test specs. Response tests check that the
# fixture's `params` are a value-equal subset of the parsed output's
# `to_protocol_test_form`: fixtures only constrain the members they name.
#
# Smithy's idempotency-token fixtures expect the zero UUID to be auto-filled.
::AWS::Core.idempotency_token_generator = -> { "00000000-0000-4000-8000-000000000000" }

module ProtocolTestRunner
  extend self

  # The message carries the dotted path to the mismatching field.
  class Mismatch < ::Exception
  end

  # Every key/index in `expected` must have a value-equal subtree in `actual`.
  def assert_subset(actual : ::JSON::Any, expected : ::JSON::Any, path : ::String = "")
    case raw_expected = expected.raw
    when ::Hash
      actual_h = actual.as_h?
      raise Mismatch.new("#{path}: expected object, got #{actual.raw.inspect}") if actual_h.nil?
      raw_expected.each do |key, sub_expected|
        # `has_key?`, not `[]?`: `params: {x: null}` requires the key to be present.
        raise Mismatch.new("#{path}.#{key}: missing from actual") unless actual_h.has_key?(key)
        sub_actual = actual_h[key]
        next if sub_actual.raw.nil? && sub_expected.raw.nil?
        assert_subset(sub_actual, sub_expected, "#{path}.#{key}")
      end
    when ::Array
      actual_a = actual.as_a?
      raise Mismatch.new("#{path}: expected array, got #{actual.raw.inspect}") if actual_a.nil?
      raise Mismatch.new("#{path}: array length #{actual_a.size}, expected #{raw_expected.size}") if actual_a.size != raw_expected.size
      raw_expected.each_with_index do |sub_expected, i|
        assert_subset(actual_a[i], sub_expected, "#{path}[#{i}]")
      end
    when ::String, ::Bool, Nil
      raise Mismatch.new("#{path}: expected #{raw_expected.inspect}, got #{actual.raw.inspect}") unless actual.raw == raw_expected
    when ::Int, ::Float
      # JSON::Any holds Int64 or Float64; the two sides may differ in kind, so compare as Float.
      actual_raw = actual.raw
      unless actual_raw.is_a?(::Int) || actual_raw.is_a?(::Float)
        raise Mismatch.new("#{path}: expected number #{raw_expected}, got #{actual.raw.inspect}")
      end
      unless raw_expected.to_f == actual_raw.to_f
        raise Mismatch.new("#{path}: expected #{raw_expected}, got #{actual_raw}")
      end
    else
      raise Mismatch.new("#{path}: unknown expected type #{raw_expected.class}")
    end
  end

  # Walks to the awsQuery `<OpResult>` node and hands it to the generated `from_xml`.
  def parse_query_response(body : ::String, result_type : T.class, result_node : ::String) : T forall T
    # Empty bodies are legal for no-output ops: parse a synthetic empty element.
    # `read` positions the reader on it; `each_child_element` loops forever otherwise.
    if body.blank?
      reader = ::XML::Reader.new("<#{result_node}/>")
      reader.read
      return result_type.from_xml(reader)
    end
    reader = ::XML::Reader.new(body)
    loop do
      raise Mismatch.new("response node #{result_node.inspect} not found in XML body") unless reader.read
      break if reader.node_type.element? && reader.name == result_node
    end
    result_type.from_xml(reader)
  end

  # Stubs every request with the given response and yields; the block dispatches
  # through the real client so the fixture is parsed as live code would.
  def stub_response(status : Int32, body : String, headers : ::HTTP::Headers, &) : Nil
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(status: status, body: body, headers: headers)
      yield
    end
  end

  # Captures the request a generated operation call sends.
  def capture(&) : ::HTTP::Request
    captured : ::HTTP::Request? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured = request
        ::HTTP::Client::Response.new(200, body: "{}", headers: ::HTTP::Headers{"Content-Type" => "application/json"})
      end
      begin
        yield
      rescue
        # The canned `{}` response often fails to parse; only the request matters here.
      end
    end
    raise Mismatch.new("operation did not synthesize an outgoing request") if captured.nil?
    captured.not_nil!
  end

  # Checks every axis of a Smithy `HttpRequestTestCase`; raises `Mismatch` on divergence.
  def assert_request(
    actual : ::HTTP::Request,
    *,
    method : ::String,
    uri : ::String,
    expected_headers : ::Hash(::String, ::String) = {} of ::String => ::String,
    forbid_headers : ::Array(::String) = [] of ::String,
    require_headers_list : ::Array(::String) = [] of ::String,
    query_params : ::Array(::String) = [] of ::String,
    forbid_query_params : ::Array(::String) = [] of ::String,
    require_query_params : ::Array(::String) = [] of ::String,
    expected_body : ::String? = nil,
    body_media_type : ::String? = nil,
    expected_host : ::String? = nil,
  )
    raise Mismatch.new("method: expected #{method}, got #{actual.method}") unless actual.method == method
    assert_request_uri(actual, uri)
    assert_request_host(actual, expected_host) if expected_host
    assert_request_query_params(actual,
      expected: query_params,
      forbid: forbid_query_params,
      require_keys: require_query_params)
    assert_request_headers(actual,
      expected: expected_headers,
      forbid: forbid_headers,
      require_keys: require_headers_list)
    # An empty `expected_body` still asserts: it means "no request body".
    assert_request_body(actual, expected_body, body_media_type) unless expected_body.nil?
  end

  private def assert_request_uri(actual : ::HTTP::Request, expected_uri : ::String)
    # Fixture `uri` is path-only.
    actual_path = actual.resource.split('?', 2).first
    raise Mismatch.new("uri: expected #{expected_uri}, got #{actual_path}") unless actual_path == expected_uri
  end

  # Checks the `Host` header (Smithy `@endpoint(hostPrefix:)`), ignoring any port.
  private def assert_request_host(actual : ::HTTP::Request, expected_host : ::String)
    raw = actual.headers["Host"]?
    raise Mismatch.new("host: missing Host header on captured request") if raw.nil?
    actual_host = raw.split(':', 2).first
    raise Mismatch.new("host: expected #{expected_host}, got #{actual_host}") unless actual_host == expected_host
  end

  private def assert_request_query_params(
    actual : ::HTTP::Request,
    *, expected : ::Array(::String), forbid : ::Array(::String), require_keys : ::Array(::String),
  )
    query_str = actual.resource.includes?('?') ? actual.resource.split('?', 2).last : ""
    actual_pairs = ::URI::Params.parse(query_str)

    # Each entry is a URI-encoded `name=value` pair that must be present.
    expected.each do |pair|
      raise Mismatch.new("query: missing #{pair} in #{query_str}") unless query_pair_present?(actual_pairs, query_str, pair)
    end
    forbid.each do |name|
      raise Mismatch.new("forbidden query: #{name} present") if actual_pairs.has_key?(name)
    end
    require_keys.each do |name|
      raise Mismatch.new("required query: #{name} missing") unless actual_pairs.has_key?(name)
    end
  end

  private def query_pair_present?(actual : ::URI::Params, raw_query : ::String, pair : ::String) : Bool
    # A bare name (no `=`) asserts only that the key is present.
    parts = pair.split('=', 2)
    name = parts[0]
    return actual.has_key?(name) if parts.size < 2
    expected_encoded = parts[1]
    expected_value = ::URI.decode_www_form(expected_encoded)
    return false unless actual.fetch_all(name).includes?(expected_value)
    # When the fixture encodes a space as `%20`, the wire must not use `+`
    # (RFC 3986 vs form encoding); the decoded comparison above can't tell them apart.
    if expected_encoded.includes?("%20")
      raw_pair_prefix = "#{name}="
      raw_query.split('&').each do |kv|
        next unless kv.starts_with?(raw_pair_prefix)
        raw_value = kv[raw_pair_prefix.size..]
        next unless ::URI.decode_www_form(raw_value) == expected_value
        return raw_value.includes?("%20") || !raw_value.includes?('+')
      end
      return false
    end
    true
  end

  private def assert_request_headers(
    actual : ::HTTP::Request,
    *, expected : ::Hash(::String, ::String), forbid : ::Array(::String), require_keys : ::Array(::String),
  )
    expected.each do |key, value|
      actual_value = actual.headers[key]?
      raise Mismatch.new("header #{key}: missing") if actual_value.nil?
      # Strict equality.
      raise Mismatch.new("header #{key}: expected #{value.inspect}, got #{actual_value.inspect}") unless actual_value == value
    end
    forbid.each do |key|
      raise Mismatch.new("forbidden header #{key}: present") if actual.headers.has_key?(key)
    end
    require_keys.each do |key|
      raise Mismatch.new("required header #{key}: missing") unless actual.headers.has_key?(key)
    end
  end

  private def assert_request_body(actual : ::HTTP::Request, expected_body : ::String, body_media_type : ::String?)
    actual_body = actual.body.try(&.gets_to_end) || ""
    if expected_body.empty?
      # `{}` counts as empty only for JSON media types (Smithy awsJson empty-body
      # serialization); restXml and awsQuery bodies must be literally empty.
      json_family = body_media_type.try(&.starts_with?("application/x-amz-json")) ||
                    body_media_type == "application/json"
      if !actual_body.empty? && !(json_family && actual_body == "{}")
        raise Mismatch.new("body: expected empty, got #{actual_body.inspect}")
      end
      return
    end
    case body_media_type
    when "application/json", "application/x-amz-json-1.0", "application/x-amz-json-1.1"
      # Structural equality, independent of key order and whitespace.
      actual_json = ::JSON.parse(actual_body.empty? ? "{}" : actual_body)
      expected_json = ::JSON.parse(expected_body)
      assert_subset(actual_json, expected_json)
      assert_subset(expected_json, actual_json)
    when "application/cbor"
      assert_cbor_bodies_match(actual_body, expected_body)
    when "application/xml"
      assert_xml_bodies_match(actual_body, expected_body)
    when "application/x-www-form-urlencoded"
      assert_form_bodies_match(actual_body, expected_body)
    when "text/plain"
      raise Mismatch.new("body: expected #{expected_body.inspect}, got #{actual_body.inspect}") unless actual_body == expected_body
    when "application/octet-stream"
      raise Mismatch.new("body: byte-mismatch (#{actual_body.bytesize} vs #{expected_body.bytesize})") unless actual_body == expected_body
    else
      raise Mismatch.new("body: literal mismatch") unless actual_body == expected_body
    end
  end

  # RPC v2 CBOR fixture bodies are base64. Bodies match when they
  # decode to the same data: CBOR lets an encoder pick integer or float
  # widths and map order, so the bytes needn't match.
  private def assert_cbor_bodies_match(actual : ::String, expected_base64 : ::String)
    actual_value = ::AWS::Core::CBOR::Decoder.new(actual).read_any
    expected_value = ::AWS::Core::CBOR::Decoder.new(::Base64.decode(expected_base64)).read_any
    return if cbor_equal?(actual_value, expected_value)
    raise Mismatch.new("cbor body:\n  expected: #{expected_value.inspect}\n  actual:   #{actual_value.inspect}")
  end

  private def cbor_equal?(a : ::AWS::Core::CBOR::Any, b : ::AWS::Core::CBOR::Any) : Bool
    case a
    when ::Int64, ::UInt64, ::Float64
      return false unless b.is_a?(::Int64 | ::UInt64 | ::Float64)
      x = a.to_f64
      y = b.to_f64
      (x.nan? && y.nan?) || x == y
    when ::Array
      b.is_a?(::Array) && a.size == b.size && a.zip(b).all? { |x, y| cbor_equal?(x, y) }
    when ::Hash
      b.is_a?(::Hash) && a.size == b.size && a.all? { |k, v| b.has_key?(k) && cbor_equal?(v, b[k]) }
    else
      a == b
    end
  end

  # Structural XML comparison, ignoring insignificant whitespace and attribute order.
  private def assert_xml_bodies_match(actual : ::String, expected : ::String)
    actual_tree = canonicalize_xml(actual)
    expected_tree = canonicalize_xml(expected)
    raise Mismatch.new("xml body:\n  expected: #{expected_tree}\n  actual:   #{actual_tree}") unless actual_tree == expected_tree
  end

  # Canonical string form: names, sorted attributes, children, text. Comments
  # and processing instructions are dropped.
  private def canonicalize_xml(source : ::String) : ::String
    source_clean = source.strip
    return "" if source_clean.empty?
    reader = ::XML::Reader.new(source_clean)
    loop do
      break unless reader.read
      break if reader.node_type.element?
    end
    canonicalize_xml_node(reader)
  rescue ex : ::XML::Error
    raise Mismatch.new("xml body unparseable: #{ex.message} -- body=#{source.inspect}")
  end

  # Enters at the opening tag; leaves the reader past the closing tag.
  private def canonicalize_xml_node(reader : ::XML::Reader) : ::String
    name = reader.name
    attrs = [] of {::String, ::String}
    if reader.has_attributes?
      reader.move_to_first_attribute
      loop do
        attrs << {reader.name, reader.value}
        break unless reader.move_to_next_attribute
      end
      reader.move_to_element
    end
    attrs.sort_by!(&.first)
    attr_repr = attrs.map { |k, v| "#{k}=#{v.inspect}" }.join(' ')
    head = attr_repr.empty? ? "<#{name}>" : "<#{name} #{attr_repr}>"

    if reader.empty_element?
      reader.read
      return "#{head}</#{name}>"
    end

    outer_depth = reader.depth
    return "#{head}</#{name}>" unless reader.read
    # Text is kept verbatim (`<s> </s>` is a one-space string) unless the element
    # has element children, in which case the whitespace between them is ignored.
    element_children = [] of ::String
    text_parts = [] of ::String
    until reader.node_type.end_element? && reader.depth == outer_depth
      case reader.node_type
      when .element?
        element_children << canonicalize_xml_node(reader)
      when .text?, .cdata?, .significant_whitespace?
        text_parts << reader.value
        break unless reader.read
      else
        break unless reader.read
      end
    end
    reader.read
    children = element_children.empty? ? text_parts.join : element_children.join
    "#{head}#{children}</#{name}>"
  end

  private def assert_form_bodies_match(actual : ::String, expected : ::String)
    actual_pairs = ::URI::Params.parse(actual).to_a.sort
    expected_pairs = ::URI::Params.parse(expected).to_a.sort
    raise Mismatch.new("form body: expected #{expected_pairs.inspect}, got #{actual_pairs.inspect}") unless actual_pairs == expected_pairs
  end
end
