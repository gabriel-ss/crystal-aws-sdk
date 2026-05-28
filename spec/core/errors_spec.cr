require "../spec_helper"
require "../../src/aws-sdk/core/errors"
require "../../src/aws-sdk/core/region_resolver"
require "../../src/aws-sdk/core/auth"
require "../../src/aws-sdk/core/waiters"
require "../../src/aws-sdk/core/event_stream/decoder"
require "../../src/aws-sdk/core/endpoints/rule_set"
require "../../src/aws-sdk/core/testing/errors"
require "../../src/aws-sdk/appmesh"

# Every SDK error type subclasses `AWS::Error`, so callers can rescue at one
# root without also catching unrelated exceptions.
describe AWS::Error do
  it "is the root of every exception in the SDK except two internal ones" do
    # Neither reaches callers: `ProcessCredentials` and `Waiters.poll` rescue them.
    # `AWS::Codegen` is the generator, not the SDK.
    strays = [] of String
    {% for type in Exception.all_subclasses %}
      {% name = type.name.stringify %}
      {% if name.starts_with?("AWS::") && !name.starts_with?("AWS::Codegen") && !(type <= AWS::Error) %}
        strays << {{ name }}
      {% end %}
    {% end %}
    strays.sort.should eq(["AWS::Auth::BoundedOutputSink::OverflowError", "AWS::Waiters::WaiterUnmatchedError"])
  end

  it "still lets a caller rescue at the more-specific `ServiceError` root for AWS-side errors" do
    # `ServiceError` is for errors the API returned; SDK-side errors such as
    # `ChecksumMismatchError` must not match it.
    rescued_as_service = false
    rescued_as_error = false
    begin
      raise AWS::ChecksumMismatchError.new(algorithm: "SHA256", expected: "x", computed: "y")
    rescue AWS::ServiceError
      rescued_as_service = true
    rescue AWS::Error
      rescued_as_error = true
    end
    rescued_as_service.should be_false
    rescued_as_error.should be_true
  end

  describe "caller-facing classification (ServiceError#retryable?/#throttling?)" do
    # Predicates on errors that use the middleware's classification tables, so
    # callers can make the same retry decision in a `rescue`.

    it "AWS::Error#retryable? and #throttling? default to false" do
      ex = AWS::Error.new("no")
      ex.retryable?.should be_false
      ex.throttling?.should be_false
    end

    it "AWS::NetworkError#retryable? is true (transport failure never landed)" do
      ex = AWS::NetworkError.new(IO::Error.new("connection reset"))
      ex.retryable?.should be_true
      ex.throttling?.should be_false
    end

    it "flags each RETRYABLE_STATUS_CODES status as retryable regardless of code" do
      AWS::ServiceError::RETRYABLE_STATUS_CODES.each do |status|
        ex = AWS::ServiceError.new("failure", http_status_code: status)
        ex.retryable?.should be_true
      end
    end

    it "flags 429 as throttling and every other retryable status as non-throttling" do
      # Only 429 signals throttling by status; 5xx is retryable but not throttling.
      AWS::ServiceError.new("failure", http_status_code: 429).throttling?.should be_true
      AWS::ServiceError.new("failure", http_status_code: 503).throttling?.should be_false
      AWS::ServiceError.new("failure", http_status_code: 408).throttling?.should be_false
    end

    it "flags every hardcoded throttling code as retryable + throttling" do
      AWS::ServiceError::HARDCODED_THROTTLING_CODES.each do |code|
        ex = AWS::ServiceError.new("t", aws_error_code: code, http_status_code: 400)
        ex.retryable?.should be_true
        ex.throttling?.should be_true
      end
    end

    it "matches any Throttl-prefixed code (Smithy service variants)" do
      ["ThrottlingException", "Throttling", "ThrottleThingamajig"].each do |code|
        ex = AWS::ServiceError.new("t", aws_error_code: code, http_status_code: 400)
        ex.retryable?.should be_true
        ex.throttling?.should be_true
      end
    end

    it "flags hardcoded-retryable codes as retryable but NOT throttling" do
      # Transient federation/timeout failures, not rate limiting.
      AWS::ServiceError::HARDCODED_RETRYABLE_CODES.each do |code|
        ex = AWS::ServiceError.new("t", aws_error_code: code, http_status_code: 400)
        ex.retryable?.should be_true
        ex.throttling?.should be_false
      end
    end

    it "flags auth-skew codes as retryable (fresh signing may recover) but NOT throttling" do
      # The middleware's one-retry cap for these is its own policy; the
      # predicate still reports them retryable.
      AWS::ServiceError::HARDCODED_AUTH_SKEW_CODES.each do |code|
        ex = AWS::ServiceError.new("t", aws_error_code: code, http_status_code: 403)
        ex.retryable?.should be_true
        ex.throttling?.should be_false
      end
    end

    it "returns false for a terminal 4xx with an unknown code" do
      ex = AWS::ServiceError.new("nope",
        aws_error_code: "AccessDenied", http_status_code: 403)
      ex.retryable?.should be_false
      ex.throttling?.should be_false
    end

    it "returns false when both http_status_code and aws_error_code are nil" do
      ex = AWS::ServiceError.new("mystery")
      ex.retryable?.should be_false
      ex.throttling?.should be_false
    end
  end
