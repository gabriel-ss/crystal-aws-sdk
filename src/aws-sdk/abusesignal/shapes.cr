require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AbuseSignal
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the access-denied error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The caller does not have sufficient access to perform this operation.
  # Verify that the caller has the specific IAM permission for the operation
  # it is calling (for example, `abuse:CreateAbuseReport`,
  # `abuse:GetAbuseReportStatus`, or `abuse:ListAbuseReportStatuses`). Grant
  # only the actions each caller requires.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the conflict.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. For
  # example, an idempotency token was reused with a different payload.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The input for a CreateAbuseReport request. Provide the report in XARF
  # format, and optionally your own correlation ID and idempotency token.
  class CreateAbuseReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The abuse report data in XARF format. Provide the report under the
    # `xarf` key.
    member report : AWS::AbuseSignal::ReportData::Type, "report", converter: AWS::AbuseSignal::ReportData, required: true

    # An optional correlation ID for tracking the report in the reporter's
    # system. The service echoes this value back in responses, and you can
    # use it to filter reports with ListAbuseReportStatuses.
    member correlation_id : ::String, "correlationId"

    # An optional, client-provided idempotency token that ensures the
    # operation completes no more than once. If the token matches a previous
    # request within 24 hours, the service returns the existing report ID
    # instead of creating a new report. When you omit this token, the
    # service automatically generates one that is scoped to a 5-minute
    # window.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " report="
      io << "[REDACTED]"
      io << ", correlation_id="
      @correlation_id.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # The response from a CreateAbuseReport request. Contains the identifier
  # that Amazon Web Services assigned to your report, which you use to track
  # it.
  class CreateAbuseReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier assigned to the submitted abuse report. Use this
    # ID with GetAbuseReportStatus to track processing.
    member report_id : ::String, "reportId", required: true

    # The correlation ID that you provided in the request, if any. The
    # service echoes this value back in the response.
    member correlation_id : ::String, "correlationId"

    define_shape_methods
  end

  # The input for a GetAbuseReportStatus request. Identifies the abuse
  # report whose status you want to retrieve.
  class GetAbuseReportStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the abuse report to retrieve status for. This
    # is the `reportId` that is returned by CreateAbuseReport.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :label, wire: "reportId"}

    define_shape_methods
  end

  # The response from a GetAbuseReportStatus request. Contains the report's
  # current status, when you submitted it, and when its status last changed.
  class GetAbuseReportStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the abuse report.
    member report_id : ::String, "reportId", required: true

    # **Required.**
    # The current processing status of the abuse report. Valid values are
    # `QUEUED` (the report has been received and queued for processing),
    # `PROCESSING` (the report has been received and is being processed),
    # and `COMPLETED` (downstream resolution is finished).
    member status : (AWS::AbuseSignal::ReportSubmissionStatus | ::String), "status", converter: AWS::AbuseSignal::Converters::ReportSubmissionStatus, required: true

    # **Required.**
    # A human-readable description of the current status.
    member description : ::String, "description", required: true

    # **Required.**
    # The date and time when the abuse report was submitted.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reporter-provided correlation ID for cross-referencing.
    member correlation_id : ::String, "correlationId"

    # A code that explains the resolution outcome. This value is returned
    # only after the report reaches the terminal `COMPLETED` status; it is
    # absent while the report is `QUEUED` or `PROCESSING`. Treat an
    # unrecognized value as opaque, because the set of reason codes is
    # append-only.
    member reason_code : (AWS::AbuseSignal::ReasonCode | ::String), "reasonCode", converter: AWS::AbuseSignal::Converters::ReasonCode

    # The date and time when the status was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # The number of seconds to wait before you retry the request. The
    # service also returns this value in the `Retry-After` HTTP header.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An unexpected error occurred during the processing of the request. This
  # error is retryable; check the `Retry-After` header before you retry.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  # The input for a ListAbuseReportStatuses request. Use it to filter
  # results by correlation ID and to page through them.
  class ListAbuseReportStatusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters results by the reporter-provided correlation ID.
    member correlation_id : ::String, "correlationId", ignore_serialize: true, http: {location: :query, wire: "correlationId"}

    # The pagination token for retrieving the next page of results. Omit
    # this parameter to return the first page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single page. Valid range:
    # 1–50. The default is 50.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The response from a ListAbuseReportStatuses request. Contains one page
  # of abuse report statuses and, when more results remain, a token for
  # retrieving the next page.
  class ListAbuseReportStatusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of abuse report status items. This list is empty when no
    # reports are found for the calling account, or when no reports match
    # the specified `correlationId` filter.
    member reports : ::Array(AWS::AbuseSignal::ReportStatusListItem), "reports", required: true

    # The pagination token for the next page of results. This value is
    # `null` when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A code that explains the resolution outcome of an abuse report, surfaced
  # to the reporter. This value is present only after a report reaches the
  # terminal `COMPLETED` status; it is absent while the report is `QUEUED`
  # or `PROCESSING`. The vocabulary is owned by the service and is
  # append-only, so treat an unrecognized value as opaque rather than as an
  # error.
  #
  # The following values are defined:
  #
  # - `ACTIONED` – Enforcement action was taken on the reported resource.
  # - `NOT_RESOLVABLE_TO_AWS` – The reported resource could not be
  #   attributed to Amazon Web Services.
  # - `REVIEWED_NO_AWS_ACTION` – The report was reviewed and no Amazon Web
  #   Services action was warranted.
  # - `CONTENT_DOWN_OR_INACCESSIBLE` – The reported content is already
  #   down or inaccessible, so no action was needed.
  # - `NEED_MORE_INFORMATION` – The report did not contain enough
  #   information to act on.
  ::AWS::Core.define_aws_enum(::AWS::AbuseSignal::ReasonCode, ReasonCode,
    {Actioned, "ACTIONED", ""},
    {NotResolvableToAws, "NOT_RESOLVABLE_TO_AWS", ""},
    {ReviewedNoAwsAction, "REVIEWED_NO_AWS_ACTION", ""},
    {ContentDownOrInaccessible, "CONTENT_DOWN_OR_INACCESSIBLE", ""},
    {NeedMoreInformation, "NEED_MORE_INFORMATION", ""},
  )

  # The abuse report data in XARF format. This is a union type, so exactly one
  # member must be specified.
  module ReportData
    module Readers
      define_variant_readers(
        {as_xarf, Variants::Xarf, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A JSON object that conforms to the XARF v4 specification. At a
      # minimum, the document must include the XARF core fields, including the
      # required `category` and `type` fields that classify the report (for
      # example, `category` `content` with `type` `phishing`). For the XARF
      # core fields and detailed schema definitions of each report type, see
      # the [XARF v4 Technical Specification on the XARF
      # website](https://xarf.org/docs/specification/).
      #
      # **Note:**
      #
      # Never include images, video, or copies of child sexual abuse or child
      # sexual exploitation material in a report, in any field and for any
      # report type. Send URLs, hash values, and reference identifiers only.
      #
      # If you suspect that activity is illegal, use the XARF `description`
      # field to explain why and name the laws concerned.
      #
      # **Testing your integration**
      #
      # To test your integration, add the tag `lifecycle:test` to the report.
      # Amazon Web Services validates test reports and returns a report ID and
      # status in the same way as other reports, but doesn't process them as
      # abuse reports. Amazon Web Services deletes test reports shortly after
      # submission.
      #
      # Use test values only, such as example.com and the IP address ranges
      # reserved for documentation (192.0.2.0/24, 198.51.100.0/24 and
      # 203.0.113.0/24). Don't add this tag to a real abuse report.
      #
      # Tag keys that begin with `aws:` are reserved.
      class Xarf
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_xarf, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Xarf | Unknown

    define_variant_factories(
      {xarf, Xarf, ::AWS::Document},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "xarf" then Variants::Xarf.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ReportData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ReportData",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Xarf then "xarf"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AbuseSignal::ReportData::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::AbuseSignal::ReportData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AbuseSignal::ReportData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AbuseSignal::ReportData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AbuseSignal::ReportData.to_json(__v, json) } }
        end
      end
    end
  end

  # Status information for an individual abuse report. The
  # ListAbuseReportStatuses operation returns this structure in its reports
  # list.
  class ReportStatusListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the abuse report.
    member report_id : ::String, "reportId", required: true

    # **Required.**
    # The current processing status of the abuse report. Valid values are
    # `QUEUED` (the report has been received and queued for processing),
    # `PROCESSING` (the report has been received and is being processed),
    # and `COMPLETED` (downstream resolution is finished).
    member status : (AWS::AbuseSignal::ReportSubmissionStatus | ::String), "status", converter: AWS::AbuseSignal::Converters::ReportSubmissionStatus, required: true

    # **Required.**
    # A human-readable description of the status.
    member description : ::String, "description", required: true

    # The reporter-provided correlation ID for cross-referencing.
    member correlation_id : ::String, "correlationId"

    # A code that explains the resolution outcome. This value is present
    # only after the report reaches the terminal `COMPLETED` status; it is
    # absent while the report is `QUEUED` or `PROCESSING`.
    member reason_code : (AWS::AbuseSignal::ReasonCode | ::String), "reasonCode", converter: AWS::AbuseSignal::Converters::ReasonCode

    define_shape_methods
  end

  # Enumerates the processing states of a submitted abuse report. The
  # reporter-facing lifecycle consists of `QUEUED`, `PROCESSING`, and
  # `COMPLETED`:
  #
  # - `QUEUED` – The report has been received and queued for processing.
  # - `PROCESSING` – The report has been received and is being processed.
  #   Poll for this status to confirm that the report was received.
  # - `COMPLETED` – Downstream resolution is finished. A report in this
  #   state carries a `reasonCode` that describes the outcome. The time to
  #   reach `COMPLETED` may vary and can take up to several days depending
  #   on the scope and complexity of the suspected abuse.
  ::AWS::Core.define_aws_enum(::AWS::AbuseSignal::ReportSubmissionStatus, ReportSubmissionStatus,
    {Queued, "QUEUED", ""},
    {Processing, "PROCESSING", ""},
    {Completed, "COMPLETED", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that was not found.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The specified resource was not found. Verify that the `reportId` is
  # correct.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Describes one specific submission requirement that a well-formed report
  # did not meet. The service returns this structure in the
  # `unmetRequirements` list of a `SubmissionRequirementException` (HTTP
  # 422).
  class SubmissionRequirement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A JSON Pointer expression to the report member that did not meet the
    # requirement. An empty string refers to the report as a whole.
    member path : ::String, "path", required: true

    # **Required.**
    # A detailed, human-readable description of the unmet submission
    # requirement.
    member message : ::String, "message", required: true

    # A stable, dot-namespaced identifier for the submission requirement
    # that the report did not meet (for example, `rule.timestamp.too_old`).
    # The set of codes is append-only, so treat an unrecognized value as
    # opaque. This value is absent when the requirement that the report did
    # not meet does not publish an identifier.
    #
    # The service checks the following submission requirements:
    #
    # - `rule.source_identifier.too_long` (`source_identifier`) – The
    #   value exceeds the maximum accepted length of 253 characters (the DNS
    #   hostname limit).
    # - `rule.source_identifier.forbidden_characters` (`source_identifier`)
    #   – The value contains characters that are never valid in an address
    #   (`{`, `}`, `*`, or ```). These are common template-injection and
    #   command-injection markers.
    # - `rule.source_identifier.malformed` (`source_identifier`) – The
    #   value is not a valid IPv4 address, IPv6 address, URL, or domain
    #   name.
    # - `rule.timestamp.unparseable` (`timestamp`) – The value could not
    #   be parsed as an RFC 3339 date-time.
    # - `rule.timestamp.in_future` (`timestamp`) – The value is dated
    #   further into the future than the accepted clock-skew tolerance (a
    #   default of 1 hour).
    # - `rule.timestamp.too_old` (`timestamp`) – The value predates the
    #   submission lookback window (a default of 90 days). For content that
    #   is still accessible, set `timestamp` to the time you most recently
    #   observed it.
    # - `rule.evidence.content_type_mismatch` (`evidence`) – The decoded
    #   payload of an evidence item does not match its declared
    #   `content_type`. The `path` identifies the item, for example
    #   `/evidence/0`.
    #
    # Submission requirement thresholds are configuration-driven and can
    # change over time. The set of codes is append-only, so treat an
    # unrecognized code as opaque.
    member code : ::String, "code"

    define_shape_methods
  end

  struct SubmissionRequirementExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A summary of the unmet submission requirements.
    member message : ::String, "message"

    # A list of the specific submission requirements that the report did not
    # meet.
    member unmet_requirements : ::Array(AWS::AbuseSignal::SubmissionRequirement), "unmetRequirements"

    define_shape_methods
  end

  # The report is well-formed and satisfies the XARF schema, but it does not
  # meet one or more submission requirements (for example, the submission
  # lookback window or `source_identifier` restrictions). This error is
  # distinct from `ValidationException` (HTTP 400), which indicates that the
  # report is not well-formed. Retrying the same report will not succeed;
  # the report content must change.
  class SubmissionRequirementException < ServiceError
    json_error SubmissionRequirementExceptionPayload, message: message, message_key: "message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A description of the throttling error.
    member message : ::String, "message"

    # The code for the Amazon Web Services service that is associated with
    # the quota that was exceeded.
    member service_code : ::String, "serviceCode"

    # The code for the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    # The number of seconds to wait before you retry the request. The
    # service also returns this value in the `Retry-After` HTTP header.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling. This error is
  # retryable; retry with exponential backoff.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A summary of the validation failure.
    member message : ::String, "message"

    # A list of the specific input fields that failed validation.
    member field_list : ::Array(AWS::AbuseSignal::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service,
  # which indicates that the request is not well-formed. Check `fieldList`
  # for the specific members that failed validation.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes one specific validation failure for an input member.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A JSON Pointer expression to the structure member whose value failed
    # to satisfy the modeled constraints.
    member path : ::String, "path", required: true

    # **Required.**
    # A detailed description of the validation failure.
    member message : ::String, "message", required: true

    define_shape_methods
  end
end
