require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Artifact
  ::AWS::Core.define_aws_enum(::AWS::Artifact::AcceptanceType, AcceptanceType,
    {Passthrough, "PASSTHROUGH", "Do not require explicit click-through acceptance of the Term associated\nwith this Report"},
    {Explicit, "EXPLICIT", "Require explicit click-through acceptance of the Term associated with this\nReport."},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # User does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Account settings for the customer.
  class AccountSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Notification subscription status of the customer.
    member notification_subscription_status : (AWS::Artifact::NotificationSubscriptionStatus | ::String), "notificationSubscriptionStatus", converter: AWS::Artifact::Converters::NotificationSubscriptionStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::AgreementType, AgreementType,
    {Custom, "CUSTOM", ""},
    {Default, "DEFAULT", ""},
    {Modified, "MODIFIED", ""},
  )

  # Citation information for AI-generated responses.
  class Citation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Label identifying the compliance source.
    member source_label : ::String, "sourceLabel"

    # Content text from the compliance source.
    member source_content : ::String, "sourceContent"

    # Link to the compliance source.
    member source_link : ::String, "sourceLink"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Identifier of the affected resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Type of the affected resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Request to create/modify content would result in a conflict.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateComplianceInquiryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Title of the inquiry.
    member name : ::String, "name", required: true

    # **Required.**
    # Content for creating a compliance inquiry - either a single query or
    # file content.
    member inquiry_content : AWS::Artifact::InquiryContent::Type, "inquiryContent", converter: AWS::Artifact::InquiryContent, required: true

    # Idempotency token for the request.
    member client_token : ::String, "clientToken"

    # Support mode for inquiry processing. Only supported for file upload
    # mode. Defaults to AI_ONLY if not specified.
    member support_mode : (AWS::Artifact::InquirySupportMode | ::String), "supportMode", converter: AWS::Artifact::Converters::InquirySupportMode

    # Tags to associate with the compliance inquiry resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", inquiry_content="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", support_mode="
      @support_mode.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateComplianceInquiryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information about the created compliance inquiry.
    member compliance_inquiry_summary : AWS::Artifact::InquirySummary, "complianceInquirySummary"

    # Tags associated with the compliance inquiry resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::CustomerAgreementState, CustomerAgreementState,
    {Active, "ACTIVE", ""},
    {CustomerTerminated, "CUSTOMER_TERMINATED", ""},
    {AwsTerminated, "AWS_TERMINATED", ""},
  )

  # Summary for customer-agreement resource.
  class CustomerAgreementSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the customer-agreement resource.
    member name : ::String, "name"

    # ARN of the customer-agreement resource.
    member arn : ::String, "arn"

    # Identifier of the customer-agreement resource.
    member id : ::String, "id"

    # ARN of the agreement resource the customer-agreement resource
    # represents.
    member agreement_arn : ::String, "agreementArn"

    # AWS account Id that owns the resource.
    member aws_account_id : ::String, "awsAccountId"

    # ARN of the organization that owns the resource.
    member organization_arn : ::String, "organizationArn"

    # Timestamp indicating when the agreement became effective.
    member effective_start : ::Time, "effectiveStart", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp indicating when the agreement was terminated.
    member effective_end : ::Time, "effectiveEnd", converter: AWS::JSON::DateTimeStringConverter

    # State of the resource.
    member state : (AWS::Artifact::CustomerAgreementState | ::String), "state", converter: AWS::Artifact::Converters::CustomerAgreementState

    # Description of the resource.
    member description : ::String, "description"

    # Terms required to accept the agreement resource.
    member acceptance_terms : ::Array(::String), "acceptanceTerms"

    # Terms required to terminate the customer-agreement resource.
    member terminate_terms : ::Array(::String), "terminateTerms"

    # Type of the customer-agreement resource.
    member type_ : (AWS::Artifact::AgreementType | ::String), "type", converter: AWS::Artifact::Converters::AgreementType

    define_shape_methods
  end

  class ExportComplianceInquiryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique resource ID for the compliance inquiry.
    member compliance_inquiry_id : ::String, "complianceInquiryId", required: true

    # List of query identifiers to include in the export.
    member query_identifiers : ::Array(::Int32), "queryIdentifiers"

    # When true, include citations in the exported document.
    member include_citations : ::Bool, "includeCitations"

    define_shape_methods
  end

  class ExportComplianceInquiryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Presigned S3 URL to access the exported compliance inquiry report.
    member document_presigned_url : ::String, "documentPresignedUrl"

    # Tags associated with the compliance inquiry resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document_presigned_url="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::FeedbackRating, FeedbackRating,
    {ThumbsUp, "THUMBS_UP", ""},
    {ThumbsDown, "THUMBS_DOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Artifact::FeedbackReasonCode, FeedbackReasonCode,
    {Other, "OTHER", ""},
    {PartialResponse, "PARTIAL_RESPONSE", ""},
    {IrrelevantResponse, "IRRELEVANT_RESPONSE", ""},
  )

  class GetAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member account_settings : AWS::Artifact::AccountSettings, "accountSettings"

    define_shape_methods
  end

  class GetComplianceInquiryMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique resource ID for the compliance inquiry.
    member compliance_inquiry_id : ::String, "complianceInquiryId", ignore_serialize: true, required: true, http: {location: :query, wire: "complianceInquiryId"}

    define_shape_methods
  end

  class GetComplianceInquiryMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Detailed information about the compliance inquiry.
    member compliance_inquiry_detail : AWS::Artifact::InquiryDetail, "complianceInquiryDetail"

    # Tags associated with the compliance inquiry resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetReportMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique resource ID for the report resource.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :query, wire: "reportId"}

    # Version for the report resource.
    member report_version : ::Int64, "reportVersion", ignore_serialize: true, http: {location: :query, wire: "reportVersion"}

    define_shape_methods
  end

  class GetReportMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Report resource detail.
    member report_details : AWS::Artifact::ReportDetail, "reportDetails"

    define_shape_methods
  end

  class GetReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique resource ID for the report resource.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :query, wire: "reportId"}

    # Version for the report resource.
    member report_version : ::Int64, "reportVersion", ignore_serialize: true, http: {location: :query, wire: "reportVersion"}

    # **Required.**
    # Unique download token provided by GetTermForReport API.
    member term_token : ::String, "termToken", ignore_serialize: true, required: true, http: {location: :query, wire: "termToken"}

    define_shape_methods
  end

  class GetReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Presigned S3 url to access the report content.
    member document_presigned_url : ::String, "documentPresignedUrl"

    define_shape_methods
  end

  class GetTermForReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique resource ID for the report resource.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :query, wire: "reportId"}

    # Version for the report resource.
    member report_version : ::Int64, "reportVersion", ignore_serialize: true, http: {location: :query, wire: "reportVersion"}

    define_shape_methods
  end

  class GetTermForReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Presigned S3 url to access the term content.
    member document_presigned_url : ::String, "documentPresignedUrl"

    # Unique token representing this request event.
    member term_token : ::String, "termToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::InputSource, InputSource,
    {Text, "TEXT", ""},
    {File, "FILE", ""},
  )

  # Content for creating a compliance inquiry - either a single query or file
  # content.
  module InquiryContent
    module Readers
      define_variant_readers(
        {as_query, Variants::Query, ::String},
        {as_file_content, Variants::FileContent, AWS::Artifact::InquiryFileContent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Single text query for AI-generated answer.
      class Query
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_query, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # File content with multiple questions.
      class FileContent
        getter value : AWS::Artifact::InquiryFileContent

        def initialize(@value : AWS::Artifact::InquiryFileContent)
        end

        include Readers
        override_variant_reader(as_file_content, AWS::Artifact::InquiryFileContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Artifact::InquiryFileContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Query | Variants::FileContent | Unknown

    define_variant_factories(
      {query, Query, ::String},
      {file_content, FileContent, AWS::Artifact::InquiryFileContent},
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
                 when "query"       then Variants::Query.new(pull)
                 when "fileContent" then Variants::FileContent.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InquiryContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InquiryContent",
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
              in Variants::Query       then "query"
              in Variants::FileContent then "fileContent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Artifact::InquiryContent::Unknown"))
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
        pull.read_array { arr << ::AWS::Artifact::InquiryContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Artifact::InquiryContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Artifact::InquiryContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Artifact::InquiryContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Detailed information about a compliance inquiry.
  class InquiryDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the compliance inquiry resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Title of the inquiry.
    member name : ::String, "name", required: true

    # **Required.**
    # Unique resource ID for the compliance inquiry.
    member id : ::String, "id", required: true

    # **Required.**
    # Current processing status of the inquiry.
    member status : (AWS::Artifact::InquiryStatus | ::String), "status", converter: AWS::Artifact::Converters::InquiryStatus, required: true

    # **Required.**
    # Status message providing additional context.
    member status_message : (AWS::Artifact::InquiryStatusMessage | ::String), "statusMessage", converter: AWS::Artifact::Converters::InquiryStatusMessage, required: true

    # **Required.**
    # Type of inquiry content (text or file).
    member input_source : (AWS::Artifact::InputSource | ::String), "inputSource", converter: AWS::Artifact::Converters::InputSource, required: true

    # **Required.**
    # Timestamp indicating when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Timestamp indicating when the resource was last modified.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Support mode for this inquiry. AI_ONLY provides AI-generated
    # responses.
    member support_mode : (AWS::Artifact::InquirySupportMode | ::String), "supportMode", converter: AWS::Artifact::Converters::InquirySupportMode

    define_shape_methods
  end

  # File content structure for compliance inquiry uploads.
  class InquiryFileContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Binary content of the uploaded file.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter, required: true

    # List of file sections/sheets to process.
    member file_sections : ::Array(::String), "fileSections"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::InquiryStatus, InquiryStatus,
    {Processing, "PROCESSING", ""},
    {HumanReview, "HUMAN_REVIEW", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Artifact::InquiryStatusMessage, InquiryStatusMessage,
    {Success, "Compliance inquiry processing is complete.", ""},
    {MalwareDetectedError, "Malware was detected on the file. Provide a new file and try again.", ""},
    {InProgress, "Compliance inquiry processing is in-progress.", ""},
    {InternalError, "An internal error occurred while processing the inquiry. Try again at a later time.", ""},
    {HumanReviewInProgress, "Human review is in progress.", ""},
    {CompletedWithErrors, "Compliance inquiry processing is complete. One or more queries encountered errors during processing.", ""},
  )

  # Summary information about a compliance inquiry.
  class InquirySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the compliance inquiry resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # Title of the inquiry.
    member name : ::String, "name", required: true

    # **Required.**
    # Unique resource ID for the compliance inquiry.
    member id : ::String, "id", required: true

    # **Required.**
    # Current processing status of the inquiry.
    member status : (AWS::Artifact::InquiryStatus | ::String), "status", converter: AWS::Artifact::Converters::InquiryStatus, required: true

    # **Required.**
    # Status message providing additional context.
    member status_message : (AWS::Artifact::InquiryStatusMessage | ::String), "statusMessage", converter: AWS::Artifact::Converters::InquiryStatusMessage, required: true

    # **Required.**
    # Type of inquiry content (text or file).
    member input_source : (AWS::Artifact::InputSource | ::String), "inputSource", converter: AWS::Artifact::Converters::InputSource, required: true

    # **Required.**
    # Timestamp indicating when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::InquirySupportMode, InquirySupportMode,
    {AiOnly, "AI_ONLY", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # Number of seconds in which the caller can retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An unknown server exception has occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  class ListComplianceInquiriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of resources to return in the paginated response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token to request the next page of resources.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListComplianceInquiriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of compliance inquiry resources.
    member compliance_inquiries : ::Array(AWS::Artifact::InquirySummary), "complianceInquiries"

    # Pagination token to request the next page of resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComplianceInquiryQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique resource ID for the compliance inquiry.
    member compliance_inquiry_id : ::String, "complianceInquiryId", ignore_serialize: true, required: true, http: {location: :query, wire: "complianceInquiryId"}

    # Maximum number of resources to return in the paginated response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token to request the next page of resources.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListComplianceInquiryQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of compliance query summaries.
    member queries : ::Array(AWS::Artifact::QuerySummary), "queries"

    # Pagination token to request the next page of resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCustomerAgreementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of resources to return in the paginated response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token to request the next page of resources.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListCustomerAgreementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of customer-agreement resources.
    member customer_agreements : ::Array(AWS::Artifact::CustomerAgreementSummary), "customerAgreements", required: true

    # Pagination token to request the next page of resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReportVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique resource ID for the report resource.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :query, wire: "reportId"}

    # Maximum number of resources to return in the paginated response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token to request the next page of resources.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListReportVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of report resources.
    member reports : ::Array(AWS::Artifact::ReportSummary), "reports", required: true

    # Pagination token to request the next page of resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of resources to return in the paginated response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token to request the next page of resources.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of report resources.
    member reports : ::Array(AWS::Artifact::ReportSummary), "reports"

    # Pagination token to request the next page of resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::NotificationSubscriptionStatus, NotificationSubscriptionStatus,
    {Subscribed, "SUBSCRIBED", ""},
    {NotSubscribed, "NOT_SUBSCRIBED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Artifact::PublishedState, PublishedState,
    {Published, "PUBLISHED", ""},
    {Unpublished, "UNPUBLISHED", ""},
  )

  class PutAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Desired notification subscription status.
    member notification_subscription_status : (AWS::Artifact::NotificationSubscriptionStatus | ::String), "notificationSubscriptionStatus", converter: AWS::Artifact::Converters::NotificationSubscriptionStatus

    define_shape_methods
  end

  class PutAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member account_settings : AWS::Artifact::AccountSettings, "accountSettings"

    define_shape_methods
  end

  class PutComplianceInquiryFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the compliance inquiry.
    member compliance_inquiry_id : ::String, "complianceInquiryId", required: true

    # The sequential identifier of the query to provide feedback on.
    member query_identifier : ::Int32, "queryIdentifier"

    # **Required.**
    # The rating for the feedback. Valid values are THUMBS_UP and
    # THUMBS_DOWN.
    member rating : (AWS::Artifact::FeedbackRating | ::String), "rating", converter: AWS::Artifact::Converters::FeedbackRating, required: true

    # The response revision ID. Use this value to prevent submitting
    # feedback on a stale response.
    member response_revision_id : ::Int32, "responseRevisionId"

    # The reason codes that describe why you rated the response. Valid
    # values are OTHER, PARTIAL_RESPONSE, and IRRELEVANT_RESPONSE.
    member reason_codes : ::Array((AWS::Artifact::FeedbackReasonCode | ::String)), "reasonCodes", converter: ::JSON::ArrayConverter(AWS::Artifact::Converters::FeedbackReasonCode)

    # An optional comment for the feedback.
    member comment : ::String, "comment"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " compliance_inquiry_id="
      @compliance_inquiry_id.inspect(io)
      io << ", query_identifier="
      @query_identifier.inspect(io)
      io << ", rating="
      @rating.inspect(io)
      io << ", response_revision_id="
      @response_revision_id.inspect(io)
      io << ", reason_codes="
      @reason_codes.inspect(io)
      io << ", comment="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class PutComplianceInquiryFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when the feedback was submitted.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::QueryStatus, QueryStatus,
    {Processing, "PROCESSING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Artifact::QueryStatusMessage, QueryStatusMessage,
    {Success, "Query processing is complete.", ""},
    {InProgress, "Query processing is in-progress.", ""},
    {InternalError, "An internal error occurred while processing the query. Try again at a later time.", ""},
    {PendingHumanReview, "Query is pending human review.", ""},
    {Restricted, "Query contains restricted or unsupported content.", ""},
  )

  # Summary information about a single query within a compliance inquiry.
  class QuerySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sequential identifier of the query within the inquiry.
    member query_identifier : ::Int32, "queryIdentifier", required: true

    # **Required.**
    # The actual query text.
    member query : ::String, "query", required: true

    # **Required.**
    # Current processing status of the query.
    member status : (AWS::Artifact::QueryStatus | ::String), "status", converter: AWS::Artifact::Converters::QueryStatus, required: true

    # **Required.**
    # Descriptive status message.
    member status_message : (AWS::Artifact::QueryStatusMessage | ::String), "statusMessage", converter: AWS::Artifact::Converters::QueryStatusMessage, required: true

    # **Required.**
    # Timestamp when the query was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Generated response to the query.
    member response : ::String, "response"

    # Type of review for the response.
    member review_type : (AWS::Artifact::ReviewType | ::String), "reviewType", converter: AWS::Artifact::Converters::ReviewType

    # Supporting citations for the response.
    member citations : ::Array(AWS::Artifact::Citation), "citations"

    # Ordered list of response version history entries, oldest first.
    member updated_response_versions : ::Array(AWS::Artifact::ResponseVersion), "updatedResponseVersions"

    define_shape_methods
  end

  # Full detail for report resource metadata.
  class ReportDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique resource ID for the report resource.
    member id : ::String, "id"

    # Name for the report resource.
    member name : ::String, "name"

    # Description for the report resource.
    member description : ::String, "description"

    # Timestamp indicating the report resource effective start.
    member period_start : ::Time, "periodStart", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp indicating the report resource effective end.
    member period_end : ::Time, "periodEnd", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp indicating when the report resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp indicating when the report resource was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp indicating when the report resource was deleted.
    member deleted_at : ::Time, "deletedAt", converter: AWS::JSON::DateTimeStringConverter

    # Current state of the report resource
    member state : (AWS::Artifact::PublishedState | ::String), "state", converter: AWS::Artifact::Converters::PublishedState

    # ARN for the report resource.
    member arn : ::String, "arn"

    # Series for the report resource.
    member series : ::String, "series"

    # Category for the report resource.
    member category : ::String, "category"

    # Associated company name for the report resource.
    member company_name : ::String, "companyName"

    # Associated product name for the report resource.
    member product_name : ::String, "productName"

    # Unique resource ARN for term resource.
    member term_arn : ::String, "termArn"

    # Version for the report resource.
    member version : ::Int64, "version"

    # Acceptance type for report.
    member acceptance_type : (AWS::Artifact::AcceptanceType | ::String), "acceptanceType", converter: AWS::Artifact::Converters::AcceptanceType

    # Sequence number to enforce optimistic locking.
    member sequence_number : ::Int64, "sequenceNumber"

    # The current state of the document upload.
    member upload_state : (AWS::Artifact::UploadState | ::String), "uploadState", converter: AWS::Artifact::Converters::UploadState

    # The message associated with the current upload state.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # Summary for report resource.
  class ReportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique resource ID for the report resource.
    member id : ::String, "id"

    # Name for the report resource.
    member name : ::String, "name"

    # Current state of the report resource.
    member state : (AWS::Artifact::PublishedState | ::String), "state", converter: AWS::Artifact::Converters::PublishedState

    # ARN for the report resource.
    member arn : ::String, "arn"

    # Version for the report resource.
    member version : ::Int64, "version"

    # The current state of the document upload.
    member upload_state : (AWS::Artifact::UploadState | ::String), "uploadState", converter: AWS::Artifact::Converters::UploadState

    # Description for the report resource.
    member description : ::String, "description"

    # Timestamp indicating the report resource effective start.
    member period_start : ::Time, "periodStart", converter: AWS::JSON::DateTimeStringConverter

    # Timestamp indicating the report resource effective end.
    member period_end : ::Time, "periodEnd", converter: AWS::JSON::DateTimeStringConverter

    # Series for the report resource.
    member series : ::String, "series"

    # Category for the report resource.
    member category : ::String, "category"

    # Associated company name for the report resource.
    member company_name : ::String, "companyName"

    # Associated product name for the report resource.
    member product_name : ::String, "productName"

    # The message associated with the current upload state.
    member status_message : ::String, "statusMessage"

    # Acceptance type for report.
    member acceptance_type : (AWS::Artifact::AcceptanceType | ::String), "acceptanceType", converter: AWS::Artifact::Converters::AcceptanceType

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Identifier of the affected resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Type of the affected resource.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # Request references a resource which does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A versioned snapshot of a response edit.
  class ResponseVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The response text for this version.
    member response_text : ::String, "responseText", required: true

    # **Required.**
    # ISO 8601 timestamp of when this edit was made.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::ReviewType, ReviewType,
    {Human, "HUMAN", ""},
    {Ai, "AI", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Identifier of the affected resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Type of the affected resource.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # Code for the affected service.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # Code for the affected quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tags to add to the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # Code for the affected service.
    member service_code : ::String, "serviceCode"

    # Code for the affected quota.
    member quota_code : ::String, "quotaCode"

    # Number of seconds in which the caller can retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::UploadState, UploadState,
    {Processing, "PROCESSING", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Fault, "FAULT", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Reason the request failed validation.
    member reason : (AWS::Artifact::ValidationExceptionReason | ::String), "reason", converter: AWS::Artifact::Converters::ValidationExceptionReason

    # The field that caused the error, if applicable.
    member field_list : ::Array(AWS::Artifact::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # Request fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Validation exception message and name.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of validation exception.
    member name : ::String, "name", required: true

    # **Required.**
    # Message describing why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Artifact::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {InvalidToken, "invalidToken", ""},
    {Other, "other", ""},
  )
end