end

describe AWS::ServiceError do
  it "ServiceError threads a `cause:` exception through `#cause`" do
    # Error dispatch wraps parse failures in a typed `ServiceError` and keeps
    # the parse exception as `cause` for debugging.
    parse_failure = ::JSON::ParseException.new("unexpected character", 1, 1)
    typed = AWS::ServiceError.new("ListBuckets failed", cause: parse_failure)
    typed.cause.should be(parse_failure)
  end
end

# The retry middleware classifies the bare stdlib transport exceptions;
# only the failure left after retries is wrapped in AWS::NetworkError.
describe AWS::NetworkError do
  it "carries the underlying transport exception via `cause` and `underlying`" do
    underlying = ::IO::Error.new("connection reset")
    wrapped = AWS::NetworkError.new(underlying)
    wrapped.underlying.should be(underlying)
    wrapped.cause.should be(underlying)
  end

  it "names the underlying class in the message for diagnostics" do
    # IO::Error stands in for every transport type: its constructor is simple.
    wrapped = AWS::NetworkError.new(::IO::Error.new("connection reset"))
    wrapped.message.not_nil!.should contain("IO::Error")
    wrapped.message.not_nil!.should contain("connection reset")
  end
end

describe AWS::EmptyResponseBodyError do
  it "reads x-amzn-requestid (awsJson/restJson form)" do
    response = ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{"x-amzn-requestid" => "abc-restjson"})
    ex = AWS::EmptyResponseBodyError.new("S", "m", response)
    ex.aws_request_id.should eq("abc-restjson")
    ex.aws_extended_request_id.should be_nil
  end

  it "falls back to x-amz-request-id (S3 restXml form) when x-amzn-requestid is absent" do
    # S3 sends `x-amz-request-id`, not awsJson's `x-amzn-requestid`.
    response = ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{
      "x-amz-request-id" => "S3REQ123",
      "x-amz-id-2"       => "extended-S3-id",
    })
    ex = AWS::EmptyResponseBodyError.new("GetObjectResponse", "body", response)
    ex.aws_request_id.should eq("S3REQ123")
    ex.aws_extended_request_id.should eq("extended-S3-id")
  end

  it "prefers x-amzn-requestid when both headers are present (head-of-chain wins)" do
    # If a proxy adds both, the awsJson header wins.
    response = ::HTTP::Client::Response.new(200, body: "", headers: ::HTTP::Headers{
      "x-amzn-requestid" => "awsjson-id",
      "x-amz-request-id" => "s3-id",
    })
    ex = AWS::EmptyResponseBodyError.new("S", "m", response)
    ex.aws_request_id.should eq("awsjson-id")
  end

  # Generated `from_response` raises EmptyResponseBodyError for an empty
  # required structure/union/document `@httpPayload` (`body.presence ||
  # raise`: `Response#body` is a non-nil String). Uses a real generated shape.
  it "fires from codegened from_response on an empty required-structure @httpPayload body (AppMesh CreateMeshResponse)" do
    empty_response = ::HTTP::Client::Response.new(
      200, body: "",
      headers: ::HTTP::Headers{"x-amzn-requestid" => "req-empty"},
    )
    ex = expect_raises(AWS::EmptyResponseBodyError) do
      AWS::AppMesh::CreateMeshResponse.from_response(empty_response)
    end
    ex.aws_request_id.should eq("req-empty")
    ex.message.not_nil!.should contain("CreateMeshResponse")
    ex.message.not_nil!.should contain("mesh")
  end
end
