require "../spec_helper"
require "../../src/aws-sdk/core/sigv4_signer"
require "../../src/aws-sdk/core/auth"

private ACCESS_KEY = "AKIDEXAMPLE"
private SECRET_KEY = "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY"
private REGION     = "us-east-1"
private SERVICE    = "service"
private TIMESTAMP  = Time.utc(2015, 8, 30, 12, 36, 0)

private def make_signer(session_token : String? = nil) : AWS::Core::SigV4Signer
  provider = AWS::Auth::StaticCredentials.new(ACCESS_KEY, SECRET_KEY, session_token)
  AWS::Core::SigV4Signer.new(SERVICE, REGION, provider)
end

private def static_credentials
  AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY")
end

describe AWS::Core::SigV4Signer do
  describe "#presigned_url" do
    it "includes X-Amz-Security-Token in the query when the active credentials carry one" do
      # Presigned URLs carry the token in the signed query.
      provider = AWS::Auth::StaticCredentials.new(ACCESS_KEY, SECRET_KEY, "session-tok-abc")
      signer = AWS::Core::SigV4Signer.new(SERVICE, REGION, provider)

      uri = ::URI.parse("https://example.amazonaws.com/path")
      signed = signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP)
      signed.query.not_nil!.should contain("X-Amz-Security-Token=session-tok-abc")
    end

    it "preserves existing query params and signs them alongside the SigV4 ones" do
      uri = ::URI.parse("https://examplebucket.s3.amazonaws.com/key?response-content-type=text%2Fplain")
      signed = make_signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP)
      signed.query.not_nil!.should contain("response-content-type=text%2Fplain")
      signed.query.not_nil!.should contain("X-Amz-Signature=")
    end

    it "caller-supplied non-envelope x-amz-* query params ride through into the signed URL" do
      # Only the presign envelope names are stripped; modeled
      # `x-amz-*` parameters (e.g. `x-amz-request-payer`) are signed.
      uri = ::URI.parse("https://examplebucket.s3.amazonaws.com/key?x-amz-request-payer=requester&x-amz-server-side-encryption=aws%3Akms")
      signed = make_signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP)
      query = signed.query.not_nil!
      query.should contain("x-amz-request-payer=requester")
      query.should contain("x-amz-server-side-encryption=aws%3Akms")
      query.should contain("X-Amz-Signature=")
    end

    it "strips every envelope name on a re-presign, whatever its case" do
      stale = %w[
        X-Amz-Algorithm x-amz-credential X-Amz-Date x-amz-expires X-Amz-SignedHeaders
        X-Amz-Signature X-Amz-Security-Token x-amz-region-set X-Amz-S3session-Token
      ].map { |name| "#{name}=old" }.join('&')
      uri = ::URI.parse("https://examplebucket.s3.amazonaws.com/key?#{stale}&user=keep")
      signed = make_signer(session_token: "fresh").presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP)
      query = signed.query.not_nil!
      query.should_not contain("=old")
      query.should contain("user=keep")
      query.split('&').map(&.partition('=')[0].downcase).sort!.should eq(%w[
        user x-amz-algorithm x-amz-credential x-amz-date x-amz-expires
        x-amz-security-token x-amz-signature x-amz-signedheaders
      ])
    end

    it "accepts expires_in up to 7 days and rejects more" do
      uri = ::URI.parse("https://example.amazonaws.com/key")
      make_signer.presigned_url("GET", uri, expires_in: 7.days, at: TIMESTAMP).query.not_nil!.should contain("X-Amz-Expires=604800")
      expect_raises(AWS::Error, /cap of 7 days/) do
        make_signer.presigned_url("GET", uri, expires_in: 7.days + 1.second, at: TIMESTAMP)
      end
    end

    it "rejects expires_in < 1 second with a typed AWS::Error" do
      # `X-Amz-Expires` is whole seconds, so under 1s the URL is dead on
      # arrival.
      uri = ::URI.parse("https://example.amazonaws.com/key")
      expect_raises(AWS::Error, /at least 1 second/) do
        make_signer.presigned_url("GET", uri, expires_in: (-3600).seconds, at: TIMESTAMP)
      end
      expect_raises(AWS::Error, /at least 1 second/) do
        make_signer.presigned_url("GET", uri, expires_in: 0.seconds, at: TIMESTAMP)
      end
      expect_raises(AWS::Error, /at least 1 second/) do
        make_signer.presigned_url("GET", uri, expires_in: 500.milliseconds, at: TIMESTAMP)
      end
    end

    # A presigned URL dies when its temporary credentials expire, so
    # `X-Amz-Expires` is clamped to their remaining lifetime (as Ruby's
    # `Aws::Sigv4::Signer` does).
    it "clamps X-Amz-Expires to credentials.expiration when the credentials expire sooner" do
      short_creds = AWS::Auth::Credentials.new(
        access_key_id: "AKIDEXAMPLE",
        secret_access_key: "SecretKey",
        session_token: "sess",
        expiration: TIMESTAMP + 60.seconds,
      )
      uri = ::URI.parse("https://example.amazonaws.com/key")
      signed = make_signer.presigned_url(
        "GET", uri, expires_in: 1.hour, at: TIMESTAMP, credentials: short_creds)
      query = signed.query.not_nil!
      query.should contain("X-Amz-Expires=60")
      query.should_not contain("X-Amz-Expires=3600")
    end

    it "leaves X-Amz-Expires alone when the credentials outlast the requested window" do
      long_creds = AWS::Auth::Credentials.new(
        access_key_id: "AKIDEXAMPLE",
        secret_access_key: "SecretKey",
        session_token: "sess",
        expiration: TIMESTAMP + 12.hours,
      )
      uri = ::URI.parse("https://example.amazonaws.com/key")
      signed = make_signer.presigned_url(
        "GET", uri, expires_in: 1.hour, at: TIMESTAMP, credentials: long_creds)
      signed.query.not_nil!.should contain("X-Amz-Expires=3600")
    end

    it "raises when credentials.expiration is at (or before) the signing time" do
      expired_creds = AWS::Auth::Credentials.new(
        access_key_id: "AKIDEXAMPLE",
        secret_access_key: "SecretKey",
        session_token: "sess",
        expiration: TIMESTAMP - 1.second,
      )
      uri = ::URI.parse("https://example.amazonaws.com/key")
      expect_raises(AWS::Error, /credentials expire at/) do
        make_signer.presigned_url(
          "GET", uri, expires_in: 1.hour, at: TIMESTAMP, credentials: expired_creds)
      end
    end

    it "presigned URL uppercases the request method (`get` == `GET` canonicalizes the same)" do
      # The server canonicalizes the method in upper case.
      uri = ::URI.parse("https://example.amazonaws.com/key")
      sig_upper = make_signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP)
        .query.not_nil!.split("X-Amz-Signature=").last
      sig_lower = make_signer.presigned_url("get", uri, expires_in: 60.seconds, at: TIMESTAMP)
        .query.not_nil!.split("X-Amz-Signature=").last
      sig_upper.should eq(sig_lower)
    end

    it "presigned URL omits the port when it matches the scheme's default (port 443 for https)" do
      # An explicit default port (`URI.port == 443`) signs the bare host,
      # like no port at all.
      no_port = ::URI.parse("https://example.amazonaws.com/key")
      explicit_default = ::URI.new("https", "example.amazonaws.com", 443, "/key")
      sig_no_port = make_signer.presigned_url("GET", no_port, expires_in: 60.seconds, at: TIMESTAMP)
        .query.not_nil!.split("X-Amz-Signature=").last
      sig_explicit = make_signer.presigned_url("GET", explicit_default, expires_in: 60.seconds, at: TIMESTAMP)
        .query.not_nil!.split("X-Amz-Signature=").last
      sig_no_port.should eq(sig_explicit)
    end

    it "presigned URL includes the port in the host: line when non-default for the scheme" do
      # A non-default port (e.g. LocalStack) is part of the signed `host:`.
      uri = ::URI.parse("http://localhost:4566/key")
      signed_default_port = make_signer.presigned_url("GET", ::URI.parse("http://localhost/key"), expires_in: 60.seconds, at: TIMESTAMP)
      signed_nondefault = make_signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP)
      sig_default = signed_default_port.query.not_nil!.split("X-Amz-Signature=").last
      sig_nondefault = signed_nondefault.query.not_nil!.split("X-Amz-Signature=").last
      sig_default.should_not eq(sig_nondefault)
    end

    it "presigned URL canonicalizes an empty URI path to / (host root)" do
      no_path = ::URI.parse("https://example.amazonaws.com")
      explicit_root = ::URI.parse("https://example.amazonaws.com/")
      sig_no_path = make_signer.presigned_url("GET", no_path, expires_in: 60.seconds, at: TIMESTAMP)
        .query.not_nil!.split("X-Amz-Signature=").last
      sig_explicit = make_signer.presigned_url("GET", explicit_root, expires_in: 60.seconds, at: TIMESTAMP)
        .query.not_nil!.split("X-Amz-Signature=").last
      sig_no_path.should eq(sig_explicit)
    end

    it "appends X-Amz-Signature as the LAST query param (after computation, not part of signed input)" do
      uri = ::URI.parse("https://example.amazonaws.com/key")
      signed = make_signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP)
      signed.query.not_nil!.split('&').last.should start_with("X-Amz-Signature=")
    end

    describe "modeled headers in the canonical request" do
      # Caller headers (SSE-C, copy-source, content-type) are folded into the
      # canonical headers and `X-Amz-SignedHeaders`, since the recipient
      # verifies against the headers it receives.

      it "includes caller-supplied headers in X-Amz-SignedHeaders (sorted, semicolon-separated)" do
        uri = ::URI.parse("https://example.amazonaws.com/key")
        headers = ::HTTP::Headers{
          "Content-Type"                                    => "text/plain",
          "x-amz-server-side-encryption-customer-algorithm" => "AES256",
        }
        signed = make_signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP, headers: headers)
        params = ::URI::Params.parse(signed.query.not_nil!)
        signed_headers = params["X-Amz-SignedHeaders"]
        parts = signed_headers.split(';')
        parts.should eq(parts.sort)
        parts.should contain("host")
        parts.should contain("content-type")
        parts.should contain("x-amz-server-side-encryption-customer-algorithm")
      end

      it "produces a DIFFERENT signature when modeled headers participate" do
        uri = ::URI.parse("https://example.amazonaws.com/key")
        sig_no_headers = make_signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP)
        sig_with_headers = make_signer.presigned_url(
          "GET", uri, expires_in: 60.seconds, at: TIMESTAMP,
          headers: ::HTTP::Headers{"x-amz-server-side-encryption-customer-algorithm" => "AES256"},
        )
        sig_a = ::URI::Params.parse(sig_no_headers.query.not_nil!)["X-Amz-Signature"]
        sig_b = ::URI::Params.parse(sig_with_headers.query.not_nil!)["X-Amz-Signature"]
        sig_a.should_not eq(sig_b)
      end

      it "ignores caller `host` header (URI-derived host is authoritative)" do
        # The URI's host is signed, matching the wire request.
        uri = ::URI.parse("https://example.amazonaws.com/key")
        without = make_signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP)
        with_host = make_signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP, headers: ::HTTP::Headers{"Host" => "evil.example.com"})
        a = ::URI::Params.parse(without.query.not_nil!)["X-Amz-Signature"]
        b = ::URI::Params.parse(with_host.query.not_nil!)["X-Amz-Signature"]
        a.should eq(b)
      end

      it "ignores caller-supplied SigV4 envelope keys (X-Amz-Date / Security-Token / Content-Sha256)" do
        # Stale envelope headers would collide with the fresh query params.
        uri = ::URI.parse("https://example.amazonaws.com/key")
        without = make_signer.presigned_url("GET", uri, expires_in: 60.seconds, at: TIMESTAMP)
        with_stale = make_signer.presigned_url(
          "GET", uri, expires_in: 60.seconds, at: TIMESTAMP,
          headers: ::HTTP::Headers{
            "X-Amz-Date"           => "20991231T000000Z",
            "X-Amz-Content-Sha256" => "stale",
            "X-Amz-Security-Token" => "stale-token",
          },
        )
        a = ::URI::Params.parse(without.query.not_nil!)["X-Amz-Signature"]
        b = ::URI::Params.parse(with_stale.query.not_nil!)["X-Amz-Signature"]
        a.should eq(b)
      end
    end

    # Per-call service/region overrides, as in `sign`.
    it "accepts service: override and threads it into X-Amz-Credential scope" do
      uri = ::URI.parse("https://obj.s3-object-lambda.us-east-1.amazonaws.com/key")
      signed = make_signer.presigned_url(
        "GET", uri,
        expires_in: 60.seconds,
        at: TIMESTAMP,
        service: "s3-object-lambda",
      )
      query = signed.query.not_nil!
      query.should contain("%2Fs3-object-lambda%2Faws4_request")
      query.should_not contain("%2Fs3%2Faws4_request")
    end

    it "accepts region: override and threads it into X-Amz-Credential scope" do
      uri = ::URI.parse("https://ap.s3.eu-west-1.amazonaws.com/key")
      signed = make_signer.presigned_url(
        "GET", uri,
        expires_in: 60.seconds,
        at: TIMESTAMP,
        region: "eu-west-1",
      )
      # `make_signer` uses the test-suite service name `service`.
      signed.query.not_nil!.should contain("%2Feu-west-1%2Fservice%2Faws4_request")
    end

    # Non-S3 SigV4 presigning signs SHA256(""), not S3's `UNSIGNED-PAYLOAD`.
    it "SigV4Signer#presigned_url defaults payload_hash to EMPTY_PAYLOAD_HASH" do
      signer = AWS::Core::SigV4Signer.new("rds-db", "us-east-1", static_credentials)
      fixed_at = Time.utc(2026, 1, 1, 0, 0, 0)
      uri = URI.parse("https://rds-db.us-east-1.amazonaws.com/")

      default_url = signer.presigned_url(method: "GET", uri: uri, expires_in: 15.minutes, at: fixed_at)
      explicit_empty_url = signer.presigned_url(method: "GET", uri: uri, expires_in: 15.minutes, at: fixed_at, payload_hash: AWS::Core::SigV4Signer::EMPTY_PAYLOAD_HASH)
      unsigned_url = signer.presigned_url(method: "GET", uri: uri, expires_in: 15.minutes, at: fixed_at, payload_hash: AWS::Core::SigV4Signer::UNSIGNED_PAYLOAD)

      default_sig = ::URI::Params.parse(default_url.query.not_nil!)["X-Amz-Signature"]
      explicit_empty_sig = ::URI::Params.parse(explicit_empty_url.query.not_nil!)["X-Amz-Signature"]
      unsigned_sig = ::URI::Params.parse(unsigned_url.query.not_nil!)["X-Amz-Signature"]

      default_sig.should eq(explicit_empty_sig)
      default_sig.should_not eq(unsigned_sig)
    end

    describe "S3" do
      s3_creds = AWS::Auth::StaticCredentials.new(
        "AKIAIOSFODNN7EXAMPLE",
        "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY",
      )
      s3_signer = AWS::Core::SigV4Signer.new("s3", "us-east-1", s3_creds)
      s3_time = Time.utc(2013, 5, 24)

      it "reproduces the AWS-documented S3 presigned-URL signature" do
        # https://docs.aws.amazon.com/AmazonS3/latest/API/sigv4-query-string-auth.html
        # The 86400-second GET example. S3 presigns with `UNSIGNED-PAYLOAD`,
        # which direct signer callers pass themselves.
        url = s3_signer.presigned_url(
          method: "GET",
          uri: URI.parse("https://examplebucket.s3.amazonaws.com/test.txt"),
          expires_in: 86_400.seconds,
          at: s3_time,
          payload_hash: AWS::Core::SigV4Signer::UNSIGNED_PAYLOAD,
        )
        params = URI::Params.parse(url.query.not_nil!)
        params["X-Amz-Signature"].should eq("aeeed9bbccd4d02ee5c0109b86d86835f995330da4c265957d157751f604d404")
        params["X-Amz-Credential"].should eq("AKIAIOSFODNN7EXAMPLE/20130524/us-east-1/s3/aws4_request")
        params["X-Amz-Expires"].should eq("86400")
        params["X-Amz-SignedHeaders"].should eq("host")
      end

      it "presigns a pre-encoded S3 path against the single-encoded canonical form" do
        # No AWS vector covers an encoded key, so the expected signature is
        # recomputed from the canonical request (path verbatim).
        url = s3_signer.presigned_url(
          method: "GET",
          uri: URI.parse("https://examplebucket.s3.amazonaws.com/my%20key.txt"),
          expires_in: 900.seconds,
          at: s3_time,
          payload_hash: AWS::Core::SigV4Signer::UNSIGNED_PAYLOAD,
        )
        canonical_query = "X-Amz-Algorithm=AWS4-HMAC-SHA256" \
                          "&X-Amz-Credential=AKIAIOSFODNN7EXAMPLE%2F20130524%2Fus-east-1%2Fs3%2Faws4_request" \
                          "&X-Amz-Date=20130524T000000Z&X-Amz-Expires=900&X-Amz-SignedHeaders=host"
        canonical = "GET\n" \
                    "/my%20key.txt\n" \
                    "#{canonical_query}\n" \
                    "host:examplebucket.s3.amazonaws.com\n" \
                    "\n" \
                    "host\n" \
                    "UNSIGNED-PAYLOAD"
        expected = s3_signer.signature(s3_signer.string_to_sign(canonical, s3_time), s3_time, s3_creds.credentials)
        URI::Params.parse(url.query.not_nil!)["X-Amz-Signature"].should eq(expected)
      end
    end
  end

  describe ".session_token_query_param" do
    it "capital-Cases each dashed segment, preserving the AWS-published S3 Express form" do
      # `S3session`, not `S3Session`: `String#camelcase` would produce the wrong name.
      AWS::Core::SigV4Signer.session_token_query_param("x-amz-security-token").should eq("X-Amz-Security-Token")
      AWS::Core::SigV4Signer.session_token_query_param("x-amz-s3session-token").should eq("X-Amz-S3session-Token")
    end
  end
end
