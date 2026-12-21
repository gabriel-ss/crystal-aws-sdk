require "../spec_helper"
require "json"
require "../../src/aws-sdk/core/p256"

# Project Wycheproof's ECDSA P-256 / SHA-256 vectors
# (vendor/wycheproof): malformed DER, r and s out of range, and values
# that reach arithmetic edge cases during verification. A signature
# counts as rejected when `from_der` refuses it or `verify` is false.
private def accepts?(key : AWS::Core::P256::PublicKey, message : Bytes, der : Bytes) : Bool
  signature = begin
    AWS::Core::P256::Signature.from_der(der)
  rescue ArgumentError
    return false
  end
  key.verify(message, signature)
end

describe "P-256 Wycheproof vectors" do
  suite = JSON.parse(File.read("#{__DIR__}/../../vendor/wycheproof/ecdsa_secp256r1_sha256_test.json"))

  it "gives every vector its published verdict" do
    count = 0
    wrong = [] of String
    suite["testGroups"].as_a.each do |group|
      # 04 || x || y
      point = group["publicKey"]["uncompressed"].as_s.hexbytes
      key = AWS::Core::P256::PublicKey.new(point[1, 32], point[33, 32])
      group["tests"].as_a.each do |test|
        count += 1
        expected = test["result"].as_s == "valid"
        next if accepts?(key, test["msg"].as_s.hexbytes, test["sig"].as_s.hexbytes) == expected
        wrong << "tcId #{test["tcId"]} (#{test["comment"]}): expected #{test["result"]}"
      end
    end
    wrong.should be_empty
    count.should eq(suite["numberOfTests"].as_i)
  end
end
