require "../spec_helper"
require "../protocol_tests/runner"
require "../../src/aws-sdk/route53"

# Route53 returns IDs with a type prefix (`/hostedzone/Z123`). Callers pass
# them back as-is, which would yield `/hostedzone/%2Fhostedzone%2FZ123` and
# `NoSuchHostedZone`; `Route53IdPrefixStripMiddleware` removes the prefix.

describe AWS::Route53IdPrefixStripMiddleware do
  it "strips the doubled hostedzone prefix" do
    AWS::Route53IdPrefixStripMiddleware.strip_encoded_path_prefixes(
      "/2013-04-01/hostedzone/%2Fhostedzone%2FZ123"
    ).should eq("/2013-04-01/hostedzone/Z123")
  end

  it "strips the doubled change prefix" do
    AWS::Route53IdPrefixStripMiddleware.strip_encoded_path_prefixes(
      "/2013-04-01/change/%2Fchange%2FC456"
    ).should eq("/2013-04-01/change/C456")
  end

  it "strips the doubled delegationset prefix" do
    AWS::Route53IdPrefixStripMiddleware.strip_encoded_path_prefixes(
      "/2013-04-01/delegationset/%2Fdelegationset%2FN789"
    ).should eq("/2013-04-01/delegationset/N789")
  end

  it "leaves a clean path alone" do
    AWS::Route53IdPrefixStripMiddleware.strip_encoded_path_prefixes(
      "/2013-04-01/hostedzone/Z123/rrset"
    ).should eq("/2013-04-01/hostedzone/Z123/rrset")
  end

  it "handles multiple doubled segments in the same path" do
    AWS::Route53IdPrefixStripMiddleware.strip_encoded_path_prefixes(
      "/2013-04-01/hostedzone/%2Fhostedzone%2FZ123/change/%2Fchange%2FC456"
    ).should eq("/2013-04-01/hostedzone/Z123/change/C456")
  end

  it "strips the encoded prefix under a non-matching outer segment (KeySigningKey ops)" do
    # KeySigningKey ops put HostedZoneId under `/keysigningkey/`, so the strip
    # can't rely on a doubled `<type>/…/<type>` segment.
    AWS::Route53IdPrefixStripMiddleware.strip_encoded_path_prefixes(
      "/2013-04-01/keysigningkey/%2Fhostedzone%2FZ123/key-name/activate"
    ).should eq("/2013-04-01/keysigningkey/Z123/key-name/activate")
  end

  it "strips the encoded prefix under GetHostedZoneLimit / GetReusableDelegationSetLimit paths" do
    AWS::Route53IdPrefixStripMiddleware.strip_encoded_path_prefixes(
      "/2013-04-01/hostedzone/%2Fhostedzone%2FZ123/limit/MAX_RRSETS_BY_ZONE"
    ).should eq("/2013-04-01/hostedzone/Z123/limit/MAX_RRSETS_BY_ZONE")
    AWS::Route53IdPrefixStripMiddleware.strip_encoded_path_prefixes(
      "/2013-04-01/delegationset/%2Fdelegationset%2FN789/limit/MAX_ZONES_BY_REUSABLE_DELEGATION_SET"
    ).should eq("/2013-04-01/delegationset/N789/limit/MAX_ZONES_BY_REUSABLE_DELEGATION_SET")
  end

  it "strips the percent-encoded prefix from @httpQuery-bound IDs" do
    # Route53 rejects a prefixed query ID with InvalidInput.
    AWS::Route53IdPrefixStripMiddleware.strip_query_prefixes(
      "delegationsetid=%2Fdelegationset%2FN123"
    ).should eq("delegationsetid=N123")
  end

  it "strips resource-type prefixes from XML body text nodes" do
    request = ::HTTP::Request.new("POST", "/2013-04-01/hostedzone")
    request.headers["Content-Type"] = "text/xml"
    request.body = <<-XML
      <?xml version="1.0" encoding="UTF-8"?>
      <CreateHostedZoneRequest>
        <DelegationSetId>/delegationset/N123</DelegationSetId>
        <Name>example.com.</Name>
      </CreateHostedZoneRequest>
      XML
    AWS::Route53IdPrefixStripMiddleware.strip_xml_body_prefixes!(request)
    request.body.to_s.should contain("<DelegationSetId>N123</DelegationSetId>")
    request.body.to_s.should_not contain("/delegationset/N123")
  end

  it "does NOT corrupt free-text XML fields that legitimately contain the substring" do
    # Only ID-carrying elements are rewritten, not any text starting with `/hostedzone/`.
    request = ::HTTP::Request.new("POST", "/2013-04-01/hostedzone/Z1/rrset")
    request.headers["Content-Type"] = "text/xml"
    request.body = <<-XML
      <?xml version="1.0" encoding="UTF-8"?>
      <ChangeResourceRecordSetsRequest>
        <ChangeBatch>
          <Comment>/hostedzone/Z123 cleanup</Comment>
          <Changes><Change><ResourceRecordSet>
            <Name>txt.example.com.</Name>
            <Type>TXT</Type>
            <ResourceRecords><ResourceRecord><Value>"/hostedzone/legit-txt-value"</Value></ResourceRecord></ResourceRecords>
          </ResourceRecordSet></Change></Changes>
        </ChangeBatch>
      </ChangeResourceRecordSetsRequest>
      XML
    original = request.body.to_s
    AWS::Route53IdPrefixStripMiddleware.strip_xml_body_prefixes!(request)
    request.body.to_s.should eq(original)
  end

  it "leaves non-XML bodies alone even when the substring appears" do
    # The body rewrite only applies when Content-Type contains `xml`.
    request = ::HTTP::Request.new("POST", "/x")
    request.headers["Content-Type"] = "application/json"
    original = %({"note": ">/hostedzone/dont-touch"})
    request.body = original
    AWS::Route53IdPrefixStripMiddleware.strip_xml_body_prefixes!(request)
    request.body.to_s.should eq(original)
  end
end

describe "Route53::Client requests" do
  client = AWS::Route53::Client.new(AWS::Testing.config)

  it "strip the prefix of an ID in the path" do
    captured = ProtocolTestRunner.capture { client.get_hosted_zone(id: "/hostedzone/Z123") }
    captured.path.should eq("/2013-04-01/hostedzone/Z123")
  end

  it "strip the prefix of an ID in the query" do
    captured = ProtocolTestRunner.capture { client.list_hosted_zones(delegation_set_id: "/delegationset/N123") }
    captured.query_params["delegationsetid"].should eq("N123")
  end

  it "strip the prefix of an ID in the body" do
    captured = ProtocolTestRunner.capture do
      client.create_hosted_zone(name: "example.com.", caller_reference: "ref", delegation_set_id: "/delegationset/N123")
    end
    captured.body.not_nil!.gets_to_end.should contain("<DelegationSetId>N123</DelegationSetId>")
  end
end
