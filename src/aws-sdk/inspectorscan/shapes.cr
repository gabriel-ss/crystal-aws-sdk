require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::InspectorScan
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason for the validation failure.
    member reason : (AWS::InspectorScan::InternalServerExceptionReason | ::String), "reason", converter: AWS::InspectorScan::Converters::InternalServerExceptionReason

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::InspectorScan::InternalServerExceptionReason, InternalServerExceptionReason,
    {FailedToGenerateSbom, "FAILED_TO_GENERATE_SBOM", ""},
    {Other, "OTHER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::InspectorScan::OutputFormat, OutputFormat,
    {CycloneDx15, "CYCLONE_DX_1_5", ""},
    {Inspector, "INSPECTOR", ""},
    {InspectorAlt, "INSPECTOR_ALT", ""},
  )

  class ScanSbomRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The JSON file for the SBOM you want to scan. The SBOM must be in
    # CycloneDX 1.5 format. This format limits you to passing 5000
    # components before throwing a `ValidException` error.
    member sbom : ::AWS::Document, "sbom", required: true

    # The output format for the vulnerability report.
    member output_format : (AWS::InspectorScan::OutputFormat | ::String), "outputFormat", converter: AWS::InspectorScan::Converters::OutputFormat

    # Specifies whether to return only the ID and affected components for
    # each vulnerability. The default is `false`.
    member truncated : ::Bool, "truncated"

    # Specifies whether to scan components that the SBOM identifies as
    # duplicates. If `true`, the scan includes them. If `false` or not set,
    # the scan skips them.
    member scan_duplicates : ::Bool, "scanDuplicates"

    # Specifies whether to return vendor advisory IDs as vulnerabilities
    # when available. Currently supported for Amazon Linux 2023 only. The
    # default is `false`.
    member use_vendor_advisories : ::Bool, "useVendorAdvisories"

    define_shape_methods
  end

  class ScanSbomResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The vulnerability report for the scanned SBOM.
    member sbom : ::AWS::Document, "sbom"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason for the validation failure.
    member reason : (AWS::InspectorScan::ValidationExceptionReason | ::String), "reason", converter: AWS::InspectorScan::Converters::ValidationExceptionReason

    # The fields that failed validation.
    member fields : ::Array(AWS::InspectorScan::ValidationExceptionField), "fields"

    define_shape_methods
  end

  # The request has failed validation due to missing required fields or
  # having invalid inputs.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The request has failed validation due to missing required fields or
  # having invalid inputs.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the validation exception.
    member name : ::String, "name", required: true

    # **Required.**
    # The validation exception message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::InspectorScan::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {UnsupportedSbomType, "UNSUPPORTED_SBOM_TYPE", ""},
    {Other, "OTHER", ""},
  )
end
