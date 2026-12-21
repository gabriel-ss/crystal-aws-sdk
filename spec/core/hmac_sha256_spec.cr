require "../spec_helper"
require "../../src/aws-sdk/core/hmac_sha256"

describe AWS::Core::HMACSHA256 do
  it "computes RFC 4231's test case 2" do
    AWS::Core::HMACSHA256.digest("Jefe".to_slice, "what do ya want for nothing?".to_slice).hexstring
      .should eq("5bdcc146bf60754e6a042426089575c75a003f089d2739839dec58b964ec3843")
  end

  it "raises when OpenSSL fails, instead of returning a buffer it didn't fill" do
    no_algorithm = Pointer(Void).null.as(LibCrypto::EVP_MD)
    expect_raises(AWS::Error, /HMAC-SHA256/) do
      AWS::Core::HMACSHA256.digest(no_algorithm, "key".to_slice, "data".to_slice)
    end
  end
end
