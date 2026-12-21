require "../../spec_helper"
require "log/spec"
require "../../support/stub_http"
require "../../support/middleware_context"
require "../../../src/aws-sdk/account"
require "../../../src/aws-sdk/dynamodb"
require "../../../src/aws-sdk/s3"
require "../../../src/aws-sdk/sso"
require "../../../src/aws-sdk/sts"
require "../../../src/aws-sdk/core/clients/pooled_client"
require "../../../src/aws-sdk/core/clients/trailer_request"
require "../../../src/aws-sdk/core/checksums/hashing_io"

# Request building, dispatch and connection handling. See also
# pooled_client_streaming_spec.cr and pooled_client_retry_config_spec.cr.

private def make_context : ::AWS::Middleware::Context
  MiddlewareSpecHelpers.context
end

# Cancels the operation while its credentials are being fetched, as a timeout
# firing during a slow refresh does.
private class CancellingCredentials
  include AWS::Auth::CredentialProvider

  def credentials : AWS::Auth::Credentials
    AWS::CancellationContext.snapshot_current_stack.each do |frame|
      frame.scope.cancel! if frame.is_a?(AWS::Middleware::Context)
    end
    AWS::Auth::Credentials.new(access_key_id: "AKID", secret_access_key: "secret")
  end
end

# Uploads `body` with S3 PutObject. Returns the `Connection` header sent and the
# connections left idle afterwards; the response itself allows keep-alive.
private def upload(body : IO) : {String?, Int32}
  client = AWS::S3::Client.new(AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
  ))
  connection : String? = nil
  host = ""
  StubHTTP.wrap do
    StubHTTP.stub(:any, /.*/).to_return do |request|
      connection = request.headers["Connection"]?
      host = request.headers["Host"]
      ::HTTP::Client::Response.new(200, body: "")
    end
    client.put_object(AWS::S3::PutObjectRequest.new(bucket: "b", key: "k", body: body))
  end
  {connection, client.@connection_pool.pool_for(host).idle_count}
end

