require "../../spec_helper"
require "../../support/middleware_context"
require "../../../src/aws-sdk/core/middleware/s3_http_200_errors"

# S3 returns some errors (CompleteMultipartUpload, CopyObject, ...) as a 200
# with an `<Error>` body. The middleware rewrites them to 500 so retry and the
# error dispatcher see a failure.

private def fixture_context(streaming = false)
  MiddlewareSpecHelpers.context(method: "POST", operation: "CompleteMultipartUpload", traits: AWS::Middleware::OperationTraits.new(response_streaming: streaming))
end

describe AWS::S3Http200ErrorsMiddleware do
  it "rewrites 200 to 500 when the body is an <Error> envelope" do
    mw = AWS::S3Http200ErrorsMiddleware.new
    response = mw.call(fixture_context, ->(_c : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(
        200,
        body: %(<?xml version="1.0" encoding="UTF-8"?><Error><Code>InternalError</Code><Message>We encountered an internal error.</Message></Error>),
      )
    })
    response.status_code.should eq(500)
  end

  {
    "a 2xx other than 200"         => {202, "<Error><Code>InternalError</Code></Error>"},
    "a namespace-prefixed root"    => {200, %(<s3:Error xmlns:s3="http://s3.amazonaws.com/doc/2006-03-01/"><s3:Code>InternalError</s3:Code></s3:Error>)},
    "an <ErrorResponse> root"      => {200, "<ErrorResponse><Error><Code>InternalError</Code></Error></ErrorResponse>"},
    "a self-closed <Error/>"       => {200, "<Error/>"},
    "a comment before the <Error>" => {200, "<!-- late failure --><Error><Code>InternalError</Code></Error>"},
  }.each do |shape, (status, body)|
    it "rewrites an error with #{shape} to 500" do
      response = AWS::S3Http200ErrorsMiddleware.new.call(fixture_context, ->(_c : AWS::Middleware::Context) {
        ::HTTP::Client::Response.new(status, body: body)
      })
      response.status_code.should eq(500)
      response.body.should eq(body)
    end
  end

  it "passes through a normal 200 response unchanged" do
    mw = AWS::S3Http200ErrorsMiddleware.new
    response = mw.call(fixture_context, ->(_c : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(
        200,
        body: %(<?xml version="1.0" encoding="UTF-8"?><CompleteMultipartUploadResult><Key>x</Key></CompleteMultipartUploadResult>),
      )
    })
    response.status_code.should eq(200)
  end

  it "skips streaming-output ops (peeking would consume the user's stream)" do
    mw = AWS::S3Http200ErrorsMiddleware.new
    response = mw.call(fixture_context(streaming: true), ->(_c : AWS::Middleware::Context) {
      # The body looks like an error, but the user owns the stream.
      ::HTTP::Client::Response.new(200, body: %(<Error><Code>x</Code></Error>))
    })
    response.status_code.should eq(200)
  end

  it "passes through non-200 responses unchanged" do
    mw = AWS::S3Http200ErrorsMiddleware.new
    response = mw.call(fixture_context, ->(_c : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(503, body: "<Error><Code>SlowDown</Code></Error>")
    })
    response.status_code.should eq(503)
  end

  # A 200 whose XML never completes a root element means the connection dropped
  # after the status line; 500 makes it a retryable transient error.
  it "rewrites 200 to 500 when the XML body is truncated before any root closes" do
    mw = AWS::S3Http200ErrorsMiddleware.new
    response = mw.call(fixture_context, ->(_c : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(
        200,
        body: %(<?xml version="1.0" encoding="UTF-8"?><Comp),
      )
    })
    response.status_code.should eq(500)
  end

  it "rewrites 200 to 500 when the XML prolog appears but no element follows" do
    mw = AWS::S3Http200ErrorsMiddleware.new
    response = mw.call(fixture_context, ->(_c : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(
        200,
        body: %(<?xml version="1.0" encoding="UTF-8"?>),
      )
    })
    response.status_code.should eq(500)
  end

  it "rewrites empty-body 200 to 500 with a synthetic Error envelope" do
    mw = AWS::S3Http200ErrorsMiddleware.new
    response = mw.call(fixture_context, ->(_c : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(200, body: "")
    })
    response.status_code.should eq(500)
    response.body.should contain("<Error>")
    response.body.should contain("empty 2xx body")
  end

  it "rewrites whitespace-only-body 200 to 500 (keep-alive drop after prolog)" do
    mw = AWS::S3Http200ErrorsMiddleware.new
    response = mw.call(fixture_context, ->(_c : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(200, body: "   \n\t ")
    })
    response.status_code.should eq(500)
  end

  # The connection drops after the root element opens: still incomplete, so 500.
  it "rewrites truncated-mid-root 200 to 500" do
    mw = AWS::S3Http200ErrorsMiddleware.new
    truncated = %(<?xml version="1.0"?><CompleteMultipartUploadResult><Location>https://bucket.s3.amazonaws.com/)
    response = mw.call(fixture_context, ->(_c : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(200, body: truncated)
    })
    response.status_code.should eq(500)
  end

  it "leaves non-XML 200 bodies alone (out-of-spec, but don't second-guess)" do
    mw = AWS::S3Http200ErrorsMiddleware.new
    response = mw.call(fixture_context, ->(_c : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(200, body: "OK")
    })
    response.status_code.should eq(200)
  end

  it "detects an <Error> envelope prefixed by a UTF-8 BOM" do
    # The BOM is stripped at the byte level before the regex checks run;
    # `\xEF\xBB\xBF` in a PCRE2 pattern means three codepoints, not the BOM bytes.
    mw = AWS::S3Http200ErrorsMiddleware.new
    bommed = "\xEF\xBB\xBF" + %(<?xml version="1.0"?><Error><Code>InternalError</Code><Message>x</Message></Error>)
    response = mw.call(fixture_context, ->(_c : AWS::Middleware::Context) {
      ::HTTP::Client::Response.new(200, body: bommed)
    })
    response.status_code.should eq(500)
  end
end
