require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Support
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSSupport_20130415", "support", "1.1", config, sdk_id: "Support")
    end

    # Adds one or more attachments to an attachment set.
    #
    # An attachment set is a temporary container for attachments that you
    # add to a case or case communication. The set is available for 1 hour
    # after it's created. The `expiryTime` returned in the response is when
    # the set expires.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation add_attachments_to_set, "AddAttachmentsToSet", ::AWS::Support::AddAttachmentsToSetRequest, ::AWS::Support::AddAttachmentsToSetResponse,
      errors: [AttachmentLimitExceeded, AttachmentSetExpired, AttachmentSetIdNotFound, AttachmentSetSizeLimitExceeded, DryRunOperationException, InternalServerError]

    # Adds additional customer communication to a Amazon Web Services
    # Support case. Use the `caseId` parameter to identify the case to which
    # to add communication. To list a set of email addresses to copy on the
    # communication, use the `ccEmailAddresses` parameter. The
    # `communicationBody` value contains the text of the communication.
    #
    # To attach files larger than 5 MB to the communication, use the
    # `uploadIds` parameter.
    #
    # **Important:**
    #
    # Amazon Web Services Support automatically redacts sensitive
    # information from support cases to protect your data. The following
    # information is replaced with `[REDACTED_BY_Amazon Web Services]` and
    # is not stored:
    #
    # - Amazon Web Services secret keys - The complete key is replaced.
    #   Example: `[REDACTED_BY_Amazon Web Services]`
    # - Private keys - The complete key is replaced. Example:
    #   `[REDACTED_BY_Amazon Web Services]`
    # - Credit card numbers - The number is redacted, but the last 4 digits
    #   remain. Example: `[REDACTED_BY_Amazon Web Services]-7016`
    #
    # This sensitive information is never required by Amazon Web Services
    # Support.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation add_communication_to_case, "AddCommunicationToCase", ::AWS::Support::AddCommunicationToCaseRequest, ::AWS::Support::AddCommunicationToCaseResponse,
      errors: [AttachmentSetExpired, AttachmentSetIdNotFound, CaseIdNotFound, DryRunOperationException, InternalServerError]

    # Completes an attachment upload that was started with
    # GetAttachmentUploadLinks. After you upload a part of the file to its
    # presigned Amazon S3 URL, call `CompleteAttachmentUpload` with the
    # `partIndex` and `eTag` of that part. You can include one part per
    # call, or multiple parts in a single call. After
    # `CompleteAttachmentUpload` has been called for every part of the file,
    # the service processes the upload asynchronously. The
    # `attachment-ready` status might not be reflected immediately. Use
    # DescribeAttachmentUploadStatus to poll for the `uploadStatus` to
    # become `attachment-ready` before passing the `uploadId` to CreateCase
    # or AddCommunicationToCase.
    json_operation complete_attachment_upload, "CompleteAttachmentUpload", ::AWS::Support::CompleteAttachmentUploadRequest, ::AWS::Support::CompleteAttachmentUploadResponse,
      errors: [DryRunOperationException, InternalServerError, UploadIdNotFound]

    # Creates a case in the Amazon Web Services Support Center. This
    # operation is similar to how you create a case in the Amazon Web
    # Services Support Center [Create
    # Case](https://console.aws.amazon.com/support/home#/case/create) page.
    #
    # The Amazon Web Services Support API doesn't support requesting service
    # limit increases. You can submit a service limit increase in the
    # following ways:
    #
    # - Submit a request from the Amazon Web Services Support Center [Create
    #   Case](https://console.aws.amazon.com/support/home#/case/create)
    #   page.
    # - Use the Service Quotas
    #   [RequestServiceQuotaIncrease](https://docs.aws.amazon.com/servicequotas/2019-06-24/apireference/API_RequestServiceQuotaIncrease.html)
    #   operation.
    #
    # **Important:**
    #
    # Amazon Web Services Support automatically redacts sensitive
    # information from support cases to protect your data. The following
    # information is replaced with `[REDACTED_BY_Amazon Web Services]` and
    # is not stored:
    #
    # - Amazon Web Services secret keys - The complete key is replaced.
    #   Example: `[REDACTED_BY_Amazon Web Services]`
    # - Private keys - The complete key is replaced. Example:
    #   `[REDACTED_BY_Amazon Web Services]`
    # - Credit card numbers - The number is redacted, but the last 4 digits
    #   remain. Example: `[REDACTED_BY_Amazon Web Services]-7016`
    #
    # This sensitive information is never required by Amazon Web Services
    # Support.
    #
    # A successful `CreateCase` request returns a Amazon Web Services
    # Support case number. You can use the DescribeCases operation and
    # specify the case number to get existing Amazon Web Services Support
    # cases. After you create a case, use the AddCommunicationToCase
    # operation to add additional communication or attachments to an
    # existing case.
    #
    # The `caseId` is separate from the `displayId` that appears in the
    # [Amazon Web Services Support
    # Center](https://console.aws.amazon.com/support). Use the DescribeCases
    # operation to get the `displayId`.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation create_case, "CreateCase", ::AWS::Support::CreateCaseRequest, ::AWS::Support::CreateCaseResponse,
      errors: [AttachmentSetExpired, AttachmentSetIdNotFound, CaseCreationLimitExceeded, DryRunOperationException, InternalServerError]

    # Returns the attachment that has the specified ID. Attachments can
    # include screenshots, error logs, or other files that describe your
    # issue. Attachment IDs are generated by the case management system when
    # you add an attachment to a case or case communication. Attachment IDs
    # are returned in the AttachmentDetails objects that are returned by the
    # DescribeCommunications operation.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    #
    # **Important:**
    #
    # `DescribeAttachment` can't return attachments larger than 5 MB. If the
    # specified `attachmentId` refers to an attachment larger than 5 MB, the
    # request fails with `InvalidParameterValueException`.
    #
    # To download an attachment of any size, including attachments larger
    # than 5 MB, use GetAttachmentDownloadLink. `GetAttachmentDownloadLink`
    # returns an Amazon S3 presigned URL that you can use to download the
    # attachment directly.
    json_operation describe_attachment, "DescribeAttachment", ::AWS::Support::DescribeAttachmentRequest, ::AWS::Support::DescribeAttachmentResponse,
      errors: [AttachmentIdNotFound, DescribeAttachmentLimitExceeded, DryRunOperationException, InternalServerError]

    # Returns the current status, file name, and progress of a multipart
    # attachment upload that was started with GetAttachmentUploadLinks. Use
    # this operation to track where an upload is in the workflow. While
    # parts are still being uploaded and reported through
    # CompleteAttachmentUpload, the `uploadStatus` is `attachment-not-ready`
    # and `uploadProgress` reports the total number of parts and how many
    # have been completed so far. After every part has been reported and the
    # service finishes processing the upload asynchronously, the
    # `uploadStatus` becomes `attachment-ready` and the `uploadId` can be
    # attached to a case through CreateCase or AddCommunicationToCase.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation describe_attachment_upload_status, "DescribeAttachmentUploadStatus", ::AWS::Support::DescribeAttachmentUploadStatusRequest, ::AWS::Support::DescribeAttachmentUploadStatusResponse,
      errors: [DryRunOperationException, InternalServerError, UploadIdNotFound]

    # Returns a list of cases that you specify by passing one or more case
    # IDs. You can use the `afterTime` and `beforeTime` parameters to filter
    # the cases by date. You can set values for the `includeResolvedCases`
    # and `includeCommunications` parameters to specify how much information
    # to return.
    #
    # The response returns the following in JSON format:
    #
    # - One or more
    #   [CaseDetails](https://docs.aws.amazon.com/awssupport/latest/APIReference/API_CaseDetails.html)
    #   data types.
    # - One or more `nextToken` values, which specify where to paginate the
    #   returned records represented by the `CaseDetails` objects.
    #
    # Case data is available for 24 months after creation. If a case was
    # created more than 24 months ago, a request might return an error.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    #
    # **Important:**
    #
    # Each Communication returned by this operation includes attachment
    # information in two fields:
    #
    # - `attachmentSet`: returns only attachments that are 5 MB or smaller.
    #   Attachments larger than 5 MB are not included in this field.
    # - `attachments`: returns all attachments regardless of size.
    #
    # Amazon Web Services recommends that you use the `attachments` field
    # and download each attachment with GetAttachmentDownloadLink, which
    # supports attachments of any size. The `attachmentSet` field and
    # DescribeAttachment return only attachments that are 5 MB or smaller.
    json_operation describe_cases, "DescribeCases", ::AWS::Support::DescribeCasesRequest, ::AWS::Support::DescribeCasesResponse,
      errors: [CaseIdNotFound, DryRunOperationException, InternalServerError]

    # Returns communications and attachments for one or more support cases.
    # Use the `afterTime` and `beforeTime` parameters to filter by date. You
    # can use the `caseId` parameter to restrict the results to a specific
    # case.
    #
    # Case data is available for 24 months after creation. If a case was
    # created more than 24 months ago, a request for data might cause an
    # error.
    #
    # You can use the `maxResults` and `nextToken` parameters to control the
    # pagination of the results. Set `maxResults` to the number of cases
    # that you want to display on each page, and use `nextToken` to specify
    # the resumption of pagination.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    #
    # **Important:**
    #
    # Each Communication returned by this operation includes attachment
    # information in two fields:
    #
    # - `attachmentSet`: returns only attachments that are 5 MB or smaller.
    #   Attachments larger than 5 MB are not included in this field.
    # - `attachments`: returns all attachments regardless of size.
    #
    # Amazon Web Services recommends that you use the `attachments` field
    # and download each attachment with GetAttachmentDownloadLink, which
    # supports attachments of any size. The `attachmentSet` field and
    # DescribeAttachment return only attachments that are 5 MB or smaller.
    json_operation describe_communications, "DescribeCommunications", ::AWS::Support::DescribeCommunicationsRequest, ::AWS::Support::DescribeCommunicationsResponse,
      errors: [CaseIdNotFound, DryRunOperationException, InternalServerError]

    # Returns a list of CreateCaseOption types along with the corresponding
    # supported hours and language availability. You can specify the
    # `language` `categoryCode`, `issueType` and `serviceCode` used to
    # retrieve the CreateCaseOptions.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation describe_create_case_options, "DescribeCreateCaseOptions", ::AWS::Support::DescribeCreateCaseOptionsRequest, ::AWS::Support::DescribeCreateCaseOptionsResponse,
      errors: [DryRunOperationException, InternalServerError, ThrottlingException]

    # Returns the current list of Amazon Web Services services and a list of
    # service categories for each service. You then use service names and
    # categories in your CreateCase requests. Each Amazon Web Services
    # service has its own set of categories.
    #
    # The service codes and category codes correspond to the values that
    # appear in the **Service** and **Category** lists on the Amazon Web
    # Services Support Center [Create
    # Case](https://console.aws.amazon.com/support/home#/case/create) page.
    # The values in those fields don't necessarily match the service codes
    # and categories returned by the `DescribeServices` operation. Always
    # use the service codes and categories that the `DescribeServices`
    # operation returns, so that you have the most recent set of service and
    # category codes.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation describe_services, "DescribeServices", ::AWS::Support::DescribeServicesRequest, ::AWS::Support::DescribeServicesResponse,
      errors: [DryRunOperationException, InternalServerError]

    # Returns the list of severity levels that you can assign to a support
    # case. The severity level for a case is also a field in the CaseDetails
    # data type that you include for a CreateCase request.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation describe_severity_levels, "DescribeSeverityLevels", ::AWS::Support::DescribeSeverityLevelsRequest, ::AWS::Support::DescribeSeverityLevelsResponse,
      errors: [DryRunOperationException, InternalServerError]

    # Returns a list of supported languages for a specified `categoryCode`,
    # `issueType` and `serviceCode`. The returned supported languages will
    # include a ISO 639-1 code for the `language`, and the language display
    # name.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation describe_supported_languages, "DescribeSupportedLanguages", ::AWS::Support::DescribeSupportedLanguagesRequest, ::AWS::Support::DescribeSupportedLanguagesResponse,
      errors: [DryRunOperationException, InternalServerError, ThrottlingException]

    # Returns the refresh status of the Trusted Advisor checks that have the
    # specified check IDs. You can get the check IDs by calling the
    # DescribeTrustedAdvisorChecks operation.
    #
    # Some checks are refreshed automatically, and you can't return their
    # refresh statuses by using the
    # `DescribeTrustedAdvisorCheckRefreshStatuses` operation. If you call
    # this operation for these checks, you might see an
    # `InvalidParameterValue` error.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    #
    # To call the Trusted Advisor operations in the Amazon Web Services
    # Support API, you must use the US East (N. Virginia) endpoint.
    # Currently, the US West (Oregon) and Europe (Ireland) endpoints don't
    # support the Trusted Advisor operations. For more information, see
    # [About the Amazon Web Services Support
    # API](https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html#endpoint)
    # in the *Amazon Web Services Support User Guide*.
    json_operation describe_trusted_advisor_check_refresh_statuses, "DescribeTrustedAdvisorCheckRefreshStatuses", ::AWS::Support::DescribeTrustedAdvisorCheckRefreshStatusesRequest, ::AWS::Support::DescribeTrustedAdvisorCheckRefreshStatusesResponse,
      errors: [InternalServerError, ThrottlingException]

    # Returns the results of the Trusted Advisor check that has the
    # specified check ID. You can get the check IDs by calling the
    # DescribeTrustedAdvisorChecks operation.
    #
    # The response contains a TrustedAdvisorCheckResult object, which
    # contains these three objects:
    #
    # - TrustedAdvisorCategorySpecificSummary
    # - TrustedAdvisorResourceDetail
    # - TrustedAdvisorResourcesSummary
    #
    # In addition, the response contains these fields:
    #
    # - **status** - The alert status of the check can be `ok` (green),
    #   `warning` (yellow), `error` (red), or `not_available`.
    # - **timestamp** - The time of the last refresh of the check.
    # - **checkId** - The unique identifier for the check.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    #
    # To call the Trusted Advisor operations in the Amazon Web Services
    # Support API, you must use the US East (N. Virginia) endpoint.
    # Currently, the US West (Oregon) and Europe (Ireland) endpoints don't
    # support the Trusted Advisor operations. For more information, see
    # [About the Amazon Web Services Support
    # API](https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html#endpoint)
    # in the *Amazon Web Services Support User Guide*.
    json_operation describe_trusted_advisor_check_result, "DescribeTrustedAdvisorCheckResult", ::AWS::Support::DescribeTrustedAdvisorCheckResultRequest, ::AWS::Support::DescribeTrustedAdvisorCheckResultResponse,
      errors: [InternalServerError, ThrottlingException]

    # Returns information about all available Trusted Advisor checks,
    # including the name, ID, category, description, and metadata. You must
    # specify a language code.
    #
    # The response contains a TrustedAdvisorCheckDescription object for each
    # check. You must set the Amazon Web Services Region to us-east-1.
    #
    # **Note:**
    #
    # - You must have a Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have a Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    # - The names and descriptions for Trusted Advisor checks are subject to
    #   change. We recommend that you specify the check ID in your code to
    #   uniquely identify a check.
    #
    # To call the Trusted Advisor operations in the Amazon Web Services
    # Support API, you must use the US East (N. Virginia) endpoint.
    # Currently, the US West (Oregon) and Europe (Ireland) endpoints don't
    # support the Trusted Advisor operations. For more information, see
    # [About the Amazon Web Services Support
    # API](https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html#endpoint)
    # in the *Amazon Web Services Support User Guide*.
    json_operation describe_trusted_advisor_checks, "DescribeTrustedAdvisorChecks", ::AWS::Support::DescribeTrustedAdvisorChecksRequest, ::AWS::Support::DescribeTrustedAdvisorChecksResponse,
      errors: [InternalServerError, ThrottlingException]

    # Returns the results for the Trusted Advisor check summaries for the
    # check IDs that you specified. You can get the check IDs by calling the
    # DescribeTrustedAdvisorChecks operation.
    #
    # The response contains an array of TrustedAdvisorCheckSummary objects.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    #
    # To call the Trusted Advisor operations in the Amazon Web Services
    # Support API, you must use the US East (N. Virginia) endpoint.
    # Currently, the US West (Oregon) and Europe (Ireland) endpoints don't
    # support the Trusted Advisor operations. For more information, see
    # [About the Amazon Web Services Support
    # API](https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html#endpoint)
    # in the *Amazon Web Services Support User Guide*.
    #
    # **Understanding the Trusted Advisor Resources processed value**
    #
    # The **Resources processed** value, `resourcesProcessed`, usually shows
    # both flagged resources (those with warnings or errors) and resources
    # in good standing (ok status resources). However, some checks report
    # flagged resources only. To understand what a specific check reports,
    # review the detailed check information in the [Trusted Advisor check
    # reference](https://docs.aws.amazon.com/awssupport/latest/user/trusted-advisor-check-reference.html).
    # If you see a **Green** criterion listed in the **Alert criteria**,
    # then the check reports all resources. If there's no **Green**
    # criterion listed in the **Alert criteria**, then the check reports
    # only flagged resources. For example, the [Amazon EC2 Reserved Instance
    # optimization check
    # (cX3c2R1chu)](https://docs.aws.amazon.com/awssupport/latest/user/cost-optimization-checks.html#amazon-ec2-reserved-instances-optimization)
    # doesn't list a **Green** criterion in the **Alert criteria**. So, this
    # check only reports flagged resources.
    json_operation describe_trusted_advisor_check_summaries, "DescribeTrustedAdvisorCheckSummaries", ::AWS::Support::DescribeTrustedAdvisorCheckSummariesRequest, ::AWS::Support::DescribeTrustedAdvisorCheckSummariesResponse,
      errors: [InternalServerError, ThrottlingException]

    # Returns a presigned download URL for an attachment that is associated
    # with a case communication. The download link works for an attachment
    # of any size, including attachments added through `AddAttachmentsToSet`
    # and attachments uploaded through GetAttachmentUploadLinks. The
    # download URL is time-limited and expires at the date and time
    # indicated in the `downloadUrl` response field. Download the attachment
    # from the URL before it expires.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation get_attachment_download_link, "GetAttachmentDownloadLink", ::AWS::Support::GetAttachmentDownloadLinkRequest, ::AWS::Support::GetAttachmentDownloadLinkResponse,
      errors: [AttachmentIdNotFound, DryRunOperationException, InternalServerError]

    # Returns one or more presigned upload URLs for uploading a large file
    # attachment to a support case by using a multipart upload workflow. The
    # maximum file size that you can upload with this workflow is 150 MB,
    # and parts can be up to 100 MB each. Initiate a new upload by providing
    # `fileName` and `fileSizeBytes`; the response returns a unique
    # `uploadId`, the part size, the total number of parts, and a list of
    # presigned upload URLs for the requested range of parts. A maximum of
    # 10 upload URLs are returned per call. To retrieve more upload URLs for
    # an upload that's already in progress, call `GetAttachmentUploadLinks`
    # again with the existing `uploadId` and a new `uploadRange`.
    #
    # Upload each part to its presigned URL by using HTTP `PUT` and capture
    # the ETag from the response. After you upload all parts, call
    # CompleteAttachmentUpload with the `uploadId` and the list of part
    # indexes and ETags to finalize the upload. You can then attach the
    # upload to a case by passing the `uploadId` in the `uploadIds`
    # parameter of CreateCase or AddCommunicationToCase. To monitor progress
    # before completion, call DescribeAttachmentUploadStatus.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation get_attachment_upload_links, "GetAttachmentUploadLinks", ::AWS::Support::GetAttachmentUploadLinksRequest, ::AWS::Support::GetAttachmentUploadLinksResponse,
      errors: [DryRunOperationException, InternalServerError, UploadIdNotFound]

    # Refreshes the Trusted Advisor check that you specify using the check
    # ID. You can get the check IDs by calling the
    # DescribeTrustedAdvisorChecks operation.
    #
    # Some checks are refreshed automatically. If you call the
    # `RefreshTrustedAdvisorCheck` operation to refresh them, you might see
    # the `InvalidParameterValue` error.
    #
    # The response contains a TrustedAdvisorCheckRefreshStatus object.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    #
    # To call the Trusted Advisor operations in the Amazon Web Services
    # Support API, you must use the US East (N. Virginia) endpoint.
    # Currently, the US West (Oregon) and Europe (Ireland) endpoints don't
    # support the Trusted Advisor operations. For more information, see
    # [About the Amazon Web Services Support
    # API](https://docs.aws.amazon.com/awssupport/latest/user/about-support-api.html#endpoint)
    # in the *Amazon Web Services Support User Guide*.
    json_operation refresh_trusted_advisor_check, "RefreshTrustedAdvisorCheck", ::AWS::Support::RefreshTrustedAdvisorCheckRequest, ::AWS::Support::RefreshTrustedAdvisorCheckResponse,
      errors: [InternalServerError]

    # Resolves a support case. This operation takes a `caseId` and returns
    # the initial and final state of the case.
    #
    # **Note:**
    #
    # - You must have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan to use the Amazon Web Services Support API. If
    #   you're in an Amazon Web Services Region that doesn't offer one of
    #   these Amazon Web Services Support plans, or if you haven't
    #   transitioned to one of these plans, you can use the Amazon Web
    #   Services Support API with a Business, Enterprise On-Ramp, or
    #   Enterprise Support plan.
    # - If you call the Amazon Web Services Support API from an account that
    #   doesn't have an Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, the `SubscriptionRequiredException` error message
    #   appears. For information about changing your support plan, see
    #   [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/).
    json_operation resolve_case, "ResolveCase", ::AWS::Support::ResolveCaseRequest, ::AWS::Support::ResolveCaseResponse,
      errors: [CaseIdNotFound, DryRunOperationException, InternalServerError]

    def describe_cases_pages(input : DescribeCasesRequest) : ::Iterator(DescribeCasesResponse)
      Paginators::DescribeCases.new(self, input)
    end

    define_kwargs_overload(:describe_cases_pages, DescribeCasesRequest, ::Iterator(DescribeCasesResponse))

    def describe_cases_each_item(input : DescribeCasesRequest) : ::Iterator(CaseDetails)
      describe_cases_pages(input).flat_map do |page|
        page.cases || ::Array(CaseDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_cases_each_item, DescribeCasesRequest, ::Iterator(CaseDetails))

    def describe_communications_pages(input : DescribeCommunicationsRequest) : ::Iterator(DescribeCommunicationsResponse)
      Paginators::DescribeCommunications.new(self, input)
    end

    define_kwargs_overload(:describe_communications_pages, DescribeCommunicationsRequest, ::Iterator(DescribeCommunicationsResponse))

    def describe_communications_each_item(input : DescribeCommunicationsRequest) : ::Iterator(Communication)
      describe_communications_pages(input).flat_map do |page|
        page.communications || ::Array(Communication?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_communications_each_item, DescribeCommunicationsRequest, ::Iterator(Communication))
    OPERATIONS = {
      {name: :add_attachments_to_set, input: AddAttachmentsToSetRequest, output: AddAttachmentsToSetResponse, kind: :request},
      {name: :add_communication_to_case, input: AddCommunicationToCaseRequest, output: AddCommunicationToCaseResponse, kind: :request},
      {name: :complete_attachment_upload, input: CompleteAttachmentUploadRequest, output: CompleteAttachmentUploadResponse, kind: :request},
      {name: :create_case, input: CreateCaseRequest, output: CreateCaseResponse, kind: :request},
      {name: :describe_attachment, input: DescribeAttachmentRequest, output: DescribeAttachmentResponse, kind: :request},
      {name: :describe_attachment_upload_status, input: DescribeAttachmentUploadStatusRequest, output: DescribeAttachmentUploadStatusResponse, kind: :request},
      {name: :describe_cases, input: DescribeCasesRequest, output: DescribeCasesResponse, kind: :request},
      {name: :describe_communications, input: DescribeCommunicationsRequest, output: DescribeCommunicationsResponse, kind: :request},
      {name: :describe_create_case_options, input: DescribeCreateCaseOptionsRequest, output: DescribeCreateCaseOptionsResponse, kind: :request},
      {name: :describe_services, input: DescribeServicesRequest, output: DescribeServicesResponse, kind: :request},
      {name: :describe_severity_levels, input: DescribeSeverityLevelsRequest, output: DescribeSeverityLevelsResponse, kind: :request},
      {name: :describe_supported_languages, input: DescribeSupportedLanguagesRequest, output: DescribeSupportedLanguagesResponse, kind: :request},
      {name: :describe_trusted_advisor_check_refresh_statuses, input: DescribeTrustedAdvisorCheckRefreshStatusesRequest, output: DescribeTrustedAdvisorCheckRefreshStatusesResponse, kind: :request},
      {name: :describe_trusted_advisor_check_result, input: DescribeTrustedAdvisorCheckResultRequest, output: DescribeTrustedAdvisorCheckResultResponse, kind: :request},
      {name: :describe_trusted_advisor_checks, input: DescribeTrustedAdvisorChecksRequest, output: DescribeTrustedAdvisorChecksResponse, kind: :request},
      {name: :describe_trusted_advisor_check_summaries, input: DescribeTrustedAdvisorCheckSummariesRequest, output: DescribeTrustedAdvisorCheckSummariesResponse, kind: :request},
      {name: :get_attachment_download_link, input: GetAttachmentDownloadLinkRequest, output: GetAttachmentDownloadLinkResponse, kind: :request},
      {name: :get_attachment_upload_links, input: GetAttachmentUploadLinksRequest, output: GetAttachmentUploadLinksResponse, kind: :request},
      {name: :refresh_trusted_advisor_check, input: RefreshTrustedAdvisorCheckRequest, output: RefreshTrustedAdvisorCheckResponse, kind: :request},
      {name: :resolve_case, input: ResolveCaseRequest, output: ResolveCaseResponse, kind: :request},
    }
  end
end
