require "../spec_helper"
require "../support/stub_http"
require "../../src/aws-sdk/sts"
require "../../src/aws-sdk/s3"
require "../../src/aws-sdk/cloudfrontkeyvaluestore"
require "../../src/aws-sdk/dynamodb"
require "../../src/aws-sdk/sustainability"
require "../../src/aws-sdk/presigner"
require "./auth/spec_helpers"

enable_presigning_for AWS::S3
enable_presigning_for AWS::STS

# When requests are signed with SigV4a: endpoints that offer no SigV4
# alternative, and clients whose `auth_scheme_preference` asks for it on
# a service whose model offers it. Each signature checked here verifies
# against the key derived from the test credentials.

private def config(**overrides) : AWS::Config
  AWS::Config.new(
    region: "us-east-1",
    credentials_provider: AWS::CredentialsResolver.static("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY"),
    max_attempts: 1,
  ).with(**overrides)
end

private def capture(& : -> _) : HTTP::Request
  capture_all { yield }.last
end

# Every request sent while the block runs; each gets a 500.
private def capture_all(& : -> _) : Array(HTTP::Request)
  captured = [] of HTTP::Request
  StubHTTP.wrap do
    StubHTTP.stub(:any, /.*/).to_return do |request|
      captured << HTTP::Request.new(request.method, request.resource, request.headers.dup, StubHTTP.body(request))
      HTTP::Client::Response.new(500, body: "")
    end
    begin
      yield
    rescue
    end
  end
  captured.should_not be_empty
  captured
end

private def test_key : AWS::Core::P256::PublicKey
  AWS::Core::SigV4aSigner.derive_private_key("AKIDEXAMPLE", "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY").public_key
end

# Whether the captured request's `Authorization` signature verifies over
# the string to sign rebuilt from the request itself.
private def signature_verifies?(request : HTTP::Request, service : String) : Bool
  authorization = request.headers["Authorization"]
  signature = authorization.match!(/Signature=([0-9a-f]+)\z/)[1].hexbytes
  unsigned = HTTP::Request.new(request.method, request.resource, request.headers.dup, request.body.try(&.gets_to_end))
  unsigned.headers.delete("Authorization")
  signer = AWS::Core::SigV4aSigner.new(service, request.headers["X-Amz-Region-Set"], AWS::CredentialsResolver.static("unused", "unused"))
  at = Time.parse_utc(request.headers["X-Amz-Date"], "%Y%m%dT%H%M%SZ")
  string_to_sign = signer.string_to_sign(signer.canonical_request(unsigned), at)
  test_key.verify(string_to_sign.to_slice, AWS::Core::P256::Signature.from_der(signature))
end

# Whether a presigned GET URL's signature verifies over the canonical
# request rebuilt from the URL: its query (less the signature) sorted,
# and `host` as the only signed header.
private def presigned_url_verifies?(url : URI, service : String, payload_hash : String) : Bool
  pairs = url.query.not_nil!.split('&').map { |pair| key, _, value = pair.partition('='); {key, value} }
  params = URI::Params.parse(url.query.not_nil!)
  params["X-Amz-SignedHeaders"].should eq("host")
  canonical_query = pairs.reject { |key, _| key == "X-Amz-Signature" }.sort!.join('&') { |key, value| "#{key}=#{value}" }
  canonical_request = ["GET", url.path, canonical_query, "host:#{url.host}\n", "host", payload_hash].join('\n')
  signer = AWS::Core::SigV4aSigner.new(service, params["X-Amz-Region-Set"], AWS::CredentialsResolver.static("unused", "unused"))
  at = Time.parse_utc(params["X-Amz-Date"], "%Y%m%dT%H%M%SZ")
  test_key.verify(signer.string_to_sign(canonical_request, at).to_slice, AWS::Core::P256::Signature.from_der(params["X-Amz-Signature"].hexbytes))
end

private def carbon_dimensions(client : AWS::Sustainability::Client)
  client.get_estimated_carbon_emissions_dimension_values(
    time_period: AWS::Sustainability::TimePeriod.new(start: Time.utc(2026, 1, 1), end_: Time.utc(2026, 2, 1)),
    dimensions: [AWS::Sustainability::Dimension::Region.as(AWS::Sustainability::Dimension | String)],
  )
end