describe AWS::PooledClient do
  # What a client caches while it signs must not reach a log.
  it "prints no secret after it has sent requests" do
    session = <<-XML
      <CreateSessionResult><Credentials><AccessKeyId>ASIA</AccessKeyId><SecretAccessKey>raw-session-secret</SecretAccessKey><SessionToken>raw-session-token</SessionToken><Expiration>2099-01-01T00:00:00Z</Expiration></Credentials></CreateSessionResult>
      XML
    config = AWS::Config.new(region: "us-west-2", credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "raw-secret-key", "raw-token"))
    client = AWS::S3::Client.new(config)
    StubHTTP.wrap do
      StubHTTP.stub(:get, /session/).to_return(body: session)
      StubHTTP.stub(:any, /.*/).to_return(body: "")
      client.head_bucket(bucket: "plain")
      client.head_bucket(bucket: "logs--usw2-az1--x-s3")
      client.head_bucket(bucket: "arn:aws:s3::123456789012:accesspoint/mfzwi23gnjvgw.mrap")
    end
    [client.inspect, client.pretty_inspect].each(&.should_not(match(/raw-/)))
  end

  # REST queries are encoded per RFC 3986 (`%20` for space, `%2B` for `+`), not
  # form encoding: the protocol tests ("RestJsonQueryStringEscaping") expect it,
  # and SigV4 canonicalizes that way.
  describe ".build_rfc3986_query" do
    it "encodes space as %20 (not +)" do
      params = URI::Params.new
      params.add("k", "a b")
      out = AWS::PooledClient.build_rfc3986_query(nil, params)
      out.should eq("k=a%20b")
    end

    it "encodes literal + as %2B" do
      params = URI::Params.new
      params.add("v", "1+2")
      out = AWS::PooledClient.build_rfc3986_query(nil, params)
      out.should eq("v=1%2B2")
    end

    it "leaves RFC 3986 unreserved bytes raw (A-Z a-z 0-9 - _ . ~)" do
      params = URI::Params.new
      params.add("k", "Aa1-_.~")
      out = AWS::PooledClient.build_rfc3986_query(nil, params)
      out.should eq("k=Aa1-_.~")
    end

    it "merges an existing path-template query (e.g. `?x-id=GetObject`) with new params" do
      # S3 paths may embed `?x-id=GetObject`; the merge keeps it without a form
      # decode/encode round trip, which would corrupt a literal `+`.
      params = URI::Params.new
      params.add("partNumber", "1")
      out = AWS::PooledClient.build_rfc3986_query("x-id=GetObject", params)
      out.should eq("x-id=GetObject&partNumber=1")
    end

    it "decodes %XX in the existing query before re-encoding (round-trip safe)" do
      # An upstream `%20` stays `%20`.
      params = URI::Params.new
      out = AWS::PooledClient.build_rfc3986_query("k=hello%20world", params)
      out.should eq("k=hello%20world")
    end

    it "preserves literal `+` in the existing query (does NOT decode it to space)" do
      # `URI.decode` keeps `+` literal; only form decoding turns it into a space.
      params = URI::Params.new
      out = AWS::PooledClient.build_rfc3986_query("k=a+b", params)
      # `+` is outside the unreserved set, so it encodes as `%2B`.
      out.should eq("k=a%2Bb")
    end

    it "handles a multi-value param (URI::Params preserves order)" do
      params = URI::Params.new
      params.add("tag", "alpha")
      params.add("tag", "bravo")
      out = AWS::PooledClient.build_rfc3986_query(nil, params)
      out.should eq("tag=alpha&tag=bravo")
    end

    it "preserves bare literal query keys (no `=`) from the existing path template" do
      # `@http.uri` may declare a bare literal key (S3
      # `GetBucketAnalyticsConfiguration`: `?analytics`). S3 matches it exactly,
      # so it must not become `analytics=`.
      out = AWS::PooledClient.build_rfc3986_query("analytics&x-id=GetBucketAnalyticsConfiguration", URI::Params.new)
      out.should eq("analytics&x-id=GetBucketAnalyticsConfiguration")
    end

    it "preserves bare literal alongside merged params" do
      out = AWS::PooledClient.build_rfc3986_query("analytics", URI::Params{"id" => "foo"})
      out.should eq("analytics&id=foo")
    end

    it "encodes Smithy timestamp colons (`:` → `%3A`) — protocol-test convention" do
      params = URI::Params.new
      params.add("Timestamp", "1970-01-01T00:00:01Z")
      out = AWS::PooledClient.build_rfc3986_query(nil, params)
      out.should eq("Timestamp=1970-01-01T00%3A00%3A01Z")
    end

    it "build_rfc3986_query — operation params win on key collision" do
      params = ::URI::Params.new
      params.add("k", "from-request")
      merged = AWS::PooledClient.build_rfc3986_query("k=baked&other=keep", params)
      merged.should contain("k=from-request")
      merged.should contain("other=keep")
      merged.should_not contain("k=baked")
      merged.scan("k=").size.should eq(1)
    end
  end

  describe "REST Content-Type" do
    # AWS rejects a second Content-Type value, so the caller's must replace the
    # generated default rather than join it.
    it "sends only the caller's Content-Type when the input sets one" do
      client = AWS::S3::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
      ))
      sent = [] of String
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |request|
          sent = request.headers.get("Content-Type")
          ::HTTP::Client::Response.new(200, body: "")
        end
        client.put_object(AWS::S3::PutObjectRequest.new(bucket: "b", key: "k", body: IO::Memory.new("png"), content_type: "image/png"))
      end
      sent.should eq(["image/png"])
    end
  end

  # Stdlib `HTTP::Client` resends once, rewinding the body to 0, when a
  # keep-alive connection closes during write. That bypasses retry bookkeeping
  # and corrupts seeked IOs, `HashingIO`, and `TrailerRequest` bodies, so such
  # requests get `Connection: close`.
  describe ".disable_keepalive_for_risky_body!" do
    it "sets Connection: close on a seeked IO body" do
      io = IO::Memory.new("hello world")
      io.pos = 4
      request = HTTP::Request.new("PUT", "/", body: io)
      AWS::PooledClient.disable_keepalive_for_risky_body!(request)
      request.headers["Connection"]?.should eq("close")
    end

    it "sets Connection: close on a RequestHashingIO body" do
      inner = IO::Memory.new("hello")
      body = AWS::Core::RequestHashingIO.new(inner, "SHA256")
      request = HTTP::Request.new("PUT", "/", body: body)
      AWS::PooledClient.disable_keepalive_for_risky_body!(request)
      request.headers["Connection"]?.should eq("close")
    end

    it "sets Connection: close on a TrailerRequest" do
      inner = IO::Memory.new("data")
      hashing = AWS::Core::RequestHashingIO.new(inner, "SHA256")
      request = AWS::Core::TrailerRequest.new(
        "PUT", "/",
        headers: HTTP::Headers.new,
        hashing_body: hashing,
        trailer_header_name: "x-amz-checksum-sha256",
      )
      AWS::PooledClient.disable_keepalive_for_risky_body!(request)
      request.headers["Connection"]?.should eq("close")
    end

    it "leaves Connection alone for a plain unseeked IO::Memory body" do
      request = HTTP::Request.new("POST", "/", body: IO::Memory.new("payload"))
      AWS::PooledClient.disable_keepalive_for_risky_body!(request)
      request.headers["Connection"]?.should be_nil
    end

    it "leaves Connection alone for a String body" do
      request = HTTP::Request.new("POST", "/", body: "payload")
      AWS::PooledClient.disable_keepalive_for_risky_body!(request)
      request.headers["Connection"]?.should be_nil
    end

    # `IO#pos` exists on every IO but raises on pipes / sockets (ESPIPE); an
    # unknown position counts as risky.
    it "sets Connection: close on a non-seekable IO body (pipe / socket)" do
      reader, writer = IO.pipe
      writer.puts "streamy"
      writer.close
      request = HTTP::Request.new("POST", "/", body: reader)
      AWS::PooledClient.disable_keepalive_for_risky_body!(request)
      request.headers["Connection"]?.should eq("close")
    ensure
      reader.try(&.close) rescue nil
    end

    it "respects a caller-supplied Connection header" do
      io = IO::Memory.new("data")
      io.pos = 2
      headers = HTTP::Headers{"Connection" => "keep-alive"}
      request = HTTP::Request.new("PUT", "/", headers: headers, body: io)
      AWS::PooledClient.disable_keepalive_for_risky_body!(request)
      # An explicit caller header is kept.
      request.headers["Connection"]?.should eq("keep-alive")
    end

    describe "dispatching a risky body" do
      it "sends Connection: close and discards the connection" do
        body = IO::Memory.new("hello world")
        body.pos = 4
        upload(body).should eq({"close", 0})
      end

      it "keeps the connection for a body stdlib can resend" do
        upload(IO::Memory.new("hello world")).should eq({nil, 1})
      end
    end
  end

  # `IO::Sized` returns short at EOF without raising when a server closes
  # mid-body. Comparing declared and delivered bytes raises an IO::Error, which
  # buffered dispatch can safely retry.
  describe ".raise_on_truncated_body!" do
    it "raises IO::Error when delivered bytes are less than the declared Content-Length" do
      headers = ::HTTP::Headers{"Content-Length" => "100"}
      response = ::HTTP::Client::Response.new(200, body: "short", headers: headers)
      ex = expect_raises(::IO::Error, /truncated/) do
        AWS::PooledClient.raise_on_truncated_body!(response, "GET")
      end
      ex.message.not_nil!.should contain("Content-Length=100")
      ex.message.not_nil!.should contain("5 bytes")
    end

    it "passes when delivered bytes match the declared Content-Length" do
      headers = ::HTTP::Headers{"Content-Length" => "5"}
      response = ::HTTP::Client::Response.new(200, body: "short", headers: headers)
      AWS::PooledClient.raise_on_truncated_body!(response, "GET")
    end

    it "raises IO::Error when more bytes arrive than the declared Content-Length" do
      response = ::HTTP::Client::Response.new(200, body: "short", headers: ::HTTP::Headers{"Content-Length" => "3"})
      expect_raises(::IO::Error, /Content-Length=3 but delivered 5 bytes/) do
        AWS::PooledClient.raise_on_truncated_body!(response, "GET")
      end
    end

    it "skips the check on chunked transfer encoding (no fixed length)" do
      headers = ::HTTP::Headers{
        "Transfer-Encoding" => "chunked",
        "Content-Length"    => "100",
      }
      response = ::HTTP::Client::Response.new(200, body: "short", headers: headers)
      AWS::PooledClient.raise_on_truncated_body!(response, "GET")
    end

    it "skips the check when Content-Length is absent" do
      response = ::HTTP::Client::Response.new(200, body: "anything")
      AWS::PooledClient.raise_on_truncated_body!(response, "GET")
    end

    it "skips the check when Content-Length is malformed" do
      # Bad server headers are not our error to raise.
      headers = ::HTTP::Headers{"Content-Length" => "not-a-number"}
      response = ::HTTP::Client::Response.new(200, body: "x", headers: headers)
      AWS::PooledClient.raise_on_truncated_body!(response, "GET")
    end

    it "skips the check for HEAD responses (RFC 9110 §9.3.2: HEAD carries GET's Content-Length with an empty body)" do
      # HeadObject / HeadBucket return the object's length with no body.
      headers = ::HTTP::Headers{"Content-Length" => "1024"}
      response = ::HTTP::Client::Response.new(200, body: "", headers: headers)
      AWS::PooledClient.raise_on_truncated_body!(response, "HEAD")
    end

    it "skips the check for 204 No Content (per RFC 9110 §6.4.1 no message body is carried)" do
      # The stdlib rejects a body on 204/304/1xx, so body is nil while
      # Content-Length still arrives.
      headers = ::HTTP::Headers{"Content-Length" => "42"}
      response = ::HTTP::Client::Response.new(204, body: nil, headers: headers)
      AWS::PooledClient.raise_on_truncated_body!(response, "GET")
    end

    it "skips the check for 304 Not Modified (Content-Length reflects the entity that would have been sent)" do
      headers = ::HTTP::Headers{"Content-Length" => "500"}
      response = ::HTTP::Client::Response.new(304, body: nil, headers: headers)
      AWS::PooledClient.raise_on_truncated_body!(response, "GET")
    end

    it "skips the check for 1xx informational statuses" do
      headers = ::HTTP::Headers{"Content-Length" => "42"}
      response = ::HTTP::Client::Response.new(100, body: nil, headers: headers)
      AWS::PooledClient.raise_on_truncated_body!(response, "GET")
    end
  end

  # When a timeout wins its race, the work fiber can keep walking the pipeline
  # after the caller saw the timeout. Every attempt calls the guard before
  # sending, so a cancelled request never reaches the server, nor duplicates the
  # retry of a timed-out attempt.
  describe ".guard_pre_wire_cancel!" do
    it "raises RequestCancelledError when ctx.cancelled? is true" do
      # The timeout set the flag before the work fiber reached the terminal.
      ctx = make_context
      ctx.scope.cancel!
      ex = expect_raises(AWS::RequestCancelledError) do
        AWS::PooledClient.guard_pre_wire_cancel!(ctx)
      end
      # Distinguishes it from a cancel after the request was on the wire.
      ex.message.not_nil!.should contain("before wire send")
    end

    it "no-ops on a fresh context (the hot path — overwhelming majority of dispatches)" do
      ctx = make_context
      ctx.cancelled?.should be_false
      AWS::PooledClient.guard_pre_wire_cancel!(ctx) # must not raise
    end

    it "stops a request cancelled while it was being signed from being sent" do
      client = AWS::STS::Client.new(AWS::Config.new(region: "us-east-1", credentials_provider: CancellingCredentials.new))
      sent = 0
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_request|
          sent += 1
          ::HTTP::Client::Response.new(200, body: "")
        end
        expect_raises(AWS::RequestCancelledError, /before wire send/) do
          client.get_caller_identity(AWS::STS::GetCallerIdentityRequest.new)
        end
      end
      sent.should eq(0)
    end

    it "guard_pre_wire_cancel! raises when attempt_cancelled? is set" do
      ctx = make_context
      ctx.__attempt_cancel!
      expect_raises(AWS::RequestCancelledError, /before wire send/) do
        AWS::PooledClient.guard_pre_wire_cancel!(ctx)
      end
    end

    it "guard passes for a retry of a timed-out attempt" do
      ctx = make_context
      ctx.__attempt_cancel!
      AWS::PooledClient.guard_pre_wire_cancel!(ctx.clone_for_new_attempt)
    end
  end

  # Each operation's `exec` logs the response body once, after `dispatch`; the
  # count assertion catches a duplicate per-op log line.
  describe "#log_response_body" do
    it "emits one debug entry per exec call, carrying the operation name and body" do
      StubHTTP.wrap do
        StubHTTP.stub(:post, "https://dynamodb.us-east-1.amazonaws.com/")
          .to_return(status: 200, body: %({"TableNames":["t1","t2"]}))

        config = AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        )
        client = AWS::DynamoDB::Client.new(config)

        ::Log.capture("aws", level: ::Log::Severity::Debug) do |entries|
          client.list_tables(AWS::DynamoDB::ListTablesRequest.new)
          # The operation name is `.inspect`ed so a `"` can't break the line.
          entries.check(:debug, /Operation "ListTables" responded with:\n\{"TableNames":\["t1","t2"\]\}/)
          # `.check` consumes the match; a second check must find nothing.
          expect_raises(::Spec::AssertionFailed) do
            entries.check(:debug, /Operation "ListTables" responded with/)
          end
        end
      end
    end

    # Operations whose output carries Smithy `@sensitive` members (STS
    # Credentials, SSO RoleCredentials, Cognito AuthenticationResultType) get
    # `OperationTraits.response_contains_sensitive`, and only a redacted
    # summary is logged.
    it "redacts the response body for operations whose output transitively carries @sensitive" do
      sts_xml = <<-XML
        <AssumeRoleResponse xmlns="https://sts.amazonaws.com/doc/2011-06-15/">
          <AssumeRoleResult>
            <Credentials>
              <AccessKeyId>ASIA_LEAK</AccessKeyId>
              <SecretAccessKey>this-must-not-leak-to-logs</SecretAccessKey>
              <SessionToken>nor-must-this</SessionToken>
              <Expiration>2099-01-01T00:00:00Z</Expiration>
            </Credentials>
          </AssumeRoleResult>
        </AssumeRoleResponse>
        XML

      StubHTTP.wrap do
        StubHTTP.stub(:post, /sts\./).to_return(status: 200, body: sts_xml)
        config = AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        )
        client = AWS::STS::Client.new(config)

        ::Log.capture("aws", level: ::Log::Severity::Debug) do |entries|
          client.assume_role(AWS::STS::AssumeRoleRequest.new(
            role_arn: "arn:aws:iam::111122223333:role/Target",
            role_session_name: "ci",
          ))
          # Operation name, status, and byte count only.
          entries.check(:debug, /Operation "AssumeRole" responded with status 200 \(body redacted/)
        end
      end
    end

    it "redacts SSO GetRoleCredentials too (RoleCredentials carries @sensitive members)" do
      sso_body = %({"roleCredentials":{"accessKeyId":"ASIA","secretAccessKey":"shh","sessionToken":"shh-too","expiration":1}})
      StubHTTP.wrap do
        StubHTTP.stub(:get, /portal\.sso\./).to_return(status: 200, body: sso_body)
        config = AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        )
        client = AWS::SSO::Client.new(config)

        ::Log.capture("aws", level: ::Log::Severity::Debug) do |entries|
          begin
            client.get_role_credentials(AWS::SSO::GetRoleCredentialsRequest.new(
              role_name: "r", account_id: "111122223333", access_token: "t",
            ))
          rescue
            # Only the log line matters here.
          end
          entries.check(:debug, /Operation "GetRoleCredentials" responded with status 200 \(body redacted/)
        end
      end
    end

    it "redacts response bodies of operations whose modeled ERROR bodies contain @sensitive members" do
      # The flag covers modeled errors too: Account's `PutAccountName`
      # ValidationException.message is `SensitiveString`.
      StubHTTP.wrap do
        StubHTTP.stub(:post, /account\./).to_return(
          status: 400,
          body: %({"__type":"com.amazonaws.account#ValidationException","message":"SECRET-IN-ERROR"}),
        )
        config = AWS::Config.new(
          region: "us-east-1",
          credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
        )
        client = AWS::Account::Client.new(config)

        ::Log.capture("aws", level: ::Log::Severity::Debug) do |entries|
          begin
            client.put_account_name(AWS::Account::PutAccountNameRequest.new(account_name: "x"))
          rescue
            # The raise is expected; only the log line matters.
          end
          entries.check(:debug, /Operation "PutAccountName" responded with status 400 \(body redacted/)
        end
      end
    end
  end

  describe "#close" do
    it "closes pooled connections, refuses later calls, and is idempotent" do
      client = AWS::STS::Client.new(AWS::Config.new(
        region: "us-east-1",
        credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
      ))
      StubHTTP.wrap do
        # A block, because the hash form adds `Connection: close`.
        StubHTTP.stub(:any, /.*/).to_return { |_request| ::HTTP::Client::Response.new(200, body: "") }
        client.get_caller_identity(AWS::STS::GetCallerIdentityRequest.new)
        pool = client.@connection_pool.pool_for(nil)
        pool.idle_count.should eq(1)

        client.close
        client.close
        pool.size.should eq(0)
        expect_raises(AWS::ClientClosedError) do
          client.get_caller_identity(AWS::STS::GetCallerIdentityRequest.new)
        end
      end
    end
  end
end

describe AWS::Config::HTTP do
  it "defaults to 12 seconds (below S3's ~20s idle keep-alive drop)" do
    AWS::Config::HTTP.new.idle_timeout.should eq(12.seconds)
  end
end
