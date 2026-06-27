require "../spec_helper"
require "../support/stub_http"
require "../support/event_stream_frames"
require "../../src/aws-sdk/s3"

# restXml event-stream output: `select_object_content` decodes frames into
# `SelectObjectContentEventStream` variants by `@eventPayload` shape (blob
# passes through, struct parses via `from_xml`, empty struct constructs
# empty).

private def build_event_frame(event_type : String, payload : Bytes) : Bytes
  EventStreamFrames.event(event_type, payload)
end

private def s3_config
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"),
  )
end

describe "S3 SelectObjectContent event-stream output" do
  it "decodes a Records (Blob @eventPayload) frame into the typed Records variant carrying raw bytes" do
    client = AWS::S3::Client.new(s3_config)
    records_payload = "alpha,bravo,charlie\n".to_slice
    wire = build_event_frame("Records", records_payload) + build_event_frame("End", Bytes.empty)

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(
        status: 200,
        body: String.new(wire),
        headers: ::HTTP::Headers{"Content-Type" => "application/vnd.amazon.eventstream"},
      )

      yielded = [] of AWS::S3::SelectObjectContentEventStream::Type
      client.select_object_content(AWS::S3::SelectObjectContentRequest.new(
        bucket: "my-bucket",
        key: "my-key",
        expression: "SELECT * FROM s3object",
        expression_type: "SQL",
        input_serialization: AWS::S3::InputSerialization.new,
        output_serialization: AWS::S3::OutputSerialization.new,
      )) do |response|
        response.payload.not_nil!.each { |event| yielded << event }
      end

      yielded.size.should eq(2)
      records = yielded.first.as(AWS::S3::SelectObjectContentEventStream::Variants::Records)
      records.value.payload.not_nil!.should eq(records_payload)
      yielded[1].should be_a(AWS::S3::SelectObjectContentEventStream::Variants::End)
    end
  end

  it "decodes a Stats (Struct @eventPayload) frame by parsing the inner XML" do
    client = AWS::S3::Client.new(s3_config)
    stats_xml = <<-XML
      <Stats>
        <BytesScanned>100</BytesScanned>
        <BytesProcessed>50</BytesProcessed>
        <BytesReturned>20</BytesReturned>
      </Stats>
      XML
    wire = build_event_frame("Stats", stats_xml.to_slice) + build_event_frame("End", Bytes.empty)

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(
        status: 200,
        body: String.new(wire),
        headers: ::HTTP::Headers{"Content-Type" => "application/vnd.amazon.eventstream"},
      )

      stats_variant : AWS::S3::SelectObjectContentEventStream::Variants::Stats? = nil
      client.select_object_content(AWS::S3::SelectObjectContentRequest.new(
        bucket: "my-bucket",
        key: "my-key",
        expression: "SELECT * FROM s3object",
        expression_type: "SQL",
        input_serialization: AWS::S3::InputSerialization.new,
        output_serialization: AWS::S3::OutputSerialization.new,
      )) do |response|
        response.payload.not_nil!.each do |event|
          stats_variant = event if event.is_a?(AWS::S3::SelectObjectContentEventStream::Variants::Stats)
        end
      end

      stats = stats_variant.not_nil!.value
      stats.details.not_nil!.bytes_scanned.should eq(100_i64)
      stats.details.not_nil!.bytes_processed.should eq(50_i64)
      stats.details.not_nil!.bytes_returned.should eq(20_i64)
    end
  end

  it "decodes an empty-struct variant (Cont) with a bare constructor" do
    client = AWS::S3::Client.new(s3_config)
    wire = build_event_frame("Cont", Bytes.empty) + build_event_frame("End", Bytes.empty)

    StubHTTP.wrap do
      StubHTTP.stub(:any, /.*/).to_return(
        status: 200,
        body: String.new(wire),
        headers: ::HTTP::Headers{"Content-Type" => "application/vnd.amazon.eventstream"},
      )

      kinds = [] of String
      client.select_object_content(AWS::S3::SelectObjectContentRequest.new(
        bucket: "my-bucket",
        key: "my-key",
        expression: "SELECT * FROM s3object",
        expression_type: "SQL",
        input_serialization: AWS::S3::InputSerialization.new,
        output_serialization: AWS::S3::OutputSerialization.new,
      )) do |response|
        response.payload.not_nil!.each do |event|
          kinds << event.class.name.split("::").last
        end
      end

      kinds.should eq(["Cont", "End"])
    end
  end
end
