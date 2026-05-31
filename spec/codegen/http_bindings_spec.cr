require "../spec_helper"
require "../../src/aws-sdk/restxmlprotocol"
require "../../src/aws-sdk/s3"
require "../../src/aws-sdk/wisdom"

# The response-side `list<timestamp>` header parser picks its split by the
# list element's `@timestampFormat`, and the HTTP-date split also matches
# the no-space `"... GMT,Mon, ..."` form `HTTP::Headers` produces when
# joining repeated headers. RestXmlProtocol's `X-TimestampList` header is
# HTTP-date by default.

describe "generated list<timestamp> header parsing" do
  it "splits a multi-physical-header X-TimestampList into all values" do
    # Two physical headers join as `"GMT,Mon"`, with no space after the comma.
    headers = ::HTTP::Headers.new
    headers.add("X-TimestampList", "Mon, 16 Dec 2019 23:48:18 GMT")
    headers.add("X-TimestampList", "Mon, 16 Dec 2019 23:48:19 GMT")
    response = ::HTTP::Client::Response.new(200, body: "", headers: headers)
    parsed = AWS::RestXmlProtocol::InputAndOutputWithHeadersIO.from_response(response)

    list = parsed.header_timestamp_list
    list.should_not be_nil
    list.not_nil!.size.should eq(2)
    list.not_nil![0].should eq(Time.utc(2019, 12, 16, 23, 48, 18))
    list.not_nil![1].should eq(Time.utc(2019, 12, 16, 23, 48, 19))
  end
end

# Empty values on non-string list headers (`list<integer>`, `list<boolean>`,
# `list<timestamp>`, `list<enum>`) decode to an empty typed array;
# `"".split` gives `[""]`, which would fail to convert.

describe "non-string @httpHeader list<T> empty-value handling" do
  it "decodes empty integer, boolean and timestamp list headers to empty arrays" do
    headers = ::HTTP::Headers{"X-IntegerList" => "", "X-BooleanList" => "", "X-TimestampList" => ""}
    response = ::HTTP::Client::Response.new(200, body: "", headers: headers)
    parsed = AWS::RestXmlProtocol::InputAndOutputWithHeadersIO.from_response(response)
    parsed.header_integer_list.should eq([] of Int32)
    parsed.header_boolean_list.should eq([] of Bool)
    parsed.header_timestamp_list.should eq([] of Time)
  end
end

# `@httpPrefixHeaders` match case-insensitively (RFC 9110 §5.1) and result
# keys are lowercased, as in boto3 and Java v2.
describe "@httpPrefixHeaders case insensitivity" do
  it "picks up capitalized S3 metadata headers" do
    headers = ::HTTP::Headers.new
    headers.add("X-Amz-Meta-Foo", "bar")
    headers.add("x-amz-meta-baz", "qux")
    headers.add("X-Amz-Meta-MIXED", "zap")
    headers.add("Other-Header", "ignored")
    response = ::HTTP::Client::Response.new(200, body: "", headers: headers)
    result = AWS::S3::HeadObjectResponse.from_response(response)
    metadata = result.metadata.not_nil!
    metadata.size.should eq(3)
    metadata["foo"]?.should eq("bar")
    metadata["baz"]?.should eq("qux")
    metadata["mixed"]?.should eq("zap")
    metadata.has_key?("other-header").should be_false
  end
end

# A nil `@httpHeader` list omits the header, unlike an empty one (protocol
# test `NullAndEmptyHeaders`).

describe "make_headers list<T> @httpHeader emission" do
  it "omits the header when the caller leaves the list nil" do
    req = AWS::S3::GetObjectAttributesRequest.new(bucket: "b", key: "k")
    headers = req.make_headers
    headers.has_key?("x-amz-object-attributes").should be_false
  end
end

# Smithy `@httpQueryParams`: a key that collides with an `@httpQuery` binding
# is dropped, as in boto3. No AWS model triggers this.
describe "make_params dedupe" do
  it "excludes @httpQueryParams entries that collide with an @httpQuery binding" do
    request = AWS::RestXmlProtocol::QueryParamsAsStringListMapRequest.new(
      qux: "from-httpquery",
      foo: {
        "corge" => ["collides-with-qux"],
        "other" => ["passes-through"],
      },
    )
    params = request.make_params.not_nil!
    params.fetch_all("corge").should eq(["from-httpquery"])
    params.fetch_all("other").should eq(["passes-through"])
  end

  it "reserves the @httpQuery key even when its binding is nil" do
    # Keys are reserved by binding name, so a nil `qux` still reserves `"corge"`.
    request = AWS::RestXmlProtocol::QueryParamsAsStringListMapRequest.new(
      qux: nil,
      foo: {
        "corge" => ["filtered-because-reserved"],
        "other" => ["v1", "v2"],
      },
    )
    params = request.make_params.not_nil!
    params.fetch_all("corge").should eq([] of String)
    params.fetch_all("other").should eq(["v1", "v2"])
  end
end

# Smithy's `@input` trait lets top-level members skip their `@default` on
# serialization. Like Rust and Go, the SDK suppresses defaults on every
# direct operation input, `@input` or not: a default is server behavior.
# (`@input` alone still drives the `@clientOptional` folding of
# `@required` members.)

describe "top-level input defaults suppressed on direct op inputs" do
  it "Wisdom::GetRecommendationsRequest does NOT serialize waitTimeSeconds when omitted" do
    req = AWS::Wisdom::GetRecommendationsRequest.new(
      assistant_id: "a-id",
      session_id: "s-id",
    )
    params = req.make_params
    # No `waitTimeSeconds=0` despite the model's `@default(0)`.
    params.to_s.should_not contain("waitTimeSeconds")
  end

  it "Wisdom::GetRecommendationsRequest serializes explicit zero (caller-provided wins over suppression)" do
    # An explicit value is always sent.
    req = AWS::Wisdom::GetRecommendationsRequest.new(
      assistant_id: "a-id",
      session_id: "s-id",
      wait_time_seconds: 0,
    )
    params = req.make_params
    params.to_s.should contain("waitTimeSeconds=0")
  end
end