private def scheme(name, **props) : AWS::Endpoints::AuthScheme
  AWS::Endpoints::AuthScheme.new(name, **props)
end

describe "SigV4a selection" do
  # The specs run without the api-models-aws submodule; CI's
  # generated-code check ties the constant to the models' trait.
  it "declares SigV4a on generated clients whose model offers it" do
    {{ AWS::STS::Client.has_constant?("SIGV4A_DECLARED") }}.should be_true
    {{ AWS::Sustainability::Client.has_constant?("SIGV4A_DECLARED") }}.should be_true
    {{ AWS::DynamoDB::Client.has_constant?("SIGV4A_DECLARED") }}.should be_false
    {{ AWS::S3::Client.has_constant?("SIGV4A_DECLARED") }}.should be_false
    {{ AWS::CloudFrontKeyValueStore::Client.has_constant?("SIGV4A_DECLARED") }}.should be_false
  end

  describe "from the endpoint's auth schemes" do
    it "takes SigV4a when the endpoint offers no SigV4, with the endpoint's region set" do
      AWS::EndpointResolver.extract_auth_scheme([scheme("sigv4a", signing_name: "s3", signing_region_set: ["*"])])
        .should eq({"sigv4a", "s3", "*"})
    end

    it "follows the endpoint's order" do
      sigv4a_first = [scheme("sigv4a", signing_region_set: ["us-east-1", "us-west-2"]), scheme("sigv4", signing_region: "us-east-1")]
      AWS::EndpointResolver.extract_auth_scheme(sigv4a_first).should eq({"sigv4a", nil, "us-east-1,us-west-2"})
      AWS::EndpointResolver.extract_auth_scheme(sigv4a_first.reverse).should eq({"sigv4", nil, "us-east-1"})
    end

    it "moves the schemes auth_scheme_preference names to the front, in its order" do
      sigv4a_first = [scheme("sigv4a", signing_region_set: ["*"]), scheme("sigv4", signing_region: "us-east-1")]
      AWS::EndpointResolver.extract_auth_scheme(sigv4a_first, ["sigv4"]).should eq({"sigv4", nil, "us-east-1"})
      AWS::EndpointResolver.extract_auth_scheme(sigv4a_first.reverse, ["sigv4a"]).should eq({"sigv4a", nil, "*"})
      AWS::EndpointResolver.extract_auth_scheme(sigv4a_first.reverse, ["httpBearerAuth", "sigv4a", "sigv4"]).should eq({"sigv4a", nil, "*"})
      AWS::EndpointResolver.extract_auth_scheme(sigv4a_first, ["httpBearerAuth"]).should eq({"sigv4a", nil, "*"})
    end

    it "treats an empty or blank region set as none" do
      AWS::EndpointResolver.extract_auth_scheme([scheme("sigv4a", signing_region_set: [] of String)]).should eq({"sigv4a", nil, nil})
      AWS::EndpointResolver.extract_auth_scheme([scheme("sigv4a", signing_region_set: [" ", ""])]).should eq({"sigv4a", nil, nil})
      AWS::EndpointResolver.extract_auth_scheme([scheme("sigv4a", signing_region_set: [" us-east-1", "", "eu-west-1 "])]).should eq({"sigv4a", nil, "us-east-1,eu-west-1"})
    end

    it "raises naming the first scheme when none is supported" do
      expect_raises(AWS::UnsupportedAuthSchemeError, /bedrock-2024-private/) do
        AWS::EndpointResolver.extract_auth_scheme([scheme("bedrock-2024-private"), scheme("httpBearerAuth")])
      end
    end
  end

  describe "region set" do
    it "takes the config's set over the endpoint's, and the region last" do
      AWS::Core::SigV4aSigner.region_set(config(sigv4a_signing_region_set: ["eu-west-1", "eu-central-1"]), "*").should eq("eu-west-1,eu-central-1")
      AWS::Core::SigV4aSigner.region_set(config, "*").should eq("*")
      AWS::Core::SigV4aSigner.region_set(config, nil).should eq("us-east-1")
    end

    it "is trimmed, drops empty entries, and is copied at construction" do
      config(sigv4a_signing_region_set: [" us-east-1 ", "", "us-west-2"]).sigv4a_signing_region_set.should eq(["us-east-1", "us-west-2"])
      config(sigv4a_signing_region_set: [] of String).sigv4a_signing_region_set.should be_nil
      AWS::Core::SigV4aSigner.region_set(config(sigv4a_signing_region_set: [""]), "*").should eq("*")
      regions = ["us-east-1"]
      built = config(sigv4a_signing_region_set: regions)
      regions << "ap-south-1"
      built.sigv4a_signing_region_set.should eq(["us-east-1"])
    end

    it "is the client's region for a preferred SigV4a, not a SigV4 region the endpoint pins (as in Go)" do
      # STS's legacy global endpoint pins `us-east-1` for SigV4; Go signs a
      # SigV4a request for the client's region regardless.
      client = AWS::STS::Client.new(config(region: "eu-west-1", sts_regional_endpoints: AWS::Config::RegionalEndpointMode::Legacy, auth_scheme_preference: ["sigv4a"]))
      request = capture { client.get_caller_identity }
      request.headers["Host"].should eq("sts.amazonaws.com")
      request.headers["X-Amz-Region-Set"].should eq("eu-west-1")
      url = client.presign_get_caller_identity.for(5.minutes)
      URI::Params.parse(url.query.not_nil!)["X-Amz-Region-Set"].should eq("eu-west-1")
    end

    it "is read from AWS_SIGV4A_SIGNING_REGION_SET, then the profile" do
      profile = <<-INI
        [default]
        region = us-east-1
        aws_access_key_id = AKIDEXAMPLE
        aws_secret_access_key = secret
        sigv4a_signing_region_set = us-west-2, us-east-2
        INI
      AuthSpecHelpers.with_aws_files(config: profile) do
        AuthSpecHelpers.with_env({"AWS_PROFILE" => nil, "AWS_SIGV4A_SIGNING_REGION_SET" => nil} of String => String?) do
          AWS::Config.default.sigv4a_signing_region_set.should eq(["us-west-2", "us-east-2"])
        end
        AuthSpecHelpers.with_env({"AWS_PROFILE" => nil, "AWS_SIGV4A_SIGNING_REGION_SET" => "*"} of String => String?) do
          AWS::Config.default.sigv4a_signing_region_set.should eq(["*"])
        end
      end
    end
  end

  describe "on requests" do
    it "signs an S3 Multi-Region Access Point request with SigV4a for all regions" do
      request = capture { AWS::S3::Client.new(config).get_object(bucket: "arn:aws:s3::123456789012:accesspoint:mfzwi23gnjvgw.mrap", key: "k") }
      request.headers["Authorization"].should start_with("AWS4-ECDSA-P256-SHA256 Credential=AKIDEXAMPLE/")
      request.headers["Authorization"].should contain("/s3/aws4_request")
      request.headers["X-Amz-Region-Set"].should eq("*")
      signature_verifies?(request, "s3").should be_true
    end

    it "signs CloudFront KeyValueStore, which only accepts SigV4a" do
      request = capture { AWS::CloudFrontKeyValueStore::Client.new(config).describe_key_value_store(kvs_arn: "arn:aws:cloudfront::123456789012:key-value-store/my-kvs") }
      request.headers["Authorization"].should start_with("AWS4-ECDSA-P256-SHA256 ")
      request.headers["Authorization"].should contain("/cloudfront-keyvaluestore/aws4_request")
      request.headers["X-Amz-Region-Set"].should eq("*")
      signature_verifies?(request, "cloudfront-keyvaluestore").should be_true
    end

    it "signs Sustainability, whose endpoint lists SigV4a first, with SigV4a unless SigV4 is preferred" do
      request = capture { carbon_dimensions(AWS::Sustainability::Client.new(config)) }
      request.headers["Authorization"].should start_with("AWS4-ECDSA-P256-SHA256 ")
      request.headers["X-Amz-Region-Set"].should eq("*")
      signature_verifies?(request, "sustainability").should be_true
      capture { carbon_dimensions(AWS::Sustainability::Client.new(config(auth_scheme_preference: ["sigv4"]))) }
        .headers["Authorization"].should start_with("AWS4-HMAC-SHA256 ")
    end

    it "signs for a configured multi-region set" do
      request = capture { AWS::STS::Client.new(config(auth_scheme_preference: ["sigv4a"], sigv4a_signing_region_set: ["us-east-1", "us-west-2"])).get_caller_identity }
      request.headers["X-Amz-Region-Set"].should eq("us-east-1,us-west-2")
      signature_verifies?(request, "sts").should be_true
    end

    it "signs STS with SigV4a when auth_scheme_preference asks for it" do
      request = capture { AWS::STS::Client.new(config(auth_scheme_preference: ["sigv4a"])).get_caller_identity }
      authorization = request.headers["Authorization"]
      authorization.should start_with("AWS4-ECDSA-P256-SHA256 Credential=AKIDEXAMPLE/")
      authorization.should contain("/sts/aws4_request")
      request.headers["X-Amz-Region-Set"].should eq("us-east-1")
      signature_verifies?(request, "sts").should be_true
    end

    it "keeps SigV4 for STS without the preference, or when SigV4 is preferred first" do
      capture { AWS::STS::Client.new(config).get_caller_identity }.headers["Authorization"].should start_with("AWS4-HMAC-SHA256 ")
      capture { AWS::STS::Client.new(config(auth_scheme_preference: ["sigv4", "sigv4a"])).get_caller_identity }
        .headers["Authorization"].should start_with("AWS4-HMAC-SHA256 ")
    end

    it "ignores the preference on a service whose model doesn't offer SigV4a" do
      capture { AWS::DynamoDB::Client.new(config(auth_scheme_preference: ["sigv4a"])).list_tables }
        .headers["Authorization"].should start_with("AWS4-HMAC-SHA256 ")
    end

    it "presigns an S3 Multi-Region Access Point URL with SigV4a" do
      url = AWS::S3::Client.new(config).presign_get_object(bucket: "arn:aws:s3::123456789012:accesspoint:mfzwi23gnjvgw.mrap", key: "k").for(1.hour)
      params = URI::Params.parse(url.query.not_nil!)
      params["X-Amz-Algorithm"].should eq("AWS4-ECDSA-P256-SHA256")
      params["X-Amz-Region-Set"].should eq("*")
      params["X-Amz-Credential"].should end_with("/s3/aws4_request")
      presigned_url_verifies?(url, "s3", "UNSIGNED-PAYLOAD").should be_true
    end

    it "presigns a multi-region set, comma-encoded, and the URL verifies" do
      url = AWS::STS::Client.new(config(auth_scheme_preference: ["sigv4a"], sigv4a_signing_region_set: ["us-east-1", "us-west-2"])).presign_get_caller_identity.for(5.minutes)
      url.query.not_nil!.should contain("X-Amz-Region-Set=us-east-1%2Cus-west-2")
      presigned_url_verifies?(url, "sts", Digest::SHA256.hexdigest("")).should be_true
    end

    it "presigns with SigV4a when auth_scheme_preference asks for it" do
      url = AWS::STS::Client.new(config(auth_scheme_preference: ["sigv4a"])).presign_get_caller_identity.for(5.minutes)
      params = URI::Params.parse(url.query.not_nil!)
      params["X-Amz-Algorithm"].should eq("AWS4-ECDSA-P256-SHA256")
      params["X-Amz-Region-Set"].should eq("us-east-1")
      URI::Params.parse(AWS::STS::Client.new(config).presign_get_caller_identity.for(5.minutes).query.not_nil!)["X-Amz-Algorithm"]
        .should eq("AWS4-HMAC-SHA256")
    end

    it "replaces a region set already on a URL it presigns" do
      signer = AWS::Core::SigV4aSigner.new("s3", "*", AWS::CredentialsResolver.static("AKIDEXAMPLE", "secret"))
      url = signer.presigned_url("GET", URI.parse("https://example.com/k?X-Amz-Region-Set=us-east-1&a=b"), 5.minutes)
      url.query.not_nil!.scan(/X-Amz-Region-Set=/).size.should eq(1)
      URI::Params.parse(url.query.not_nil!)["X-Amz-Region-Set"].should eq("*")
    end

    it "re-signs each retry of a SigV4a request, with one region set each time" do
      requests = capture_all { AWS::STS::Client.new(config(auth_scheme_preference: ["sigv4a"], max_attempts: 3, retry_mode: AWS::Config::RetryMode::Standard)).get_caller_identity }
      requests.size.should eq(3)
      requests.each do |request|
        request.headers.get("X-Amz-Region-Set").should eq(["us-east-1"])
        request.headers.get("Authorization").size.should eq(1)
        signature_verifies?(request, "sts").should be_true
      end
    end
  end
end
