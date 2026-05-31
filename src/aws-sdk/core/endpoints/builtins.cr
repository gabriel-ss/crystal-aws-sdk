require "uri"
require "socket"
require "./partitions"
require "./rule_set"
require "../sigv4_signer"

module AWS::Endpoints
  # Smithy endpoint rule-set functions, in typed form for the generated
  # resolver. Record-returning functions return NamedTuples so `getAttr`
  # compiles to a field access.
  module Builtins
    extend self

    alias PartitionRecord = NamedTuple(
      name: String,
      dnsSuffix: String,
      dualStackDnsSuffix: String,
      implicitGlobalRegion: String,
      supportsFIPS: Bool,
      supportsDualStack: Bool)

    alias ArnRecord = NamedTuple(
      partition: String,
      service: String,
      region: String,
      accountId: String,
      resourceId: Array(String))

    alias URLRecord = NamedTuple(
      scheme: String,
      authority: String,
      path: String,
      normalizedPath: String,
      isIp: Bool)

    # `aws.partition(region)`; nil for a nil region.
    def aws_partition_typed(region : String?) : PartitionRecord?
      return if region.nil?
      p = Partitions.for(region)
      {
        name:                 p.id,
        dnsSuffix:            p.dns_suffix,
        dualStackDnsSuffix:   p.dual_stack_dns_suffix,
        implicitGlobalRegion: p.implicit_global_region,
        supportsFIPS:         p.supports_fips,
        supportsDualStack:    p.supports_dual_stack,
      }
    end

    ARN_RESOURCE_SPLIT = Regex.new("[:/]")

    # `aws.parseArn(arn)`: `arn:<partition>:<service>:<region>:<account>:<resource>`,
    # with `resourceId` split on `:` and `/`; nil if not an ARN. Fields are
    # kept verbatim (no downcasing), as other AWS SDKs do, since rules
    # compare them with `stringEquals`.
    def aws_parse_arn_typed(arn : String?) : ArnRecord?
      return if arn.nil?
      parts = arn.split(':', 6)
      return unless parts.size == 6
      return unless parts[0] == "arn"
      return if parts[1].empty? || parts[2].empty? || parts[5].empty?
      {
        partition:  parts[1],
        service:    parts[2],
        region:     parts[3],
        accountId:  parts[4],
        resourceId: parts[5].split(ARN_RESOURCE_SPLIT),
      }
    end

    # `parseURL(url)`: nil unless an http(s) URL with a host and no query
    # string, an empty one (`https://x?`) included
    # (https://smithy.io/2.0/additional-specs/rules-engine/standard-library.html#parseurl).
    # A fragment is allowed, as in Java's and Rust's SDKs.
    def parse_url_typed(url : String?) : URLRecord?
      return if url.nil?
      uri = ::URI.parse(url)
      return unless uri.scheme.in?("http", "https")
      return if uri.host.nil?
      return unless uri.query.nil?
      host = uri.host.not_nil!
      port = uri.port
      {
        scheme:         uri.scheme.not_nil!,
        authority:      port.nil? ? host : "#{host}:#{port}",
        path:           uri.path,
        normalizedPath: normalize_url_path(uri.path),
        isIp:           is_ip?(host),
      }
    rescue ::URI::Error
      nil
    end

    # Adds a leading and trailing slash, nothing else: the endpoint URL's
    # path is used verbatim, so no percent-encoding or dot-segment removal
    # (`/pre%20fix` must not become `/pre%2520fix`).
    private def normalize_url_path(path : String) : String
      return "/" if path.empty?
      out = path.starts_with?('/') ? path : "/#{path}"
      out.ends_with?('/') ? out : "#{out}/"
    end

    # IPv6 hosts arrive bracketed (RFC 3986 §3.2.2); the content must still
    # be a valid address.
    private def is_ip?(host : String) : Bool
      if host.starts_with?('[') && host.ends_with?(']')
        return ::Socket::IPAddress.valid_v6?(host[1..-2])
      end
      ::Socket::IPAddress.valid_v4?(host)
    end

    # `substring(str, start, stop, reverse)`: nil when out of range or when
    # the input isn't ASCII, as the spec requires; `reverse` counts from the end.
    def substring_typed(s : String?, start : Int32, stop : Int32, reverse : Bool) : String?
      return if s.nil?
      return unless s.each_char.all?(&.ascii?)
      # A negative start would index from the end in Crystal.
      return if start < 0
      return if start >= stop
      return if stop > s.size
      if reverse
        from = s.size - stop
        to = s.size - start
        s[from...to]
      else
        s[start...stop]
      end
    end

    # `uriEncode`: everything but unreserved characters (A-Z a-z 0-9 - _ . ~)
    # is percent-encoded, as in SigV4's canonical query.
    # `URI.encode_path_segment` would leave `:@!$&'()*+,;=` unescaped.
    def uri_encode_typed(s : String?) : String
      return "" if s.nil?
      percent_encode_unreserved(s)
    end

    private def percent_encode_unreserved(s : String) : String
      String.build do |io|
        s.each_byte do |b|
          if unreserved_byte?(b)
            io.write_byte(b)
          else
            io << '%'
            io << b.to_s(16, upcase: true).rjust(2, '0')
          end
        end
      end
    end

    private def unreserved_byte?(b : UInt8) : Bool
      (b >= 0x30 && b <= 0x39) ||                        # 0-9
        (b >= 0x41 && b <= 0x5A) ||                      # A-Z
        (b >= 0x61 && b <= 0x7A) ||                      # a-z
        b == 0x2D || b == 0x5F || b == 0x2E || b == 0x7E # - _ . ~
    end

    # `stringEquals` / `booleanEquals` — true only when both sides
    # are set and equal; an unset operand never matches.
    def equals_typed(a : String?, b : String?) : Bool
      !a.nil? && !b.nil? && a == b
    end

    def equals_typed(a : Bool?, b : Bool?) : Bool
      !a.nil? && !b.nil? && a == b
    end

    # `isValidHostLabel(value, allowSubDomains)`: RFC 1123 labels, dot-separated
    # when `allowSubDomains`.
    def is_valid_host_label_typed(s : String?, allow_sub_domains : Bool) : Bool
      return false if s.nil?
      labels = allow_sub_domains ? s.split('.') : [s]
      !labels.empty? && labels.all? { |label| valid_host_label?(label) }
    end

    private def valid_host_label?(label : String) : Bool
      return false if label.empty? || label.size > 63
      return false if label.starts_with?('-') || label.ends_with?('-')
      label.chars.all? { |c| c.ascii_alphanumeric? || c == '-' }
    end

    # `aws.isVirtualHostableS3Bucket(bucket, allowSubDomains)`: whether the
    # bucket can be a DNS label in the host. IPv4-literal names never can.
    def aws_is_virtual_hostable_s3_bucket_typed(s : String?, allow_sub_domains : Bool) : Bool
      return false if s.nil?
      if allow_sub_domains
        # Each label 3-63 characters, no overall length cap, as in Go's and
        # JS's SDKs.
        return false if ipv4_literal?(s)
        s.split('.').all? { |label| vhost_label?(label) }
      else
        vhost_segment_no_dots?(s)
      end
    end

    private def vhost_segment_no_dots?(s : String) : Bool
      return false if s.size < 3 || s.size > 63
      return false unless s.chars.all? { |c| c.ascii_lowercase? || c.ascii_number? || c == '-' }
      return false if s.starts_with?('-') || s.ends_with?('-')
      true
    end

    private def vhost_label?(label : String) : Bool
      return false if label.size < 3 || label.size > 63
      return false unless label.chars.all? { |c| c.ascii_lowercase? || c.ascii_number? || c == '-' }
      return false if label.starts_with?('-') || label.ends_with?('-')
      true
    end

    # Any four all-numeric dotted parts; octet ranges aren't checked.
    private def ipv4_literal?(s : String) : Bool
      parts = s.split('.')
      return false unless parts.size == 4
      parts.all? { |p| !p.empty? && p.chars.all?(&.ascii_number?) }
    end

    # Template `{Ref}` splice; an unset value raises `ResolutionError`.
    def typed_template_string(value : String?, ref : String) : String
      raise ResolutionError.new("Undefined template reference `#{ref}`") if value.nil?
      value
    end

    def typed_template_bool(value : Bool?, ref : String) : String
      raise ResolutionError.new("Undefined template reference `#{ref}`") if value.nil?
      value.to_s
    end
  end
end
