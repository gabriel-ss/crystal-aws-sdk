require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::InspectorScan
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "inspector-scan", sdk_id: "Inspector Scan")
    end

    private RETRYABLE_ERRORS_SCANSBOM  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SCANSBOM = ::Set(::String){"ThrottlingException"}
    # Scans a provided CycloneDX 1.5 SBOM and reports on any discovered
    # vulnerabilities. You can generate compatible SBOMs for resources using
    # the [Amazon Inspector SBOM
    # generator](https://docs.aws.amazon.com/inspector/latest/user/sbom-generator.html).
    #
    # The output of this action reports NVD and CVSS scores when NVD and
    # CVSS scores are available. Because the output reports both scores, you
    # might notice a discrepency between them. However, you can triage the
    # severity of either score depending on your chosen vendor.
    #
    # **Note:**
    #
    # This action supports a maximum of 5,000 components per request and
    # supports a maximum response size of 10MB (compressed or uncompressed).
    #
    # For information about the operating systems this API supports, see
    # [Supported operating systems: Amazon Inspector
    # Scans](https://docs.aws.amazon.com/inspector/latest/user/supported.html#supported-os)
    # in the *Amazon Inspector User Guide*.
    rest_operation scan_sbom, "ScanSbom", ::AWS::InspectorScan::ScanSbomRequest, ::AWS::InspectorScan::ScanSbomResponse, "POST", "/scan/sbom",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SCANSBOM, throttling_error_codes: THROTTLING_ERRORS_SCANSBOM}

    OPERATIONS = {
      {name: :scan_sbom, input: ScanSbomRequest, output: ScanSbomResponse, kind: :request},
    }
  end
end
