require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/sqs"

# SQS is `awsQueryCompatible`: every request sends `x-amzn-query-mode: true`
# so errors carry the legacy awsQuery codes in `x-amzn-query-error`.

describe "SQS awsQueryCompatible header" do
  it "sends x-amzn-query-mode: true on every request" do
    client = AWS::SQS::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
    ))
    captured : String? = nil
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |request|
        captured = request.headers["x-amzn-query-mode"]?
        ::HTTP::Client::Response.new(200, body: %({"QueueUrls":[]}))
      end
      client.list_queues(AWS::SQS::ListQueuesRequest.new)
    end
    captured.should eq("true")
  end

  it "maps the modern __type error code to the typed exception when x-amzn-query-error is absent" do
    # LocalStack, ElasticMQ, and some proxies drop `x-amzn-query-error`; the
    # JSON `__type` shape name must also map to the typed error (as in Go and Java v2).
    client = AWS::SQS::Client.new(AWS::Config.new(
      region: "us-east-1",
      credentials_provider: AWS::CredentialsResolver.static("AK", "SK"),
    ))
    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return do |_request|
        ::HTTP::Client::Response.new(
          400,
          headers: ::HTTP::Headers{"Content-Type" => "application/x-amz-json-1.0"},
          body: %({"__type":"com.amazonaws.sqs#QueueDoesNotExist","message":"no such queue"}),
        )
      end
      expect_raises(AWS::SQS::QueueDoesNotExist) do
        client.get_queue_url(AWS::SQS::GetQueueUrlRequest.new(queue_name: "missing"))
      end
    end
  end
end
