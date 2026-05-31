require "../spec_helper"
require "../../src/aws-sdk/core/bearer_signer"

describe AWS::Core::BearerSigner do
  it "writes an RFC 6750 Authorization header with the provider's token" do
    provider = AWS::Auth::StaticBearerToken.new("test-token-value")
    signer = AWS::Core::BearerSigner.new(provider)
    request = HTTP::Request.new("POST", "/")
    signer.sign(request, URI.parse("https://api.example.com"))
    request.headers["Authorization"].should eq("Bearer test-token-value")
  end

  it "sets Host from the endpoint when the request didn't carry one" do
    provider = AWS::Auth::StaticBearerToken.new("t")
    signer = AWS::Core::BearerSigner.new(provider)
    request = HTTP::Request.new("GET", "/")
    signer.sign(request, URI.parse("https://api.example.com"))
    request.headers["Host"].should eq("api.example.com")
  end

  it "preserves a caller-supplied Host header (does not overwrite)" do
    provider = AWS::Auth::StaticBearerToken.new("t")
    signer = AWS::Core::BearerSigner.new(provider)
    request = HTTP::Request.new("GET", "/", ::HTTP::Headers{"Host" => "alt.example.com"})
    signer.sign(request, URI.parse("https://api.example.com"))
    request.headers["Host"].should eq("alt.example.com")
  end

  it "refuses to sign over plaintext http:// — a bearer token on the wire is a session-hijack primitive" do
    provider = AWS::Auth::StaticBearerToken.new("t")
    signer = AWS::Core::BearerSigner.new(provider)
    request = HTTP::Request.new("GET", "/")
    expect_raises(AWS::Error, /requires https/) do
      signer.sign(request, URI.parse("http://api.example.com"))
    end
    request.headers["Authorization"]?.should be_nil
  end

  it "accepts uppercase HTTPS scheme (URI parsing normalizes, but signer should be defensive)" do
    provider = AWS::Auth::StaticBearerToken.new("t")
    signer = AWS::Core::BearerSigner.new(provider)
    request = HTTP::Request.new("GET", "/")
    signer.sign(request, URI.parse("HTTPS://api.example.com"))
    request.headers["Authorization"].should eq("Bearer t")
  end
end
