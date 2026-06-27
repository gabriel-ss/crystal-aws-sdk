require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/s3"

private def s3_config
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
    # No retries, so nothing sleeps.
    max_attempts: 1,
  )
end

describe AWS::S3::ServiceError do
  # From `x-amz-request-id` / `x-amz-id-2` in the response headers.
  describe "request ids" do
    it "lifts x-amz-request-id and x-amz-id-2 from the response headers" do
      body = <<-XML
        <?xml version="1.0" encoding="UTF-8"?>
        <Error>
          <Code>NoSuchBucket</Code>
          <Message>The specified bucket does not exist</Message>
        </Error>
        XML
      response = ::HTTP::Client::Response.new(
        404,
        body: body,
        headers: ::HTTP::Headers{
          "x-amz-request-id" => "S3REQ-ID-123",
          "x-amz-id-2"       => "ext-id-base64-blob",
        },
      )
      err = AWS::S3::ServiceError.from_response(response, body)
      err.aws_error_code.should eq("NoSuchBucket")
      err.aws_request_id.should eq("S3REQ-ID-123")
      err.aws_extended_request_id.should eq("ext-id-base64-blob")
      err.http_status_code.should eq(404)
      err.message.not_nil!.should contain("does not exist")
    end

    it "leaves the request-id fields nil when the headers are absent" do
      body = "<Error><Code>X</Code><Message>m</Message></Error>"
      response = ::HTTP::Client::Response.new(400, body: body)
      err = AWS::S3::ServiceError.from_response(response, body)
      err.aws_request_id.should be_nil
      err.aws_extended_request_id.should be_nil
    end
  end

  # Modeled XML errors take `#message` from the wire `<Message>` even when
  # the payload shape has no `message` member (S3 `NoSuchBucketPayload`).
  describe "modeled error message" do
    it "NoSuchBucket#message reflects the wire <Message> via the body lift" do
      body = <<-XML
        <?xml version="1.0" encoding="UTF-8"?>
        <Error>
          <Code>NoSuchBucket</Code>
          <Message>The specified bucket does not exist</Message>
          <BucketName>my-missing-bucket</BucketName>
          <RequestId>REQID</RequestId>
          <HostId>HOST</HostId>
        </Error>
        XML
      response = ::HTTP::Client::Response.new(
        404,
        body: body,
        headers: ::HTTP::Headers{
          "x-amz-request-id" => "REQID",
          "x-amz-id-2"       => "HOST",
        },
      )
      err = AWS::S3::NoSuchBucket.from_response(response, body)
      err.message.should eq("The specified bucket does not exist")
      err.aws_error_code.should eq("NoSuchBucket")
      err.aws_request_id.should eq("REQID")
      err.aws_extended_request_id.should eq("HOST")
      err.http_status_code.should eq(404)
    end

    it "leaves #message nil when the wire body has no <Message>" do
      body = "<Error><Code>NoSuchBucket</Code></Error>"
      response = ::HTTP::Client::Response.new(404, body: body)
      err = AWS::S3::NoSuchBucket.from_response(response, body)
      err.message.should be_nil
    end
  end

  # A HEAD 404 has no body, so there is no `<Code>`; `aws_error_code` falls
  # back to the modeled shape name, as Rust's `parse_http_error_metadata` does.
  describe "NotFound aws_error_code" do
    it "synthesizes \"NotFound\" when the response body is empty" do
      response = ::HTTP::Client::Response.new(404, body: "")
      err = AWS::S3::NotFound.from_response(response, "")
      err.aws_error_code.should eq("NotFound")
    end

    it "still honors a parsed `<Code>` value when the body has one" do
      body = %(<?xml version="1.0"?><Error><Code>SomeOtherCode</Code></Error>)
      response = ::HTTP::Client::Response.new(404, body: body)
      err = AWS::S3::NotFound.from_response(response, body)
      err.aws_error_code.should eq("SomeOtherCode")
    end
  end

  # No body, so modeled errors are dispatched by status code; the S3
  # head-based waiters rely on getting a typed `NotFound`. The status per
  # error comes from `@httpError`, then a name convention table
  # (NotFound → 404), then the `@error` default.
  describe "HEAD responses" do
    it "head_object raises typed NotFound on a 404, not generic ServiceError" do
      client = AWS::S3::Client.new(s3_config)

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_request|
          ::HTTP::Client::Response.new(404, body: "", headers: ::HTTP::Headers.new)
        end

        expect_raises(AWS::S3::NotFound) do
          client.head_object(AWS::S3::HeadObjectRequest.new(bucket: "b", key: "k"))
        end
      end
    end

    it "head_bucket raises typed NotFound on a 404" do
      client = AWS::S3::Client.new(s3_config)

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_request|
          ::HTTP::Client::Response.new(404, body: "", headers: ::HTTP::Headers.new)
        end

        expect_raises(AWS::S3::NotFound) do
          client.head_bucket(AWS::S3::HeadBucketRequest.new(bucket: "b"))
        end
      end
    end

    it "non-404 HEAD failures still surface as the catch-all ServiceError" do
      # Only the modeled error's status maps to it; a 403 stays a ServiceError.
      client = AWS::S3::Client.new(s3_config)

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_request|
          ::HTTP::Client::Response.new(403, body: "", headers: ::HTTP::Headers.new)
        end

        error = expect_raises(AWS::S3::ServiceError) do
          client.head_object(AWS::S3::HeadObjectRequest.new(bucket: "b", key: "k"))
        end
        # `NotFound` is a `ServiceError` too.
        error.class.should eq(AWS::S3::ServiceError)
      end
    end
  end

  # S3 can answer `CompleteMultipartUpload`, `CopyObject` and
  # `UploadPartCopy` with `200 OK` and an `<Error>` body when they fail
  # after the status was sent. The client's `S3Http200ErrorsMiddleware`
  # turns that into a 500.
  describe "200-with-error responses" do
    it "raises when CompleteMultipartUpload, CopyObject or UploadPartCopy answers 200 with an <Error> body" do
      error_body = <<-XML
        <?xml version="1.0" encoding="UTF-8"?>
        <Error>
          <Code>SlowDown</Code>
          <Message>Please reduce your request rate.</Message>
          <RequestId>656c76696e6727732072657175657374</RequestId>
        </Error>
        XML

      [
        ->(client : AWS::S3::Client) { client.complete_multipart_upload(bucket: "b", key: "k", upload_id: "u"); nil },
        ->(client : AWS::S3::Client) { client.copy_object(bucket: "b", key: "k", copy_source: "src/k"); nil },
        ->(client : AWS::S3::Client) { client.upload_part_copy(bucket: "b", key: "k", copy_source: "src/k", part_number: 1, upload_id: "u"); nil },
      ].each do |operation|
        StubHTTP.wrap do
          StubHTTP.stub(:any, /.*/).to_return(status: 200, body: error_body, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})

          error = expect_raises(AWS::S3::ServiceError) { operation.call(AWS::S3::Client.new(s3_config)) }
          error.aws_error_code.should eq("SlowDown")
          # Rewritten to 500, which the retry middleware classifies.
          error.http_status_code.should eq(500)
        end
      end
    end

    it "still succeeds when a 200 carries a <CompleteMultipartUploadResult> body" do
      client = AWS::S3::Client.new(s3_config)
      success_body = <<-XML
        <?xml version="1.0" encoding="UTF-8"?>
        <CompleteMultipartUploadResult>
          <Location>http://Example-Bucket.s3.us-east-1.amazonaws.com/Example-Object</Location>
          <Bucket>Example-Bucket</Bucket>
          <Key>Example-Object</Key>
          <ETag>"3858f62230ac3c915f300c664312c11f-9"</ETag>
        </CompleteMultipartUploadResult>
        XML

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_request|
          ::HTTP::Client::Response.new(200, body: success_body, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        end

        response = client.complete_multipart_upload(AWS::S3::CompleteMultipartUploadRequest.new(
          bucket: "b",
          key: "k",
          upload_id: "uploadid",
        ))
        response.e_tag.should eq("\"3858f62230ac3c915f300c664312c11f-9\"")
        response.bucket.should eq("Example-Bucket")
      end
    end

    it "copy_object still succeeds on a 200 with a <CopyObjectResult> body" do
      client = AWS::S3::Client.new(s3_config)
      success_body = <<-XML
        <?xml version="1.0" encoding="UTF-8"?>
        <CopyObjectResult>
          <ETag>"9b2cf535f27731c974343645a3985328"</ETag>
          <LastModified>2009-10-28T22:32:00Z</LastModified>
        </CopyObjectResult>
        XML

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_request|
          ::HTTP::Client::Response.new(200, body: success_body, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        end

        response = client.copy_object(AWS::S3::CopyObjectRequest.new(
          bucket: "dest",
          key: "k",
          copy_source: "src/k",
        ))
        response.copy_object_result.try(&.e_tag).should eq("\"9b2cf535f27731c974343645a3985328\"")
      end
    end

    it "still surfaces a 4xx error via the regular dispatch path" do
      client = AWS::S3::Client.new(s3_config)
      error_body = <<-XML
        <?xml version="1.0" encoding="UTF-8"?>
        <Error>
          <Code>NoSuchUpload</Code>
          <Message>The specified upload does not exist.</Message>
          <UploadId>uploadid</UploadId>
          <RequestId>abc</RequestId>
          <HostId>def</HostId>
        </Error>
        XML

      StubHTTP.wrap do
        StubHTTP.stub(:any, /.*/).to_return do |_request|
          ::HTTP::Client::Response.new(404, body: error_body, headers: ::HTTP::Headers{"Content-Type" => "application/xml"})
        end

        expect_raises(AWS::ServiceError) do
          client.complete_multipart_upload(AWS::S3::CompleteMultipartUploadRequest.new(
            bucket: "b",
            key: "k",
            upload_id: "uploadid",
          ))
        end
      end
    end
  end
end
