require "../../spec_helper"
require "../../support/stub_http"
require "../../../src/aws-sdk/queryprotocol"
require "../../../src/aws-sdk/sts"
require "../../../src/aws-sdk/core/clients/query"

private def query_probe : ::AWS::QueryProtocol::Client
  ::AWS::QueryProtocol::Client.new(::AWS::Config.new(
    region: "us-east-1",
    credentials_provider: ::AWS::CredentialsResolver.static("AKID", "secret"),
  ))
end

# The awsQuery / ec2Query error parsers turn a malformed body (proxy HTML,
# truncated 5xx) into a body preview as `message`.
describe AWS::QueryClient do
  describe ".parse_error_envelope" do
    it "extracts code/type/message/request_id from a well-formed envelope" do
      body = <<-XML
        <?xml version="1.0"?>
        <ErrorResponse>
          <Error>
            <Code>ThrottlingException</Code>
            <Type>Sender</Type>
            <Message>Rate exceeded</Message>
          </Error>
          <RequestId>abc-123</RequestId>
        </ErrorResponse>
        XML
      env = AWS::QueryClient.parse_error_envelope(body)
      env.code.should eq("ThrottlingException")
      env.type.should eq("Sender")
      env.message.should eq("Rate exceeded")
      env.request_id.should eq("abc-123")
    end

    it "stashes a body preview as `message` when XML parsing fails" do
      # Up to 256 characters of the raw body, so the error says more than "HTTP 502".
      html_body = "<html><head><title>502 Bad Gateway</title></head><body><h1>502 Bad Gateway</h1></body></html>"
      env = AWS::QueryClient.parse_error_envelope(html_body)
      env.code.should be_nil
      env.message.not_nil!.should contain("502 Bad Gateway")
    end

    it "truncates the body preview to 256 characters plus an ellipsis" do
      AWS::QueryClient.parse_error_envelope("A" * 1024).message.should eq("A" * 256 + "…")
    end

    it "parses a namespace-prefixed envelope (sts:ErrorResponse / sts:Code / …)" do
      # STS prefixes every element with `sts:`; matching on `local_name` instead
      # of `reader.name` finds them.
      body = <<-XML
        <?xml version="1.0"?>
        <sts:ErrorResponse xmlns:sts="https://sts.amazonaws.com/doc/2011-06-15/">
          <sts:Error>
            <sts:Code>Throttling</sts:Code>
            <sts:Type>Sender</sts:Type>
            <sts:Message>Rate exceeded</sts:Message>
          </sts:Error>
          <sts:RequestId>sts-req-7</sts:RequestId>
        </sts:ErrorResponse>
        XML
      env = AWS::QueryClient.parse_error_envelope(body)
      env.code.should eq("Throttling")
      env.type.should eq("Sender")
      env.message.should eq("Rate exceeded")
      env.request_id.should eq("sts-req-7")
    end
  end

  describe ".parse_ec2_error_envelope" do
    it "extracts code/message/request_id from a well-formed envelope" do
      body = <<-XML
        <?xml version="1.0"?>
        <Response>
          <Errors>
            <Error>
              <Code>InvalidParameterValue</Code>
              <Message>bad value</Message>
            </Error>
          </Errors>
          <RequestID>ec2-req-1</RequestID>
        </Response>
        XML
      env = AWS::QueryClient.parse_ec2_error_envelope(body)
      env.code.should eq("InvalidParameterValue")
      env.message.should eq("bad value")
      env.request_id.should eq("ec2-req-1")
    end

    it "stashes a body preview as `message` when XML parsing fails" do
      env = AWS::QueryClient.parse_ec2_error_envelope("not xml at all")
      env.message.not_nil!.should contain("not xml")
    end

    it "surfaces the first <Error> when the envelope carries multiple" do
      # Rust, Ruby, and Java surface the first entry, the most specific one.
      body = <<-XML
        <?xml version="1.0"?>
        <Response>
          <Errors>
            <Error>
              <Code>InvalidParameterValue</Code>
              <Message>most specific</Message>
            </Error>
            <Error>
              <Code>InternalError</Code>
              <Message>less specific</Message>
            </Error>
          </Errors>
          <RequestID>ec2-req-2</RequestID>
        </Response>
        XML
      env = AWS::QueryClient.parse_ec2_error_envelope(body)
      env.code.should eq("InvalidParameterValue")
      env.message.should eq("most specific")
    end
  end

  describe "empty-body fallthrough" do
    # An empty body leaves `message` nil, so `ServiceError.from_envelope` falls
    # back to `"HTTP <status>"` (it only does so for nil, not "").
    it "leaves message nil for an empty body (lets the catch-all surface the status)" do
      AWS::QueryClient.parse_error_envelope("").message.should be_nil
      AWS::QueryClient.parse_ec2_error_envelope("").message.should be_nil
    end
  end

  describe "query_operation error dispatch" do
    config = AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "SECRETEXAMPLE"),
      max_attempts: 1,
    )

    # STS `AssumeRole` models errors, so an unknown code reaches the
    # dispatch's catch-all rather than the no-modeled-errors path.
    it "keeps the raw body on an error code the operation doesn't model" do
      body = <<-XML
        <ErrorResponse><Error><Type>Sender</Type><Code>SomethingNew</Code><Message>new failure</Message></Error><RequestId>req-1</RequestId></ErrorResponse>
        XML
      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return(status: 400, body: body, headers: HTTP::Headers{"Content-Type" => "text/xml"})
        error = expect_raises(AWS::STS::ServiceError) do
          AWS::STS::Client.new(config).assume_role(role_arn: "arn:aws:iam::123456789012:role/r", role_session_name: "s")
        end
        error.aws_error_code.should eq("SomethingNew")
        error.raw_body.should eq(body)
      end
    end
  end

  # The awsQuery protocol tests allow a 200 with an empty body for outputs
  # without required fields. The protocol-test runner synthesizes a minimal XML
  # node first, so it can't cover this branch.
  describe "#parse_response empty-body tolerance" do
    it "returns a default-constructed response for an empty body" do
      result = query_probe.parse_response("", ::AWS::QueryProtocol::EmptyInputAndEmptyOutputResponse, "EmptyInputAndEmptyOutputResult")
      result.should be_a(::AWS::QueryProtocol::EmptyInputAndEmptyOutputResponse)
    end

    it "returns a default-constructed response when the body has no `<OperationResult>` framing" do
      # Also for a body without the result wrapper (only `<ResponseMetadata>`, or
      # only a prolog).
      bare_metadata = %(<?xml version="1.0" encoding="UTF-8"?><ResponseMetadata><RequestId>abc</RequestId></ResponseMetadata>)
      result = query_probe.parse_response(bare_metadata, ::AWS::QueryProtocol::EmptyInputAndEmptyOutputResponse, "EmptyInputAndEmptyOutputResult")
      result.should be_a(::AWS::QueryProtocol::EmptyInputAndEmptyOutputResponse)
    end
  end
end
