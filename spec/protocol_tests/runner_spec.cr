require "../spec_helper"
require "./runner"

# `assert_subset` drives every protocol-test fixture; a present JSON null and
# an absent key must stay distinct.

private def assert_subset(actual : String, expected : String, path : String = "")
  ::ProtocolTestRunner.assert_subset(JSON.parse(actual), JSON.parse(expected), path)
end

describe ProtocolTestRunner do
  describe "#assert_subset null handling" do
    it "passes when the field is PRESENT with null and the assertion is null" do
      assert_subset(%({"nested": null}), %({"nested": null}))
    end

    it "FAILS when the field is absent and the assertion is null" do
      # An absent key must not satisfy a null assertion.
      expect_raises(ProtocolTestRunner::Mismatch, /nested.*missing/) do
        assert_subset(%({}), %({"nested": null}))
      end
    end

    it "FAILS when the field is absent and the assertion is non-null" do
      expect_raises(ProtocolTestRunner::Mismatch, /nested.*missing/) do
        assert_subset(%({}), %({"nested": "x"}))
      end
    end

    it "passes when the field's value equals the assertion (non-null)" do
      assert_subset(%({"nested": "x"}), %({"nested": "x"}))
    end

    it "passes through nested-object subset checks" do
      assert_subset(%({"a": {"b": 1, "c": 2}}), %({"a": {"b": 1}}))
    end

    it "FAILS on a missing nested key whose expected value is null" do
      expect_raises(ProtocolTestRunner::Mismatch, /a.*missing/) do
        assert_subset(%({}), %({"a": null}))
      end
    end
  end

  describe "#assert_request body assertions" do
    # `expected_body: ""` asserts the wire body is empty.
    it "FAILS when expected_body is empty but the wire request emitted bytes" do
      req = ::HTTP::Request.new("POST", "/", ::HTTP::Headers.new, "not empty")
      expect_raises(ProtocolTestRunner::Mismatch, /body.*expected empty/) do
        ProtocolTestRunner.assert_request(
          req,
          method: "POST",
          uri: "/",
          expected_body: "",
        )
      end
    end

    it "passes when expected_body is empty and the wire body is empty" do
      req = ::HTTP::Request.new("POST", "/", ::HTTP::Headers.new, "")
      ProtocolTestRunner.assert_request(req, method: "POST", uri: "/", expected_body: "")
    end

    it "accepts `{}` as equivalent to empty for awsJson minimal-body convention" do
      # awsJson sends `{}` as its empty body; accepted only for JSON media types.
      req = ::HTTP::Request.new("POST", "/", ::HTTP::Headers.new, "{}")
      ProtocolTestRunner.assert_request(req, method: "POST", uri: "/",
        expected_body: "", body_media_type: "application/x-amz-json-1.1")
    end

    it "FAILS on `{}` when the protocol media type is not JSON-family" do
      req = ::HTTP::Request.new("POST", "/", ::HTTP::Headers.new, "{}")
      expect_raises(ProtocolTestRunner::Mismatch, /body.*expected empty/) do
        ProtocolTestRunner.assert_request(req, method: "POST", uri: "/",
          expected_body: "", body_media_type: "application/xml")
      end
    end
  end

  describe "#assert_request query %20 vs +" do
    # `%20` and `+` both decode to a space; a fixture's `%20` requires `%20` on the wire.

    it "passes when the wire query carries the same %20 the fixture expects" do
      req = ::HTTP::Request.new("POST", "/?foo=hello%20world", ::HTTP::Headers.new, "")
      ProtocolTestRunner.assert_request(req, method: "POST", uri: "/",
        query_params: ["foo=hello%20world"])
    end

    it "FAILS when the wire emits + where the fixture expects %20" do
      req = ::HTTP::Request.new("POST", "/?foo=hello+world", ::HTTP::Headers.new, "")
      expect_raises(ProtocolTestRunner::Mismatch, /query: missing foo=hello%20world/) do
        ProtocolTestRunner.assert_request(req, method: "POST", uri: "/",
          query_params: ["foo=hello%20world"])
      end
    end
  end

  describe "#assert_request XML whitespace" do
    # Leaf text is compared verbatim: `<s> </s>` is a one-space string, not empty.

    it "passes when both sides carry the same single-space leaf text" do
      body = "<root><stringValue> </stringValue></root>"
      req = ::HTTP::Request.new("POST", "/", ::HTTP::Headers.new, body)
      ProtocolTestRunner.assert_request(req, method: "POST", uri: "/",
        expected_body: body, body_media_type: "application/xml")
    end

    it "FAILS when wire emits an empty leaf but the fixture expects a single space" do
      actual = "<root><stringValue></stringValue></root>"
      expected = "<root><stringValue> </stringValue></root>"
      req = ::HTTP::Request.new("POST", "/", ::HTTP::Headers.new, actual)
      expect_raises(ProtocolTestRunner::Mismatch, /xml body/) do
        ProtocolTestRunner.assert_request(req, method: "POST", uri: "/",
          expected_body: expected, body_media_type: "application/xml")
      end
    end
  end

  describe "#assert_request forbidden headers" do
    it "FAILS when a forbidden Content-Length header is present on the wire" do
      req = ::HTTP::Request.new("POST", "/", ::HTTP::Headers{"Content-Length" => "99"}, "")
      expect_raises(ProtocolTestRunner::Mismatch, /forbidden header.*[Cc]ontent-[Ll]ength/) do
        ProtocolTestRunner.assert_request(
          req,
          method: "POST",
          uri: "/",
          forbid_headers: ["Content-Length"],
        )
      end
    end
  end
end
