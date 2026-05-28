require "../../spec_helper"
require "../../../src/aws-sdk/core/codecs/xml_cursor"
require "../../../src/aws-sdk/core/codecs/restxml_error_dispatch"

private alias D = AWS::Core::RestXmlErrorDispatch

# `RestXmlErrorDispatch` reads `<Code>` / `<Message>` from the restXml and S3
# envelopes. `code_from` drives modeled-error dispatch; `message_from` feeds
# the catch-all. Malformed bodies yield nil.

describe D do
  describe ".code_from" do
    it "extracts <Code> from a vanilla restXml ErrorResponse envelope" do
      body = <<-XML
        <ErrorResponse>
          <Error>
            <Code>InvalidParameterValue</Code>
            <Message>The value is invalid.</Message>
            <Type>Sender</Type>
          </Error>
          <RequestId>abc</RequestId>
        </ErrorResponse>
        XML
      D.code_from(body).should eq("InvalidParameterValue")
    end

    it "extracts <Code> from the S3 bare-<Error> envelope" do
      # S3 omits the outer <ErrorResponse> wrapper.
      body = <<-XML
        <Error>
          <Code>NoSuchBucket</Code>
          <Message>The specified bucket does not exist</Message>
          <BucketName>missing</BucketName>
          <RequestId>req-id</RequestId>
        </Error>
        XML
      D.code_from(body).should eq("NoSuchBucket")
    end

    it "returns nil for an empty body" do
      D.code_from("").should be_nil
    end

    it "returns nil for a nil body" do
      D.code_from(nil).should be_nil
    end

    it "returns nil for a body with no error envelope" do
      D.code_from("<SomethingElse><Foo>bar</Foo></SomethingElse>").should be_nil
    end

    it "returns nil for malformed XML (does not raise)" do
      # A proxy page or a truncated envelope yields nil, so the call site uses
      # the catch-all.
      D.code_from("<html><body>bad gateway").should be_nil
      D.code_from("<Error><Foo>").should be_nil
    end

    it "returns nil when <Code> is absent inside <Error>" do
      body = <<-XML
        <Error>
          <Message>no code provided</Message>
        </Error>
        XML
      D.code_from(body).should be_nil
    end
  end

  describe ".message_from" do
    it "extracts <Message> from an ErrorResponse envelope" do
      body = <<-XML
        <ErrorResponse>
          <Error>
            <Code>X</Code>
            <Message>boom</Message>
          </Error>
        </ErrorResponse>
        XML
      D.message_from(body).should eq("boom")
    end

    it "extracts <Message> from a bare S3 <Error>" do
      body = <<-XML
        <Error>
          <Code>X</Code>
          <Message>access denied</Message>
        </Error>
        XML
      D.message_from(body).should eq("access denied")
    end

    it "returns nil for malformed XML" do
      D.message_from("<Error><Foo>").should be_nil
    end

    it "returns nil when <Message> is absent" do
      D.message_from("<Error><Code>X</Code></Error>").should be_nil
    end
  end

  # True for an `<Error>` / `<ErrorResponse>` root even without `<Code>`. The
  # S3 "200-with-Error" check (CompleteMultipartUpload, CopyObject,
  # UploadPartCopy) uses it so an incomplete error body isn't taken as success.
  describe ".has_error_envelope?" do
    it "returns true on <ErrorResponse> root" do
      D.has_error_envelope?("<ErrorResponse><Error><Code>X</Code></Error></ErrorResponse>").should be_true
    end

    it "returns true on bare <Error> root (S3 shape)" do
      D.has_error_envelope?("<Error><Code>X</Code><Message>m</Message></Error>").should be_true
    end

    it "returns true even when <Code> is missing" do
      D.has_error_envelope?("<Error><Message>m</Message></Error>").should be_true
    end

    it "returns false for non-error root elements" do
      D.has_error_envelope?("<CompleteMultipartUploadResult><Location>x</Location></CompleteMultipartUploadResult>").should be_false
    end

    it "returns false for an empty body or another root" do
      D.has_error_envelope?(nil).should be_false
      D.has_error_envelope?("").should be_false
      D.has_error_envelope?("<html>broken").should be_false
    end
  end

  describe ".request_id_from" do
    # Some services put `<RequestId>` only in the body, not the
    # `x-amz-request-id` header.

    it "extracts <RequestId> directly under <ErrorResponse> (canonical position)" do
      body = <<-XML
        <ErrorResponse>
          <Error>
            <Code>X</Code>
          </Error>
          <RequestId>direct-request-id</RequestId>
        </ErrorResponse>
        XML
      D.request_id_from(body).should eq("direct-request-id")
    end

    it "extracts <RequestId> nested inside <Error> (per-service variant)" do
      # Fallback when the direct child is absent (S3 bare-<Error>, legacy shapes).
      body = <<-XML
        <Error>
          <Code>NoSuchBucket</Code>
          <Message>m</Message>
          <RequestId>nested-request-id</RequestId>
        </Error>
        XML
      D.request_id_from(body).should eq("nested-request-id")
    end

    it "prefers the direct sibling over the nested position when both are present" do
      body = <<-XML
        <ErrorResponse>
          <Error>
            <Code>X</Code>
            <RequestId>nested-loses</RequestId>
          </Error>
          <RequestId>direct-wins</RequestId>
        </ErrorResponse>
        XML
      D.request_id_from(body).should eq("direct-wins")
    end

    it "returns nil for empty / nil / malformed bodies" do
      D.request_id_from(nil).should be_nil
      D.request_id_from("").should be_nil
      D.request_id_from("<ErrorResponse><Error><Code>").should be_nil
    end

    it "returns nil when no RequestId is present" do
      D.request_id_from("<Error><Code>X</Code></Error>").should be_nil
    end
  end
end
