require "spec"
require "../../../src/aws-sdk/core/endpoints/builtins"

private alias Builtins = AWS::Endpoints::Builtins

# Per-function corner cases the endpoint-rule test corpus doesn't reach.

describe Builtins do
  describe ".aws_partition_typed" do
    it "returns every field of the region's partition" do
      Builtins.aws_partition_typed("cn-north-1").should eq({
        name:                 "aws-cn",
        dnsSuffix:            "amazonaws.com.cn",
        dualStackDnsSuffix:   "api.amazonwebservices.com.cn",
        implicitGlobalRegion: "cn-northwest-1",
        supportsFIPS:         true,
        supportsDualStack:    true,
      })
    end

    it "returns nil for a nil region" do
      Builtins.aws_partition_typed(nil).should be_nil
    end
  end

  describe ".aws_parse_arn_typed" do
    it "parses a six-segment ARN" do
      r = Builtins.aws_parse_arn_typed("arn:aws:s3:us-east-1:123456789012:accesspoint/my-ap").not_nil!
      r[:partition].should eq("aws")
      r[:service].should eq("s3")
      r[:region].should eq("us-east-1")
      r[:accountId].should eq("123456789012")
      r[:resourceId].should eq(["accesspoint", "my-ap"])
    end

    it "splits resourceId on both ':' and '/'" do
      r = Builtins.aws_parse_arn_typed("arn:aws:iam::123:role/Admin/Path").not_nil!
      r[:resourceId].should eq(["role", "Admin", "Path"])
    end

    it "splits Lambda-style colon-delimited resource (layer:name:version)" do
      # Lambda layer ARNs separate with colons; the IAM fixture above only has `/`.
      r = Builtins.aws_parse_arn_typed("arn:aws:lambda:us-east-1:123:layer:my-layer:1").not_nil!
      r[:resourceId].should eq(["layer", "my-layer", "1"])
    end

    it "returns nil when not enough segments" do
      Builtins.aws_parse_arn_typed("arn:aws:s3:us-east-1:123").should be_nil
    end

    it "returns nil when the prefix isn't 'arn'" do
      Builtins.aws_parse_arn_typed("urn:aws:s3:us-east-1:123:bucket").should be_nil
    end

    # The scheme must be literal lowercase `arn`; partition and service keep
    # their case. Matches smithy-rs, Go v2, and JS v3.
    it "rejects a case-variant scheme" do
      Builtins.aws_parse_arn_typed("ARN:aws:s3:us-east-1:123:bucket").should be_nil
      Builtins.aws_parse_arn_typed("Arn:aws:s3:us-east-1:123:bucket").should be_nil
    end

    it "preserves partition and service case" do
      # The SDK doesn't pre-validate; the service rejects such an ARN.
      r = Builtins.aws_parse_arn_typed("arn:aws:S3:us-east-1:123:bucket").not_nil!
      r[:partition].should eq("aws")
      r[:service].should eq("S3")
      r[:region].should eq("us-east-1")
    end

    it "returns nil when the partition segment is empty" do
      # Otherwise rule sets would dispatch on `partition == ""`.
      Builtins.aws_parse_arn_typed("arn::s3:us-east-1:123:bucket").should be_nil
    end

    it "returns nil when the service segment is empty" do
      # The S3 endpoint rules rely on nil here to fall through to vhost routing.
      Builtins.aws_parse_arn_typed("arn:aws::us-east-1:123:bucket").should be_nil
    end

    it "allows an empty region (used for global services like IAM)" do
      Builtins.aws_parse_arn_typed("arn:aws:iam::123456789012:user/alice").not_nil![:region].should eq("")
    end

    it "returns nil for a nil arn" do
      Builtins.aws_parse_arn_typed(nil).should be_nil
    end
  end

  describe ".parse_url_typed" do
    it "extracts scheme/authority/path/normalizedPath/isIp" do
      r = Builtins.parse_url_typed("https://example.com/foo").not_nil!
      r[:scheme].should eq("https")
      r[:authority].should eq("example.com")
      r[:path].should eq("/foo")
      r[:normalizedPath].should eq("/foo/")
      r[:isIp].should be_false
    end

    it "preserves explicit port in authority" do
      Builtins.parse_url_typed("http://localhost:4566/x").not_nil![:authority].should eq("localhost:4566")
    end

    it "marks IPv4 hosts as isIp = true" do
      Builtins.parse_url_typed("http://10.0.0.1/").not_nil![:isIp].should be_true
    end

    it "marks IPv6 hosts as isIp = true" do
      Builtins.parse_url_typed("http://[::1]/").not_nil![:isIp].should be_true
    end

    it "marks malformed bracketed input (non-IPv6 content) as isIp = false" do
      Builtins.parse_url_typed("http://[invalid-garbage]/").not_nil![:isIp].should be_false
    end

    it "rejects non-HTTP schemes" do
      Builtins.parse_url_typed("ftp://example.com").should be_nil
    end

    # `normalizedPath` only adds a missing leading and trailing `/`, as Rust's
    # `parse_url`, Java's `ParseUrl`, and Ruby's `Endpoints::URL` do. Rules
    # splice it verbatim into the URL; dot segments and encoding are left to
    # SigV4 canonicalization.
    it "does NOT collapse dot-segments — passes them through for the canonical signing step" do
      Builtins.parse_url_typed("https://example.com/foo/../bar/./baz").not_nil![:normalizedPath]
        .should eq("/foo/../bar/./baz/")
    end

    it "does NOT collapse repeated slashes" do
      Builtins.parse_url_typed("https://example.com/foo//bar///baz").not_nil![:normalizedPath]
        .should eq("/foo//bar///baz/")
    end

    it "does NOT double-encode already-encoded segments" do
      # Re-encoding would produce `/pre%2520fix/base/`.
      Builtins.parse_url_typed("https://example.com/pre%20fix/base").not_nil![:normalizedPath]
        .should eq("/pre%20fix/base/")
    end

    it "preserves the path field as the raw URI path" do
      r = Builtins.parse_url_typed("https://example.com/foo/../bar").not_nil!
      r[:path].should eq("/foo/../bar")
      r[:normalizedPath].should eq("/foo/../bar/")
    end

    it "returns nil when the URL carries a query component (spec compliance)" do
      # Smithy's `parseURL` returns none for URLs with a query.
      Builtins.parse_url_typed("https://example.com/path?x=1").should be_nil
    end

    it "returns nil for an empty-query URL (`?` with nothing after it)" do
      # An empty query counts, as in Java (`getQuery() != null`) and Rust
      # (`uri.query().is_some()`).
      Builtins.parse_url_typed("https://example.com?").should be_nil
      Builtins.parse_url_typed("https://example.com/foo?").should be_nil
    end

    it "returns empty `path` and `/` `normalizedPath` for a URL with no path component" do
      # Per the Smithy spec, `path` is the raw path ("" when absent) and
      # `normalizedPath` is at least "/".
      r = Builtins.parse_url_typed("https://example.com").not_nil!
      r[:path].should eq("")
      r[:normalizedPath].should eq("/")
    end

    it "returns `/` for both `path` and `normalizedPath` when the URL ends in a single slash" do
      r = Builtins.parse_url_typed("https://example.com/").not_nil!
      r[:path].should eq("/")
      r[:normalizedPath].should eq("/")
    end

    it "accepts a fragment-bearing URL" do
      # Fragments never reach the server, so they can't corrupt signing. Other
      # SDKs accept them too.
      Builtins.parse_url_typed("https://example.com/path#frag").should_not be_nil
    end

    it "returns nil for a nil url" do
      Builtins.parse_url_typed(nil).should be_nil
    end
  end

  describe ".substring_typed" do
    it "extracts the front slice" do
      Builtins.substring_typed("hello-world", 0, 5, false).should eq("hello")
    end

    it "extracts a slice from the end when reverse is true" do
      Builtins.substring_typed("hello-world", 0, 5, true).should eq("world")
    end

    it "returns nil when start >= stop" do
      Builtins.substring_typed("abc", 2, 2, false).should be_nil
    end

    it "returns nil when stop exceeds the string length" do
      # S3 ARN rules rely on nil here to guard slice bounds.
      Builtins.substring_typed("abc", 0, 10, false).should be_nil
    end

    it "returns nil for a negative start (spec defines substring over non-neg ints)" do
      # Crystal's `s[start...stop]` reads a negative start as offset-from-end.
      Builtins.substring_typed("hello-world", -1, 3, false).should be_nil
      Builtins.substring_typed("hello-world", -5, 2, false).should be_nil
    end

    it "returns nil for non-ASCII input (Smithy spec MUST)" do
      # smithy-rs and smithy-js gate on this; slicing by codepoint would make
      # S3's `substring(Bucket, 0, 6, true)` diverge for unicode bucket names.
      Builtins.substring_typed("héllo", 0, 3, false).should be_nil
    end

    it "returns nil for a nil string" do
      Builtins.substring_typed(nil, 0, 3, false).should be_nil
    end
  end

  describe ".uri_encode_typed" do
    it "percent-encodes reserved chars" do
      Builtins.uri_encode_typed("foo bar/baz").should eq("foo%20bar%2Fbaz")
    end

    it "leaves unreserved chars untouched" do
      Builtins.uri_encode_typed("abc-_.~123").should eq("abc-_.~123")
    end

    # Smithy's uriEncode is SigV4 canonical encoding (unreserved-only), so
    # sub-delims and `:@` are escaped, unlike `URI.encode_path_segment`.
    it "percent-encodes sub-delims (SigV4 unreserved-only)" do
      Builtins.uri_encode_typed("a!b$c&d'e(f)g*h+i,j;k=l")
        .should eq("a%21b%24c%26d%27e%28f%29g%2Ah%2Bi%2Cj%3Bk%3Dl")
    end

    it "percent-encodes `:` and `@`" do
      Builtins.uri_encode_typed("arn:aws:s3:::foo@bar")
        .should eq("arn%3Aaws%3As3%3A%3A%3Afoo%40bar")
    end

    it "returns \"\" for a nil string" do
      Builtins.uri_encode_typed(nil).should eq("")
    end
  end

  describe ".is_valid_host_label_typed" do
    it "accepts a plain DNS label" do
      Builtins.is_valid_host_label_typed("my-bucket", false).should be_true
    end

    it "rejects an empty label" do
      Builtins.is_valid_host_label_typed("", false).should be_false
    end

    it "rejects labels with leading or trailing hyphens" do
      Builtins.is_valid_host_label_typed("-foo", false).should be_false
      Builtins.is_valid_host_label_typed("foo-", false).should be_false
    end

    it "rejects labels longer than 63 chars" do
      Builtins.is_valid_host_label_typed("a" * 64, false).should be_false
      Builtins.is_valid_host_label_typed("a" * 63, false).should be_true
    end

    it "rejects characters outside letters, digits and hyphens" do
      ["my_label", "my label", "h\u00e9llo"].each do |label|
        Builtins.is_valid_host_label_typed(label, false).should be_false
      end
    end

    it "accepts multi-segment hosts when allowSubDomains is true" do
      Builtins.is_valid_host_label_typed("foo.bar.baz", true).should be_true
    end

    it "rejects multi-segment hosts when allowSubDomains is false" do
      Builtins.is_valid_host_label_typed("foo.bar.baz", false).should be_false
    end
  end

  describe ".aws_is_virtual_hostable_s3_bucket_typed" do
    it "accepts a normal lowercase bucket" do
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("my-bucket", false).should be_true
    end

    it "rejects buckets with uppercase letters" do
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("My-Bucket", false).should be_false
    end

    it "rejects buckets with underscores" do
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("my_bucket", false).should be_false
    end

    it "rejects dotted names without allowSubDomains" do
      # The `*.s3.amazonaws.com` certificate doesn't match nested labels.
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("foo.bar", false).should be_false
    end

    it "accepts dotted names when allowSubDomains is true (each label valid)" do
      # Each label must pass the per-label rules (3-63 chars, lowercase alnum and hyphen).
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("logs.my-bucket", true).should be_true
    end

    it "rejects multi-label buckets with short (<3 char) labels under allowSubDomains (spec parity)" do
      # smithy-rs and Go v2 require >= 3 chars per label unconditionally.
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("my.example", true).should be_false
    end

    it "rejects IPv4-literal bucket names" do
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("192.168.100.200", true).should be_false
    end

    it "bounds each label at 3 to 63 chars, not the whole name" do
      # With `allow_sub_domains=false` the whole input is one label; with `true`
      # the 3-63 bound is per label, as in Go and JS.
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("", true).should be_false
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("ab", false).should be_false
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("ab", true).should be_false
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("a" * 64, false).should be_false
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("a" * 64, true).should be_false
      Builtins.aws_is_virtual_hostable_s3_bucket_typed("a." * 32 + "x", true).should be_false
      ["aaa", "a" * 63].each do |bucket|
        Builtins.aws_is_virtual_hostable_s3_bucket_typed(bucket, false).should be_true
        Builtins.aws_is_virtual_hostable_s3_bucket_typed(bucket, true).should be_true
      end
    end

    it "accepts overall-length-over-63 input when each label is legal under allow_sub_domains" do
      bucket = ("a" * 63) + "." + ("b" * 63)
      Builtins.aws_is_virtual_hostable_s3_bucket_typed(bucket, true).should be_true
    end
  end

  describe ".typed_template_string" do
    it "returns the value when non-nil" do
      Builtins.typed_template_string("value", "Region").should eq("value")
    end

    it "raises `ResolutionError` naming the reference on nil" do
      ex = expect_raises(AWS::Endpoints::ResolutionError, /Region/) do
        Builtins.typed_template_string(nil, "Region")
      end
      ex.message.not_nil!.should contain("Undefined template reference")
    end
  end

  describe ".typed_template_bool" do
    it "stringifies true" do
      Builtins.typed_template_bool(true, "UseFIPS").should eq("true")
    end

    it "stringifies false" do
      Builtins.typed_template_bool(false, "UseFIPS").should eq("false")
    end

    it "raises `ResolutionError` on nil" do
      expect_raises(AWS::Endpoints::ResolutionError, /UseFIPS/) do
        Builtins.typed_template_bool(nil, "UseFIPS")
      end
    end
  end
end
