require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Support
  class AddAttachmentsToSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the attachment set. If an `attachmentSetId` is not
    # specified, a new attachment set is created, and the ID of the set is
    # returned in the response. If an `attachmentSetId` is specified, the
    # attachments are added to the specified set, if it exists.
    member attachment_set_id : ::String, "attachmentSetId"

    # **Required.**
    # One or more attachments to add to the set. You can add up to three
    # attachments per set. The size limit is 5 MB per attachment.
    #
    # In the `Attachment` object, use the `data` parameter to specify the
    # contents of the attachment file. In the previous request syntax, the
    # value for `data` appear as `blob`, which is represented as a
    # base64-encoded string. The value for `fileName` is the name of the
    # attachment, such as `troubleshoot-screenshot.png`.
    member attachments : ::Array(AWS::Support::Attachment), "attachments", required: true

    # Specifies whether to validate the request without actually adding the
    # attachments. When set to `true`, the request is validated but no
    # attachments are stored, and the operation returns a
    # `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  # The ID and expiry time of the attachment set returned by the
  # AddAttachmentsToSet operation.
  class AddAttachmentsToSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the attachment set. If an `attachmentSetId` was not
    # specified, a new attachment set is created, and the ID of the set is
    # returned in the response. If an `attachmentSetId` was specified, the
    # attachments are added to the specified set, if it exists.
    member attachment_set_id : ::String, "attachmentSetId"

    # The time and date when the attachment set expires.
    member expiry_time : ::String, "expiryTime"

    define_shape_methods
  end

  class AddCommunicationToCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The support case ID requested or returned in the call. The case ID is
    # an alphanumeric string formatted as shown in this example:
    # case-*12345678910-exen-2025-c4c1d2bf33c5cf47*
    member case_id : ::String, "caseId"

    # **Required.**
    # The body of an email communication to add to the support case.
    member communication_body : ::String, "communicationBody", required: true

    # The email addresses in the CC line of an email to be added to the
    # support case.
    member cc_email_addresses : ::Array(::String), "ccEmailAddresses"

    # The ID of a set of one or more attachments for the communication to
    # add to the case. Create the set by calling AddAttachmentsToSet. Each
    # attachment in the set must be 5 MB or smaller. To attach files larger
    # than 5 MB, use `uploadIds`.
    member attachment_set_id : ::String, "attachmentSetId"

    # A list of upload IDs that identify attachments to add to the case.
    # Each `uploadId` is returned by the GetAttachmentUploadLinks operation.
    # The upload must reach the `attachment-ready` state by calling
    # CompleteAttachmentUpload before it can be passed here. Use `uploadIds`
    # to attach files of any supported size, including files larger than 5
    # MB.
    member upload_ids : ::Array(::String), "uploadIds"

    # Specifies whether to validate the request without actually adding the
    # communication to the case. When set to `true`, the request is
    # validated but the communication isn't added, and the operation returns
    # a `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  # The result of the AddCommunicationToCase operation.
  class AddCommunicationToCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if AddCommunicationToCase succeeds. Otherwise, returns an error.
    member result : ::Bool, "result", default: false

    define_shape_methods
  end

  # An attachment to a case communication. The attachment consists of the
  # file name and the content of the file. Each attachment file size should
  # not exceed 5 MB. File types that are supported include the following:
  # pdf, jpeg,.doc, .log, .text
  class Attachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the attachment file.
    member file_name : ::String, "fileName"

    # The content of the attachment file.
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  # The file name and ID of an attachment to a case communication. You can
  # use the ID to retrieve the attachment with the DescribeAttachment
  # operation.
  class AttachmentDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the attachment.
    member attachment_id : ::String, "attachmentId"

    # The file name of the attachment.
    member file_name : ::String, "fileName"

    define_shape_methods
  end

  struct AttachmentIdNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An attachment with the specified ID could not be found.
    member message : ::String, "message"

    define_shape_methods
  end

  # An attachment with the specified ID could not be found.
  class AttachmentIdNotFound < ServiceError
    json_error AttachmentIdNotFoundPayload, message: message, message_key: "message"
  end

  struct AttachmentLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The limit for the number of attachment sets created in a short period
    # of time has been exceeded.
    member message : ::String, "message"

    define_shape_methods
  end

  # The limit for the number of attachment sets created in a short period of
  # time has been exceeded.
  class AttachmentLimitExceeded < ServiceError
    json_error AttachmentLimitExceededPayload, message: message, message_key: "message"
  end

  struct AttachmentSetExpiredPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The expiration time of the attachment set has passed. The set expires
    # one hour after it is created.
    member message : ::String, "message"

    define_shape_methods
  end

  # The expiration time of the attachment set has passed. The set expires 1
  # hour after it is created.
  class AttachmentSetExpired < ServiceError
    json_error AttachmentSetExpiredPayload, message: message, message_key: "message"
  end

  struct AttachmentSetIdNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An attachment set with the specified ID could not be found.
    member message : ::String, "message"

    define_shape_methods
  end

  # An attachment set with the specified ID could not be found.
  class AttachmentSetIdNotFound < ServiceError
    json_error AttachmentSetIdNotFoundPayload, message: message, message_key: "message"
  end

  struct AttachmentSetSizeLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A limit for the size of an attachment set has been exceeded. The
    # limits are three attachments and 5 MB per attachment.
    member message : ::String, "message"

    define_shape_methods
  end

  # A limit for the size of an attachment set has been exceeded. The limits
  # are three attachments and 5 MB per attachment.
  class AttachmentSetSizeLimitExceeded < ServiceError
    json_error AttachmentSetSizeLimitExceededPayload, message: message, message_key: "message"
  end

  struct CaseCreationLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An error message that indicates that you have exceeded the number of
    # cases you can have open.
    member message : ::String, "message"

    define_shape_methods
  end

  # The case creation limit for the account has been exceeded.
  class CaseCreationLimitExceeded < ServiceError
    json_error CaseCreationLimitExceededPayload, message: message, message_key: "message"
  end

  # A JSON-formatted object that contains the metadata for a support case.
  # It is contained in the response from a DescribeCases request.
  # **CaseDetails** contains the following fields:
  #
  # - **caseId** - The support case ID requested or returned in the call.
  #   The case ID is an alphanumeric string formatted as shown in this
  #   example: case-*12345678910-exen-2025-c4c1d2bf33c5cf47*.
  # - **categoryCode** - The category of problem for the support case.
  #   Corresponds to the `CategoryCode` values returned by a call to
  #   DescribeServices.
  # - **displayId** - The identifier for the case on pages in the Amazon Web
  #   Services Support Center.
  # - **language** - The language in which Amazon Web Services Support
  #   handles the case. Amazon Web Services Support currently supports
  #   Chinese (“zh”), English ("en"), Japanese ("ja") , Chinese ("zh"),
  #   Spanish ("es"), Portuguese ("pt"), French ("fr"), Korean (“ko”),
  #   and Turkish ("tr"). You must specify the ISO 639-1 code for the
  #   `language` parameter if you want support in that language.
  # - **nextToken** - A resumption point for pagination.
  # - **recentCommunications** - One or more Communication objects. Fields
  #   of these objects are `attachments`, `body`, `caseId`, `submittedBy`,
  #   and `timeCreated`.
  # - **serviceCode** - The identifier for the Amazon Web Services service
  #   that corresponds to the service code defined in the call to
  #   DescribeServices.
  # - **severityCode** - The severity code assigned to the case. Contains
  #   one of the values returned by the call to DescribeSeverityLevels. The
  #   possible values are: `low`, `normal`, `high`, `urgent`, and
  #   `critical`.
  # - **status** - The status of the case in the Amazon Web Services Support
  #   Center. Valid values: `all-open`
  # - `customer-action-completed`
  # - `opened`
  # - `pending-customer-action`
  # - `reopened`
  # - `resolved`
  # - `unassigned`
  # - `work-in-progress`
  #
  # **subject** - The subject line of the case.
  #
  # **submittedBy** - The email address of the account that submitted the
  # case.
  #
  # **timeCreated** - The time the case was created, in ISO-8601 format.
  class CaseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The support case ID requested or returned in the call. The case ID is
    # an alphanumeric string formatted as shown in this example:
    # case-*12345678910-exen-2025-c4c1d2bf33c5cf47*
    member case_id : ::String, "caseId"

    # The ID displayed for the case in the Amazon Web Services Support
    # Center. This is a numeric string.
    member display_id : ::String, "displayId"

    # The subject line for the case in the Amazon Web Services Support
    # Center.
    member subject : ::String, "subject"

    # The status of the case.
    #
    # Valid values:
    #
    # - `all-open`
    # - `customer-action-completed`
    # - `opened`
    # - `pending-customer-action`
    # - `reopened`
    # - `resolved`
    # - `unassigned`
    # - `work-in-progress`
    member status : ::String, "status"

    # The code for the Amazon Web Services service. You can get a list of
    # codes and the corresponding service names by calling DescribeServices.
    member service_code : ::String, "serviceCode"

    # The category of problem for the support case.
    member category_code : ::String, "categoryCode"

    # The code for the severity level returned by the call to
    # DescribeSeverityLevels.
    member severity_code : ::String, "severityCode"

    # The email address of the account that submitted the case.
    member submitted_by : ::String, "submittedBy"

    # The time that the case was created in the Amazon Web Services Support
    # Center.
    member time_created : ::String, "timeCreated"

    # The five most recent communications between you and Amazon Web
    # Services Support Center, including the IDs of any attachments to the
    # communications. Also includes a `nextToken` that you can use to
    # retrieve earlier communications.
    member recent_communications : AWS::Support::RecentCaseCommunications, "recentCommunications"

    # The email addresses that receive copies of communication about the
    # case.
    member cc_email_addresses : ::Array(::String), "ccEmailAddresses"

    # The language in which Amazon Web Services Support handles the case.
    # Amazon Web Services Support currently supports Chinese (“zh”),
    # English ("en"), Japanese ("ja") , Chinese ("zh"), Spanish ("es"),
    # Portuguese ("pt"), French ("fr"), Korean (“ko”), and Turkish
    # ("tr"). You must specify the ISO 639-1 code for the `language`
    # parameter if you want support in that language.
    member language : ::String, "language"

    define_shape_methods
  end

  struct CaseIdNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested `CaseId` could not be located.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested `caseId` couldn't be located.
  class CaseIdNotFound < ServiceError
    json_error CaseIdNotFoundPayload, message: message, message_key: "message"
  end

  # A JSON-formatted name/value pair that represents the category name and
  # category code of the problem, selected from the DescribeServices
  # response for each Amazon Web Services service.
  class Category
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category code for the support case.
    member code : ::String, "code"

    # The category name for the support case.
    member name : ::String, "name"

    define_shape_methods
  end

  # A communication associated with a support case. The communication
  # consists of the case ID, the message body, attachment information, the
  # submitter of the communication, and the date and time of the
  # communication.
  class Communication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The support case ID requested or returned in the call. The case ID is
    # an alphanumeric string formatted as shown in this example:
    # case-*12345678910-exen-2025-c4c1d2bf33c5cf47*
    member case_id : ::String, "caseId"

    # The text of the communication between the customer and Amazon Web
    # Services Support.
    member body : ::String, "body"

    # The identity of the account that submitted, or responded to, the
    # support case. Customer entries include the IAM role as well as the
    # email address (for example, "AdminRole (Role) ). Entries from the
    # Amazon Web Services Support team display "Amazon Web Services," and
    # don't show an email address.
    member submitted_by : ::String, "submittedBy"

    # The time the communication was created.
    member time_created : ::String, "timeCreated"

    # Information about all attachments on the case communication. This
    # includes attachments added through `AddAttachmentsToSet` and
    # attachments uploaded through `GetAttachmentUploadLinks`.
    #
    # Use this field to enumerate every attachment on the communication. To
    # download an attachment listed in this field, use
    # GetAttachmentDownloadLink. `GetAttachmentDownloadLink` returns a
    # presigned URL that works for attachments of any size.
    member attachments : ::Array(AWS::Support::AttachmentDetails), "attachments"

    # Information about the attachments to the case communication that are 5
    # MB or smaller. This field doesn't include attachments larger than 5
    # MB. To enumerate every attachment on the communication, including
    # attachments larger than 5 MB, use the `attachments` field instead.
    member attachment_set : ::Array(AWS::Support::AttachmentDetails), "attachmentSet"

    define_shape_methods
  end

  # A JSON-formatted object that contains the CommunicationTypeOptions for
  # creating a case for a certain communication channel. It is contained in
  # the response from a DescribeCreateCaseOptions request.
  # **CommunicationTypeOptions** contains the following fields:
  #
  # - **datesWithoutSupport** - A JSON-formatted list containing date and
  #   time ranges for periods without support in UTC time. Date and time
  #   format is RFC 3339 : 'yyyy-MM-dd'T'HH:mm:ss.SSSZZ'.
  # - **supportedHours** - A JSON-formatted list containing time ranges when
  #   support are available. Time format is RFC 3339 : 'HH:mm:ss.SSS'.
  # - **type** - A string value indicating the communication type that the
  #   aforementioned rules apply to. At the moment the type value can assume
  #   one of 3 values at the moment `chat`, `web` and `call`.
  class CommunicationTypeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string value indicating the communication type. At the moment the
    # type value can assume one of 3 values at the moment chat, web and
    # call.
    member type_ : ::String, "type"

    # A JSON-formatted list containing time ranges when support is
    # available.
    member supported_hours : ::Array(AWS::Support::SupportedHour), "supportedHours"

    # A JSON-formatted list containing date and time ranges for periods
    # without support
    member dates_without_support : ::Array(AWS::Support::DateInterval), "datesWithoutSupport"

    define_shape_methods
  end

  class CompleteAttachmentUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier associated with the upload to complete.
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The list of parts being reported as completed in this call. Each entry
    # must contain the `partIndex` of an uploaded part and the `ETag`
    # returned by Amazon S3 when that part was uploaded.
    member completed_uploads : ::Array(AWS::Support::CompletedUpload), "completedUploads", required: true

    # Specifies whether to validate the request without actually completing
    # the upload. When set to `true`, the request is validated but the
    # upload isn't finalized, and the operation returns a
    # `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  class CompleteAttachmentUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the multipart upload after the operation finalizes the
    # attachment. Valid values: `attachment-ready`, `attachment-not-ready`,
    # and `failed`.
    member upload_status : (AWS::Support::UploadStatus | ::String), "uploadStatus", converter: AWS::Support::Converters::UploadStatus, required: true

    define_shape_methods
  end

  # Identifies a single uploaded part of a multipart attachment upload. Pass
  # a list of `CompletedUpload` objects to CompleteAttachmentUpload to
  # finalize the upload.
  class CompletedUpload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The index of the uploaded part. This is the same `partIndex` value
    # returned for the corresponding entry in the `uploadUrls` field of the
    # `GetAttachmentUploadLinks` response.
    member part_index : ::Int32, "partIndex", required: true

    # **Required.**
    # The ETag returned in the response headers when the part was uploaded
    # to Amazon S3. The `ETag` value identifies the part contents.
    member e_tag : ::String, "eTag", required: true

    define_shape_methods
  end

  class CreateCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the support case. The title appears in the **Subject**
    # field on the Amazon Web Services Support Center [Create
    # Case](https://console.aws.amazon.com/support/home#/case/create) page.
    member subject : ::String, "subject", required: true

    # The code for the Amazon Web Services service. You can use the
    # DescribeServices operation to get the possible `serviceCode` values.
    member service_code : ::String, "serviceCode"

    # A value that indicates the urgency of the case. This value determines
    # the response time according to your service level agreement with
    # Amazon Web Services Support. You can use the DescribeSeverityLevels
    # operation to get the possible values for `severityCode`.
    #
    # For more information, see SeverityLevel and [Choosing a
    # Severity](https://docs.aws.amazon.com/awssupport/latest/user/getting-started.html#choosing-severity)
    # in the *Amazon Web Services Support User Guide*.
    #
    # **Note:**
    #
    # The availability of severity levels depends on the support plan for
    # the Amazon Web Services account.
    member severity_code : ::String, "severityCode"

    # The category of problem for the support case. You also use the
    # DescribeServices operation to get the category code for a service.
    # Each Amazon Web Services service defines its own set of category
    # codes.
    member category_code : ::String, "categoryCode"

    # **Required.**
    # The communication body text that describes the issue. This text
    # appears in the **Description** field on the Amazon Web Services
    # Support Center [Create
    # Case](https://console.aws.amazon.com/support/home#/case/create) page.
    member communication_body : ::String, "communicationBody", required: true

    # A list of email addresses that Amazon Web Services Support copies on
    # case correspondence. Amazon Web Services Support identifies the
    # account that creates the case when you specify your Amazon Web
    # Services credentials in an HTTP POST method or use the [Amazon Web
    # Services SDKs](http://aws.amazon.com/tools/).
    member cc_email_addresses : ::Array(::String), "ccEmailAddresses"

    # The language in which Amazon Web Services Support handles the case.
    # Amazon Web Services Support currently supports Chinese (“zh”),
    # English ("en"), Japanese ("ja") , Chinese ("zh"), Spanish ("es"),
    # Portuguese ("pt"), French ("fr"), Korean (“ko”), and Turkish
    # ("tr"). You must specify the ISO 639-1 code for the `language`
    # parameter if you want support in that language.
    member language : ::String, "language"

    # The type of issue for the case. You can specify `customer-service` or
    # `technical`. If you don't specify a value, the default is `technical`.
    member issue_type : ::String, "issueType"

    # The ID of a set of one or more attachments for the case. Create the
    # set by using the AddAttachmentsToSet operation. Each attachment in the
    # set must be 5 MB or smaller. To attach files larger than 5 MB, use
    # `uploadIds`.
    member attachment_set_id : ::String, "attachmentSetId"

    # A list of upload IDs that identify attachments to add to the case.
    # Each `uploadId` is returned by the GetAttachmentUploadLinks operation.
    # The upload must reach the `attachment-ready` state by calling
    # CompleteAttachmentUpload before it can be passed here. Use `uploadIds`
    # to attach files of any supported size, including files larger than 5
    # MB.
    member upload_ids : ::Array(::String), "uploadIds"

    # Specifies whether to validate the request without actually creating
    # the case. When set to `true`, the request is validated but no case is
    # created, and the operation returns a `DryRunOperationException`. When
    # omitted or set to `false`, the request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  # The support case ID returned by a successful completion of the
  # CreateCase operation.
  class CreateCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The support case ID requested or returned in the call. The case ID is
    # an alphanumeric string in the following format:
    # case-*12345678910-exen-2025-c4c1d2bf33c5cf47*
    member case_id : ::String, "caseId"

    define_shape_methods
  end

  # Date and time (UTC) format in RFC 3339 : 'yyyy-MM-dd'T'HH:mm:ss.SSSZZ'.
  class DateInterval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A JSON object containing start and date time (UTC). Date and time
    # format is RFC 3339 : 'yyyy-MM-dd'T'HH:mm:ss.SSSZZ'.
    member start_date_time : ::String, "startDateTime"

    # End Date Time (UTC). RFC 3339 format : 'yyyy-MM-dd'T'HH:mm:ss.SSSZZ'.
    member end_date_time : ::String, "endDateTime"

    define_shape_methods
  end

  struct DescribeAttachmentLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The limit for the number of DescribeAttachment requests in a short
    # period of time has been exceeded.
    member message : ::String, "message"

    define_shape_methods
  end

  # The limit for the number of DescribeAttachment requests in a short
  # period of time has been exceeded.
  class DescribeAttachmentLimitExceeded < ServiceError
    json_error DescribeAttachmentLimitExceededPayload, message: message, message_key: "message"
  end

  class DescribeAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the attachment to return. Attachment IDs are returned by the
    # DescribeCommunications operation.
    #
    # If the specified attachment is larger than 5 MB, this operation
    # returns `InvalidParameterValueException`. To download attachments
    # larger than 5 MB, use GetAttachmentDownloadLink.
    member attachment_id : ::String, "attachmentId", required: true

    # Specifies whether to validate the request without actually retrieving
    # the attachment. When set to `true`, the request is validated but no
    # attachment content is returned, and the operation returns a
    # `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  # The content and file name of the attachment returned by the
  # DescribeAttachment operation.
  class DescribeAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This object includes the attachment content and file name.
    #
    # In the previous response syntax, the value for the `data` parameter
    # appears as `blob`, which is represented as a base64-encoded string.
    # The value for `fileName` is the name of the attachment, such as
    # `troubleshoot-screenshot.png`.
    member attachment : AWS::Support::Attachment, "attachment"

    define_shape_methods
  end

  class DescribeAttachmentUploadStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the upload. The `uploadId` is returned by
    # GetAttachmentUploadLinks when you initiate the upload.
    member upload_id : ::String, "uploadId", required: true

    # Specifies whether to validate the request without actually returning
    # upload status. When set to `true`, the request is validated but no
    # status is returned, and the operation returns a
    # `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  class DescribeAttachmentUploadStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the multipart upload. Valid values:
    # `attachment-ready`, `attachment-not-ready`, and `failed`.
    member upload_status : (AWS::Support::UploadStatus | ::String), "uploadStatus", converter: AWS::Support::Converters::UploadStatus, required: true

    # **Required.**
    # The name of the file being uploaded, including the file extension.
    member file_name : ::String, "fileName", required: true

    # The progress of the multipart upload, including the total number of
    # parts and the number of parts that have been successfully uploaded.
    member upload_progress : AWS::Support::UploadProgress, "uploadProgress"

    define_shape_methods
  end

  class DescribeCasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of ID numbers of the support cases you want returned. The
    # maximum number of cases is 100.
    member case_id_list : ::Array(::String), "caseIdList"

    # The ID displayed for a case in the Amazon Web Services Support Center
    # user interface.
    member display_id : ::String, "displayId"

    # The start date for a filtered date search on support case
    # communications. Case communications are available for 24 months after
    # creation.
    member after_time : ::String, "afterTime"

    # The end date for a filtered date search on support case
    # communications. Case communications are available for 24 months after
    # creation.
    member before_time : ::String, "beforeTime"

    # Specifies whether to include resolved support cases in the
    # `DescribeCases` response. By default, resolved cases aren't included.
    member include_resolved_cases : ::Bool, "includeResolvedCases"

    # A resumption point for pagination.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return before paginating.
    member max_results : ::Int32, "maxResults"

    # The language in which Amazon Web Services Support handles the case.
    # Amazon Web Services Support currently supports Chinese (“zh”),
    # English ("en"), Japanese ("ja") , Chinese ("zh"), Spanish ("es"),
    # Portuguese ("pt"), French ("fr"), Korean (“ko”), and Turkish
    # ("tr"). You must specify the ISO 639-1 code for the `language`
    # parameter if you want support in that language.
    member language : ::String, "language"

    # Specifies whether to include communications in the `DescribeCases`
    # response. By default, communications are included.
    member include_communications : ::Bool, "includeCommunications"

    # Specifies whether to validate the request without actually returning
    # case data. When set to `true`, the request is validated but no cases
    # are returned, and the operation returns a `DryRunOperationException`.
    # When omitted or set to `false`, the request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  # Returns an array of
  # [CaseDetails](https://docs.aws.amazon.com/awssupport/latest/APIReference/API_CaseDetails.html)
  # objects and a `nextToken` that defines a point for pagination in the
  # result set.
  class DescribeCasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details for the cases that match the request.
    member cases : ::Array(AWS::Support::CaseDetails), "cases"

    # A resumption point for pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeCommunicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The support case ID requested or returned in the call. The case ID is
    # an alphanumeric string formatted as shown in this example:
    # case-*12345678910-exen-2025-c4c1d2bf33c5cf47*
    member case_id : ::String, "caseId", required: true

    # The end date for a filtered date search on support case
    # communications. Case communications are available for 24 months after
    # creation.
    member before_time : ::String, "beforeTime"

    # The start date for a filtered date search on support case
    # communications. Case communications are available for 24 months after
    # creation.
    member after_time : ::String, "afterTime"

    # A resumption point for pagination.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return before paginating.
    member max_results : ::Int32, "maxResults"

    # Specifies whether to validate the request without actually returning
    # communications. When set to `true`, the request is validated but no
    # communications are returned, and the operation returns a
    # `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  # The communications returned by the DescribeCommunications operation.
  class DescribeCommunicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The communications for the case.
    member communications : ::Array(AWS::Support::Communication), "communications"

    # A resumption point for pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeCreateCaseOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of issue for the case. You can specify `customer-service` or
    # `technical`. If you don't specify a value, the default is `technical`.
    member issue_type : ::String, "issueType", required: true

    # **Required.**
    # The code for the Amazon Web Services service. You can use the
    # DescribeServices operation to get the possible `serviceCode` values.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The language in which Amazon Web Services Support handles the case.
    # Amazon Web Services Support currently supports Chinese (“zh”),
    # English ("en"), Japanese ("ja") , Chinese ("zh"), Spanish ("es"),
    # Portuguese ("pt"), French ("fr"), Korean (“ko”), and Turkish
    # ("tr"). You must specify the ISO 639-1 code for the `language`
    # parameter if you want support in that language.
    member language : ::String, "language", required: true

    # **Required.**
    # The category of problem for the support case. You also use the
    # DescribeServices operation to get the category code for a service.
    # Each Amazon Web Services service defines its own set of category
    # codes.
    member category_code : ::String, "categoryCode", required: true

    # Specifies whether to validate the request without actually returning
    # case option data. When set to `true`, the request is validated but no
    # options are returned, and the operation returns a
    # `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  class DescribeCreateCaseOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Language availability can be any of the following:
    #
    # - available
    # - best_effort
    # - unavailable
    member language_availability : ::String, "languageAvailability"

    # A JSON-formatted array that contains the available communication type
    # options, along with the available support timeframes for the given
    # inputs.
    member communication_types : ::Array(AWS::Support::CommunicationTypeOptions), "communicationTypes"

    define_shape_methods
  end

  class DescribeServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A JSON-formatted list of service codes available for Amazon Web
    # Services services.
    member service_code_list : ::Array(::String), "serviceCodeList"

    # The language in which Amazon Web Services Support handles the case.
    # Amazon Web Services Support currently supports Chinese (“zh”),
    # English ("en"), Japanese ("ja") , Chinese ("zh"), Spanish ("es"),
    # Portuguese ("pt"), French ("fr"), Korean (“ko”), and Turkish
    # ("tr"). You must specify the ISO 639-1 code for the `language`
    # parameter if you want support in that language.
    member language : ::String, "language"

    # Specifies whether to validate the request without actually returning
    # the list of services. When set to `true`, the request is validated but
    # no services are returned, and the operation returns a
    # `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  # The list of Amazon Web Services services returned by the
  # DescribeServices operation.
  class DescribeServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A JSON-formatted list of Amazon Web Services services.
    member services : ::Array(AWS::Support::Service), "services"

    define_shape_methods
  end

  class DescribeSeverityLevelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The language in which Amazon Web Services Support handles the case.
    # Amazon Web Services Support currently supports Chinese (“zh”),
    # English ("en"), Japanese ("ja") , Chinese ("zh"), Spanish ("es"),
    # Portuguese ("pt"), French ("fr"), Korean (“ko”), and Turkish
    # ("tr"). You must specify the ISO 639-1 code for the `language`
    # parameter if you want support in that language.
    member language : ::String, "language"

    # Specifies whether to validate the request without actually returning
    # severity levels. When set to `true`, the request is validated but no
    # severity levels are returned, and the operation returns a
    # `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  # The list of severity levels returned by the DescribeSeverityLevels
  # operation.
  class DescribeSeverityLevelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The available severity levels for the support case. Available severity
    # levels are defined by your service level agreement with Amazon Web
    # Services.
    member severity_levels : ::Array(AWS::Support::SeverityLevel), "severityLevels"

    define_shape_methods
  end

  class DescribeSupportedLanguagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of issue for the case. You can specify `customer-service` or
    # `technical`.
    member issue_type : ::String, "issueType", required: true

    # **Required.**
    # The code for the Amazon Web Services service. You can use the
    # DescribeServices operation to get the possible `serviceCode` values.
    member service_code : ::String, "serviceCode", required: true

    # **Required.**
    # The category of problem for the support case. You also use the
    # DescribeServices operation to get the category code for a service.
    # Each Amazon Web Services service defines its own set of category
    # codes.
    member category_code : ::String, "categoryCode", required: true

    # Specifies whether to validate the request without actually returning
    # supported languages. When set to `true`, the request is validated but
    # no languages are returned, and the operation returns a
    # `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  class DescribeSupportedLanguagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A JSON-formatted array that contains the available ISO 639-1 language
    # codes.
    member supported_languages : ::Array(AWS::Support::SupportedLanguage), "supportedLanguages"

    define_shape_methods
  end

  class DescribeTrustedAdvisorCheckRefreshStatusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the Trusted Advisor checks to get the status.
    #
    # **Note:**
    #
    # If you specify the check ID of a check that is automatically
    # refreshed, you might see an `InvalidParameterValue` error.
    member check_ids : ::Array(::String?), "checkIds", required: true

    define_shape_methods
  end

  # The statuses of the Trusted Advisor checks returned by the
  # DescribeTrustedAdvisorCheckRefreshStatuses operation.
  class DescribeTrustedAdvisorCheckRefreshStatusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The refresh status of the specified Trusted Advisor checks.
    member statuses : ::Array(AWS::Support::TrustedAdvisorCheckRefreshStatus), "statuses", required: true

    define_shape_methods
  end

  class DescribeTrustedAdvisorCheckResultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the Trusted Advisor check.
    member check_id : ::String, "checkId", required: true

    # The ISO 639-1 code for the language that you want your check results
    # to appear in.
    #
    # The Amazon Web Services Support API currently supports the following
    # languages for Trusted Advisor:
    #
    # - Chinese, Simplified - `zh`
    # - Chinese, Traditional - `zh_TW`
    # - English - `en`
    # - French - `fr`
    # - German - `de`
    # - Indonesian - `id`
    # - Italian - `it`
    # - Japanese - `ja`
    # - Korean - `ko`
    # - Portuguese, Brazilian - `pt_BR`
    # - Spanish - `es`
    member language : ::String, "language"

    define_shape_methods
  end

  # The result of the Trusted Advisor check returned by the
  # DescribeTrustedAdvisorCheckResult operation.
  class DescribeTrustedAdvisorCheckResultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed results of the Trusted Advisor check.
    member result : AWS::Support::TrustedAdvisorCheckResult, "result"

    define_shape_methods
  end

  class DescribeTrustedAdvisorCheckSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IDs of the Trusted Advisor checks.
    member check_ids : ::Array(::String?), "checkIds", required: true

    define_shape_methods
  end

  # The summaries of the Trusted Advisor checks returned by the
  # DescribeTrustedAdvisorCheckSummaries operation.
  class DescribeTrustedAdvisorCheckSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary information for the requested Trusted Advisor checks.
    member summaries : ::Array(AWS::Support::TrustedAdvisorCheckSummary), "summaries", required: true

    define_shape_methods
  end

  class DescribeTrustedAdvisorChecksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ISO 639-1 code for the language that you want your checks to
    # appear in.
    #
    # The Amazon Web Services Support API currently supports the following
    # languages for Trusted Advisor:
    #
    # - Chinese, Simplified - `zh`
    # - Chinese, Traditional - `zh_TW`
    # - English - `en`
    # - French - `fr`
    # - German - `de`
    # - Indonesian - `id`
    # - Italian - `it`
    # - Japanese - `ja`
    # - Korean - `ko`
    # - Portuguese, Brazilian - `pt_BR`
    # - Spanish - `es`
    member language : ::String, "language", required: true

    define_shape_methods
  end

  # Information about the Trusted Advisor checks returned by the
  # DescribeTrustedAdvisorChecks operation.
  class DescribeTrustedAdvisorChecksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about all available Trusted Advisor checks.
    member checks : ::Array(AWS::Support::TrustedAdvisorCheckDescription), "checks", required: true

    define_shape_methods
  end

  # A presigned URL for downloading an attachment, along with the date and
  # time the URL expires. Returned by GetAttachmentDownloadLink.
  class DownloadUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The presigned HTTPS URL that you can use to download the attachment.
    # Download URLs are served from
    # `downloadv1.attachments.support.{region}.amazonaws.com`. The
    # `downloadv1` prefix is subject to change.
    member url : ::String, "url", required: true

    # **Required.**
    # The date and time, in ISO-8601 format, when the presigned URL expires.
    # Download the attachment before this time.
    member expiry_date : ::String, "expiryDate", required: true

    define_shape_methods
  end

  struct DryRunOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was valid, but the operation wasn't performed because
  # `dryRun` was set to `true`.
  class DryRunOperationException < ServiceError
    json_error DryRunOperationExceptionPayload, message: message, message_key: "message"
  end

  class GetAttachmentDownloadLinkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the attachment for which to retrieve a
    # download link. Attachment IDs are returned in the `AttachmentDetails`
    # objects in the `attachments` field of a Communication returned by
    # DescribeCommunications or DescribeCases.
    member attachment_id : ::String, "attachmentId", required: true

    # Specifies whether to validate the request without actually returning a
    # download link. When set to `true`, the request is validated but no URL
    # is returned, and the operation returns a `DryRunOperationException`.
    # When omitted or set to `false`, the request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  class GetAttachmentDownloadLinkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attachment file, including the file extension.
    member file_name : ::String, "fileName", required: true

    # **Required.**
    # The presigned download URL and the date and time the URL expires.
    member download_url : AWS::Support::DownloadUrl, "downloadUrl", required: true

    define_shape_methods
  end

  class GetAttachmentUploadLinksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the file to upload, including the file extension. This
    # value is required when you initiate a new upload.
    member file_name : ::String, "fileName", required: true

    # The total size of the file in bytes. The service uses this value to
    # calculate the total number of parts and the size of each part.
    # Required when you initiate a new upload (when `uploadId` isn't
    # provided). Valid range: 1 to 157,286,400 bytes (approximately 150 MB).
    member file_size_bytes : ::Int64, "fileSizeBytes"

    # The unique identifier of an in-progress multipart upload, returned by
    # a previous call to `GetAttachmentUploadLinks`. Specify `uploadId` to
    # retrieve additional presigned upload URLs for an upload that has
    # already been initiated. Required when `fileSizeBytes` isn't provided.
    # Length: 1 to 2,048 characters.
    member upload_id : ::String, "uploadId"

    # The range of part indexes for which to return presigned upload URLs.
    # Use this parameter to page through the upload URLs for a large file
    # across multiple calls. If you omit this parameter, the service
    # determines the range to return.
    member upload_range : AWS::Support::UploadRange, "uploadRange"

    # Specifies whether to validate the request without actually generating
    # upload URLs. When set to `true`, the request is validated but no URLs
    # are returned, and the operation returns a `DryRunOperationException`.
    # When omitted or set to `false`, the request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  class GetAttachmentUploadLinksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the multipart upload. Use this value in
    # subsequent calls to `GetAttachmentUploadLinks`,
    # DescribeAttachmentUploadStatus, and CompleteAttachmentUpload, and to
    # attach the upload to a case through the `uploadIds` parameter on
    # CreateCase or AddCommunicationToCase.
    member upload_id : ::String, "uploadId", required: true

    # **Required.**
    # The size, in bytes, of each part. Split the file into parts of this
    # size before you upload them to the presigned URLs. For an upload with
    # `n` total parts, parts 1 through `n` - 1 are exactly this size; the
    # last part may be smaller. Maximum: 104,857,600 bytes (approximately
    # 100 MB).
    member part_size_bytes : ::Int64, "partSizeBytes", required: true

    # **Required.**
    # The total number of parts that the file is split into. Upload one part
    # to each presigned URL.
    member total_parts : ::Int32, "totalParts", default: 0, required: true

    # **Required.**
    # The list of presigned upload URLs for the requested range of parts.
    # The list contains at most 10 URLs per call. Upload each part to its
    # corresponding URL by using HTTP `PUT` before the URL expires.
    member upload_urls : ::Array(AWS::Support::UploadUrl), "uploadUrls", required: true

    # The next part index to request presigned URLs for. If all upload URLs
    # for the file have been returned, this field is `null`. Use this value
    # as the `startIndex` in `uploadRange` on a subsequent call to
    # `GetAttachmentUploadLinks` to retrieve the next batch of upload URLs.
    member next_index : ::Int32, "nextIndex", default: 0

    define_shape_methods
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An internal server error occurred.
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "message"
  end

  # The five most recent communications associated with the case.
  class RecentCaseCommunications
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The five most recent communications associated with the case.
    member communications : ::Array(AWS::Support::Communication), "communications"

    # A resumption point for pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class RefreshTrustedAdvisorCheckRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the Trusted Advisor check to refresh.
    #
    # **Note:**
    #
    # Specifying the check ID of a check that is automatically refreshed
    # causes an `InvalidParameterValue` error.
    member check_id : ::String, "checkId", required: true

    define_shape_methods
  end

  # The current refresh status of a Trusted Advisor check.
  class RefreshTrustedAdvisorCheckResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current refresh status for a check, including the amount of time
    # until the check is eligible for refresh.
    member status : AWS::Support::TrustedAdvisorCheckRefreshStatus, "status", required: true

    define_shape_methods
  end

  class ResolveCaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The support case ID requested or returned in the call. The case ID is
    # an alphanumeric string formatted as shown in this example:
    # case-*12345678910-exen-2025-c4c1d2bf33c5cf47*
    member case_id : ::String, "caseId"

    # Specifies whether to validate the request without actually resolving
    # the case. When set to `true`, the request is validated but the case
    # isn't resolved, and the operation returns a
    # `DryRunOperationException`. When omitted or set to `false`, the
    # request runs normally.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods
  end

  # The status of the case returned by the ResolveCase operation.
  class ResolveCaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the case when the ResolveCase request was sent.
    member initial_case_status : ::String, "initialCaseStatus"

    # The status of the case after the ResolveCase request was processed.
    member final_case_status : ::String, "finalCaseStatus"

    define_shape_methods
  end

  # Information about an Amazon Web Services service returned by the
  # DescribeServices operation.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code for an Amazon Web Services service returned by the
    # DescribeServices response. The `name` element contains the
    # corresponding friendly name.
    member code : ::String, "code"

    # The friendly name for an Amazon Web Services service. The `code`
    # element contains the corresponding code.
    member name : ::String, "name"

    # A list of categories that describe the type of support issue a case
    # describes. Categories consist of a category name and a category code.
    # Category names and codes are passed to Amazon Web Services Support
    # when you call CreateCase.
    member categories : ::Array(AWS::Support::Category), "categories"

    define_shape_methods
  end

  # A code and name pair that represents the severity level of a support
  # case. The available values depend on the support plan for the account.
  # For more information, see [Choosing a
  # severity](https://docs.aws.amazon.com/awssupport/latest/user/case-management.html#choosing-severity)
  # in the *Amazon Web Services Support User Guide*.
  class SeverityLevel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code for case severity level.
    #
    # Valid values: `low` | `normal` | `high` | `urgent` | `critical`
    member code : ::String, "code"

    # The name of the severity level that corresponds to the severity level
    # code.
    #
    # **Note:**
    #
    # The values returned by the API are different from the values that
    # appear in the Amazon Web Services Support Center. For example, the API
    # uses the code `low`, but the name appears as General guidance in
    # Support Center.
    #
    # The following are the API code names and how they appear in the
    # console:
    #
    # - `low` - General guidance
    # - `normal` - System impaired
    # - `high` - Production system impaired
    # - `urgent` - Production system down
    # - `critical` - Business-critical system down
    #
    # For more information, see [Choosing a
    # severity](https://docs.aws.amazon.com/awssupport/latest/user/case-management.html#choosing-severity)
    # in the *Amazon Web Services Support User Guide*.
    member name : ::String, "name"

    define_shape_methods
  end

  # Time range object with `startTime` and `endTime` range in RFC 3339
  # format. `'HH:mm:ss.SSS'`.
  class SupportedHour
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Start Time. RFC 3339 format `'HH:mm:ss.SSS'`.
    member start_time : ::String, "startTime"

    # End Time. RFC 3339 format `'HH:mm:ss.SSS'`.
    member end_time : ::String, "endTime"

    define_shape_methods
  end

  # A JSON-formatted object that contains the available ISO 639-1 language
  # `code`, `language` name and langauge `display` value. The language code
  # is what should be used in the CreateCase call.
  class SupportedLanguage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # 2 digit ISO 639-1 code. e.g. `en`
    member code : ::String, "code"

    # Full language description e.g. `ENGLISH`
    member language : ::String, "language"

    # Language display value e.g. `ENGLISH`
    member display : ::String, "display"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # A list of one or more reasons that the request was throttled.
    member throttling_reasons : ::Array(AWS::Support::ThrottlingReason), "throttlingReasons"

    define_shape_methods
  end

  # You have exceeded the maximum allowed TPS (Transactions Per Second) for
  # the operations.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Information about why a request was throttled.
  class ThrottlingReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason that the request was throttled.
    member reason : ::String, "reason"

    # The resource that caused the request to be throttled.
    member resource : ::String, "resource"

    define_shape_methods
  end

  # The container for summary information that relates to the category of
  # the Trusted Advisor check.
  class TrustedAdvisorCategorySpecificSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary information about cost savings for a Trusted Advisor check
    # that is in the Cost Optimizing category.
    member cost_optimizing : AWS::Support::TrustedAdvisorCostOptimizingSummary, "costOptimizing"

    define_shape_methods
  end

  # The description and metadata for a Trusted Advisor check.
  class TrustedAdvisorCheckDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the Trusted Advisor check.
    member id : ::String, "id", required: true

    # **Required.**
    # The display name for the Trusted Advisor check.
    member name : ::String, "name", required: true

    # **Required.**
    # The description of the Trusted Advisor check, which includes the alert
    # criteria and recommended operations (contains HTML markup).
    member description : ::String, "description", required: true

    # **Required.**
    # The category of the Trusted Advisor check.
    member category : ::String, "category", required: true

    # **Required.**
    # The column headings for the data returned by the Trusted Advisor
    # check. The order of the headings corresponds to the order of the data
    # in the **Metadata** element of the TrustedAdvisorResourceDetail for
    # the check. **Metadata** contains all the data that is shown in the
    # Excel download, even in those cases where the UI shows just summary
    # data.
    member metadata : ::Array(::String?), "metadata", required: true

    define_shape_methods
  end

  # The refresh status of a Trusted Advisor check.
  class TrustedAdvisorCheckRefreshStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the Trusted Advisor check.
    member check_id : ::String, "checkId", required: true

    # **Required.**
    # The status of the Trusted Advisor check for which a refresh has been
    # requested:
    #
    # - `none` - The check is not refreshed or the non-success status
    #   exceeds the timeout
    # - `enqueued` - The check refresh requests has entered the refresh
    #   queue
    # - `processing` - The check refresh request is picked up by the rule
    #   processing engine
    # - `success` - The check is successfully refreshed
    # - `abandoned` - The check refresh has failed
    member status : ::String, "status", required: true

    # **Required.**
    # The amount of time, in milliseconds, until the Trusted Advisor check
    # is eligible for refresh.
    member millis_until_next_refreshable : ::Int64, "millisUntilNextRefreshable", default: 0_i64, required: true

    define_shape_methods
  end

  # The results of a Trusted Advisor check returned by
  # DescribeTrustedAdvisorCheckResult.
  class TrustedAdvisorCheckResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the Trusted Advisor check.
    member check_id : ::String, "checkId", required: true

    # **Required.**
    # The time of the last refresh of the check.
    member timestamp : ::String, "timestamp", required: true

    # **Required.**
    # The alert status of the check: "ok" (green), "warning" (yellow),
    # "error" (red), or "not_available".
    member status : ::String, "status", required: true

    # **Required.**
    member resources_summary : AWS::Support::TrustedAdvisorResourcesSummary, "resourcesSummary", required: true

    # **Required.**
    # Summary information that relates to the category of the check. Cost
    # Optimizing is the only category that is currently supported.
    member category_specific_summary : AWS::Support::TrustedAdvisorCategorySpecificSummary, "categorySpecificSummary", required: true

    # **Required.**
    # The details about each resource listed in the check result.
    member flagged_resources : ::Array(AWS::Support::TrustedAdvisorResourceDetail), "flaggedResources", required: true

    define_shape_methods
  end

  # A summary of a Trusted Advisor check result, including the alert status,
  # last refresh, and number of resources examined.
  class TrustedAdvisorCheckSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the Trusted Advisor check.
    member check_id : ::String, "checkId", required: true

    # **Required.**
    # The time of the last refresh of the check.
    member timestamp : ::String, "timestamp", required: true

    # **Required.**
    # The alert status of the check: "ok" (green), "warning" (yellow),
    # "error" (red), or "not_available".
    member status : ::String, "status", required: true

    # **Required.**
    member resources_summary : AWS::Support::TrustedAdvisorResourcesSummary, "resourcesSummary", required: true

    # **Required.**
    # Summary information that relates to the category of the check. Cost
    # Optimizing is the only category that is currently supported.
    member category_specific_summary : AWS::Support::TrustedAdvisorCategorySpecificSummary, "categorySpecificSummary", required: true

    # Specifies whether the Trusted Advisor check has flagged resources.
    member has_flagged_resources : ::Bool, "hasFlaggedResources", default: false

    define_shape_methods
  end

  # The estimated cost savings that might be realized if the recommended
  # operations are taken.
  class TrustedAdvisorCostOptimizingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The estimated monthly savings that might be realized if the
    # recommended operations are taken.
    member estimated_monthly_savings : ::Float64, "estimatedMonthlySavings", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The estimated percentage of savings that might be realized if the
    # recommended operations are taken.
    member estimated_percent_monthly_savings : ::Float64, "estimatedPercentMonthlySavings", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Contains information about a resource identified by a Trusted Advisor
  # check.
  class TrustedAdvisorResourceDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status code for the resource identified in the Trusted Advisor
    # check.
    member status : ::String, "status", required: true

    # **Required.**
    # The unique identifier for the identified resource.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # Additional information about the identified resource. The exact
    # metadata and its order can be obtained by inspecting the
    # TrustedAdvisorCheckDescription object returned by the call to
    # DescribeTrustedAdvisorChecks. **Metadata** contains all the data that
    # is shown in the Excel download, even in those cases where the UI shows
    # just summary data.
    member metadata : ::Array(::String?), "metadata", required: true

    # The Amazon Web Services Region in which the identified resource is
    # located.
    member region : ::String, "region"

    # Specifies whether the Amazon Web Services resource was ignored by
    # Trusted Advisor because it was marked as suppressed by the user.
    member is_suppressed : ::Bool, "isSuppressed", default: false

    define_shape_methods
  end

  # Details about Amazon Web Services resources that were analyzed in a call
  # to Trusted Advisor DescribeTrustedAdvisorCheckSummaries.
  class TrustedAdvisorResourcesSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of Amazon Web Services resources that were analyzed by the
    # Trusted Advisor check.
    member resources_processed : ::Int64, "resourcesProcessed", default: 0_i64, required: true

    # **Required.**
    # The number of Amazon Web Services resources that were flagged (listed)
    # by the Trusted Advisor check.
    member resources_flagged : ::Int64, "resourcesFlagged", default: 0_i64, required: true

    # **Required.**
    # The number of Amazon Web Services resources ignored by Trusted Advisor
    # because information was unavailable.
    member resources_ignored : ::Int64, "resourcesIgnored", default: 0_i64, required: true

    # **Required.**
    # The number of Amazon Web Services resources ignored by Trusted Advisor
    # because they were marked as suppressed by the user.
    member resources_suppressed : ::Int64, "resourcesSuppressed", default: 0_i64, required: true

    define_shape_methods
  end

  struct UploadIdNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified `uploadId` couldn't be located.
  class UploadIdNotFound < ServiceError
    json_error UploadIdNotFoundPayload, message: message, message_key: "message"
  end

  # The progress of a multipart attachment upload, returned by
  # DescribeAttachmentUploadStatus.
  class UploadProgress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of parts that the file is split into.
    member total_parts : ::Int32, "totalParts"

    # The number of parts that have been successfully uploaded.
    member completed_parts_count : ::Int32, "completedPartsCount"

    define_shape_methods
  end

  # The range of part indexes for which to return presigned upload URLs from
  # GetAttachmentUploadLinks.
  class UploadRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The starting part index of the range, inclusive. Part indexes start at
    # 1.
    member start_index : ::Int32, "startIndex", required: true

    # The ending part index of the range, exclusive. The range is half-open:
    # `startIndex` is inclusive and `endIndex` is exclusive. For example, a
    # range with `startIndex` of 1 and `endIndex` of 4 requests URLs for
    # parts 1, 2, and 3. The range size (`endIndex` - `startIndex`) must not
    # exceed 10. If you omit `endIndex`, the service defaults to
    # `startIndex` + 10, capped by the total number of parts.
    member end_index : ::Int32, "endIndex"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Support::UploadStatus, UploadStatus,
    {AttachmentReady, "attachment-ready", ""},
    {AttachmentNotReady, "attachment-not-ready", ""},
    {Failed, "failed", ""},
  )

  # A presigned URL for uploading a single part of a multipart attachment
  # upload, along with the part index and the date and time the URL expires.
  # Returned by GetAttachmentUploadLinks.
  class UploadUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The presigned HTTPS URL that you use to upload a single part with HTTP
    # `PUT`. Upload URLs are served from
    # `uploadv1.attachments.support.{region}.amazonaws.com`. The `uploadv1`
    # prefix is subject to change.
    member url : ::String, "url", required: true

    # **Required.**
    # The index of the part that this URL uploads.
    member part_index : ::Int32, "partIndex", default: 0, required: true

    # **Required.**
    # The date and time, in ISO-8601 format, when the presigned URL expires.
    # Upload the part before this time.
    member expiry_date : ::String, "expiryDate", required: true

    define_shape_methods
  end
end
