require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SESV2
  # An object that contains information about your account details.
  class AccountDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of email your account is sending. The mail type can be one of
    # the following:
    #
    # - `MARKETING` – Most of your sending traffic is to keep your
    #   customers informed of your latest offering.
    # - `TRANSACTIONAL` – Most of your sending traffic is to communicate
    #   during a transaction with a customer.
    member mail_type : (AWS::SESV2::MailType | ::String), "MailType", converter: AWS::SESV2::Converters::MailType

    # The URL of your website. This information helps us better understand
    # the type of content that you plan to send.
    member website_url : ::String, "WebsiteURL"

    # The language you would prefer for the case. The contact language can
    # be one of `EN` or `JA`.
    member contact_language : (AWS::SESV2::ContactLanguage | ::String), "ContactLanguage", converter: AWS::SESV2::Converters::ContactLanguage

    # A description of the types of email that you plan to send.
    member use_case_description : ::String, "UseCaseDescription"

    # Additional email addresses where updates are sent about your account
    # review process.
    member additional_contact_email_addresses : ::Array(::String), "AdditionalContactEmailAddresses"

    # Information about the review of the latest details you submitted.
    member review_details : AWS::SESV2::ReviewDetails, "ReviewDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mail_type="
      @mail_type.inspect(io)
      io << ", website_url="
      io << "[REDACTED]"
      io << ", contact_language="
      @contact_language.inspect(io)
      io << ", use_case_description="
      io << "[REDACTED]"
      io << ", additional_contact_email_addresses="
      io << "[REDACTED]"
      io << ", review_details="
      @review_details.inspect(io)
      io << ">"
    end
  end

  # The shared pool delivery mode for an Amazon SES account. See
  # `PutAccountDeliveryAttributesRequest$SharedPoolDeliveryMode` for the
  # list of supported values and their meanings.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::AccountSharedPoolDeliveryMode, AccountSharedPoolDeliveryMode,
    {Global, "GLOBAL", ""},
    {Regional, "REGIONAL", ""},
  )

  struct AccountSuspendedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The message can't be sent because the account's ability to send email
  # has been permanently restricted.
  class AccountSuspendedException < ServiceError
    json_error AccountSuspendedExceptionPayload, message: message, message_key: "message"
  end

  struct AlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource specified in your request already exists.
  class AlreadyExistsException < ServiceError
    json_error AlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  # Used to associate a configuration set with a MailManager archive.
  class ArchivingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the MailManager archive where the
    # Amazon SES API v2 will archive sent emails.
    member archive_arn : ::String, "ArchiveArn"

    define_shape_methods
  end

  # A request to associate an S/MIME certificate with an email identity.
  class AssociateEmailIdentityCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity, either an email address or a domain, to associate
    # the certificate with.
    member email_identity : ::String, "EmailIdentity", required: true

    # The email address that the certificate applies to. This value is
    # required when the email identity is a domain, and the address must
    # belong to that domain or one of its subdomains. When the email
    # identity is an email address, this value is optional. If you specify
    # it, it must exactly match the email identity.
    member from_address : ::String, "FromAddress"

    # **Required.**
    # The Amazon Resource Name (ARN) of the Certificate Manager (ACM)
    # certificate to associate with the email identity.
    member certificate_arn : ::String, "CertificateArn", required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class AssociateEmailIdentityCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains metadata and attachment raw content.
  class Attachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The raw data of the attachment. It needs to be base64-encoded if you
    # are accessing Amazon SES directly through the HTTPS interface. If you
    # are accessing Amazon SES using an Amazon Web Services SDK, the SDK
    # takes care of the base 64-encoding for you.
    member raw_content : ::Bytes, "RawContent", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The file name for the attachment as it will appear in the email.
    # Amazon SES restricts certain file extensions. To ensure attachments
    # are accepted, check the [Unsupported attachment
    # types](https://docs.aws.amazon.com/ses/latest/dg/mime-types.html) in
    # the Amazon SES Developer Guide.
    member file_name : ::String, "FileName", required: true

    # A standard descriptor indicating how the attachment should be rendered
    # in the email. Supported values: `ATTACHMENT` or `INLINE`.
    member content_disposition : (AWS::SESV2::AttachmentContentDisposition | ::String), "ContentDisposition", converter: AWS::SESV2::Converters::AttachmentContentDisposition

    # A brief description of the attachment content.
    member content_description : ::String, "ContentDescription"

    # Unique identifier for the attachment, used for referencing attachments
    # with INLINE disposition in HTML content.
    member content_id : ::String, "ContentId"

    # Specifies how the attachment is encoded. Supported values: `BASE64`,
    # `QUOTED_PRINTABLE`, `SEVEN_BIT`.
    member content_transfer_encoding : (AWS::SESV2::AttachmentContentTransferEncoding | ::String), "ContentTransferEncoding", converter: AWS::SESV2::Converters::AttachmentContentTransferEncoding

    # The MIME type of the attachment.
    #
    # **Note:**
    #
    # Example: `application/pdf`, `image/jpeg`
    member content_type : ::String, "ContentType"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::AttachmentContentDisposition, AttachmentContentDisposition,
    {Attachment, "ATTACHMENT", ""},
    {Inline, "INLINE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::AttachmentContentTransferEncoding, AttachmentContentTransferEncoding,
    {Base64, "BASE64", ""},
    {QuotedPrintable, "QUOTED_PRINTABLE", ""},
    {SevenBit, "SEVEN_BIT", ""},
  )

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input you provided is invalid.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Represents a single metric data query to include in a batch.
  class BatchGetMetricDataQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The query identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # The query namespace - e.g. `VDM`
    member namespace : (AWS::SESV2::MetricNamespace | ::String), "Namespace", converter: AWS::SESV2::Converters::MetricNamespace, required: true

    # **Required.**
    # The queried metric. This can be one of the following:
    #
    # - `SEND` – Emails sent eligible for tracking in the VDM dashboard.
    #   This excludes emails sent to the mailbox simulator and emails
    #   addressed to more than one recipient.
    # - `COMPLAINT` – Complaints received for your account. This excludes
    #   complaints from the mailbox simulator, those originating from your
    #   account-level suppression list (if enabled), and those for emails
    #   addressed to more than one recipient
    # - `PERMANENT_BOUNCE` – Permanent bounces - i.e. feedback received
    #   for emails sent to non-existent mailboxes. Excludes bounces from the
    #   mailbox simulator, those originating from your account-level
    #   suppression list (if enabled), and those for emails addressed to
    #   more than one recipient.
    # - `TRANSIENT_BOUNCE` – Transient bounces - i.e. feedback received
    #   for delivery failures excluding issues with non-existent mailboxes.
    #   Excludes bounces from the mailbox simulator, and those for emails
    #   addressed to more than one recipient.
    # - `OPEN` – Unique open events for emails including open trackers.
    #   Excludes opens for emails addressed to more than one recipient.
    # - `CLICK` – Unique click events for emails including wrapped links.
    #   Excludes clicks for emails addressed to more than one recipient.
    # - `DELIVERY` – Successful deliveries for email sending attempts.
    #   Excludes deliveries to the mailbox simulator and for emails
    #   addressed to more than one recipient.
    # - `DELIVERY_OPEN` – Successful deliveries for email sending
    #   attempts. Excludes deliveries to the mailbox simulator, for emails
    #   addressed to more than one recipient, and emails without open
    #   trackers.
    # - `DELIVERY_CLICK` – Successful deliveries for email sending
    #   attempts. Excludes deliveries to the mailbox simulator, for emails
    #   addressed to more than one recipient, and emails without click
    #   trackers.
    # - `DELIVERY_COMPLAINT` – Successful deliveries for email sending
    #   attempts. Excludes deliveries to the mailbox simulator, for emails
    #   addressed to more than one recipient, and emails addressed to
    #   recipients hosted by ISPs with which Amazon SES does not have a
    #   feedback loop agreement.
    member metric : (AWS::SESV2::Metric | ::String), "Metric", converter: AWS::SESV2::Converters::Metric, required: true

    # **Required.**
    # Represents the start date for the query interval.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Represents the end date for the query interval.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An object that contains mapping between `MetricDimensionName` and
    # `MetricDimensionValue` to filter metrics by.
    member dimensions : ::Hash((AWS::SESV2::MetricDimensionName | ::String), ::String), "Dimensions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::SESV2::MetricDimensionName, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  # Represents a request to retrieve a batch of metric data.
  class BatchGetMetricDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of queries for metrics to be retrieved.
    member queries : ::Array(AWS::SESV2::BatchGetMetricDataQuery), "Queries", required: true

    define_shape_methods
  end

  # Represents the result of processing your metric data batch request
  class BatchGetMetricDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of successfully retrieved `MetricDataResult`.
    member results : ::Array(AWS::SESV2::MetricDataResult), "Results"

    # A list of `MetricDataError` encountered while processing your metric
    # data batch request.
    member errors : ::Array(AWS::SESV2::MetricDataError), "Errors"

    define_shape_methods
  end

  # The action to take if the required MX record can't be found when you
  # send an email. When you set this value to `USE_DEFAULT_VALUE`, the mail
  # is sent using *amazonses.com* as the MAIL FROM domain. When you set this
  # value to `REJECT_MESSAGE`, the Amazon SES API v2 returns a
  # `MailFromDomainNotVerifiedException` error, and doesn't attempt to
  # deliver the email.
  #
  # These behaviors are taken when the custom MAIL FROM domain configuration
  # is in the `PENDING`, `FAILED`, and `TEMPORARY_FAILURE` states.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::BehaviorOnMxFailure, BehaviorOnMxFailure,
    {UseDefaultValue, "USE_DEFAULT_VALUE", ""},
    {RejectMessage, "REJECT_MESSAGE", ""},
  )

  # An object that contains information about a blacklisting event that
  # impacts one of the dedicated IP addresses that is associated with your
  # account.
  class BlacklistEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the blacklist that the IP address appears on.
    member rbl_name : ::String, "RblName"

    # The time when the blacklisting event occurred.
    member listing_time : ::Time, "ListingTime", converter: AWS::JSON::EpochSecondsConverter

    # Additional information about the blacklisting event, as provided by
    # the blacklist maintainer.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Represents the body of the email message.
  class Body
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that represents the version of the message that is displayed
    # in email clients that don't support HTML, or clients where the
    # recipient has disabled HTML rendering.
    member text : AWS::SESV2::Content, "Text"

    # An object that represents the version of the message that is displayed
    # in email clients that support HTML. HTML messages can include
    # formatted text, hyperlinks, images, and more.
    member html : AWS::SESV2::Content, "Html"

    define_shape_methods
  end

  # Information about a `Bounce` event.
  class Bounce
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the bounce, as determined by SES. Can be one of
    # `UNDETERMINED`, `TRANSIENT`, or `PERMANENT`
    member bounce_type : (AWS::SESV2::BounceType | ::String), "BounceType", converter: AWS::SESV2::Converters::BounceType

    # The subtype of the bounce, as determined by SES.
    member bounce_sub_type : ::String, "BounceSubType"

    # The status code issued by the reporting Message Transfer Authority
    # (MTA). This field only appears if a delivery status notification (DSN)
    # was attached to the bounce and the `Diagnostic-Code` was provided in
    # the DSN.
    member diagnostic_code : ::String, "DiagnosticCode"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::BounceType, BounceType,
    {Undetermined, "UNDETERMINED", ""},
    {Transient, "TRANSIENT", ""},
    {Permanent, "PERMANENT", ""},
  )

  # An object that contains the body of the message. You can specify a
  # template message.
  class BulkEmailContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The template to use for the bulk email message.
    member template : AWS::SESV2::Template, "Template"

    define_shape_methods
  end

  class BulkEmailEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents the destination of the message, consisting of To:, CC:, and
    # BCC: fields.
    #
    # **Note:**
    #
    # Amazon SES does not support the SMTPUTF8 extension, as described in
    # [RFC6531](https://tools.ietf.org/html/rfc6531). For this reason, the
    # local part of a destination email address (the part of the email
    # address that precedes the @ sign) may only contain [7-bit ASCII
    # characters](https://en.wikipedia.org/wiki/Email_address#Local-part).
    # If the domain part of an address (the part after the @ sign) contains
    # non-ASCII characters, they must be encoded using Punycode, as
    # described in [RFC3492](https://tools.ietf.org/html/rfc3492.html).
    member destination : AWS::SESV2::Destination, "Destination", required: true

    # A list of tags, in the form of name/value pairs, to apply to an email
    # that you send using the `SendBulkEmail` operation. Tags correspond to
    # characteristics of the email that you define, so that you can publish
    # email sending events.
    member replacement_tags : ::Array(AWS::SESV2::MessageTag), "ReplacementTags"

    # The `ReplacementEmailContent` associated with a `BulkEmailEntry`.
    member replacement_email_content : AWS::SESV2::ReplacementEmailContent, "ReplacementEmailContent"

    # The list of message headers associated with the `BulkEmailEntry` data
    # type.
    #
    # - Headers Not Present in `BulkEmailEntry`: If a header is specified in
    #   [`Template`](https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_Template.html)
    #   but not in `BulkEmailEntry`, the header from `Template` will be
    #   added to the outgoing email.
    # - Headers Present in `BulkEmailEntry`: If a header is specified in
    #   `BulkEmailEntry`, it takes precedence over any header of the same
    #   name specified in
    #   [`Template`](https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_Template.html):
    #   If the header is also defined within `Template`, the value from
    #   `BulkEmailEntry` will replace the header's value in the email.
    # - If the header is not defined within `Template`, it will simply be
    #   added to the email as specified in `BulkEmailEntry`.
    member replacement_headers : ::Array(AWS::SESV2::MessageHeader), "ReplacementHeaders"

    define_shape_methods
  end

  # The result of the `SendBulkEmail` operation of each specified
  # `BulkEmailEntry`.
  class BulkEmailEntryResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of a message sent using the `SendBulkEmail` operation.
    #
    # Possible values for this parameter include:
    #
    # - `SUCCESS` – Amazon SES accepted the message, and will attempt to
    #   deliver it to the recipients.
    # - `MESSAGE_REJECTED` – The message was rejected because it contained
    #   a virus.
    # - `MAIL_FROM_DOMAIN_NOT_VERIFIED` – The sender's email address or
    #   domain was not verified.
    # - `CONFIGURATION_SET_NOT_FOUND` – The configuration set you
    #   specified does not exist.
    # - `TEMPLATE_NOT_FOUND` – The template you specified does not exist.
    # - `ACCOUNT_SUSPENDED` – Your account has been shut down because of
    #   issues related to your email sending practices.
    # - `ACCOUNT_THROTTLED` – The number of emails you can send has been
    #   reduced because your account has exceeded its allocated sending
    #   limit.
    # - `ACCOUNT_DAILY_QUOTA_EXCEEDED` – You have reached or exceeded the
    #   maximum number of emails you can send from your account in a 24-hour
    #   period.
    # - `INVALID_SENDING_POOL_NAME` – The configuration set you specified
    #   refers to an IP pool that does not exist.
    # - `ACCOUNT_SENDING_PAUSED` – Email sending for the Amazon SES
    #   account was disabled using the
    #   [PutAccountSendingAttributes](https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_PutAccountSendingAttributes.html)
    #   operation.
    # - `CONFIGURATION_SET_SENDING_PAUSED` – Email sending for this
    #   configuration set was disabled using the
    #   [PutConfigurationSetSendingOptions](https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_PutConfigurationSetSendingOptions.html)
    #   operation.
    # - `INVALID_PARAMETER` – One or more of the parameters you specified
    #   when calling this operation was invalid. See the error message for
    #   additional information.
    # - `TRANSIENT_FAILURE` – Amazon SES was unable to process your
    #   request because of a temporary issue.
    # - `FAILED` – Amazon SES was unable to process your request. See the
    #   error message for additional information.
    member status : (AWS::SESV2::BulkEmailStatus | ::String), "Status", converter: AWS::SESV2::Converters::BulkEmailStatus

    # A description of an error that prevented a message being sent using
    # the `SendBulkEmail` operation.
    member error : ::String, "Error"

    # The unique message identifier returned from the `SendBulkEmail`
    # operation.
    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::BulkEmailStatus, BulkEmailStatus,
    {Success, "SUCCESS", ""},
    {MessageRejected, "MESSAGE_REJECTED", ""},
    {MailFromDomainNotVerified, "MAIL_FROM_DOMAIN_NOT_VERIFIED", ""},
    {ConfigurationSetNotFound, "CONFIGURATION_SET_NOT_FOUND", ""},
    {TemplateNotFound, "TEMPLATE_NOT_FOUND", ""},
    {AccountSuspended, "ACCOUNT_SUSPENDED", ""},
    {AccountThrottled, "ACCOUNT_THROTTLED", ""},
    {AccountDailyQuotaExceeded, "ACCOUNT_DAILY_QUOTA_EXCEEDED", ""},
    {InvalidSendingPoolName, "INVALID_SENDING_POOL_NAME", ""},
    {AccountSendingPaused, "ACCOUNT_SENDING_PAUSED", ""},
    {ConfigurationSetSendingPaused, "CONFIGURATION_SET_SENDING_PAUSED", ""},
    {InvalidParameter, "INVALID_PARAMETER", ""},
    {TransientFailure, "TRANSIENT_FAILURE", ""},
    {Failed, "FAILED", ""},
  )

  # Represents a request to cancel an export job using the export job ID.
  class CancelExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The export job ID.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class CancelExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An object that defines an Amazon CloudWatch destination for email
  # events. You can use Amazon CloudWatch to monitor and gain insights on
  # your email sending metrics.
  class CloudWatchDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of objects that define the dimensions to use when you send
    # email events to Amazon CloudWatch.
    member dimension_configurations : ::Array(AWS::SESV2::CloudWatchDimensionConfiguration), "DimensionConfigurations", required: true

    define_shape_methods
  end

  # An object that defines the dimension configuration to use when you send
  # email events to Amazon CloudWatch.
  class CloudWatchDimensionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an Amazon CloudWatch dimension associated with an email
    # sending metric. The name has to meet the following criteria:
    #
    # - It can only contain ASCII letters (a–z, A–Z), numbers (0–9),
    #   underscores (_), or dashes (-).
    # - It can contain no more than 255 characters.
    member dimension_name : ::String, "DimensionName", required: true

    # **Required.**
    # The location where the Amazon SES API v2 finds the value of a
    # dimension to publish to Amazon CloudWatch. To use the message tags
    # that you specify using an `X-SES-MESSAGE-TAGS` header or a parameter
    # to the `SendEmail` or `SendBulkEmail` operation, choose `MESSAGE_TAG`.
    # To use your own email headers, choose `EMAIL_HEADER`. To use link
    # tags, choose `LINK_TAG`.
    member dimension_value_source : (AWS::SESV2::DimensionValueSource | ::String), "DimensionValueSource", converter: AWS::SESV2::Converters::DimensionValueSource, required: true

    # **Required.**
    # The default value of the dimension that is published to Amazon
    # CloudWatch if you don't provide the value of the dimension when you
    # send an email. This value has to meet the following criteria:
    #
    # - Can only contain ASCII letters (a–z, A–Z), numbers (0–9),
    #   underscores (_), or dashes (-), at signs (@), and periods (.).
    # - It can contain no more than 255 characters.
    member default_dimension_value : ::String, "DefaultDimensionValue", required: true

    define_shape_methods
  end

  # Information about a `Complaint` event.
  class Complaint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Can either be `null` or `OnAccountSuppressionList`. If the value is
    # `OnAccountSuppressionList`, SES accepted the message, but didn't
    # attempt to send it because it was on the account-level suppression
    # list.
    member complaint_sub_type : ::String, "ComplaintSubType"

    # The value of the `Feedback-Type` field from the feedback report
    # received from the ISP.
    member complaint_feedback_type : ::String, "ComplaintFeedbackType"

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource is being modified by another operation or thread.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "message"
  end

  # An object that overrides settings for a single email sending request. An
  # override applies only to the message or messages in the request that
  # contains it. It doesn't change your account-level settings, and it
  # doesn't change the configuration set that the request uses.
  #
  # A setting that you don't override keeps the value that would otherwise
  # apply to the message. Depending on the setting, that value comes from
  # the configuration set that the message uses, from your account-level
  # settings, or from the Amazon SES default.
  class ConfigurationOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that overrides the open and click tracking settings that
    # would otherwise apply to the message.
    member tracking : AWS::SESV2::TrackingConfigurationOverrides, "Tracking"

    define_shape_methods
  end

  # The filter key to use when listing configuration sets. This can be one
  # of the following:
  #
  # - `CONFIGURATION_SET_NAME_CONTAINS` – Filter by a substring of the
  #   configuration set name.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ConfigurationSetFilterKey, ConfigurationSetFilterKey,
    {ConfigurationSetNameContains, "CONFIGURATION_SET_NAME_CONTAINS", ""},
  )

  # An object that contains the contact list, and optionally the topic, that
  # Amazon SES applies to emails that you send using a configuration set. It
  # has the same members as the `ListManagementOptions` of a send request.
  class ConfigurationSetListManagementOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName", required: true

    # The name of the topic.
    member topic_name : ::String, "TopicName"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # If there is already an ongoing account details update under review.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # A contact is the end-user who is receiving the email.
  class Contact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The contact's email address.
    member email_address : ::String, "EmailAddress"

    # The contact's preference for being opted-in to or opted-out of a
    # topic. This list doesn't include topics whose `SubscriptionManagement`
    # is `DISABLED`.
    member topic_preferences : ::Array(AWS::SESV2::TopicPreference), "TopicPreferences"

    # The default topic preferences applied to the contact. This list
    # doesn't include topics whose `SubscriptionManagement` is `DISABLED`.
    member topic_default_preferences : ::Array(AWS::SESV2::TopicPreference), "TopicDefaultPreferences"

    # A boolean value status noting if the contact is unsubscribed from all
    # contact list topics.
    member unsubscribe_all : ::Bool, "UnsubscribeAll", default: false

    # The attribute data attached to the contact. In a `ListContacts`
    # response, this value contains only the attributes that the request
    # names in `AttributesToGet`. Without `AttributesToGet`, `ListContacts`
    # doesn't return attribute data, even if the request contains an
    # `AttributeFilter`.
    member attributes_data : ::String, "AttributesData"

    # A timestamp noting the last time the contact's information was
    # updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at or after which Amazon SES deletes the contact, unless the
    # contact opts in to a topic or you set `DefaultSubscriptionStatus` to
    # `INHERIT`. `ListContacts` can omit this value, so a missing value
    # doesn't mean that Amazon SES keeps the contact. To check, call
    # `GetContact`.
    member contact_expiry_time : ::Time, "ContactExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    # The default subscription status of the contact. `ListContacts` can
    # omit this value. A missing value means that the value isn't known. It
    # doesn't mean `INHERIT`.
    member default_subscription_status : (AWS::SESV2::DefaultContactSubscriptionStatus | ::String), "DefaultSubscriptionStatus", converter: AWS::SESV2::Converters::DefaultContactSubscriptionStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email_address="
      @email_address.inspect(io)
      io << ", topic_preferences="
      @topic_preferences.inspect(io)
      io << ", topic_default_preferences="
      @topic_default_preferences.inspect(io)
      io << ", unsubscribe_all="
      @unsubscribe_all.inspect(io)
      io << ", attributes_data="
      io << "[REDACTED]"
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ", contact_expiry_time="
      @contact_expiry_time.inspect(io)
      io << ", default_subscription_status="
      @default_subscription_status.inspect(io)
      io << ">"
    end
  end

  # An expression that tests the value of a boolean attribute.
  class ContactAttributeBooleanExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The operator to apply. `IS_TRUE` matches contacts whose attribute is
    # true. `IS_FALSE` matches contacts that have the attribute and whose
    # attribute is false.
    member operator : (AWS::SESV2::ContactAttributeBooleanOperator | ::String), "Operator", converter: AWS::SESV2::Converters::ContactAttributeBooleanOperator, required: true

    define_shape_methods
  end

  # The operator to apply to a boolean attribute: `IS_TRUE` or `IS_FALSE`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ContactAttributeBooleanOperator, ContactAttributeBooleanOperator,
    {IsTrue, "IS_TRUE", ""},
    {IsFalse, "IS_FALSE", ""},
  )

  # An expression that compares a date attribute with a timestamp.
  class ContactAttributeDateExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The operator to apply. `BEFORE` matches contacts whose attribute is
    # before `Value`. `AFTER` matches contacts whose attribute is after
    # `Value`.
    member operator : (AWS::SESV2::ContactAttributeDateOperator | ::String), "Operator", converter: AWS::SESV2::Converters::ContactAttributeDateOperator, required: true

    # **Required.**
    # The timestamp to compare the attribute with.
    member value : ::Time, "Value", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attribute_name="
      @attribute_name.inspect(io)
      io << ", operator="
      @operator.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The operator to apply to a date attribute: `BEFORE` or `AFTER`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ContactAttributeDateOperator, ContactAttributeDateOperator,
    {Before, "BEFORE", ""},
    {After, "AFTER", ""},
  )

  # An expression that tests whether a contact has an attribute.
  class ContactAttributeExistenceExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The operator to apply. `EXISTS` matches contacts that have the
    # attribute. `NOT_EXISTS` matches contacts that don't have the
    # attribute.
    member operator : (AWS::SESV2::ContactAttributeExistenceOperator | ::String), "Operator", converter: AWS::SESV2::Converters::ContactAttributeExistenceOperator, required: true

    define_shape_methods
  end

  # The operator that tests whether a contact has an attribute: `EXISTS` or
  # `NOT_EXISTS`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ContactAttributeExistenceOperator, ContactAttributeExistenceOperator,
    {Exists, "EXISTS", ""},
    {NotExists, "NOT_EXISTS", ""},
  )

  # An expression on one contact attribute. This is a union type, so you
  # specify exactly one of its members.
  #
  # Every `Operator` value except `NOT_EXISTS` matches only contacts that have
  # the attribute. This includes `NOT_EQUALS`, `NOT_CONTAINS`, and `IS_FALSE`.
  # To also match contacts that don't have the attribute, add an
  # `ExistenceExpression` whose `Operator` is `NOT_EXISTS` to the same filter
  # group, and set the `LogicalOperator` of the filter group to `OR`.
  #
  # Amazon SES API v2 rejects the request with a `BadRequestException`, and
  # returns no contacts, if an expression names one of the following
  # attributes:
  #
  # - An attribute that isn't in the contact attributes schema of the contact
  #   list. If the contact list has no schema, this applies to every
  #   attribute.
  # - An attribute whose status is `PENDING`.
  # - An attribute whose type in the schema doesn't match the type of the
  #   expression. An `ExistenceExpression` accepts an attribute of any type.
  #
  # An attribute name that starts with `ses:` is an Amazon SES attribute, and
  # the preceding schema rules don't apply to it. The name must be a supported
  # Amazon SES attribute, the expression must match the type of that attribute
  # unless it is an `ExistenceExpression`, and the attribute must support the
  # `Operator` value. Otherwise, Amazon SES API v2 rejects the request with a
  # `BadRequestException`.
  module ContactAttributeExpression
    module Readers
      define_variant_readers(
        {as_string_expression, Variants::StringExpression, AWS::SESV2::ContactAttributeStringExpression},
        {as_number_expression, Variants::NumberExpression, AWS::SESV2::ContactAttributeNumberExpression},
        {as_boolean_expression, Variants::BooleanExpression, AWS::SESV2::ContactAttributeBooleanExpression},
        {as_date_expression, Variants::DateExpression, AWS::SESV2::ContactAttributeDateExpression},
        {as_existence_expression, Variants::ExistenceExpression, AWS::SESV2::ContactAttributeExistenceExpression},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An expression on an attribute of type `STRING`.
      class StringExpression
        getter value : AWS::SESV2::ContactAttributeStringExpression

        def initialize(@value : AWS::SESV2::ContactAttributeStringExpression)
        end

        include Readers
        override_variant_reader(as_string_expression, AWS::SESV2::ContactAttributeStringExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SESV2::ContactAttributeStringExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An expression on an attribute of type `NUMBER`.
      class NumberExpression
        getter value : AWS::SESV2::ContactAttributeNumberExpression

        def initialize(@value : AWS::SESV2::ContactAttributeNumberExpression)
        end

        include Readers
        override_variant_reader(as_number_expression, AWS::SESV2::ContactAttributeNumberExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SESV2::ContactAttributeNumberExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An expression on an attribute of type `BOOLEAN`.
      class BooleanExpression
        getter value : AWS::SESV2::ContactAttributeBooleanExpression

        def initialize(@value : AWS::SESV2::ContactAttributeBooleanExpression)
        end

        include Readers
        override_variant_reader(as_boolean_expression, AWS::SESV2::ContactAttributeBooleanExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SESV2::ContactAttributeBooleanExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An expression on an attribute of type `DATE`.
      class DateExpression
        getter value : AWS::SESV2::ContactAttributeDateExpression

        def initialize(@value : AWS::SESV2::ContactAttributeDateExpression)
        end

        include Readers
        override_variant_reader(as_date_expression, AWS::SESV2::ContactAttributeDateExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SESV2::ContactAttributeDateExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An expression that tests whether a contact has an attribute, for an
      # attribute of any type.
      class ExistenceExpression
        getter value : AWS::SESV2::ContactAttributeExistenceExpression

        def initialize(@value : AWS::SESV2::ContactAttributeExistenceExpression)
        end

        include Readers
        override_variant_reader(as_existence_expression, AWS::SESV2::ContactAttributeExistenceExpression)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SESV2::ContactAttributeExistenceExpression.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StringExpression | Variants::NumberExpression | Variants::BooleanExpression | Variants::DateExpression | Variants::ExistenceExpression | Unknown

    define_variant_factories(
      {string_expression, StringExpression, AWS::SESV2::ContactAttributeStringExpression},
      {number_expression, NumberExpression, AWS::SESV2::ContactAttributeNumberExpression},
      {boolean_expression, BooleanExpression, AWS::SESV2::ContactAttributeBooleanExpression},
      {date_expression, DateExpression, AWS::SESV2::ContactAttributeDateExpression},
      {existence_expression, ExistenceExpression, AWS::SESV2::ContactAttributeExistenceExpression},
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
                 when "StringExpression"    then Variants::StringExpression.new(pull)
                 when "NumberExpression"    then Variants::NumberExpression.new(pull)
                 when "BooleanExpression"   then Variants::BooleanExpression.new(pull)
                 when "DateExpression"      then Variants::DateExpression.new(pull)
                 when "ExistenceExpression" then Variants::ExistenceExpression.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContactAttributeExpression",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContactAttributeExpression",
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
              in Variants::StringExpression    then "StringExpression"
              in Variants::NumberExpression    then "NumberExpression"
              in Variants::BooleanExpression   then "BooleanExpression"
              in Variants::DateExpression      then "DateExpression"
              in Variants::ExistenceExpression then "ExistenceExpression"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SESV2::ContactAttributeExpression::Unknown"))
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
        pull.read_array { arr << ::AWS::SESV2::ContactAttributeExpression.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SESV2::ContactAttributeExpression.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SESV2::ContactAttributeExpression.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SESV2::ContactAttributeExpression.to_json(__v, json) } }
        end
      end
    end
  end

  # A filter that selects contacts by the values of their contact
  # attributes. The filter contains from 1 to 5 filter groups, and each
  # filter group contains from 1 to 30 expressions. If the filter contains
  # more than 30 expressions in total across all of its filter groups, or
  # more than 30 `CONTAINS` values in total, Amazon SES API v2 rejects the
  # request with a `BadRequestException`.
  class ContactAttributeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator that combines the filter groups. If the value is `AND`, a
    # contact must match every filter group. If the value is `OR`, a contact
    # must match at least one filter group.
    member logical_operator : (AWS::SESV2::ContactAttributeLogicalOperator | ::String), "LogicalOperator", converter: AWS::SESV2::Converters::ContactAttributeLogicalOperator, required: true

    # **Required.**
    # The filter groups of the filter. You can specify from 1 to 5 filter
    # groups.
    member filter_groups : ::Array(AWS::SESV2::ContactAttributeFilterGroup), "FilterGroups", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " logical_operator="
      @logical_operator.inspect(io)
      io << ", filter_groups="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A group of expressions on contact attributes.
  class ContactAttributeFilterGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator that combines the expressions of the filter group. If the
    # value is `AND`, a contact must match every expression. If the value is
    # `OR`, a contact must match at least one expression.
    member logical_operator : (AWS::SESV2::ContactAttributeLogicalOperator | ::String), "LogicalOperator", converter: AWS::SESV2::Converters::ContactAttributeLogicalOperator, required: true

    # **Required.**
    # The expressions of the filter group. You can specify from 1 to 30
    # expressions. The filter can have at most 30 expressions across all of
    # its filter groups.
    member expressions : ::Array(AWS::SESV2::ContactAttributeExpression::Type), "Expressions", converter: AWS::SESV2::ContactAttributeExpression::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " logical_operator="
      @logical_operator.inspect(io)
      io << ", expressions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The operator that combines filter groups or expressions: `AND` or `OR`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ContactAttributeLogicalOperator, ContactAttributeLogicalOperator,
    {And, "AND", ""},
    {Or, "OR", ""},
  )

  # An expression that compares a number attribute with one or more values.
  #
  # For the `EQUALS` and `NOT_EQUALS` operators, specify `Values` and not
  # `Value`. For the other operators, specify `Value` and not `Values`.
  # Amazon SES API v2 rejects any other combination with a
  # `BadRequestException`.
  class ContactAttributeNumberExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The operator to apply. The following are the possible values:
    #
    # - `EQUALS` – The attribute equals at least one of the `Values`.
    # - `NOT_EQUALS` – The contact has the attribute, and the attribute
    #   equals none of the `Values`.
    # - `GREATER_THAN`, `GREATER_THAN_OR_EQUAL`, `LESS_THAN`, and
    #   `LESS_THAN_OR_EQUAL` – The attribute is greater than, greater than
    #   or equal to, less than, or less than or equal to `Value`,
    #   respectively.
    member operator : (AWS::SESV2::ContactAttributeNumberOperator | ::String), "Operator", converter: AWS::SESV2::Converters::ContactAttributeNumberOperator, required: true

    # The values to compare the attribute with, for the `EQUALS` and
    # `NOT_EQUALS` operators. You can specify from 1 to 10 values.
    member values : ::Array(::Float64), "Values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The value to compare the attribute with, for the `GREATER_THAN`,
    # `GREATER_THAN_OR_EQUAL`, `LESS_THAN`, and `LESS_THAN_OR_EQUAL`
    # operators.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attribute_name="
      @attribute_name.inspect(io)
      io << ", operator="
      @operator.inspect(io)
      io << ", values="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The operator to apply to a number attribute: `EQUALS`, `NOT_EQUALS`,
  # `GREATER_THAN`, `GREATER_THAN_OR_EQUAL`, `LESS_THAN`, or
  # `LESS_THAN_OR_EQUAL`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ContactAttributeNumberOperator, ContactAttributeNumberOperator,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
    {LessThan, "LESS_THAN", ""},
    {LessThanOrEqual, "LESS_THAN_OR_EQUAL", ""},
  )

  # An expression that compares a string attribute with one or more values.
  class ContactAttributeStringExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The operator to apply. The following are the possible values:
    #
    # - `EQUALS` – The attribute equals at least one of the values.
    # - `NOT_EQUALS` – The contact has the attribute, and the attribute
    #   equals none of the values.
    # - `CONTAINS` – The attribute contains at least one of the values.
    #   Each value must have at least 3 characters, or Amazon SES API v2
    #   rejects the request with a `BadRequestException`.
    # - `NOT_CONTAINS` – The contact has the attribute, and the attribute
    #   contains none of the values.
    member operator : (AWS::SESV2::ContactAttributeStringOperator | ::String), "Operator", converter: AWS::SESV2::Converters::ContactAttributeStringOperator, required: true

    # **Required.**
    # The values to compare the attribute with. You can specify from 1 to 10
    # values, and each value can have from 1 to 256 characters.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attribute_name="
      @attribute_name.inspect(io)
      io << ", operator="
      @operator.inspect(io)
      io << ", values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The operator to apply to a string attribute: `EQUALS`, `NOT_EQUALS`,
  # `CONTAINS`, or `NOT_CONTAINS`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ContactAttributeStringOperator, ContactAttributeStringOperator,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {Contains, "CONTAINS", ""},
    {NotContains, "NOT_CONTAINS", ""},
  )

  # The type of a contact attribute: `STRING`, `NUMBER`, `BOOLEAN`, or
  # `DATE`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ContactAttributeType, ContactAttributeType,
    {String, "STRING", ""},
    {Number, "NUMBER", ""},
    {Boolean, "BOOLEAN", ""},
    {Date, "DATE", ""},
  )

  # The details of an attribute in the contact attributes schema of a
  # contact list.
  class ContactAttributesSchemaDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the attribute: `STRING`, `NUMBER`, `BOOLEAN`, or `DATE`.
    member type_ : (AWS::SESV2::ContactAttributeType | ::String), "Type", converter: AWS::SESV2::Converters::ContactAttributeType, required: true

    # **Required.**
    # The status of the attribute. The following are the possible values:
    #
    # - `PENDING` – Amazon SES API v2 is indexing the existing contacts of
    #   the contact list for this attribute. You can't filter contacts by
    #   the attribute yet.
    # - `ACTIVE` – You can filter contacts by the attribute.
    member status : (AWS::SESV2::ContactAttributesSchemaStatus | ::String), "Status", converter: AWS::SESV2::Converters::ContactAttributesSchemaStatus, required: true

    define_shape_methods
  end

  # The status of an attribute in the contact attributes schema of a contact
  # list: `PENDING` or `ACTIVE`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ContactAttributesSchemaStatus, ContactAttributesSchemaStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::ContactLanguage, ContactLanguage,
    {En, "EN", ""},
    {Ja, "JA", ""},
  )

  # A list that contains contacts that have subscribed to a particular topic
  # or topics.
  class ContactList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName"

    # A timestamp noting the last time the contact list was updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An object that contains details about the action of a contact list.
  class ContactListDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName", required: true

    # **Required.**
    # >The type of action to perform on the addresses. The following are the
    # possible values:
    #
    # - PUT: add the addresses to the contact list. If the record already
    #   exists, it will override it with the new value.
    # - DELETE: remove the addresses from the contact list.
    member contact_list_import_action : (AWS::SESV2::ContactListImportAction | ::String), "ContactListImportAction", converter: AWS::SESV2::Converters::ContactListImportAction, required: true

    # The email address validation options for the import job. Use these
    # options to import only the contacts whose email addresses meet a
    # confidence threshold. You can specify these options only when
    # `ContactListImportAction` is `PUT`. Otherwise, Amazon SES API v2
    # rejects the request with a `BadRequestException`.
    member email_address_validation : AWS::SESV2::EmailAddressValidation, "EmailAddressValidation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::ContactListImportAction, ContactListImportAction,
    {Delete, "DELETE", ""},
    {Put, "PUT", ""},
  )

  # Specifies the contact list, and optionally the topic, that Amazon SES
  # applies to emails that you send using a configuration set. This is a union
  # type, so you specify exactly one of its members.
  #
  # For each email that you send, the `SubscriptionManagement` setting of the
  # topic determines whether Amazon SES manages subscriptions for the email.
  #
  # While a configuration set uses a contact list, a `DeleteContactList`
  # request for that list fails with a `BadRequestException`. While a
  # configuration set uses a topic, an `UpdateContactList` request that
  # removes that topic fails with a `BadRequestException`. To release the
  # list, set each configuration set that uses it to `NoContactListOptions`,
  # or delete the configuration set. To release the topic, set each
  # configuration set that uses it to `NoContactListOptions` or to a different
  # topic, or delete the configuration set.
  module ContactListOptions
    module Readers
      define_variant_readers(
        {as_no_contact_list_options, Variants::NoContactListOptions, AWS::SESV2::NoContactListOptions},
        {as_list_management_options, Variants::ListManagementOptions, AWS::SESV2::ConfigurationSetListManagementOptions},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies that Amazon SES applies no contact list or topic to emails
      # that you send using the configuration set.
      class NoContactListOptions
        getter value : AWS::SESV2::NoContactListOptions

        def initialize(@value : AWS::SESV2::NoContactListOptions)
        end

        include Readers
        override_variant_reader(as_no_contact_list_options, AWS::SESV2::NoContactListOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SESV2::NoContactListOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The contact list, and optionally the topic, to apply to emails that
      # you send using the configuration set.
      class ListManagementOptions
        getter value : AWS::SESV2::ConfigurationSetListManagementOptions

        def initialize(@value : AWS::SESV2::ConfigurationSetListManagementOptions)
        end

        include Readers
        override_variant_reader(as_list_management_options, AWS::SESV2::ConfigurationSetListManagementOptions)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SESV2::ConfigurationSetListManagementOptions.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::NoContactListOptions | Variants::ListManagementOptions | Unknown

    define_variant_factories(
      {no_contact_list_options, NoContactListOptions, AWS::SESV2::NoContactListOptions},
      {list_management_options, ListManagementOptions, AWS::SESV2::ConfigurationSetListManagementOptions},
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
                 when "NoContactListOptions"  then Variants::NoContactListOptions.new(pull)
                 when "ListManagementOptions" then Variants::ListManagementOptions.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContactListOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContactListOptions",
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
              in Variants::NoContactListOptions  then "NoContactListOptions"
              in Variants::ListManagementOptions then "ListManagementOptions"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SESV2::ContactListOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::SESV2::ContactListOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SESV2::ContactListOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SESV2::ContactListOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SESV2::ContactListOptions.to_json(__v, json) } }
        end
      end
    end
  end

  # An object that represents the content of the email, and optionally a
  # character set specification.
  class Content
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content of the message itself.
    member data : ::String, "Data", required: true

    # The character set for the content. Because of the constraints of the
    # SMTP protocol, Amazon SES uses 7-bit ASCII by default. If the text
    # includes characters outside of the ASCII range, you have to specify a
    # character set. For example, you could specify `UTF-8`, `ISO-8859-1`,
    # or `Shift_JIS`.
    member charset : ::String, "Charset"

    define_shape_methods
  end

  # A request to add an event destination to a configuration set.
  class CreateConfigurationSetEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set .
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # **Required.**
    # A name that identifies the event destination within the configuration
    # set.
    member event_destination_name : ::String, "EventDestinationName", required: true

    # **Required.**
    # An object that defines the event destination.
    member event_destination : AWS::SESV2::EventDestinationDefinition, "EventDestination", required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class CreateConfigurationSetEventDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to create a configuration set.
  class CreateConfigurationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set. The name can contain up to 64
    # alphanumeric characters, including letters, numbers, hyphens (-) and
    # underscores (_) only.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # An object that defines the open and click tracking options for emails
    # that you send using the configuration set.
    member tracking_options : AWS::SESV2::TrackingOptions, "TrackingOptions"

    # An object that defines the dedicated IP pool that is used to send
    # emails that you send using the configuration set.
    member delivery_options : AWS::SESV2::DeliveryOptions, "DeliveryOptions"

    # An object that defines whether or not Amazon SES collects reputation
    # metrics for the emails that you send that use the configuration set.
    member reputation_options : AWS::SESV2::ReputationOptions, "ReputationOptions"

    # An object that defines whether or not Amazon SES can send email that
    # you send using the configuration set.
    member sending_options : AWS::SESV2::SendingOptions, "SendingOptions"

    # An array of objects that define the tags (keys and values) to
    # associate with the configuration set.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # An object that contains information about the suppression list
    # preferences for the configuration set. You can optionally include a
    # `SuppressionScope` to override the tenant or account suppression scope
    # for emails sent using this configuration set.
    member suppression_options : AWS::SESV2::SuppressionOptions, "SuppressionOptions"

    # An object that defines the VDM options for emails that you send using
    # the configuration set.
    member vdm_options : AWS::SESV2::VdmOptions, "VdmOptions"

    # An object that defines the MailManager archiving options for emails
    # that you send using the configuration set.
    member archiving_options : AWS::SESV2::ArchivingOptions, "ArchivingOptions"

    # The message security options to apply to the configuration set, such
    # as the signing scheme used for messages that you send with the
    # configuration set.
    member message_security_options : AWS::SESV2::MessageSecurityOptions, "MessageSecurityOptions"

    # An object that contains the contact list, and optionally the topic,
    # that Amazon SES applies to emails that you send using the
    # configuration set.
    #
    # If the contact list or the topic that you specify doesn't exist, the
    # request fails with a `NotFoundException`.
    #
    # When you specify a contact list, Amazon SES API v2 authorizes the
    # request against both the configuration set and the contact list. Your
    # IAM policy must allow `ses:CreateConfigurationSet` on the contact
    # list's ARN as well as on the configuration set's ARN. Otherwise, the
    # request fails with an `AccessDeniedException`.
    member contact_list_options : AWS::SESV2::ContactListOptions::Type, "ContactListOptions", converter: AWS::SESV2::ContactListOptions

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class CreateConfigurationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateContactListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName", required: true

    # An interest group, theme, or label within a list. A contact list can
    # have multiple topics.
    member topics : ::Array(AWS::SESV2::Topic), "Topics"

    # A description of what the contact list is about.
    member description : ::String, "Description"

    # The tags associated with a contact list.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # The contact attributes schema of the contact list. The schema maps
    # each attribute name to its type. If you don't specify a schema, or you
    # specify an empty map, the contact list has no schema. Each attribute
    # that you declare is `ACTIVE` as soon as the contact list is created.
    #
    # The schema can have a maximum of 20 attributes. An attribute name can
    # have from 1 to 64 characters. It can't contain spaces or other
    # separator characters, control or format characters, private-use or
    # unassigned characters, or a dollar sign ($). It can't start with
    # `ses:`. An attribute can't be named `*`, because `ListContacts`
    # reserves that name in `AttributesToGet`. Each type must be `STRING`,
    # `NUMBER`, `BOOLEAN`, or `DATE`. Amazon SES API v2 rejects a schema
    # that doesn't meet these requirements with a `BadRequestException`.
    #
    # In an attribute name, a period (.) separates nesting levels. For
    # example, `address.city` names the `city` value inside `address`,
    # written as `{"address": {"city": ...}}`. A name can have at most 5
    # levels, a level can't be empty or contain `[`, `]`, or `\`, and a
    # level can't have whitespace at its start or end. In a schema, a name
    # can't also be the parent of another name, such as `address` together
    # with `address.city`.
    member attributes_schema : ::Hash(::String, (AWS::SESV2::ContactAttributeType | ::String)), "AttributesSchema", converter: ::JSON::HashValueConverter(AWS::SESV2::Converters::ContactAttributeType)

    define_shape_methods
  end

  class CreateContactListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list to which the contact should be added.
    member contact_list_name : ::String, "ContactListName", ignore_serialize: true, required: true, http: {location: :label, wire: "ContactListName"}

    # **Required.**
    # The contact's email address.
    member email_address : ::String, "EmailAddress", required: true

    # The contact's preferences for being opted-in to or opted-out of
    # topics.
    member topic_preferences : ::Array(AWS::SESV2::TopicPreference), "TopicPreferences"

    # A boolean value status noting if the contact is unsubscribed from all
    # contact list topics.
    member unsubscribe_all : ::Bool, "UnsubscribeAll"

    # The attribute data attached to a contact. The value can have a maximum
    # of 1,000 characters.
    #
    # If the contact list has a non-empty contact attributes schema, Amazon
    # SES API v2 rejects the request with a `BadRequestException` and
    # doesn't create the contact in any of the following cases:
    #
    # - The attribute data isn't a single JSON object. Amazon SES API v2
    #   rejects duplicate keys.
    # - The attribute data has a key, at any nesting level, that isn't in
    #   the schema.
    # - A schema attribute's value isn't of its declared type. Attribute
    #   values can't be arrays. To store several values, use separate
    #   attributes.
    # - A nested schema attribute is sent as one dotted key, such as
    #   `{"address.city": "Seattle"}` instead of `{"address": {"city":
    #   "Seattle"}}`.
    #
    # Schema attributes are optional, and a null value counts as an absent
    # attribute.
    member attributes_data : ::String, "AttributesData"

    # The default subscription status of the contact. If you don't specify a
    # value, the contact uses `INHERIT`.
    member default_subscription_status : (AWS::SESV2::DefaultContactSubscriptionStatus | ::String), "DefaultSubscriptionStatus", converter: AWS::SESV2::Converters::DefaultContactSubscriptionStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contact_list_name="
      @contact_list_name.inspect(io)
      io << ", email_address="
      @email_address.inspect(io)
      io << ", topic_preferences="
      @topic_preferences.inspect(io)
      io << ", unsubscribe_all="
      @unsubscribe_all.inspect(io)
      io << ", attributes_data="
      io << "[REDACTED]"
      io << ", default_subscription_status="
      @default_subscription_status.inspect(io)
      io << ">"
    end
  end

  class CreateContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to create a custom verification email template.
  class CreateCustomVerificationEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom verification email template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The email address that the custom verification email is sent from.
    member from_email_address : ::String, "FromEmailAddress", required: true

    # **Required.**
    # The subject line of the custom verification email.
    member template_subject : ::String, "TemplateSubject", required: true

    # **Required.**
    # The content of the custom verification email. The total size of the
    # email must be less than 10 MB. The message body may contain HTML, with
    # some limitations. For more information, see [Custom verification email
    # frequently asked
    # questions](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom-faq)
    # in the *Amazon SES Developer Guide*.
    member template_content : ::String, "TemplateContent", required: true

    # An array of objects that define the tags (keys and values) to
    # associate with the custom verification email template.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # **Required.**
    # The URL that the recipient of the verification email is sent to if his
    # or her address is successfully verified.
    member success_redirection_url : ::String, "SuccessRedirectionURL", required: true

    # **Required.**
    # The URL that the recipient of the verification email is sent to if his
    # or her address is not successfully verified.
    member failure_redirection_url : ::String, "FailureRedirectionURL", required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class CreateCustomVerificationEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to create a new dedicated IP pool.
  class CreateDedicatedIpPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dedicated IP pool.
    member pool_name : ::String, "PoolName", required: true

    # An object that defines the tags (keys and values) that you want to
    # associate with the pool.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # The type of scaling mode.
    member scaling_mode : (AWS::SESV2::ScalingMode | ::String), "ScalingMode", converter: AWS::SESV2::Converters::ScalingMode

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class CreateDedicatedIpPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to perform a predictive inbox placement test. Predictive inbox
  # placement tests can help you predict how your messages will be handled
  # by various email providers around the world. When you perform a
  # predictive inbox placement test, you provide a sample message that
  # contains the content that you plan to send to your customers. We send
  # that message to special email addresses spread across several major
  # email providers around the world. The test takes about 24 hours to
  # complete. When the test is complete, you can use the
  # `GetDeliverabilityTestReport` operation to view the results of the test.
  class CreateDeliverabilityTestReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique name that helps you to identify the predictive inbox
    # placement test when you retrieve the results.
    member report_name : ::String, "ReportName"

    # **Required.**
    # The email address that the predictive inbox placement test email was
    # sent from.
    member from_email_address : ::String, "FromEmailAddress", required: true

    # **Required.**
    # The HTML body of the message that you sent when you performed the
    # predictive inbox placement test.
    member content : AWS::SESV2::EmailContent, "Content", required: true

    # An array of objects that define the tags (keys and values) that you
    # want to associate with the predictive inbox placement test.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    define_shape_methods
  end

  # Information about the predictive inbox placement test that you created.
  class CreateDeliverabilityTestReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique string that identifies the predictive inbox placement test.
    member report_id : ::String, "ReportId", required: true

    # **Required.**
    # The status of the predictive inbox placement test. If the status is
    # `IN_PROGRESS`, then the predictive inbox placement test is currently
    # running. Predictive inbox placement tests are usually complete within
    # 24 hours of creating the test. If the status is `COMPLETED`, then the
    # test is finished, and you can use the `GetDeliverabilityTestReport`
    # operation to view the results of the test.
    member deliverability_test_status : (AWS::SESV2::DeliverabilityTestStatus | ::String), "DeliverabilityTestStatus", converter: AWS::SESV2::Converters::DeliverabilityTestStatus, required: true

    define_shape_methods
  end

  # A request to create a DNS setup URL for a domain identity. Supply one
  # block for each Domain Name System (DNS) record set that you want to
  # request. You must supply at least one of `Dkim`, `MailFrom`, `Dmarc`,
  # `Tracking`, or `Bimi`. If you don't, the request returns a
  # `BadRequestException`. Every record uses a name at or below the domain
  # identity.
  class CreateDnsSetupUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain identity that the DNS records apply to. This must be a
    # domain identity in your account.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # Include this block to request the Easy DKIM CNAME records for the
    # identity.
    member dkim : AWS::SESV2::DnsSetupDkim, "Dkim"

    # Include this block to request the MX and Sender Policy Framework (SPF)
    # records for the identity's custom MAIL FROM domain.
    member mail_from : AWS::SESV2::DnsSetupMailFrom, "MailFrom"

    # Include this block to request a Domain-based Message Authentication,
    # Reporting, and Conformance (DMARC) record for the identity. Amazon SES
    # leaves this record out when a DMARC record already exists at the
    # identity, or at a parent domain whose DMARC policy a receiver would
    # apply.
    member dmarc : AWS::SESV2::DnsSetupDmarc, "Dmarc"

    # Include this block to request the open and click tracking CNAME record
    # for the identity, at the subdomain that you specify.
    member tracking : AWS::SESV2::DnsSetupTracking, "Tracking"

    # Include this block to request a Brand Indicators for Message
    # Identification (BIMI) record for the identity, at `default._bimi`
    # below the domain identity. Amazon SES leaves this record out when a
    # BIMI record already exists there, or is inherited from the identity's
    # organizational domain.
    member bimi : AWS::SESV2::DnsSetupBimi, "Bimi"

    define_shape_methods
  end

  # The result of a `CreateDnsSetupUrl` request. The `SetupRecords` field
  # reports the outcome for each requested record set. The `SetupUrl` field
  # is present only when at least one record set is `INCLUDED`.
  class CreateDnsSetupUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The outcome for each requested record set. There is one entry for each
    # block that you supplied in the request.
    member setup_records : AWS::SESV2::DnsSetupRecords, "SetupRecords", required: true

    # The setup URL to open at the DNS provider to approve the record
    # updates. This field is present only when at least one requested record
    # set is `INCLUDED`.
    member setup_url : ::String, "SetupUrl"

    # This field contains the name of the DNS provider that Amazon SES
    # identified for the domain.
    member dns_provider : ::String, "DnsProvider"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " setup_records="
      @setup_records.inspect(io)
      io << ", setup_url="
      io << "[REDACTED]"
      io << ", dns_provider="
      @dns_provider.inspect(io)
      io << ">"
    end
  end

  # Represents a request to create a sending authorization policy for an
  # identity. Sending authorization is an Amazon SES feature that enables
  # you to authorize other senders to use your identities. For information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization-identity-owner-tasks-management.html).
  class CreateEmailIdentityPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # **Required.**
    # The name of the policy.
    #
    # The policy name cannot exceed 64 characters and can only include
    # alphanumeric characters, dashes, and underscores.
    member policy_name : ::String, "PolicyName", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyName"}

    # **Required.**
    # The text of the policy in JSON format. The policy cannot exceed 4 KB.
    #
    # For information about the syntax of sending authorization policies,
    # see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization-policies.html).
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class CreateEmailIdentityPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to begin the verification process for an email identity (an
  # email address or domain).
  class CreateEmailIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email address or domain to verify.
    member email_identity : ::String, "EmailIdentity", required: true

    # An array of objects that define the tags (keys and values) to
    # associate with the email identity.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # If your request includes this object, Amazon SES configures the
    # identity to use Bring Your Own DKIM (BYODKIM) for DKIM authentication
    # purposes, or, configures the key length to be used for [Easy
    # DKIM](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html).
    #
    # You can only specify this object if the email identity is a domain, as
    # opposed to an address.
    member dkim_signing_attributes : AWS::SESV2::DkimSigningAttributes, "DkimSigningAttributes"

    # The configuration set to use by default when sending from this
    # identity. Note that any configuration set defined in the email sending
    # request takes precedence.
    member configuration_set_name : ::String, "ConfigurationSetName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email_identity="
      @email_identity.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", dkim_signing_attributes="
      io << "[REDACTED]"
      io << ", configuration_set_name="
      @configuration_set_name.inspect(io)
      io << ">"
    end
  end

  # If the email identity is a domain, this object contains information
  # about the DKIM verification status for the domain.
  #
  # If the email identity is an email address, this object is empty.
  class CreateEmailIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email identity type. Note: the `MANAGED_DOMAIN` identity type is
    # not supported.
    member identity_type : (AWS::SESV2::IdentityType | ::String), "IdentityType", converter: AWS::SESV2::Converters::IdentityType

    # Specifies whether or not the identity is verified. You can only send
    # email from verified email addresses or domains. For more information
    # about verifying identities, see the [Amazon Pinpoint User
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/userguide/channels-email-manage-verify.html).
    member verified_for_sending_status : ::Bool, "VerifiedForSendingStatus", default: false

    # An object that contains information about the DKIM attributes for the
    # identity.
    member dkim_attributes : AWS::SESV2::DkimAttributes, "DkimAttributes"

    define_shape_methods
  end

  # Represents a request to create an email template. For more information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html).
  class CreateEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The content of the email template, composed of a subject line, an HTML
    # part, and a text-only part.
    member template_content : AWS::SESV2::EmailTemplateContent, "TemplateContent", required: true

    # An array of objects that define the tags (keys and values) to
    # associate with the email template.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class CreateEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to create an export job from a data source to a
  # data destination.
  class CreateExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data source for the export job.
    member export_data_source : AWS::SESV2::ExportDataSource, "ExportDataSource", required: true

    # **Required.**
    # The destination for the export job. Specify only `DataFormat`. Do not
    # include `S3Url` in this request. SES writes the export file to a
    # location that it manages and returns the download URL in
    # `GetExportJob`.
    member export_destination : AWS::SESV2::ExportDestination, "ExportDestination", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " export_data_source="
      io << "[REDACTED]"
      io << ", export_destination="
      @export_destination.inspect(io)
      io << ">"
    end
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class CreateExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string that represents the export job ID.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  # Represents a request to create an import job from a data source for a
  # data destination.
  class CreateImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination for the import job.
    member import_destination : AWS::SESV2::ImportDestination, "ImportDestination", required: true

    # **Required.**
    # The data source for the import job.
    member import_data_source : AWS::SESV2::ImportDataSource, "ImportDataSource", required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class CreateImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string that represents the import job ID.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  # Represents a request to create a multi-region endpoint
  # (global-endpoint).
  class CreateMultiRegionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the multi-region endpoint (global-endpoint).
    member endpoint_name : ::String, "EndpointName", required: true

    # **Required.**
    # Contains details of a multi-region endpoint (global-endpoint) being
    # created.
    member details : AWS::SESV2::Details, "Details", required: true

    # An array of objects that define the tags (keys and values) to
    # associate with the multi-region endpoint (global-endpoint).
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class CreateMultiRegionEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A status of the multi-region endpoint (global-endpoint) right after
    # the create request.
    #
    # - `CREATING` – The resource is being provisioned.
    # - `READY` – The resource is ready to use.
    # - `FAILED` – The resource failed to be provisioned.
    # - `DELETING` – The resource is being deleted as requested.
    member status : (AWS::SESV2::Status | ::String), "Status", converter: AWS::SESV2::Converters::Status

    # The ID of the multi-region endpoint (global-endpoint).
    member endpoint_id : ::String, "EndpointId"

    define_shape_methods
  end

  # Represents a request to create a tenant.
  #
  # *Tenants* are logical containers that group related SES resources
  # together. Each tenant can have its own set of resources like email
  # identities, configuration sets, and templates, along with reputation
  # metrics and sending status. This helps isolate and manage email sending
  # for different customers or business units within your Amazon SES API v2
  # account.
  class CreateTenantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tenant to create. The name can contain up to 64
    # alphanumeric characters, including letters, numbers, hyphens (-) and
    # underscores (_) only.
    member tenant_name : ::String, "TenantName", required: true

    # An array of objects that define the tags (keys and values) to
    # associate with the tenant
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # An object that contains information about the suppression list
    # preferences for the tenant. Use this to configure tenant-level
    # suppression at creation time.
    member suppression_attributes : AWS::SESV2::TenantSuppressionAttributes, "SuppressionAttributes"

    define_shape_methods
  end

  # Represents a request to associate a resource with a tenant.
  #
  # Resources can be email identities, configuration sets, or email
  # templates. When you associate a resource with a tenant, you can use that
  # resource when sending emails on behalf of that tenant.
  class CreateTenantResourceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tenant to associate the resource with.
    member tenant_name : ::String, "TenantName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to associate with the
    # tenant.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class CreateTenantResourceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about a newly created tenant.
  class CreateTenantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the tenant.
    member tenant_name : ::String, "TenantName"

    # A unique identifier for the tenant.
    member tenant_id : ::String, "TenantId"

    # The Amazon Resource Name (ARN) of the tenant.
    member tenant_arn : ::String, "TenantArn"

    # The date and time when the tenant was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # An array of objects that define the tags (keys and values) associated
    # with the tenant.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # The status of email sending capability for the tenant.
    member sending_status : (AWS::SESV2::SendingStatus | ::String), "SendingStatus", converter: AWS::SESV2::Converters::SendingStatus

    member suppression_attributes : AWS::SESV2::TenantSuppressionAttributes, "SuppressionAttributes"

    define_shape_methods
  end

  # Contains information about a custom verification email template.
  class CustomVerificationEmailTemplateMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the custom verification email template.
    member template_name : ::String, "TemplateName"

    # The email address that the custom verification email is sent from.
    member from_email_address : ::String, "FromEmailAddress"

    # The subject line of the custom verification email.
    member template_subject : ::String, "TemplateSubject"

    # The URL that the recipient of the verification email is sent to if his
    # or her address is successfully verified.
    member success_redirection_url : ::String, "SuccessRedirectionURL"

    # The URL that the recipient of the verification email is sent to if his
    # or her address is not successfully verified.
    member failure_redirection_url : ::String, "FailureRedirectionURL"

    define_shape_methods
  end

  # An object that contains information about the volume of email sent on
  # each day of the analysis period.
  class DailyVolume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date that the DailyVolume metrics apply to, in Unix time.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # An object that contains inbox placement metrics for a specific day in
    # the analysis period.
    member volume_statistics : AWS::SESV2::VolumeStatistics, "VolumeStatistics"

    # An object that contains inbox placement metrics for a specified day in
    # the analysis period, broken out by the recipient's email provider.
    member domain_isp_placements : ::Array(AWS::SESV2::DomainIspPlacement), "DomainIspPlacements"

    define_shape_methods
  end

  # An object containing additional settings for your VDM configuration as
  # applicable to the Dashboard.
  class DashboardAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the status of your VDM engagement metrics collection. Can be
    # one of the following:
    #
    # - `ENABLED` – Amazon SES enables engagement metrics for your
    #   account.
    # - `DISABLED` – Amazon SES disables engagement metrics for your
    #   account.
    member engagement_metrics : (AWS::SESV2::FeatureStatus | ::String), "EngagementMetrics", converter: AWS::SESV2::Converters::FeatureStatus

    define_shape_methods
  end

  # An object containing additional settings for your VDM configuration as
  # applicable to the Dashboard.
  class DashboardOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the status of your VDM engagement metrics collection. Can be
    # one of the following:
    #
    # - `ENABLED` – Amazon SES enables engagement metrics for the
    #   configuration set.
    # - `DISABLED` – Amazon SES disables engagement metrics for the
    #   configuration set.
    member engagement_metrics : (AWS::SESV2::FeatureStatus | ::String), "EngagementMetrics", converter: AWS::SESV2::Converters::FeatureStatus

    define_shape_methods
  end

  # The data format of a file, can be one of the following:
  #
  # - `CSV` – A comma-separated values file.
  # - `JSON` – A JSON file.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::DataFormat, DataFormat,
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
  )

  # Contains information about a dedicated IP address that is associated
  # with your Amazon SES account.
  #
  # To learn more about requesting dedicated IP addresses, see [Requesting
  # and Relinquishing Dedicated IP
  # Addresses](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/dedicated-ip-case.html)
  # in the *Amazon SES Developer Guide*.
  class DedicatedIp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An IPv4 address.
    member ip : ::String, "Ip", required: true

    # **Required.**
    # The warm-up status of a dedicated IP address. The status can have one
    # of the following values:
    #
    # - `IN_PROGRESS` – The IP address isn't ready to use because the
    #   dedicated IP warm-up process is ongoing.
    # - `DONE` – The dedicated IP warm-up process is complete, and the IP
    #   address is ready to use.
    # - `NOT_APPLICABLE` – The warm-up status doesn't apply to this IP
    #   address. This status is used for IP addresses in managed dedicated
    #   IP pools, where Amazon SES automatically handles the warm-up
    #   process.
    member warmup_status : (AWS::SESV2::WarmupStatus | ::String), "WarmupStatus", converter: AWS::SESV2::Converters::WarmupStatus, required: true

    # **Required.**
    # Indicates the progress of your dedicated IP warm-up:
    #
    # - `0-100` – For standard dedicated IP addresses, this shows the
    #   warm-up completion percentage. A value of 100 means the IP address
    #   is fully warmed up and ready for use.
    # - `-1` – Appears for IP addresses in managed dedicated pools where
    #   Amazon SES automatically handles the warm-up process, making the
    #   percentage not applicable.
    member warmup_percentage : ::Int32, "WarmupPercentage", required: true

    # The name of the dedicated IP pool that the IP address is associated
    # with.
    member pool_name : ::String, "PoolName"

    define_shape_methods
  end

  # Contains information about a dedicated IP pool.
  class DedicatedIpPool
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dedicated IP pool.
    member pool_name : ::String, "PoolName", required: true

    # **Required.**
    # The type of the dedicated IP pool.
    #
    # - `STANDARD` – A dedicated IP pool where you can control which IPs
    #   are part of the pool.
    # - `MANAGED` – A dedicated IP pool where the reputation and number of
    #   IPs are automatically managed by Amazon SES.
    member scaling_mode : (AWS::SESV2::ScalingMode | ::String), "ScalingMode", converter: AWS::SESV2::Converters::ScalingMode, required: true

    define_shape_methods
  end

  # The default subscription status of a contact. It determines the
  # subscription status of the contact for a topic whose
  # `SubscriptionManagement` is `ENABLED` and for which the contact has no
  # explicit preference. It also determines whether an email whose
  # `ListManagementOptions` names the contact list and no topic reaches the
  # contact.
  #
  # - `INHERIT` – The `DefaultSubscriptionStatus` of the topic applies,
  #   and an email that names no topic reaches the contact.
  # - `OPT_OUT` – Only explicit opt-ins count. A topic for which the
  #   contact has no explicit preference is treated as `OPT_OUT`, an email
  #   that names no topic doesn't reach the contact, and
  #   `TopicDefaultPreferences` is empty.
  #
  # `UnsubscribeAll` and explicit topic preferences apply with either value.
  # For emails on a topic whose `SubscriptionManagement` is `DISABLED`,
  # Amazon SES doesn't check this value. Sending an email never changes this
  # value. The `TopicFilter` of `ListContacts` doesn't use this value.
  #
  # A contact that Amazon SES adds to a contact list from an email on a
  # topic whose `SubscriptionManagement` is `DISABLED` has the value
  # `OPT_OUT`. Amazon SES deletes that contact at its `ContactExpiryTime`,
  # unless you set the value to `INHERIT` or the contact opts in to a topic.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::DefaultContactSubscriptionStatus, DefaultContactSubscriptionStatus,
    {Inherit, "INHERIT", ""},
    {OptOut, "OPT_OUT", ""},
  )

  # Specifies the default signing scheme, in which Amazon SES API v2 doesn't
  # apply S/MIME signing to messages sent with the configuration set.
  class DefaultSigningScheme
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # A request to delete an event destination from a configuration set.
  class DeleteConfigurationSetEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set that contains the event destination
    # to delete.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # **Required.**
    # The name of the event destination to delete.
    member event_destination_name : ::String, "EventDestinationName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventDestinationName"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class DeleteConfigurationSetEventDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to delete a configuration set.
  class DeleteConfigurationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class DeleteConfigurationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteContactListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName", ignore_serialize: true, required: true, http: {location: :label, wire: "ContactListName"}

    define_shape_methods
  end

  class DeleteContactListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list from which the contact should be removed.
    member contact_list_name : ::String, "ContactListName", ignore_serialize: true, required: true, http: {location: :label, wire: "ContactListName"}

    # **Required.**
    # The contact's email address.
    member email_address : ::String, "EmailAddress", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailAddress"}

    define_shape_methods
  end

  class DeleteContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to delete an existing custom verification email
  # template.
  class DeleteCustomVerificationEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom verification email template that you want to
    # delete.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class DeleteCustomVerificationEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to delete a dedicated IP pool.
  class DeleteDedicatedIpPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dedicated IP pool that you want to delete.
    member pool_name : ::String, "PoolName", ignore_serialize: true, required: true, http: {location: :label, wire: "PoolName"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class DeleteDedicatedIpPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to delete a sending authorization policy for an
  # identity. Sending authorization is an Amazon SES feature that enables
  # you to authorize other senders to use your identities. For information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization-identity-owner-tasks-management.html).
  class DeleteEmailIdentityPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # **Required.**
    # The name of the policy.
    #
    # The policy name cannot exceed 64 characters and can only include
    # alphanumeric characters, dashes, and underscores.
    member policy_name : ::String, "PolicyName", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyName"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class DeleteEmailIdentityPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to delete an existing email identity. When you delete an
  # identity, you lose the ability to send email from that identity. You can
  # restore your ability to send email by completing the verification
  # process for the identity again.
  class DeleteEmailIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identity (that is, the email address or domain) to delete.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class DeleteEmailIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to delete an email template. For more information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html).
  class DeleteEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the template to be deleted.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class DeleteEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to delete a multi-region endpoint
  # (global-endpoint).
  class DeleteMultiRegionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the multi-region endpoint (global-endpoint) to be deleted.
    member endpoint_name : ::String, "EndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointName"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class DeleteMultiRegionEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A status of the multi-region endpoint (global-endpoint) right after
    # the delete request.
    #
    # - `CREATING` – The resource is being provisioned.
    # - `READY` – The resource is ready to use.
    # - `FAILED` – The resource failed to be provisioned.
    # - `DELETING` – The resource is being deleted as requested.
    member status : (AWS::SESV2::Status | ::String), "Status", converter: AWS::SESV2::Converters::Status

    define_shape_methods
  end

  # A request to remove an email address from the suppression list for your
  # account or for a specific tenant.
  class DeleteSuppressedDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The suppressed email destination to remove from the suppression list
    # for your account or for the specified tenant.
    member email_address : ::String, "EmailAddress", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailAddress"}

    # The name of the tenant whose suppression list you want to remove the
    # address from. If you omit this parameter, the address is removed from
    # the account-level suppression list.
    member tenant_name : ::String, "TenantName", ignore_serialize: true, http: {location: :query, wire: "TenantName"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class DeleteSuppressedDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to delete a tenant.
  class DeleteTenantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tenant to delete.
    member tenant_name : ::String, "TenantName", required: true

    define_shape_methods
  end

  # Represents a request to delete an association between a tenant and a
  # resource.
  class DeleteTenantResourceAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tenant to remove the resource association from.
    member tenant_name : ::String, "TenantName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove from the
    # tenant association.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class DeleteTenantResourceAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class DeleteTenantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The current status of your Deliverability dashboard subscription. If
  # this value is `PENDING_EXPIRATION`, your subscription is scheduled to
  # expire at the end of the current calendar month.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::DeliverabilityDashboardAccountStatus, DeliverabilityDashboardAccountStatus,
    {Active, "ACTIVE", ""},
    {PendingExpiration, "PENDING_EXPIRATION", ""},
    {Disabled, "DISABLED", ""},
  )

  # An object that contains metadata related to a predictive inbox placement
  # test.
  class DeliverabilityTestReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique string that identifies the predictive inbox placement test.
    member report_id : ::String, "ReportId"

    # A name that helps you identify a predictive inbox placement test
    # report.
    member report_name : ::String, "ReportName"

    # The subject line for an email that you submitted in a predictive inbox
    # placement test.
    member subject : ::String, "Subject"

    # The sender address that you specified for the predictive inbox
    # placement test.
    member from_email_address : ::String, "FromEmailAddress"

    # The date and time when the predictive inbox placement test was
    # created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The status of the predictive inbox placement test. If the status is
    # `IN_PROGRESS`, then the predictive inbox placement test is currently
    # running. Predictive inbox placement tests are usually complete within
    # 24 hours of creating the test. If the status is `COMPLETED`, then the
    # test is finished, and you can use the `GetDeliverabilityTestReport`
    # operation to view the results of the test.
    member deliverability_test_status : (AWS::SESV2::DeliverabilityTestStatus | ::String), "DeliverabilityTestStatus", converter: AWS::SESV2::Converters::DeliverabilityTestStatus

    define_shape_methods
  end

  # The status of a predictive inbox placement test. If the status is
  # `IN_PROGRESS`, then the predictive inbox placement test is currently
  # running. Predictive inbox placement tests are usually complete within 24
  # hours of creating the test. If the status is `COMPLETED`, then the test
  # is finished, and you can use the `GetDeliverabilityTestReport` operation
  # to view the results of the test.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::DeliverabilityTestStatus, DeliverabilityTestStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
  )

  # The delivery attributes that apply to your Amazon SES account in the
  # current Amazon Web Services Region.
  class DeliveryAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The shared pool delivery mode for your Amazon SES account in the
    # current Amazon Web Services Region. This mode applies to email that
    # you send from shared IP addresses. Can be one of the following:
    #
    # - `GLOBAL` – Amazon SES delivers from your sending Region first and,
    #   when it improves your deliverability, also uses Amazon SES shared IP
    #   addresses with established sending history in other Amazon Web
    #   Services Regions within the same Amazon Web Services partition.
    # - `REGIONAL` – Amazon SES delivers your email only from shared IP
    #   addresses in your sending Region.
    #
    # Accounts that start sending in a Region on or after the launch of
    # Global Shared Delivery use `GLOBAL` in that Region.
    member shared_pool_delivery_mode : (AWS::SESV2::AccountSharedPoolDeliveryMode | ::String), "SharedPoolDeliveryMode", converter: AWS::SESV2::Converters::AccountSharedPoolDeliveryMode

    define_shape_methods
  end

  # The type of delivery events:
  #
  # - `SEND` - The send request was successful and SES will attempt to
  #   deliver the message to the recipient’s mail server. (If
  #   account-level or global suppression is being used, SES will still
  #   count it as a send, but delivery is suppressed.)
  # - `DELIVERY` - SES successfully delivered the email to the recipient's
  #   mail server. Excludes deliveries to the mailbox simulator and emails
  #   addressed to more than one recipient.
  # - `TRANSIENT_BOUNCE` - Feedback received for delivery failures excluding
  #   issues with non-existent mailboxes. Excludes bounces from the mailbox
  #   simulator, and those from emails addressed to more than one recipient.
  # - `PERMANENT_BOUNCE` - Feedback received for emails sent to non-existent
  #   mailboxes. Excludes bounces from the mailbox simulator, those
  #   originating from your account-level suppression list (if enabled), and
  #   those from emails addressed to more than one recipient.
  # - `UNDETERMINED_BOUNCE` - SES was unable to determine the bounce reason.
  # - `COMPLAINT` - Complaint received for the email. This excludes
  #   complaints from the mailbox simulator, those originating from your
  #   account-level suppression list (if enabled), and those from emails
  #   addressed to more than one recipient.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::DeliveryEventType, DeliveryEventType,
    {Send, "SEND", ""},
    {Delivery, "DELIVERY", ""},
    {TransientBounce, "TRANSIENT_BOUNCE", ""},
    {PermanentBounce, "PERMANENT_BOUNCE", ""},
    {UndeterminedBounce, "UNDETERMINED_BOUNCE", ""},
    {Complaint, "COMPLAINT", ""},
  )

  # The delivery options that apply to email that you send with a
  # configuration set. They include the dedicated IP pool, the TLS policy,
  # the maximum delivery time, and the shared pool delivery mode.
  class DeliveryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether messages that use the configuration set are required
    # to use Transport Layer Security (TLS). If the value is `REQUIRE`,
    # messages are only delivered if a TLS connection can be established. If
    # the value is `OPTIONAL`, messages can be delivered in plain text if a
    # TLS connection can't be established.
    member tls_policy : (AWS::SESV2::TlsPolicy | ::String), "TlsPolicy", converter: AWS::SESV2::Converters::TlsPolicy

    # The name of the dedicated IP pool to associate with the configuration
    # set.
    member sending_pool_name : ::String, "SendingPoolName"

    # The maximum amount of time, in seconds, that Amazon SES API v2 will
    # attempt delivery of email. If specified, the value must greater than
    # or equal to 300 seconds (5 minutes) and less than or equal to 50400
    # seconds (840 minutes).
    member max_delivery_seconds : ::Int64, "MaxDeliverySeconds"

    # The shared pool delivery mode for email that you send with the
    # configuration set from shared IP addresses. This setting overrides the
    # shared pool delivery mode of your account. Can be one of the
    # following:
    #
    # - `GLOBAL` – Amazon SES delivers from your sending Region first and,
    #   when it improves your deliverability, also uses Amazon SES shared IP
    #   addresses with established sending history in other Amazon Web
    #   Services Regions within the same Amazon Web Services partition.
    # - `REGIONAL` – Amazon SES delivers your email only from shared IP
    #   addresses in your sending Region.
    # - `ACCOUNT` – The configuration set uses the shared pool delivery
    #   mode of your account.
    #
    # If you don't specify a value, the configuration set uses the shared
    # pool delivery mode of your account.
    member shared_pool_delivery_mode : (AWS::SESV2::SharedPoolDeliveryMode | ::String), "SharedPoolDeliveryMode", converter: AWS::SESV2::Converters::SharedPoolDeliveryMode

    define_shape_methods
  end

  # An object that describes the recipients for an email.
  #
  # **Note:**
  #
  # Amazon SES does not support the SMTPUTF8 extension, as described in
  # [RFC6531](https://tools.ietf.org/html/rfc6531). For this reason, the
  # *local part* of a destination email address (the part of the email
  # address that precedes the @ sign) may only contain [7-bit ASCII
  # characters](https://en.wikipedia.org/wiki/Email_address#Local-part). If
  # the *domain part* of an address (the part after the @ sign) contains
  # non-ASCII characters, they must be encoded using Punycode, as described
  # in [RFC3492](https://tools.ietf.org/html/rfc3492.html).
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array that contains the email addresses of the "To" recipients for
    # the email.
    member to_addresses : ::Array(::String), "ToAddresses"

    # An array that contains the email addresses of the "CC" (carbon copy)
    # recipients for the email.
    member cc_addresses : ::Array(::String), "CcAddresses"

    # An array that contains the email addresses of the "BCC" (blind carbon
    # copy) recipients for the email.
    member bcc_addresses : ::Array(::String), "BccAddresses"

    define_shape_methods
  end

  # An object that contains configuration details of multi-region endpoint
  # (global-endpoint).
  class Details
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of route configuration details. Must contain exactly one route
    # configuration.
    member routes_details : ::Array(AWS::SESV2::RouteDetails), "RoutesDetails", required: true

    define_shape_methods
  end

  # The location where the Amazon SES API v2 finds the value of a dimension
  # to publish to Amazon CloudWatch. To use the message tags that you
  # specify using an `X-SES-MESSAGE-TAGS` header or a parameter to the
  # `SendEmail` or `SendBulkEmail` operation, choose `MESSAGE_TAG`. To use
  # your own email headers, choose `EMAIL_HEADER`. To use link tags, choose
  # `LINK_TAG`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::DimensionValueSource, DimensionValueSource,
    {MessageTag, "MESSAGE_TAG", ""},
    {EmailHeader, "EMAIL_HEADER", ""},
    {LinkTag, "LINK_TAG", ""},
  )

  # A request to remove the association between an S/MIME certificate and an
  # email identity.
  class DisassociateEmailIdentityCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity whose certificate association you want to remove.
    member email_identity : ::String, "EmailIdentity", required: true

    # The email address whose certificate association you want to remove.
    # This value is required when the email identity is a domain. When the
    # email identity is an email address, this value is optional.
    member from_address : ::String, "FromAddress"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class DisassociateEmailIdentityCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An object that contains information about the DKIM authentication status
  # for an email identity.
  #
  # Amazon SES determines the authentication status by searching for
  # specific records in the DNS configuration for the domain. If you used
  # [Easy
  # DKIM](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html)
  # to set up DKIM authentication, Amazon SES tries to find three unique
  # CNAME records in the DNS configuration for your domain. If you provided
  # a public key to perform DKIM authentication, Amazon SES tries to find a
  # TXT record that uses the selector that you specified. The value of the
  # TXT record must be a public key that's paired with the private key that
  # you specified in the process of creating the identity
  class DkimAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the value is `true`, then the messages that you send from the
    # identity are signed using DKIM. If the value is `false`, then the
    # messages that you send from the identity aren't DKIM-signed.
    member signing_enabled : ::Bool, "SigningEnabled", default: false

    # Describes whether or not Amazon SES has successfully located the DKIM
    # records in the DNS records for the domain. The status can be one of
    # the following:
    #
    # - `PENDING` – The verification process was initiated, but Amazon SES
    #   hasn't yet detected the DKIM records in the DNS configuration for
    #   the domain.
    # - `SUCCESS` – The verification process completed successfully.
    # - `FAILED` – The verification process failed. This typically occurs
    #   when Amazon SES fails to find the DKIM records in the DNS
    #   configuration of the domain.
    # - `TEMPORARY_FAILURE` – A temporary issue is preventing Amazon SES
    #   from determining the DKIM authentication status of the domain.
    # - `NOT_STARTED` – The DKIM verification process hasn't been
    #   initiated for the domain.
    member status : (AWS::SESV2::DkimStatus | ::String), "Status", converter: AWS::SESV2::Converters::DkimStatus

    # If you used [Easy
    # DKIM](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html)
    # to configure DKIM authentication for the domain, then this object
    # contains a set of unique strings that you use to create a set of CNAME
    # records that you add to the DNS configuration for your domain. When
    # Amazon SES detects these records in the DNS configuration for your
    # domain, the DKIM authentication process is complete.
    #
    # If you configured DKIM authentication for the domain by providing your
    # own public-private key pair, then this object contains the selector
    # for the public key.
    #
    # Regardless of the DKIM authentication method you use, Amazon SES
    # searches for the appropriate records in the DNS configuration of the
    # domain for up to 72 hours.
    member tokens : ::Array(::String), "Tokens"

    # The hosted zone where Amazon SES publishes the DKIM public key TXT
    # records for this email identity. This value indicates the DNS zone
    # that customers must reference when configuring their CNAME records for
    # DKIM authentication.
    #
    # When configuring DKIM for your domain, create CNAME records in your
    # DNS that point to the selectors in this hosted zone. For example:
    #
    # `selector1._domainkey.yourdomain.com CNAME selector1.`
    #
    # `selector2._domainkey.yourdomain.com CNAME selector2.`
    #
    # `selector3._domainkey.yourdomain.com CNAME selector3.`
    member signing_hosted_zone : ::String, "SigningHostedZone"

    # A string that indicates how DKIM was configured for the identity.
    # These are the possible values:
    #
    # - `AWS_SES` – Indicates that DKIM was configured for the identity by
    #   using [Easy
    #   DKIM](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html).
    # - `EXTERNAL` – Indicates that DKIM was configured for the identity
    #   by using Bring Your Own DKIM (BYODKIM).
    # - `AWS_SES_` – Indicates that DKIM was configured for the identity
    #   by replicating the signing attributes of a parent identity in
    #   another Amazon Web Services Region, using [Deterministic Easy-DKIM
    #   (DEED)](https://docs.aws.amazon.com/ses/latest/dg/send-email-authentication-dkim-deed.html).
    #   is the Amazon Web Services Region of the parent identity, in
    #   uppercase with each hyphen replaced by an underscore. Amazon SES
    #   uses this format for every Amazon Web Services Region in which it
    #   supports DEED. For example, a parent identity in `us-east-1` is
    #   reported as `AWS_SES_US_EAST_1`.
    member signing_attributes_origin : (AWS::SESV2::DkimSigningAttributesOrigin | ::String), "SigningAttributesOrigin", converter: AWS::SESV2::Converters::DkimSigningAttributesOrigin

    # [Easy DKIM] The key length of the future DKIM key pair to be
    # generated. This can be changed at most once per day.
    member next_signing_key_length : (AWS::SESV2::DkimSigningKeyLength | ::String), "NextSigningKeyLength", converter: AWS::SESV2::Converters::DkimSigningKeyLength

    # [Easy DKIM] The key length of the DKIM key pair in use.
    member current_signing_key_length : (AWS::SESV2::DkimSigningKeyLength | ::String), "CurrentSigningKeyLength", converter: AWS::SESV2::Converters::DkimSigningKeyLength

    # [Easy DKIM] The last time a key pair was generated for this identity.
    member last_key_generation_timestamp : ::Time, "LastKeyGenerationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An object that contains configuration for Bring Your Own DKIM (BYODKIM),
  # or, for Easy DKIM
  class DkimSigningAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # [Bring Your Own DKIM] A string that's used to identify a public key in
    # the DNS configuration for a domain.
    member domain_signing_selector : ::String, "DomainSigningSelector"

    # [Bring Your Own DKIM] A private key that's used to generate a DKIM
    # signature.
    #
    # The private key must use 1024 or 2048-bit RSA encryption, and must be
    # encoded using base64 encoding.
    member domain_signing_private_key : ::String, "DomainSigningPrivateKey"

    # [Easy DKIM] The key length of the future DKIM key pair to be
    # generated. This can be changed at most once per day.
    member next_signing_key_length : (AWS::SESV2::DkimSigningKeyLength | ::String), "NextSigningKeyLength", converter: AWS::SESV2::Converters::DkimSigningKeyLength

    # The attribute to use for configuring DKIM for the identity depends on
    # the operation:
    #
    # - For `PutEmailIdentityDkimSigningAttributes`: - None of the values
    #   are allowed - use the
    #   [`SigningAttributesOrigin`](https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_PutEmailIdentityDkimSigningAttributes.html#SES-PutEmailIdentityDkimSigningAttributes-request-SigningAttributesOrigin)
    #   parameter instead
    # - For `CreateEmailIdentity` when replicating a parent identity's DKIM
    #   configuration: - Allowed values: All values except `AWS_SES` and
    #   `EXTERNAL`
    #
    # - `AWS_SES` – Configure DKIM for the identity by using Easy DKIM.
    # - `EXTERNAL` – Configure DKIM for the identity by using Bring Your
    #   Own DKIM (BYODKIM).
    # - `AWS_SES_` – Configure DKIM for the identity by replicating the
    #   signing attributes of a parent identity in another Amazon Web
    #   Services Region, using [Deterministic Easy-DKIM
    #   (DEED)](https://docs.aws.amazon.com/ses/latest/dg/send-email-authentication-dkim-deed.html).
    #   Replace with the Amazon Web Services Region of the parent identity,
    #   in uppercase with each hyphen replaced by an underscore. You can
    #   specify any Amazon Web Services Region in which Amazon SES supports
    #   DEED. For example, to replicate from a parent identity in
    #   `us-east-1`, specify `AWS_SES_US_EAST_1`. The parent identity must
    #   already exist in the specified Amazon Web Services Region and have
    #   Easy DKIM configured.
    member domain_signing_attributes_origin : (AWS::SESV2::DkimSigningAttributesOrigin | ::String), "DomainSigningAttributesOrigin", converter: AWS::SESV2::Converters::DkimSigningAttributesOrigin

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_signing_selector="
      @domain_signing_selector.inspect(io)
      io << ", domain_signing_private_key="
      io << "[REDACTED]"
      io << ", next_signing_key_length="
      @next_signing_key_length.inspect(io)
      io << ", domain_signing_attributes_origin="
      @domain_signing_attributes_origin.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::DkimSigningAttributesOrigin, DkimSigningAttributesOrigin,
    {AwsSes, "AWS_SES", ""},
    {External, "EXTERNAL", ""},
    {AwsSesAfSouth1, "AWS_SES_AF_SOUTH_1", ""},
    {AwsSesEuNorth1, "AWS_SES_EU_NORTH_1", ""},
    {AwsSesApSouth1, "AWS_SES_AP_SOUTH_1", ""},
    {AwsSesEuWest3, "AWS_SES_EU_WEST_3", ""},
    {AwsSesEuWest2, "AWS_SES_EU_WEST_2", ""},
    {AwsSesEuSouth1, "AWS_SES_EU_SOUTH_1", ""},
    {AwsSesEuWest1, "AWS_SES_EU_WEST_1", ""},
    {AwsSesApNortheast3, "AWS_SES_AP_NORTHEAST_3", ""},
    {AwsSesApNortheast2, "AWS_SES_AP_NORTHEAST_2", ""},
    {AwsSesMeSouth1, "AWS_SES_ME_SOUTH_1", ""},
    {AwsSesApNortheast1, "AWS_SES_AP_NORTHEAST_1", ""},
    {AwsSesIlCentral1, "AWS_SES_IL_CENTRAL_1", ""},
    {AwsSesSaEast1, "AWS_SES_SA_EAST_1", ""},
    {AwsSesCaCentral1, "AWS_SES_CA_CENTRAL_1", ""},
    {AwsSesApSoutheast1, "AWS_SES_AP_SOUTHEAST_1", ""},
    {AwsSesApSoutheast2, "AWS_SES_AP_SOUTHEAST_2", ""},
    {AwsSesApSoutheast3, "AWS_SES_AP_SOUTHEAST_3", ""},
    {AwsSesEuCentral1, "AWS_SES_EU_CENTRAL_1", ""},
    {AwsSesUsEast1, "AWS_SES_US_EAST_1", ""},
    {AwsSesUsEast2, "AWS_SES_US_EAST_2", ""},
    {AwsSesUsWest1, "AWS_SES_US_WEST_1", ""},
    {AwsSesUsWest2, "AWS_SES_US_WEST_2", ""},
    {AwsSesMeCentral1, "AWS_SES_ME_CENTRAL_1", ""},
    {AwsSesApSouth2, "AWS_SES_AP_SOUTH_2", ""},
    {AwsSesEuCentral2, "AWS_SES_EU_CENTRAL_2", ""},
    {AwsSesApSoutheast5, "AWS_SES_AP_SOUTHEAST_5", ""},
    {AwsSesCaWest1, "AWS_SES_CA_WEST_1", ""},
    {AwsSesUsGovEast1, "AWS_SES_US_GOV_EAST_1", ""},
    {AwsSesUsGovWest1, "AWS_SES_US_GOV_WEST_1", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::DkimSigningKeyLength, DkimSigningKeyLength,
    {Rsa1024Bit, "RSA_1024_BIT", ""},
    {Rsa2048Bit, "RSA_2048_BIT", ""},
  )

  # The DKIM authentication status of the identity. The status can be one of
  # the following:
  #
  # - `PENDING` – The verification process was initiated, but Amazon SES
  #   hasn't yet detected the DKIM records in the DNS configuration for the
  #   domain.
  # - `SUCCESS` – The verification process completed successfully.
  # - `FAILED` – The verification process failed. This typically occurs
  #   when Amazon SES fails to find the DKIM records in the DNS
  #   configuration of the domain.
  # - `TEMPORARY_FAILURE` – A temporary issue is preventing Amazon SES
  #   from determining the DKIM authentication status of the domain.
  # - `NOT_STARTED` – The DKIM verification process hasn't been initiated
  #   for the domain.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::DkimStatus, DkimStatus,
    {Pending, "PENDING", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {TemporaryFailure, "TEMPORARY_FAILURE", ""},
    {NotStarted, "NOT_STARTED", ""},
  )

  # Requests a BIMI record for the identity, that Amazon SES recommends at
  # `default._bimi` below the domain identity.
  class DnsSetupBimi
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTPS URL of the brand logo to reference in the BIMI record. This
    # value is required when you request a BIMI record.
    member logo_url : ::String, "LogoUrl", required: true

    # The HTTPS URL of the Verified Mark Certificate (VMC) to reference in
    # the BIMI record. This value is optional.
    member certificate_url : ::String, "CertificateUrl"

    define_shape_methods
  end

  # Requests the Easy DKIM CNAME records for the identity. To request these
  # records, include this empty structure in the request.
  class DnsSetupDkim
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Requests a DMARC record for the identity. To request this record,
  # include this empty structure in the request.
  class DnsSetupDmarc
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Requests the MX and SPF records for the identity's custom MAIL FROM
  # domain. To request these records, include this empty structure in the
  # request.
  class DnsSetupMailFrom
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct DnsSetupNotSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The DNS provider of the domain doesn't support automatic setup. This can
  # happen because Amazon SES couldn't identify a provider that offers
  # automatic setup for the domain, or the provider it found isn't one
  # Amazon SES supports.
  class DnsSetupNotSupportedException < ServiceError
    json_error DnsSetupNotSupportedExceptionPayload, message: message, message_key: "message"
  end

  # The outcome for each requested record set. There is one entry for each
  # block supplied in the request.
  class DnsSetupRecords
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The outcome for the Easy DKIM record set. This entry is present only
    # when you request DKIM. The value can be one of the following:
    #
    # - `INCLUDED` – The identity uses Easy DKIM.
    # - `SKIPPED` with the reason `EXTERNAL_KEY` – The identity doesn't
    #   use Easy DKIM for signing.
    # - `SKIPPED` with the reason `NOT_CONFIGURED` – The identity has no
    #   DKIM configured.
    member dkim : AWS::SESV2::DnsSetupRecordsResult, "Dkim"

    # The outcome for the custom MAIL FROM record set. This entry is present
    # only when you request MAIL FROM. The value can be one of the
    # following:
    #
    # - `INCLUDED` – The identity has a custom MAIL FROM domain below the
    #   identity.
    # - `SKIPPED` with the reason `NOT_CONFIGURED` – The identity has no
    #   custom MAIL FROM domain.
    # - `SKIPPED` with the reason `CONFLICT` – The custom MAIL FROM domain
    #   isn't below the identity.
    member mail_from : AWS::SESV2::DnsSetupRecordsResult, "MailFrom"

    # The outcome for the DMARC record set. This entry is present only when
    # you request DMARC. The value can be one of the following:
    #
    # - `INCLUDED` – No DMARC record exists at the identity, or at a
    #   parent domain whose DMARC policy a receiver would apply.
    # - `SKIPPED` with the reason `EXISTING_RECORD` – A DMARC record
    #   already exists there.
    # - `SKIPPED` with the reason `CONFLICT` – Amazon SES can't resolve
    #   the DNS name.
    member dmarc : AWS::SESV2::DnsSetupRecordsResult, "Dmarc"

    # The outcome for the open and click tracking record set. This entry is
    # present only when you request tracking. The value can be one of the
    # following:
    #
    # - `INCLUDED` – The tracking subdomain holds no record.
    # - `SKIPPED` with the reason `EXISTING_RECORD` – The tracking
    #   subdomain already holds a record.
    # - `SKIPPED` with the reason `CONFLICT` – The tracking subdomain is
    #   the same as the custom MAIL FROM domain, or Amazon SES can't resolve
    #   the DNS name.
    member tracking : AWS::SESV2::DnsSetupRecordsResult, "Tracking"

    # The outcome for the BIMI record set. This entry is present only when
    # you request BIMI. The value can be one of the following:
    #
    # - `INCLUDED` – No BIMI record exists at `default._bimi` below the
    #   identity or inherited from its organizational domain.
    # - `SKIPPED` with the reason `EXISTING_RECORD` – A BIMI record
    #   already exists there.
    # - `SKIPPED` with the reason `CONFLICT` – Amazon SES can't resolve
    #   the DNS name.
    member bimi : AWS::SESV2::DnsSetupRecordsResult, "Bimi"

    define_shape_methods
  end

  # Specifies whether the records for a requested set are included in the
  # URL. The value can be one of the following:
  #
  # - `INCLUDED` – The records for this set are included in the URL.
  # - `SKIPPED` – The records for this set aren't included in the URL. The
  #   `Reason` field explains why.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::DnsSetupRecordsOutcome, DnsSetupRecordsOutcome,
    {Included, "INCLUDED", ""},
    {Skipped, "SKIPPED", ""},
  )

  # The outcome for a single requested record set. The `Reason` field is
  # present only when `Outcome` is `SKIPPED`.
  class DnsSetupRecordsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether the records for this set are included in the URL.
    member outcome : (AWS::SESV2::DnsSetupRecordsOutcome | ::String), "Outcome", converter: AWS::SESV2::Converters::DnsSetupRecordsOutcome, required: true

    # The reason the record set was skipped. This field is present only when
    # `Outcome` is `SKIPPED`.
    member reason : (AWS::SESV2::DnsSetupSkipReason | ::String), "Reason", converter: AWS::SESV2::Converters::DnsSetupSkipReason

    define_shape_methods
  end

  # The reason a requested record set was skipped. The value can be one of
  # the following:
  #
  # - `EXISTING_RECORD` – The name already holds a record, which Amazon
  #   SES keeps.
  # - `CONFLICT` – Amazon SES can't include this record set. Check the
  #   conditions documented for the requested record set. Correct the
  #   conflicting configuration or resolve the DNS lookup problem, then try
  #   again.
  # - `NOT_CONFIGURED` – The identity has nothing to publish for this set,
  #   for example when it has no custom MAIL FROM domain.
  # - `EXTERNAL_KEY` – The identity doesn't use Easy DKIM for signing, and
  #   you manage its DKIM records yourself.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::DnsSetupSkipReason, DnsSetupSkipReason,
    {ExistingRecord, "EXISTING_RECORD", ""},
    {Conflict, "CONFLICT", ""},
    {NotConfigured, "NOT_CONFIGURED", ""},
    {ExternalKey, "EXTERNAL_KEY", ""},
  )

  # Requests the open and click tracking CNAME record for the identity.
  # Amazon SES recommends this record at `SubdomainPrefix` below the domain
  # identity.
  class DnsSetupTracking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subdomain where the open and click tracking record is published,
    # below the domain identity.
    member subdomain_prefix : ::String, "SubdomainPrefix", required: true

    define_shape_methods
  end

  # An object that contains the deliverability data for a specific campaign.
  # This data is available for a campaign only if the campaign sent email by
  # using a domain that the Deliverability dashboard is enabled for
  # (`PutDeliverabilityDashboardOption` operation).
  class DomainDeliverabilityCampaign
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the campaign. The Deliverability dashboard
    # automatically generates and assigns this identifier to a campaign.
    member campaign_id : ::String, "CampaignId"

    # The URL of an image that contains a snapshot of the email message that
    # was sent.
    member image_url : ::String, "ImageUrl"

    # The subject line, or title, of the email message.
    member subject : ::String, "Subject"

    # The verified email address that the email message was sent from.
    member from_address : ::String, "FromAddress"

    # The IP addresses that were used to send the email message.
    member sending_ips : ::Array(::String), "SendingIps"

    # The first time when the email message was delivered to any recipient's
    # inbox. This value can help you determine how long it took for a
    # campaign to deliver an email message.
    member first_seen_date_time : ::Time, "FirstSeenDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time when the email message was delivered to any recipient's
    # inbox. This value can help you determine how long it took for a
    # campaign to deliver an email message.
    member last_seen_date_time : ::Time, "LastSeenDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of email messages that were delivered to recipients’
    # inboxes.
    member inbox_count : ::Int64, "InboxCount"

    # The number of email messages that were delivered to recipients' spam
    # or junk mail folders.
    member spam_count : ::Int64, "SpamCount"

    # The percentage of email messages that were opened by recipients. Due
    # to technical limitations, this value only includes recipients who
    # opened the message by using an email client that supports images.
    member read_rate : ::Float64, "ReadRate", converter: AWS::JSON::Float64Converter

    # The percentage of email messages that were deleted by recipients,
    # without being opened first. Due to technical limitations, this value
    # only includes recipients who opened the message by using an email
    # client that supports images.
    member delete_rate : ::Float64, "DeleteRate", converter: AWS::JSON::Float64Converter

    # The percentage of email messages that were opened and then deleted by
    # recipients. Due to technical limitations, this value only includes
    # recipients who opened the message by using an email client that
    # supports images.
    member read_delete_rate : ::Float64, "ReadDeleteRate", converter: AWS::JSON::Float64Converter

    # The projected number of recipients that the email message was sent to.
    member projected_volume : ::Int64, "ProjectedVolume"

    # The major email providers who handled the email message.
    member esps : ::Array(::String), "Esps"

    define_shape_methods
  end

  # An object that contains information about the Deliverability dashboard
  # subscription for a verified domain that you use to send email and
  # currently has an active Deliverability dashboard subscription. If a
  # Deliverability dashboard subscription is active for a domain, you gain
  # access to reputation, inbox placement, and other metrics for the domain.
  class DomainDeliverabilityTrackingOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A verified domain that’s associated with your Amazon Web Services
    # account and currently has an active Deliverability dashboard
    # subscription.
    member domain : ::String, "Domain"

    # The date when you enabled the Deliverability dashboard for the domain.
    member subscription_start_date : ::Time, "SubscriptionStartDate", converter: AWS::JSON::EpochSecondsConverter

    # An object that contains information about the inbox placement data
    # settings for the domain.
    member inbox_placement_tracking_option : AWS::SESV2::InboxPlacementTrackingOption, "InboxPlacementTrackingOption"

    define_shape_methods
  end

  # An object that contains inbox placement data for email sent from one of
  # your email domains to a specific email provider.
  class DomainIspPlacement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the email provider that the inbox placement data applies
    # to.
    member isp_name : ::String, "IspName"

    # The total number of messages that were sent from the selected domain
    # to the specified email provider that arrived in recipients' inboxes.
    member inbox_raw_count : ::Int64, "InboxRawCount"

    # The total number of messages that were sent from the selected domain
    # to the specified email provider that arrived in recipients' spam or
    # junk mail folders.
    member spam_raw_count : ::Int64, "SpamRawCount"

    # The percentage of messages that were sent from the selected domain to
    # the specified email provider that arrived in recipients' inboxes.
    member inbox_percentage : ::Float64, "InboxPercentage", converter: AWS::JSON::Float64Converter

    # The percentage of messages that were sent from the selected domain to
    # the specified email provider that arrived in recipients' spam or junk
    # mail folders.
    member spam_percentage : ::Float64, "SpamPercentage", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The confidence level of SES that the email address meets the validation
  # criteria:
  #
  # - `LOW` - Weak or no indication of the speciﬁc check (e.g., LOW for
  #   IsRoleAddress means the email is less likely to be a role-based
  #   address).
  # - `MEDIUM` - Moderate indication of the speciﬁc check (e.g., MEDIUM
  #   for IsDisposable means the email might be a disposable address).
  # - `HIGH` - Strong indication of the speciﬁc check (e.g., HIGH for
  #   IsRandomInput means the email is very likely randomly generated).
  ::AWS::Core.define_aws_enum(::AWS::SESV2::EmailAddressInsightsConfidenceVerdict, EmailAddressInsightsConfidenceVerdict,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # Contains individual validation checks performed on an email address.
  class EmailAddressInsightsMailboxEvaluations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Checks that the email address follows proper RFC standards and
    # contains valid characters in the correct format.
    member has_valid_syntax : AWS::SESV2::EmailAddressInsightsVerdict, "HasValidSyntax"

    # Checks that the domain exists, has valid DNS records, and is
    # conﬁgured to receive email.
    member has_valid_dns_records : AWS::SESV2::EmailAddressInsightsVerdict, "HasValidDnsRecords"

    # Checks that the mailbox exists and can receive messages without
    # actually sending an email.
    member mailbox_exists : AWS::SESV2::EmailAddressInsightsVerdict, "MailboxExists"

    # Identiﬁes role-based addresses (such as admin@, support@, or info@)
    # that may have lower engagement rates.
    member is_role_address : AWS::SESV2::EmailAddressInsightsVerdict, "IsRoleAddress"

    # Checks disposable or temporary email addresses that could negatively
    # impact your sender reputation.
    member is_disposable : AWS::SESV2::EmailAddressInsightsVerdict, "IsDisposable"

    # Checks if the input appears to be random text.
    member is_random_input : AWS::SESV2::EmailAddressInsightsVerdict, "IsRandomInput"

    define_shape_methods
  end

  # Contains the overall validation verdict for an email address.
  class EmailAddressInsightsVerdict
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The confidence level of the validation verdict.
    member confidence_verdict : (AWS::SESV2::EmailAddressInsightsConfidenceVerdict | ::String), "ConfidenceVerdict", converter: AWS::SESV2::Converters::EmailAddressInsightsConfidenceVerdict

    define_shape_methods
  end

  # An object that defines the email address validation options for a
  # contact list import job.
  #
  # When validation is enabled, Amazon SES doesn't import a contact whose
  # email address is on the account-level suppression list, or whose email
  # address validation confidence is below `ConfidenceVerdictThreshold`.
  # Each contact that isn't imported is counted in `FailedRecordsCount` and
  # listed, with the reason, in the failed records file of the import job.
  #
  # To create an import job with validation enabled, you need permission for
  # `ses:GetEmailAddressInsights` and `ses:GetSuppressedDestination`, in
  # addition to `ses:CreateImportJob`.
  class EmailAddressValidation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether Amazon SES validates the email addresses of the
    # import job. If the value is `ENABLED`, Amazon SES validates each email
    # address before it imports the contact. If the value is `DISABLED`,
    # Amazon SES imports the contacts without validation and ignores
    # `ConfidenceVerdictThreshold`.
    member status : (AWS::SESV2::FeatureStatus | ::String), "Status", converter: AWS::SESV2::Converters::FeatureStatus, required: true

    # The lowest email address validation confidence for which Amazon SES
    # imports a contact. If you don't specify a value, Amazon SES uses
    # `MANAGED`.
    member confidence_verdict_threshold : (AWS::SESV2::EmailAddressValidationConfidenceVerdictThreshold | ::String), "ConfidenceVerdictThreshold", converter: AWS::SESV2::Converters::EmailAddressValidationConfidenceVerdictThreshold

    define_shape_methods
  end

  # The lowest email address validation confidence for which Amazon SES
  # imports a contact:
  #
  # - `MEDIUM` – Imports contacts whose addresses have medium or high
  #   delivery likelihood.
  # - `HIGH` – Imports only contacts whose addresses have high delivery
  #   likelihood.
  # - `MANAGED` – Amazon SES manages the threshold. Amazon SES imports
  #   contacts whose addresses have medium or high delivery likelihood, the
  #   same as `MEDIUM`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::EmailAddressValidationConfidenceVerdictThreshold, EmailAddressValidationConfidenceVerdictThreshold,
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Managed, "MANAGED", ""},
  )

  # An object that defines the entire content of the email, including the
  # message headers, body content, and attachments. For a simple email
  # message, you specify the subject and provide both text and HTML versions
  # of the message body. You can also add attachments to simple and
  # templated messages. For a raw message, you provide a complete
  # MIME-formatted message, which can include custom headers and
  # attachments.
  class EmailContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The simple email message. The message consists of a subject, message
    # body and attachments list.
    member simple : AWS::SESV2::Message, "Simple"

    # The raw email message. The message has to meet the following criteria:
    #
    # - The message has to contain a header and a body, separated by one
    #   blank line.
    # - All of the required header fields must be present in the message.
    # - Each part of a multipart MIME message must be formatted properly.
    # - If you include attachments, they must be in a file format that the
    #   Amazon SES API v2 supports.
    # - The raw data of the message needs to base64-encoded if you are
    #   accessing Amazon SES directly through the HTTPS interface. If you
    #   are accessing Amazon SES using an Amazon Web Services SDK, the SDK
    #   takes care of the base 64-encoding for you.
    # - If any of the MIME parts in your message contain content that is
    #   outside of the 7-bit ASCII character range, you should encode that
    #   content to ensure that recipients' email clients render the message
    #   properly.
    # - The length of any single line of text in the message can't exceed
    #   1,000 characters. This restriction is defined in [RFC
    #   5321](https://tools.ietf.org/html/rfc5321).
    member raw : AWS::SESV2::RawMessage, "Raw"

    # The template to use for the email message.
    member template : AWS::SESV2::Template, "Template"

    define_shape_methods
  end

  # An email's insights contain metadata and delivery information about a
  # specific email.
  class EmailInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recipient of the email.
    member destination : ::String, "Destination"

    # The recipient's ISP (e.g., `Gmail`, `Yahoo`, etc.).
    member isp : ::String, "Isp"

    # A list of events associated with the sent email.
    member events : ::Array(AWS::SESV2::InsightsEvent), "Events"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination="
      io << "[REDACTED]"
      io << ", isp="
      @isp.inspect(io)
      io << ", events="
      @events.inspect(io)
      io << ">"
    end
  end

  # The content of the email, composed of a subject line, an HTML part, and
  # a text-only part.
  class EmailTemplateContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The subject line of the email.
    member subject : ::String, "Subject"

    # The email body that will be visible to recipients whose email clients
    # do not display HTML.
    member text : ::String, "Text"

    # The HTML body of the email.
    member html : ::String, "Html"

    define_shape_methods
  end

  # Contains information about an email template.
  class EmailTemplateMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the template.
    member template_name : ::String, "TemplateName"

    # The time and date the template was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The type of delivery events:
  #
  # - `OPEN` - Open event for emails including open trackers. Excludes opens
  #   for emails addressed to more than one recipient.
  # - `CLICK` - Click event for emails including wrapped links. Excludes
  #   clicks for emails addressed to more than one recipient.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::EngagementEventType, EngagementEventType,
    {Open, "OPEN", ""},
    {Click, "CLICK", ""},
  )

  # An object that defines an Amazon EventBridge destination for email
  # events. You can use Amazon EventBridge to send notifications when
  # certain email events occur.
  class EventBridgeDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon EventBridge bus to
    # publish email events to. Only the default bus is supported.
    member event_bus_arn : ::String, "EventBusArn", required: true

    define_shape_methods
  end

  # In the Amazon SES API v2, *events* include message sends, deliveries,
  # opens, clicks, bounces, complaints and delivery delays. *Event
  # destinations* are places that you can send information about these
  # events to. For example, you can send event data to Amazon SNS to receive
  # notifications when you receive bounces or complaints, or you can use
  # Amazon Kinesis Data Firehose to stream data to Amazon S3 for long-term
  # storage.
  class EventDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name that identifies the event destination.
    member name : ::String, "Name", required: true

    # **Required.**
    # The types of events that Amazon SES sends to the specified event
    # destinations.
    #
    # - `SEND` - The send request was successful and SES will attempt to
    #   deliver the message to the recipient’s mail server. (If
    #   account-level or global suppression is being used, SES will still
    #   count it as a send, but delivery is suppressed.)
    # - `REJECT` - SES accepted the email, but determined that it contained
    #   a virus and didn’t attempt to deliver it to the recipient’s mail
    #   server.
    # - `BOUNCE` - (*Hard bounce*) The recipient's mail server permanently
    #   rejected the email. (*Soft bounces* are only included when SES fails
    #   to deliver the email after retrying for a period of time.)
    # - `COMPLAINT` - The email was successfully delivered to the
    #   recipient’s mail server, but the recipient marked it as spam.
    # - `DELIVERY` - SES successfully delivered the email to the recipient's
    #   mail server.
    # - `OPEN` - The recipient received the message and opened it in their
    #   email client.
    # - `CLICK` - The recipient clicked one or more links in the email.
    # - `RENDERING_FAILURE` - The email wasn't sent because of a template
    #   rendering issue. This event type can occur when template data is
    #   missing, or when there is a mismatch between template parameters and
    #   data. (This event type only occurs when you send email using the
    #   [`SendEmail`](https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_SendEmail.html)
    #   or
    #   [`SendBulkEmail`](https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_SendBulkEmail.html)
    #   API operations.)
    # - `DELIVERY_DELAY` - The email couldn't be delivered to the
    #   recipient’s mail server because a temporary issue occurred.
    #   Delivery delays can occur, for example, when the recipient's inbox
    #   is full, or when the receiving email server experiences a transient
    #   issue.
    # - `SUBSCRIPTION` - The email was successfully delivered, but the
    #   recipient updated their subscription preferences by clicking on an
    #   *unsubscribe* link as part of your [subscription
    #   management](https://docs.aws.amazon.com/ses/latest/dg/sending-email-subscription-management.html).
    member matching_event_types : ::Array((AWS::SESV2::EventType | ::String)), "MatchingEventTypes", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::EventType), required: true

    # If `true`, the event destination is enabled. When the event
    # destination is enabled, the specified event types are sent to the
    # destinations in this `EventDestinationDefinition`.
    #
    # If `false`, the event destination is disabled. When the event
    # destination is disabled, events aren't sent to the specified
    # destinations.
    member enabled : ::Bool, "Enabled", default: false

    # An object that defines an Amazon Kinesis Data Firehose destination for
    # email events. You can use Amazon Kinesis Data Firehose to stream data
    # to other services, such as Amazon S3 and Amazon Redshift.
    member kinesis_firehose_destination : AWS::SESV2::KinesisFirehoseDestination, "KinesisFirehoseDestination"

    # An object that defines an Amazon CloudWatch destination for email
    # events. You can use Amazon CloudWatch to monitor and gain insights on
    # your email sending metrics.
    member cloud_watch_destination : AWS::SESV2::CloudWatchDestination, "CloudWatchDestination"

    # An object that defines an Amazon SNS destination for email events. You
    # can use Amazon SNS to send notifications when certain email events
    # occur.
    member sns_destination : AWS::SESV2::SnsDestination, "SnsDestination"

    # An object that defines an Amazon EventBridge destination for email
    # events. You can use Amazon EventBridge to send notifications when
    # certain email events occur.
    member event_bridge_destination : AWS::SESV2::EventBridgeDestination, "EventBridgeDestination"

    # An object that defines an Amazon Pinpoint project destination for
    # email events. You can send email event data to a Amazon Pinpoint
    # project to view metrics using the Transactional Messaging dashboards
    # that are built in to Amazon Pinpoint. For more information, see
    # [Transactional Messaging
    # Charts](https://docs.aws.amazon.com/pinpoint/latest/userguide/analytics-transactional-messages.html)
    # in the *Amazon Pinpoint User Guide*.
    member pinpoint_destination : AWS::SESV2::PinpointDestination, "PinpointDestination"

    define_shape_methods
  end

  # An object that defines the event destination. Specifically, it defines
  # which services receive events from emails sent using the configuration
  # set that the event destination is associated with. Also defines the
  # types of events that are sent to the event destination.
  class EventDestinationDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If `true`, the event destination is enabled. When the event
    # destination is enabled, the specified event types are sent to the
    # destinations in this `EventDestinationDefinition`.
    #
    # If `false`, the event destination is disabled. When the event
    # destination is disabled, events aren't sent to the specified
    # destinations.
    member enabled : ::Bool, "Enabled", default: false

    # An array that specifies which events the Amazon SES API v2 should send
    # to the destinations in this `EventDestinationDefinition`.
    member matching_event_types : ::Array((AWS::SESV2::EventType | ::String)), "MatchingEventTypes", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::EventType)

    # An object that defines an Amazon Kinesis Data Firehose destination for
    # email events. You can use Amazon Kinesis Data Firehose to stream data
    # to other services, such as Amazon S3 and Amazon Redshift.
    member kinesis_firehose_destination : AWS::SESV2::KinesisFirehoseDestination, "KinesisFirehoseDestination"

    # An object that defines an Amazon CloudWatch destination for email
    # events. You can use Amazon CloudWatch to monitor and gain insights on
    # your email sending metrics.
    member cloud_watch_destination : AWS::SESV2::CloudWatchDestination, "CloudWatchDestination"

    # An object that defines an Amazon SNS destination for email events. You
    # can use Amazon SNS to send notifications when certain email events
    # occur.
    member sns_destination : AWS::SESV2::SnsDestination, "SnsDestination"

    # An object that defines an Amazon EventBridge destination for email
    # events. You can use Amazon EventBridge to send notifications when
    # certain email events occur.
    member event_bridge_destination : AWS::SESV2::EventBridgeDestination, "EventBridgeDestination"

    # An object that defines an Amazon Pinpoint project destination for
    # email events. You can send email event data to a Amazon Pinpoint
    # project to view metrics using the Transactional Messaging dashboards
    # that are built in to Amazon Pinpoint. For more information, see
    # [Transactional Messaging
    # Charts](https://docs.aws.amazon.com/pinpoint/latest/userguide/analytics-transactional-messages.html)
    # in the *Amazon Pinpoint User Guide*.
    member pinpoint_destination : AWS::SESV2::PinpointDestination, "PinpointDestination"

    define_shape_methods
  end

  # Contains a `Bounce` object if the event type is `BOUNCE`. Contains a
  # `Complaint` object if the event type is `COMPLAINT`.
  class EventDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a `Bounce` event.
    member bounce : AWS::SESV2::Bounce, "Bounce"

    # Information about a `Complaint` event.
    member complaint : AWS::SESV2::Complaint, "Complaint"

    define_shape_methods
  end

  # An email sending event type. For example, email sends, opens, and
  # bounces are all email events.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::EventType, EventType,
    {Send, "SEND", ""},
    {Reject, "REJECT", ""},
    {Bounce, "BOUNCE", ""},
    {Complaint, "COMPLAINT", ""},
    {Delivery, "DELIVERY", ""},
    {Open, "OPEN", ""},
    {Click, "CLICK", ""},
    {RenderingFailure, "RENDERING_FAILURE", ""},
    {DeliveryDelay, "DELIVERY_DELAY", ""},
    {Subscription, "SUBSCRIPTION", ""},
  )

  # An object that contains details about the data source of the export job.
  # It can only contain one of `MetricsDataSource` or
  # `MessageInsightsDataSource` object.
  class ExportDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member metrics_data_source : AWS::SESV2::MetricsDataSource, "MetricsDataSource"

    member message_insights_data_source : AWS::SESV2::MessageInsightsDataSource, "MessageInsightsDataSource"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " metrics_data_source="
      @metrics_data_source.inspect(io)
      io << ", message_insights_data_source="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object that contains details about the destination of the export job.
  #
  # When you create an export job, specify only `DataFormat`. SES writes the
  # export file to a location that it manages. After the job completes, call
  # `GetExportJob` and use the `S3Url` that's returned to download the file.
  # To store a copy in your own Amazon S3 bucket, upload the downloaded file
  # to your bucket. Do not include `S3Url` in the `CreateExportJob` request.
  class ExportDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data format of the final export job file, can be one of the
    # following:
    #
    # - `CSV` - A comma-separated values file.
    # - `JSON` - A Json file.
    member data_format : (AWS::SESV2::DataFormat | ::String), "DataFormat", converter: AWS::SESV2::Converters::DataFormat, required: true

    # An Amazon S3 pre-signed URL that points to the generated export file.
    #
    # SES sets this value. It's returned only in the `GetExportJob`
    # response, after the export job status is `COMPLETED`. The URL expires
    # five minutes after `GetExportJob` returns it. Call `GetExportJob`
    # again to get a new URL. If you include this field in a
    # `CreateExportJob` request, the request fails with a
    # `BadRequestException`.
    member s3_url : ::String, "S3Url"

    define_shape_methods
  end

  # A summary of the export job.
  class ExportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The export job ID.
    member job_id : ::String, "JobId"

    # The source type of the export job.
    member export_source_type : (AWS::SESV2::ExportSourceType | ::String), "ExportSourceType", converter: AWS::SESV2::Converters::ExportSourceType

    # The status of the export job.
    member job_status : (AWS::SESV2::JobStatus | ::String), "JobStatus", converter: AWS::SESV2::Converters::JobStatus

    # The timestamp of when the export job was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the export job was completed.
    member completed_timestamp : ::Time, "CompletedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An object that contains a mapping between a `Metric` and
  # `MetricAggregation`.
  class ExportMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member name : (AWS::SESV2::Metric | ::String), "Name", converter: AWS::SESV2::Converters::Metric

    member aggregation : (AWS::SESV2::MetricAggregation | ::String), "Aggregation", converter: AWS::SESV2::Converters::MetricAggregation

    define_shape_methods
  end

  # The type of data source of an export, can be one of the following:
  #
  # - `METRICS_DATA` - The metrics export.
  # - `MESSAGE_INSIGHTS` - The Message Insights export.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ExportSourceType, ExportSourceType,
    {MetricsData, "METRICS_DATA", ""},
    {MessageInsights, "MESSAGE_INSIGHTS", ""},
  )

  # Statistics about the execution of an export job.
  class ExportStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of records that were processed to generate the final export
    # file.
    member processed_records_count : ::Int32, "ProcessedRecordsCount"

    # The number of records that were exported to the final export file.
    #
    # This value might not be available for all export source types
    member exported_records_count : ::Int32, "ExportedRecordsCount"

    define_shape_methods
  end

  # An object that contains the failure details about a job.
  class FailureInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon S3 pre-signed URL that contains all the failed records and
    # related information.
    member failed_records_s3_url : ::String, "FailedRecordsS3Url"

    # A message about why the job failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::FeatureStatus, FeatureStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A request to obtain information about the email-sending capabilities of
  # your Amazon SES account.
  class GetAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # A list of details about the email-sending capabilities of your Amazon
  # SES account in the current Amazon Web Services Region.
  class GetAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether or not the automatic warm-up feature is enabled for
    # dedicated IP addresses that are associated with your account.
    member dedicated_ip_auto_warmup_enabled : ::Bool, "DedicatedIpAutoWarmupEnabled", default: false

    # The reputation status of your Amazon SES account. The status can be
    # one of the following:
    #
    # - `HEALTHY` – There are no reputation-related issues that currently
    #   impact your account.
    # - `PROBATION` – We've identified potential issues with your Amazon
    #   SES account. We're placing your account under review while you work
    #   on correcting these issues.
    # - `SHUTDOWN` – Your account's ability to send email is currently
    #   paused because of an issue with the email sent from your account.
    #   When you correct the issue, you can contact us and request that your
    #   account's ability to send email is resumed.
    member enforcement_status : ::String, "EnforcementStatus"

    # Indicates whether or not your account has production access in the
    # current Amazon Web Services Region.
    #
    # If the value is `false`, then your account is in the *sandbox*. When
    # your account is in the sandbox, you can only send email to verified
    # identities.
    #
    # If the value is `true`, then your account has production access. When
    # your account has production access, you can send email to any address.
    # The sending quota and maximum sending rate for your account vary based
    # on your specific use case.
    member production_access_enabled : ::Bool, "ProductionAccessEnabled", default: false

    # An object that contains information about the per-day and per-second
    # sending limits for your Amazon SES account in the current Amazon Web
    # Services Region.
    member send_quota : AWS::SESV2::SendQuota, "SendQuota"

    # Indicates whether or not email sending is enabled for your Amazon SES
    # account in the current Amazon Web Services Region.
    member sending_enabled : ::Bool, "SendingEnabled", default: false

    # An object that contains information about the email address
    # suppression preferences for your account in the current Amazon Web
    # Services Region.
    member suppression_attributes : AWS::SESV2::SuppressionAttributes, "SuppressionAttributes"

    # An object that defines your account details.
    member details : AWS::SESV2::AccountDetails, "Details"

    # The VDM attributes that apply to your Amazon SES account.
    member vdm_attributes : AWS::SESV2::VdmAttributes, "VdmAttributes"

    # The pricing attributes that apply to your Amazon SES account,
    # including the currently active pricing plan and any scheduled change.
    member pricing_attributes : AWS::SESV2::PricingAttributes, "PricingAttributes"

    # The delivery attributes that apply to your Amazon SES account in the
    # current Amazon Web Services Region.
    member delivery_attributes : AWS::SESV2::DeliveryAttributes, "DeliveryAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dedicated_ip_auto_warmup_enabled="
      @dedicated_ip_auto_warmup_enabled.inspect(io)
      io << ", enforcement_status="
      @enforcement_status.inspect(io)
      io << ", production_access_enabled="
      @production_access_enabled.inspect(io)
      io << ", send_quota="
      @send_quota.inspect(io)
      io << ", sending_enabled="
      @sending_enabled.inspect(io)
      io << ", suppression_attributes="
      @suppression_attributes.inspect(io)
      io << ", details="
      io << "[REDACTED]"
      io << ", vdm_attributes="
      @vdm_attributes.inspect(io)
      io << ", pricing_attributes="
      @pricing_attributes.inspect(io)
      io << ", delivery_attributes="
      @delivery_attributes.inspect(io)
      io << ">"
    end
  end

  # A request to retrieve a list of the blacklists that your dedicated IP
  # addresses appear on.
  class GetBlacklistReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of IP addresses that you want to retrieve blacklist information
    # about. You can only specify the dedicated IP addresses that you use to
    # send email using Amazon SES or Amazon Pinpoint.
    member blacklist_item_names : ::Array(::String), "BlacklistItemNames", ignore_serialize: true, required: true, http: {location: :query, wire: "BlacklistItemNames", list: true}

    define_shape_methods
  end

  # An object that contains information about blacklist events.
  class GetBlacklistReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains information about a blacklist that one of your
    # dedicated IP addresses appears on.
    member blacklist_report : ::Hash(::String, ::Array(AWS::SESV2::BlacklistEntry)), "BlacklistReport", required: true

    define_shape_methods
  end

  # A request to obtain information about the event destinations for a
  # configuration set.
  class GetConfigurationSetEventDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set that contains the event destination.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    define_shape_methods
  end

  # Information about an event destination for a configuration set.
  class GetConfigurationSetEventDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that includes all of the events destinations that have been
    # configured for the configuration set.
    member event_destinations : ::Array(AWS::SESV2::EventDestination), "EventDestinations"

    define_shape_methods
  end

  # A request to obtain information about a configuration set.
  class GetConfigurationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    define_shape_methods
  end

  # Information about a configuration set.
  class GetConfigurationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # An object that defines the open and click tracking options for emails
    # that you send using the configuration set.
    member tracking_options : AWS::SESV2::TrackingOptions, "TrackingOptions"

    # An object that defines the dedicated IP pool that is used to send
    # emails that you send using the configuration set.
    member delivery_options : AWS::SESV2::DeliveryOptions, "DeliveryOptions"

    # An object that defines whether or not Amazon SES collects reputation
    # metrics for the emails that you send that use the configuration set.
    member reputation_options : AWS::SESV2::ReputationOptions, "ReputationOptions"

    # An object that defines whether or not Amazon SES can send email that
    # you send using the configuration set.
    member sending_options : AWS::SESV2::SendingOptions, "SendingOptions"

    # An array of objects that define the tags (keys and values) that are
    # associated with the configuration set.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # An object that contains information about the suppression list
    # preferences for your account or for a specific tenant.
    member suppression_options : AWS::SESV2::SuppressionOptions, "SuppressionOptions"

    # An object that contains information about the VDM preferences for your
    # configuration set.
    member vdm_options : AWS::SESV2::VdmOptions, "VdmOptions"

    # An object that defines the MailManager archive where sent emails are
    # archived that you send using the configuration set.
    member archiving_options : AWS::SESV2::ArchivingOptions, "ArchivingOptions"

    # The message security options that are applied to the configuration
    # set, such as the signing scheme used for messages that you send with
    # the configuration set.
    member message_security_options : AWS::SESV2::MessageSecurityOptions, "MessageSecurityOptions"

    # An object that contains the contact list, and optionally the topic,
    # that Amazon SES applies to emails that you send using the
    # configuration set.
    member contact_list_options : AWS::SESV2::ContactListOptions::Type, "ContactListOptions", converter: AWS::SESV2::ContactListOptions

    define_shape_methods
  end

  class GetContactListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName", ignore_serialize: true, required: true, http: {location: :label, wire: "ContactListName"}

    define_shape_methods
  end

  class GetContactListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName"

    # An interest group, theme, or label within a list. A contact list can
    # have multiple topics.
    member topics : ::Array(AWS::SESV2::Topic), "Topics"

    # A description of what the contact list is about.
    member description : ::String, "Description"

    # A timestamp noting when the contact list was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp noting the last time the contact list was updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The tags associated with a contact list.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # The contact attributes schema of the contact list. The map contains
    # the type and the status of each attribute, keyed by attribute name.
    member attributes_schema_details : ::Hash(::String, AWS::SESV2::ContactAttributesSchemaDetail), "AttributesSchemaDetails"

    define_shape_methods
  end

  class GetContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list to which the contact belongs.
    member contact_list_name : ::String, "ContactListName", ignore_serialize: true, required: true, http: {location: :label, wire: "ContactListName"}

    # **Required.**
    # The contact's email address.
    member email_address : ::String, "EmailAddress", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailAddress"}

    define_shape_methods
  end

  class GetContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the contact list to which the contact belongs.
    member contact_list_name : ::String, "ContactListName"

    # The contact's email address.
    member email_address : ::String, "EmailAddress"

    # The contact's preference for being opted-in to or opted-out of a
    # topic. This list doesn't include topics whose `SubscriptionManagement`
    # is `DISABLED`.
    member topic_preferences : ::Array(AWS::SESV2::TopicPreference), "TopicPreferences"

    # The default topic preferences applied to the contact. This list
    # doesn't include topics whose `SubscriptionManagement` is `DISABLED`.
    member topic_default_preferences : ::Array(AWS::SESV2::TopicPreference), "TopicDefaultPreferences"

    # A boolean value status noting if the contact is unsubscribed from all
    # contact list topics.
    member unsubscribe_all : ::Bool, "UnsubscribeAll", default: false

    # The attribute data attached to a contact.
    member attributes_data : ::String, "AttributesData"

    # A timestamp noting when the contact was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp noting the last time the contact's information was
    # updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at or after which Amazon SES deletes the contact, unless the
    # contact opts in to a topic or you set `DefaultSubscriptionStatus` to
    # `INHERIT`. If this value is absent, Amazon SES doesn't delete the
    # contact.
    member contact_expiry_time : ::Time, "ContactExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    # The default subscription status of the contact.
    member default_subscription_status : (AWS::SESV2::DefaultContactSubscriptionStatus | ::String), "DefaultSubscriptionStatus", converter: AWS::SESV2::Converters::DefaultContactSubscriptionStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contact_list_name="
      @contact_list_name.inspect(io)
      io << ", email_address="
      @email_address.inspect(io)
      io << ", topic_preferences="
      @topic_preferences.inspect(io)
      io << ", topic_default_preferences="
      @topic_default_preferences.inspect(io)
      io << ", unsubscribe_all="
      @unsubscribe_all.inspect(io)
      io << ", attributes_data="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ", contact_expiry_time="
      @contact_expiry_time.inspect(io)
      io << ", default_subscription_status="
      @default_subscription_status.inspect(io)
      io << ">"
    end
  end

  # Represents a request to retrieve an existing custom verification email
  # template.
  class GetCustomVerificationEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom verification email template that you want to
    # retrieve.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    define_shape_methods
  end

  # The following elements are returned by the service.
  class GetCustomVerificationEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the custom verification email template.
    member template_name : ::String, "TemplateName"

    # The email address that the custom verification email is sent from.
    member from_email_address : ::String, "FromEmailAddress"

    # The subject line of the custom verification email.
    member template_subject : ::String, "TemplateSubject"

    # The content of the custom verification email.
    member template_content : ::String, "TemplateContent"

    # An array of objects that define the tags (keys and values) that are
    # associated with the custom verification email template.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # The URL that the recipient of the verification email is sent to if his
    # or her address is successfully verified.
    member success_redirection_url : ::String, "SuccessRedirectionURL"

    # The URL that the recipient of the verification email is sent to if his
    # or her address is not successfully verified.
    member failure_redirection_url : ::String, "FailureRedirectionURL"

    define_shape_methods
  end

  # A request to obtain more information about a dedicated IP pool.
  class GetDedicatedIpPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dedicated IP pool to retrieve.
    member pool_name : ::String, "PoolName", ignore_serialize: true, required: true, http: {location: :label, wire: "PoolName"}

    define_shape_methods
  end

  # The following element is returned by the service.
  class GetDedicatedIpPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about a dedicated IP pool.
    member dedicated_ip_pool : AWS::SESV2::DedicatedIpPool, "DedicatedIpPool"

    define_shape_methods
  end

  # A request to obtain more information about a dedicated IP address.
  class GetDedicatedIpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IP address that you want to obtain more information about. The
    # value you specify has to be a dedicated IP address that's assocaited
    # with your Amazon Web Services account.
    member ip : ::String, "Ip", ignore_serialize: true, required: true, http: {location: :label, wire: "Ip"}

    define_shape_methods
  end

  # Information about a dedicated IP address.
  class GetDedicatedIpResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about a dedicated IP address.
    member dedicated_ip : AWS::SESV2::DedicatedIp, "DedicatedIp"

    define_shape_methods
  end

  # A request to obtain more information about dedicated IP pools.
  class GetDedicatedIpsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the IP pool that the dedicated IP address is associated
    # with.
    member pool_name : ::String, "PoolName", ignore_serialize: true, http: {location: :query, wire: "PoolName"}

    # A token returned from a previous call to `GetDedicatedIps` to indicate
    # the position of the dedicated IP pool in the list of IP pools.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to show in a single call to
    # `GetDedicatedIpsRequest`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # Information about the dedicated IP addresses that are associated with
  # your Amazon Web Services account.
  class GetDedicatedIpsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of dedicated IP addresses that are associated with your Amazon
    # Web Services account.
    member dedicated_ips : ::Array(AWS::SESV2::DedicatedIp), "DedicatedIps"

    # A token that indicates that there are additional dedicated IP
    # addresses to list. To view additional addresses, issue another request
    # to `GetDedicatedIps`, passing this token in the `NextToken` parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Retrieve information about the status of the Deliverability dashboard
  # for your Amazon Web Services account. When the Deliverability dashboard
  # is enabled, you gain access to reputation, deliverability, and other
  # metrics for your domains. You also gain the ability to perform
  # predictive inbox placement tests.
  #
  # When you use the Deliverability dashboard, you pay a monthly
  # subscription charge, in addition to any other fees that you accrue by
  # using Amazon SES and other Amazon Web Services services. For more
  # information about the features and cost of a Deliverability dashboard
  # subscription, see [Amazon Pinpoint
  # Pricing](http://aws.amazon.com/pinpoint/pricing/).
  class GetDeliverabilityDashboardOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # An object that shows the status of the Deliverability dashboard.
  class GetDeliverabilityDashboardOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether the Deliverability dashboard is enabled. If this
    # value is `true`, the dashboard is enabled.
    member dashboard_enabled : ::Bool, "DashboardEnabled", default: false, required: true

    # The date when your current subscription to the Deliverability
    # dashboard is scheduled to expire, if your subscription is scheduled to
    # expire at the end of the current calendar month. This value is null if
    # you have an active subscription that isn’t due to expire at the end
    # of the month.
    member subscription_expiry_date : ::Time, "SubscriptionExpiryDate", converter: AWS::JSON::EpochSecondsConverter

    # The current status of your Deliverability dashboard subscription. If
    # this value is `PENDING_EXPIRATION`, your subscription is scheduled to
    # expire at the end of the current calendar month.
    member account_status : (AWS::SESV2::DeliverabilityDashboardAccountStatus | ::String), "AccountStatus", converter: AWS::SESV2::Converters::DeliverabilityDashboardAccountStatus

    # An array of objects, one for each verified domain that you use to send
    # email and currently has an active Deliverability dashboard
    # subscription that isn’t scheduled to expire at the end of the
    # current calendar month.
    member active_subscribed_domains : ::Array(AWS::SESV2::DomainDeliverabilityTrackingOption), "ActiveSubscribedDomains"

    # An array of objects, one for each verified domain that you use to send
    # email and currently has an active Deliverability dashboard
    # subscription that's scheduled to expire at the end of the current
    # calendar month.
    member pending_expiration_subscribed_domains : ::Array(AWS::SESV2::DomainDeliverabilityTrackingOption), "PendingExpirationSubscribedDomains"

    define_shape_methods
  end

  # A request to retrieve the results of a predictive inbox placement test.
  class GetDeliverabilityTestReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique string that identifies the predictive inbox placement test.
    member report_id : ::String, "ReportId", ignore_serialize: true, required: true, http: {location: :label, wire: "ReportId"}

    define_shape_methods
  end

  # The results of the predictive inbox placement test.
  class GetDeliverabilityTestReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains the results of the predictive inbox placement
    # test.
    member deliverability_test_report : AWS::SESV2::DeliverabilityTestReport, "DeliverabilityTestReport", required: true

    # **Required.**
    # An object that specifies how many test messages that were sent during
    # the predictive inbox placement test were delivered to recipients'
    # inboxes, how many were sent to recipients' spam folders, and how many
    # weren't delivered.
    member overall_placement : AWS::SESV2::PlacementStatistics, "OverallPlacement", required: true

    # **Required.**
    # An object that describes how the test email was handled by several
    # email providers, including Gmail, Hotmail, Yahoo, AOL, and others.
    member isp_placements : ::Array(AWS::SESV2::IspPlacement), "IspPlacements", required: true

    # An object that contains the message that you sent when you performed
    # this predictive inbox placement test.
    member message : ::String, "Message"

    # An array of objects that define the tags (keys and values) that are
    # associated with the predictive inbox placement test.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    define_shape_methods
  end

  # Retrieve all the deliverability data for a specific campaign. This data
  # is available for a campaign only if the campaign sent email by using a
  # domain that the Deliverability dashboard is enabled for
  # (`PutDeliverabilityDashboardOption` operation).
  class GetDomainDeliverabilityCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the campaign. The Deliverability dashboard
    # automatically generates and assigns this identifier to a campaign.
    member campaign_id : ::String, "CampaignId", ignore_serialize: true, required: true, http: {location: :label, wire: "CampaignId"}

    define_shape_methods
  end

  # An object that contains all the deliverability data for a specific
  # campaign. This data is available for a campaign only if the campaign
  # sent email by using a domain that the Deliverability dashboard is
  # enabled for.
  class GetDomainDeliverabilityCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains the deliverability data for the campaign.
    member domain_deliverability_campaign : AWS::SESV2::DomainDeliverabilityCampaign, "DomainDeliverabilityCampaign", required: true

    define_shape_methods
  end

  # A request to obtain deliverability metrics for a domain.
  class GetDomainStatisticsReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain that you want to obtain deliverability metrics for.
    member domain : ::String, "Domain", ignore_serialize: true, required: true, http: {location: :label, wire: "Domain"}

    # **Required.**
    # The first day (in Unix time) that you want to obtain domain
    # deliverability metrics for.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "StartDate"}

    # **Required.**
    # The last day (in Unix time) that you want to obtain domain
    # deliverability metrics for. The `EndDate` that you specify has to be
    # less than or equal to 30 days after the `StartDate`.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "EndDate"}

    define_shape_methods
  end

  # An object that includes statistics that are related to the domain that
  # you specified.
  class GetDomainStatisticsReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains deliverability metrics for the domain that you
    # specified. The data in this object is a summary of all of the data
    # that was collected from the `StartDate` to the `EndDate`.
    member overall_volume : AWS::SESV2::OverallVolume, "OverallVolume", required: true

    # **Required.**
    # An object that contains deliverability metrics for the domain that you
    # specified. This object contains data for each day, starting on the
    # `StartDate` and ending on the `EndDate`.
    member daily_volumes : ::Array(AWS::SESV2::DailyVolume), "DailyVolumes", required: true

    define_shape_methods
  end

  # A request to return validation insights about an email address.
  class GetEmailAddressInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email address to analyze for validation insights.
    member email_address : ::String, "EmailAddress", required: true

    define_shape_methods
  end

  # Validation insights about an email address.
  class GetEmailAddressInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Detailed validation results for the email address.
    member mailbox_validation : AWS::SESV2::MailboxValidation, "MailboxValidation"

    define_shape_methods
  end

  # A request to return the policies of an email identity.
  class GetEmailIdentityPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    define_shape_methods
  end

  # Identity policies associated with email identity.
  class GetEmailIdentityPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of policy names to policies.
    member policies : ::Hash(::String, ::String), "Policies"

    define_shape_methods
  end

  # A request to return details about an email identity.
  class GetEmailIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    define_shape_methods
  end

  # Details about an email identity.
  class GetEmailIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email identity type. Note: the `MANAGED_DOMAIN` identity type is
    # not supported.
    member identity_type : (AWS::SESV2::IdentityType | ::String), "IdentityType", converter: AWS::SESV2::Converters::IdentityType

    # The feedback forwarding configuration for the identity.
    #
    # If the value is `true`, you receive email notifications when bounce or
    # complaint events occur. These notifications are sent to the address
    # that you specified in the `Return-Path` header of the original email.
    #
    # You're required to have a method of tracking bounces and complaints.
    # If you haven't set up another mechanism for receiving bounce or
    # complaint notifications (for example, by setting up an event
    # destination), you receive an email notification when these events
    # occur (even if this setting is disabled).
    member feedback_forwarding_status : ::Bool, "FeedbackForwardingStatus", default: false

    # Specifies whether or not the identity is verified. You can only send
    # email from verified email addresses or domains. For more information
    # about verifying identities, see the [Amazon Pinpoint User
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/userguide/channels-email-manage-verify.html).
    member verified_for_sending_status : ::Bool, "VerifiedForSendingStatus", default: false

    # An object that contains information about the DKIM attributes for the
    # identity.
    member dkim_attributes : AWS::SESV2::DkimAttributes, "DkimAttributes"

    # An object that contains information about the Mail-From attributes for
    # the email identity.
    member mail_from_attributes : AWS::SESV2::MailFromAttributes, "MailFromAttributes"

    # A map of policy names to policies.
    member policies : ::Hash(::String, ::String), "Policies"

    # An array of objects that define the tags (keys and values) that are
    # associated with the email identity.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # The configuration set used by default when sending from this identity.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The verification status of the identity. The status can be one of the
    # following:
    #
    # - `PENDING` – The verification process was initiated, but Amazon SES
    #   hasn't yet been able to verify the identity.
    # - `SUCCESS` – The verification process completed successfully.
    # - `FAILED` – The verification process failed.
    # - `TEMPORARY_FAILURE` – A temporary issue is preventing Amazon SES
    #   from determining the verification status of the identity.
    # - `NOT_STARTED` – The verification process hasn't been initiated for
    #   the identity.
    member verification_status : (AWS::SESV2::VerificationStatus | ::String), "VerificationStatus", converter: AWS::SESV2::Converters::VerificationStatus

    # An object that contains additional information about the verification
    # status for the identity.
    member verification_info : AWS::SESV2::VerificationInfo, "VerificationInfo"

    define_shape_methods
  end

  # Represents a request to display the template object (which includes the
  # subject line, HTML part and text part) for the template you specify.
  class GetEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the template.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    define_shape_methods
  end

  # The following element is returned by the service.
  class GetEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The content of the email template, composed of a subject line, an HTML
    # part, and a text-only part.
    member template_content : AWS::SESV2::EmailTemplateContent, "TemplateContent", required: true

    # An array of objects that define the tags (keys and values) that are
    # associated with the email template.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    define_shape_methods
  end

  # Represents a request to retrieve information about an export job using
  # the export job ID.
  class GetExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The export job ID.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class GetExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The export job ID.
    member job_id : ::String, "JobId"

    # The type of source of the export job.
    member export_source_type : (AWS::SESV2::ExportSourceType | ::String), "ExportSourceType", converter: AWS::SESV2::Converters::ExportSourceType

    # The status of the export job.
    member job_status : (AWS::SESV2::JobStatus | ::String), "JobStatus", converter: AWS::SESV2::Converters::JobStatus

    # The destination of the export job. When `JobStatus` is `COMPLETED`,
    # this object includes `S3Url`, a pre-signed URL that you use to
    # download the export file.
    member export_destination : AWS::SESV2::ExportDestination, "ExportDestination"

    # The data source of the export job.
    member export_data_source : AWS::SESV2::ExportDataSource, "ExportDataSource"

    # The timestamp of when the export job was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the export job was completed.
    member completed_timestamp : ::Time, "CompletedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The failure details about an export job.
    member failure_info : AWS::SESV2::FailureInfo, "FailureInfo"

    # The statistics about the export job.
    member statistics : AWS::SESV2::ExportStatistics, "Statistics"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " job_id="
      @job_id.inspect(io)
      io << ", export_source_type="
      @export_source_type.inspect(io)
      io << ", job_status="
      @job_status.inspect(io)
      io << ", export_destination="
      @export_destination.inspect(io)
      io << ", export_data_source="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", completed_timestamp="
      @completed_timestamp.inspect(io)
      io << ", failure_info="
      @failure_info.inspect(io)
      io << ", statistics="
      @statistics.inspect(io)
      io << ">"
    end
  end

  # A request to retrieve the health of your account in the current Amazon
  # Web Services Region.
  class GetHealthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The health of your account.
  class GetHealthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account health status. Amazon SES returns `HEALTHY`, `INFO`,
    # `WARNING`, or `INSUFFICIENT_DATA`.
    member status : (AWS::SESV2::HealthStatus | ::String), "Status", converter: AWS::SESV2::Converters::HealthStatus, required: true

    # **Required.**
    # The deliverability categories that make up your account health score.
    member vitals : ::Array(AWS::SESV2::HealthVital), "Vitals", required: true

    # The health score, out of 100. It is the sum of the vitals' scores, and
    # the vitals' `MaxScore` values add up to 100 when fully scored. Absent
    # when Amazon SES has no account health score to report.
    member score : ::Int32, "Score"

    # The time when Amazon SES last updated the health of the account.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents a request for information about an import job using the
  # import job ID.
  class GetImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the import job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class GetImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string that represents the import job ID.
    member job_id : ::String, "JobId"

    # The destination of the import job.
    member import_destination : AWS::SESV2::ImportDestination, "ImportDestination"

    # The data source of the import job.
    member import_data_source : AWS::SESV2::ImportDataSource, "ImportDataSource"

    # The failure details about an import job.
    member failure_info : AWS::SESV2::FailureInfo, "FailureInfo"

    # The status of the import job.
    member job_status : (AWS::SESV2::JobStatus | ::String), "JobStatus", converter: AWS::SESV2::Converters::JobStatus

    # The time stamp of when the import job was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time stamp of when the import job was completed.
    member completed_timestamp : ::Time, "CompletedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current number of records processed.
    member processed_records_count : ::Int32, "ProcessedRecordsCount"

    # The number of records that failed processing because of invalid input
    # or other reasons.
    member failed_records_count : ::Int32, "FailedRecordsCount"

    define_shape_methods
  end

  # A request to return information about a message.
  class GetMessageInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A `MessageId` is a unique identifier for a message, and is returned
    # when sending emails through Amazon SES.
    member message_id : ::String, "MessageId", ignore_serialize: true, required: true, http: {location: :label, wire: "MessageId"}

    define_shape_methods
  end

  # Information about a message.
  class GetMessageInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the message.
    member message_id : ::String, "MessageId"

    # The from address used to send the message.
    member from_email_address : ::String, "FromEmailAddress"

    # The subject line of the message.
    member subject : ::String, "Subject"

    # A list of tags, in the form of name/value pairs, that were applied to
    # the email you sent, along with Amazon SES
    # [Auto-Tags](https://docs.aws.amazon.com/ses/latest/dg/monitor-using-event-publishing.html).
    member email_tags : ::Array(AWS::SESV2::MessageTag), "EmailTags"

    # A set of insights associated with the message.
    member insights : ::Array(AWS::SESV2::EmailInsights), "Insights"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message_id="
      @message_id.inspect(io)
      io << ", from_email_address="
      io << "[REDACTED]"
      io << ", subject="
      io << "[REDACTED]"
      io << ", email_tags="
      @email_tags.inspect(io)
      io << ", insights="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a request to display the multi-region endpoint
  # (global-endpoint).
  class GetMultiRegionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the multi-region endpoint (global-endpoint).
    member endpoint_name : ::String, "EndpointName", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointName"}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class GetMultiRegionEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the multi-region endpoint (global-endpoint).
    member endpoint_name : ::String, "EndpointName"

    # The ID of the multi-region endpoint (global-endpoint).
    member endpoint_id : ::String, "EndpointId"

    # Contains routes information for the multi-region endpoint
    # (global-endpoint).
    member routes : ::Array(AWS::SESV2::Route), "Routes"

    # The status of the multi-region endpoint (global-endpoint).
    #
    # - `CREATING` – The resource is being provisioned.
    # - `READY` – The resource is ready to use.
    # - `FAILED` – The resource failed to be provisioned.
    # - `DELETING` – The resource is being deleted as requested.
    member status : (AWS::SESV2::Status | ::String), "Status", converter: AWS::SESV2::Converters::Status

    # The time stamp of when the multi-region endpoint (global-endpoint) was
    # created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time stamp of when the multi-region endpoint (global-endpoint) was
    # last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A request to retrieve a recommendation.
  class GetRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the recommendation to retrieve.
    member recommendation_id : ::String, "RecommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommendationId"}

    define_shape_methods
  end

  # The recommendation that you requested.
  class GetRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the requested recommendation.
    member recommendation : AWS::SESV2::RecommendationDetails, "Recommendation", required: true

    define_shape_methods
  end

  # Represents a request to retrieve information about a specific reputation
  # entity.
  class GetReputationEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the reputation entity. For resource-type
    # entities, this is the Amazon Resource Name (ARN) of the resource.
    member reputation_entity_reference : ::String, "ReputationEntityReference", ignore_serialize: true, required: true, http: {location: :label, wire: "ReputationEntityReference"}

    # **Required.**
    # The type of reputation entity. Currently, only `RESOURCE` type
    # entities are supported.
    member reputation_entity_type : (AWS::SESV2::ReputationEntityType | ::String), "ReputationEntityType", converter: AWS::SESV2::Converters::ReputationEntityType, ignore_serialize: true, required: true, http: {location: :label, wire: "ReputationEntityType"}

    define_shape_methods
  end

  # Information about the requested reputation entity.
  class GetReputationEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reputation entity information, including status records, policy
    # configuration, and reputation impact.
    member reputation_entity : AWS::SESV2::ReputationEntity, "ReputationEntity"

    define_shape_methods
  end

  # A request to retrieve information about an email address that's on the
  # suppression list for your account or for a specific tenant.
  class GetSuppressedDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email address that's on the suppression list for your account or
    # for the specified tenant.
    member email_address : ::String, "EmailAddress", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailAddress"}

    # The name of the tenant whose suppression list you want to query. If
    # you omit this parameter, the operation targets the account-level
    # suppression list.
    member tenant_name : ::String, "TenantName", ignore_serialize: true, http: {location: :query, wire: "TenantName"}

    define_shape_methods
  end

  # Information about the suppressed email address.
  class GetSuppressedDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object containing information about the suppressed email address.
    member suppressed_destination : AWS::SESV2::SuppressedDestination, "SuppressedDestination", required: true

    define_shape_methods
  end

  # Represents a request to get information about a specific tenant.
  class GetTenantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tenant to retrieve information about.
    member tenant_name : ::String, "TenantName", required: true

    define_shape_methods
  end

  # Information about a specific tenant.
  class GetTenantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains details about the tenant.
    member tenant : AWS::SESV2::Tenant, "Tenant"

    define_shape_methods
  end

  # An object containing additional settings for your VDM configuration as
  # applicable to the Guardian.
  class GuardianAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the status of your VDM optimized shared delivery. Can be one
    # of the following:
    #
    # - `ENABLED` – Amazon SES enables optimized shared delivery for your
    #   account.
    # - `DISABLED` – Amazon SES disables optimized shared delivery for
    #   your account.
    member optimized_shared_delivery : (AWS::SESV2::FeatureStatus | ::String), "OptimizedSharedDelivery", converter: AWS::SESV2::Converters::FeatureStatus

    # Eligible accounts can set the action mode for recommendations.
    #
    # - `MANUAL` – Every change waits for you to accept it.
    # - `AUTO` – Amazon SES applies eligible changes itself.
    #
    # The default for eligible accounts is `MANUAL`.
    member action_mode : (AWS::SESV2::RecommendationActionMode | ::String), "ActionMode", converter: AWS::SESV2::Converters::RecommendationActionMode

    define_shape_methods
  end

  # An object containing additional settings for your VDM configuration as
  # applicable to the Guardian.
  class GuardianOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the status of your VDM optimized shared delivery. Can be one
    # of the following:
    #
    # - `ENABLED` – Amazon SES enables optimized shared delivery for the
    #   configuration set.
    # - `DISABLED` – Amazon SES disables optimized shared delivery for the
    #   configuration set.
    member optimized_shared_delivery : (AWS::SESV2::FeatureStatus | ::String), "OptimizedSharedDelivery", converter: AWS::SESV2::Converters::FeatureStatus

    define_shape_methods
  end

  # One problem that lowers a vital.
  class HealthIssue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The problem, in one line.
    member title : ::String, "Title", required: true

    # **Required.**
    # The number of points this issue deducts from the vital's score.
    member points : ::Int32, "Points", required: true

    # **Required.**
    # Up to 100 IDs of the recommendations that address this problem, one
    # for each affected resource. `ListRecommendations` with the `VITAL` and
    # `STATUS` filters returns all matching recommendations for the vital,
    # including recommendations for other issues.
    member recommendation_ids : ::Array(::String), "RecommendationIds", required: true

    define_shape_methods
  end

  # The status of the account or of a vital. `HEALTHY` means that there is
  # nothing to fix. `INFO` means that there are some opportunities to
  # improve. `WARNING` means that the account needs attention.
  # `INSUFFICIENT_DATA` means that Amazon SES has insufficient information
  # to assess health. `DISABLED` is reserved.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::HealthStatus, HealthStatus,
    {Healthy, "HEALTHY", ""},
    {Info, "INFO", ""},
    {Warning, "WARNING", ""},
    {InsufficientData, "INSUFFICIENT_DATA", ""},
    {Disabled, "DISABLED", ""},
  )

  # Why a vital has the status `INSUFFICIENT_DATA`. `PENDING` means that
  # Amazon SES has not evaluated the account yet. `STALE` means that Amazon
  # SES has no current evaluation of the vital that it can report.
  # `NOT_APPLICABLE` means that no recommendation type applies to the
  # account for the vital. `PROBATION` and `SHUTDOWN` are reserved.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::HealthStatusReason, HealthStatusReason,
    {Pending, "PENDING", ""},
    {Stale, "STALE", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
    {Probation, "PROBATION", ""},
    {Shutdown, "SHUTDOWN", ""},
  )

  # An assessment of one aspect of email deliverability. `READINESS` covers
  # your sending setup, `DELIVERY` covers whether messages reach recipients'
  # mail servers, and `ENGAGEMENT` covers how recipients respond to your
  # messages.
  class HealthVital
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the vital: `READINESS`, `DELIVERY`, or `ENGAGEMENT`.
    member vital_name : (AWS::SESV2::HealthVitalName | ::String), "VitalName", converter: AWS::SESV2::Converters::HealthVitalName, required: true

    # **Required.**
    # The status of the vital. Amazon SES returns `HEALTHY`, `WARNING`, or
    # `INSUFFICIENT_DATA`.
    member status : (AWS::SESV2::HealthStatus | ::String), "Status", converter: AWS::SESV2::Converters::HealthStatus, required: true

    # **Required.**
    # The issues that lower the vital, one entry for each problem.
    member issues : ::Array(AWS::SESV2::HealthIssue), "Issues", required: true

    # When present, explains why the vital has the status
    # `INSUFFICIENT_DATA`.
    member reason : (AWS::SESV2::HealthStatusReason | ::String), "Reason", converter: AWS::SESV2::Converters::HealthStatusReason

    # The current score for this vital. Absent when `Status` is
    # `INSUFFICIENT_DATA`.
    member score : ::Int32, "Score"

    # The maximum possible score for this vital. For a scored vital, the
    # difference between `MaxScore` and `Score` is the total points deducted
    # by its issues.
    member max_score : ::Int32, "MaxScore"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::HealthVitalName, HealthVitalName,
    {Readiness, "READINESS", ""},
    {Delivery, "DELIVERY", ""},
    {Engagement, "ENGAGEMENT", ""},
  )

  # The https policy to use for tracking open and click events. If the value
  # is OPTIONAL or HttpsPolicy is not specified, the open trackers use HTTP
  # and click tracker use the original protocol of the link. If the value is
  # REQUIRE, both open and click tracker uses HTTPS and if the value is
  # REQUIRE_OPEN_ONLY open tracker uses HTTPS and link tracker is same as
  # original protocol of the link.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::HttpsPolicy, HttpsPolicy,
    {Require, "REQUIRE", ""},
    {RequireOpenOnly, "REQUIRE_OPEN_ONLY", ""},
    {Optional, "OPTIONAL", ""},
  )

  # An object that contains information about an S/MIME certificate that's
  # associated with an email identity.
  class IdentityCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email address that the certificate applies to.
    member from_address : ::String, "FromAddress"

    # The status of the certificate association. A status of `ACTIVE`
    # indicates that the certificate is ready to use for signing.
    member status : (AWS::SESV2::IdentityCertificateStatus | ::String), "Status", converter: AWS::SESV2::Converters::IdentityCertificateStatus

    # The Amazon Resource Name (ARN) of the Certificate Manager (ACM)
    # certificate that's associated with the email identity.
    member certificate_arn : ::String, "CertificateArn"

    # The timestamp after which the certificate is no longer valid.
    member certificate_expiry_time : ::Time, "CertificateExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The status of an S/MIME certificate that's associated with an email
  # identity. The status can be one of the following values:
  #
  # - `PROVISIONING` – The certificate association was created and the
  #   certificate is being prepared for use.
  # - `ACTIVE` – The certificate is ready to use for signing.
  # - `INACTIVE` – The certificate is no longer used for signing.
  # - `DEPROVISIONING` – The certificate association is being cleaned up.
  # - `FAILED` – The certificate couldn't be prepared for use, or the
  #   certificate has expired.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::IdentityCertificateStatus, IdentityCertificateStatus,
    {Provisioning, "PROVISIONING", ""},
    {Inactive, "INACTIVE", ""},
    {Deprovisioning, "DEPROVISIONING", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
  )

  # The filter key to use when listing email identities. This can be one of
  # the following:
  #
  # - `IDENTITY_NAME_CONTAINS` – Filter by a substring of the identity
  #   name.
  # - `IDENTITY_TYPE` – Filter by identity type.
  # - `VERIFICATION_STATUS` – Filter by verification status.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::IdentityFilterKey, IdentityFilterKey,
    {IdentityNameContains, "IDENTITY_NAME_CONTAINS", ""},
    {IdentityType, "IDENTITY_TYPE", ""},
    {VerificationStatus, "VERIFICATION_STATUS", ""},
  )

  # Information about an email identity.
  class IdentityInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email identity type. Note: the `MANAGED_DOMAIN` type is not
    # supported for email identity types.
    member identity_type : (AWS::SESV2::IdentityType | ::String), "IdentityType", converter: AWS::SESV2::Converters::IdentityType

    # The address or domain of the identity.
    member identity_name : ::String, "IdentityName"

    # Indicates whether or not you can send email from the identity.
    #
    # An *identity* is an email address or domain that you send email from.
    # Before you can send email from an identity, you have to demostrate
    # that you own the identity, and that you authorize Amazon SES to send
    # email from that identity.
    member sending_enabled : ::Bool, "SendingEnabled", default: false

    # The verification status of the identity. The status can be one of the
    # following:
    #
    # - `PENDING` – The verification process was initiated, but Amazon SES
    #   hasn't yet been able to verify the identity.
    # - `SUCCESS` – The verification process completed successfully.
    # - `FAILED` – The verification process failed.
    # - `TEMPORARY_FAILURE` – A temporary issue is preventing Amazon SES
    #   from determining the verification status of the identity.
    # - `NOT_STARTED` – The verification process hasn't been initiated for
    #   the identity.
    member verification_status : (AWS::SESV2::VerificationStatus | ::String), "VerificationStatus", converter: AWS::SESV2::Converters::VerificationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::IdentityType, IdentityType,
    {EmailAddress, "EMAIL_ADDRESS", ""},
    {Domain, "DOMAIN", ""},
    {ManagedDomain, "MANAGED_DOMAIN", ""},
  )

  # An object that contains details about the data source of the import job.
  class ImportDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon S3 URL in the format s3:///.
    member s3_url : ::String, "S3Url", required: true

    # **Required.**
    # The data format of the import job's data source.
    member data_format : (AWS::SESV2::DataFormat | ::String), "DataFormat", converter: AWS::SESV2::Converters::DataFormat, required: true

    define_shape_methods
  end

  # An object that contains details about the resource destination the
  # import job is going to target.
  class ImportDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that contains the action of the import job towards
    # suppression list.
    member suppression_list_destination : AWS::SESV2::SuppressionListDestination, "SuppressionListDestination"

    # An object that contains the action of the import job towards a contact
    # list.
    member contact_list_destination : AWS::SESV2::ContactListDestination, "ContactListDestination"

    define_shape_methods
  end

  # The destination of the import job, which can be used to list import jobs
  # that have a certain `ImportDestinationType`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ImportDestinationType, ImportDestinationType,
    {SuppressionList, "SUPPRESSION_LIST", ""},
    {ContactList, "CONTACT_LIST", ""},
  )

  # A summary of the import job.
  class ImportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member job_id : ::String, "JobId"

    member import_destination : AWS::SESV2::ImportDestination, "ImportDestination"

    member job_status : (AWS::SESV2::JobStatus | ::String), "JobStatus", converter: AWS::SESV2::Converters::JobStatus

    # The date and time when the import job was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current number of records processed.
    member processed_records_count : ::Int32, "ProcessedRecordsCount"

    # The number of records that failed processing because of invalid input
    # or other reasons.
    member failed_records_count : ::Int32, "FailedRecordsCount"

    define_shape_methods
  end

  # An object that contains information about the inbox placement data
  # settings for a verified domain that’s associated with your Amazon Web
  # Services account. This data is available only if you enabled the
  # Deliverability dashboard for the domain.
  class InboxPlacementTrackingOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether inbox placement data is being tracked for the
    # domain.
    member global : ::Bool, "Global", default: false

    # An array of strings, one for each major email provider that the inbox
    # placement data applies to.
    member tracked_isps : ::Array(::String), "TrackedIsps"

    define_shape_methods
  end

  # An object containing details about a specific event.
  class InsightsEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp of the event.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The type of event:
    #
    # - `SEND` - The send request was successful and SES will attempt to
    #   deliver the message to the recipient’s mail server. (If
    #   account-level or global suppression is being used, SES will still
    #   count it as a send, but delivery is suppressed.)
    # - `DELIVERY` - SES successfully delivered the email to the recipient's
    #   mail server. Excludes deliveries to the mailbox simulator, and those
    #   from emails addressed to more than one recipient.
    # - `BOUNCE` - Feedback received for delivery failures. Additional
    #   details about the bounce are provided in the `Details` object.
    #   Excludes bounces from the mailbox simulator, and those from emails
    #   addressed to more than one recipient.
    # - `COMPLAINT` - Complaint received for the email. Additional details
    #   about the complaint are provided in the `Details` object. This
    #   excludes complaints from the mailbox simulator, those originating
    #   from your account-level suppression list (if enabled), and those
    #   from emails addressed to more than one recipient.
    # - `OPEN` - Open event for emails including open trackers. Excludes
    #   opens for emails addressed to more than one recipient.
    # - `CLICK` - Click event for emails including wrapped links. Excludes
    #   clicks for emails addressed to more than one recipient.
    member type_ : (AWS::SESV2::EventType | ::String), "Type", converter: AWS::SESV2::Converters::EventType

    # Details about bounce or complaint events.
    member details : AWS::SESV2::EventDetails, "Details"

    define_shape_methods
  end

  struct InternalServiceErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request couldn't be processed because an error occurred with the
  # Amazon SES API v2.
  class InternalServiceErrorException < ServiceError
    json_error InternalServiceErrorExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified request includes an invalid or expired token.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "message"
  end

  # An object that describes how email sent during the predictive inbox
  # placement test was handled by a certain email provider.
  class IspPlacement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the email provider that the inbox placement data applies
    # to.
    member isp_name : ::String, "IspName"

    # An object that contains inbox placement metrics for a specific email
    # provider.
    member placement_statistics : AWS::SESV2::PlacementStatistics, "PlacementStatistics"

    define_shape_methods
  end

  # The status of a job.
  #
  # - `CREATED` – Job has just been created.
  # - `PROCESSING` – Job is processing.
  # - `COMPLETED` – Job has completed processing successfully.
  # - `FAILED` – An error occurred during processing.
  # - `CANCELLED` – Job has been canceled.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::JobStatus, JobStatus,
    {Created, "CREATED", ""},
    {Processing, "PROCESSING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # An object that defines an Amazon Kinesis Data Firehose destination for
  # email events. You can use Amazon Kinesis Data Firehose to stream data to
  # other services, such as Amazon S3 and Amazon Redshift.
  class KinesisFirehoseDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that the Amazon SES API
    # v2 uses to send email events to the Amazon Kinesis Data Firehose
    # stream.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Kinesis Data Firehose
    # stream that the Amazon SES API v2 sends email events to.
    member delivery_stream_arn : ::String, "DeliveryStreamArn", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There are too many instances of the specified resource type.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # A request to obtain a list of configuration sets for your Amazon SES
  # account in the current Amazon Web Services Region.
  class ListConfigurationSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that contains filters to apply when listing configuration
    # sets. You can filter by a substring of the configuration set name.
    member filter : ::Hash((AWS::SESV2::ConfigurationSetFilterKey | ::String), ::String), "Filter", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::SESV2::ConfigurationSetFilterKey, AWS::JSON::IdentityConverter(::String))

    # A token returned from a previous call to `ListConfigurationSets` to
    # indicate the position in the list of configuration sets.
    member next_token : ::String, "NextToken"

    # The number of results to show in a single call to
    # `ListConfigurationSets`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # A list of configuration sets in your Amazon SES account in the current
  # Amazon Web Services Region.
  class ListConfigurationSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains all of the configuration sets in your Amazon
    # SES account in the current Amazon Web Services Region.
    member configuration_sets : ::Array(::String), "ConfigurationSets"

    # A token that indicates that there are additional configuration sets to
    # list. To view additional configuration sets, issue another request to
    # `ListConfigurationSets`, and pass this token in the `NextToken`
    # parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContactListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of contact lists to return at once. Use this parameter
    # to paginate results. If additional contact lists exist beyond the
    # specified limit, the `NextToken` element is sent in the response. Use
    # the `NextToken` value in subsequent requests to retrieve additional
    # lists.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    # A string token indicating that there might be additional contact lists
    # available to be listed. Use the token provided in the Response to use
    # in the subsequent call to ListContactLists with the same parameters to
    # retrieve the next page of contact lists.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListContactListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The available contact lists.
    member contact_lists : ::Array(AWS::SESV2::ContactList), "ContactLists"

    # A string token indicating that there might be additional contact lists
    # available to be listed. Copy this token to a subsequent call to
    # `ListContactLists` with the same parameters to retrieve the next page
    # of contact lists.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A filter that can be applied to a list of contacts.
  class ListContactsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status by which you are filtering: `OPT_IN` or `OPT_OUT`.
    member filtered_status : (AWS::SESV2::SubscriptionStatus | ::String), "FilteredStatus", converter: AWS::SESV2::Converters::SubscriptionStatus

    # Used for filtering by a specific topic preference.
    member topic_filter : AWS::SESV2::TopicFilter, "TopicFilter"

    # The filter that selects contacts by the values of their contact
    # attributes. You can't use this filter together with `FilteredStatus`
    # or `TopicFilter`. If you do, Amazon SES API v2 rejects the request
    # with a `BadRequestException`.
    #
    # This filter selects contacts by their attribute values, so the
    # contacts that it returns reveal those values. A `ListContacts` request
    # that contains this filter therefore also requires permission for
    # `ses:GetContact` on the contact list, in addition to
    # `ses:ListContacts`. Without that permission, the request fails with an
    # `AccessDeniedException`.
    #
    # This filter doesn't return attribute data. To return attributes, use
    # `AttributesToGet`.
    member attribute_filter : AWS::SESV2::ContactAttributeFilter, "AttributeFilter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " filtered_status="
      @filtered_status.inspect(io)
      io << ", topic_filter="
      @topic_filter.inspect(io)
      io << ", attribute_filter="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListContactsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName", ignore_serialize: true, required: true, http: {location: :label, wire: "ContactListName"}

    # A filter that can be applied to a list of contacts.
    member filter : AWS::SESV2::ListContactsFilter, "Filter"

    # The number of contacts that may be returned at once, which is
    # dependent on if there are more or less contacts than the value of the
    # PageSize. Use this parameter to paginate results. If additional
    # contacts exist beyond the specified limit, the `NextToken` element is
    # sent in the response. Use the `NextToken` value in subsequent requests
    # to retrieve additional contacts.
    member page_size : ::Int32, "PageSize"

    # A string token indicating that there might be additional contacts
    # available to be listed. Use the token provided in the Response to use
    # in the subsequent call to ListContacts with the same parameters to
    # retrieve the next page of contacts.
    member next_token : ::String, "NextToken"

    # The names of the contact attributes to return in the `AttributesData`
    # of each contact. You can specify up to 20 names. You can use this
    # parameter with any filter, or with no filter. If you don't specify
    # this parameter, or if you specify an empty list, `ListContacts`
    # doesn't return attribute data.
    #
    # To return every attribute in the contact attributes schema of the
    # contact list, specify `*` as the only name in the list. If the list
    # contains `*` and any other name, Amazon SES API v2 rejects the request
    # with a `BadRequestException`.
    #
    # If the contact list has a contact attributes schema, each name other
    # than `*` must be an attribute in the schema. Otherwise, Amazon SES API
    # v2 rejects the request with a `BadRequestException`.
    #
    # If the contact list has no schema, each name other than `*` must still
    # be a valid attribute path, or Amazon SES API v2 rejects the request
    # with a `BadRequestException`. A period (.) separates nesting levels,
    # so `address.city` names the `city` value inside `address`, never a key
    # that contains a period. A name can have at most 5 levels, and a level
    # can't be empty, contain `[`, `]`, or `\`, or have whitespace at its
    # start or end. Amazon SES API v2 returns the value at each listed path,
    # nested the same way in `AttributesData`, and `*` returns every
    # top-level key of each contact. A stored key that itself contains a
    # period can be returned only with `*`.
    #
    # A request that specifies one or more names also requires permission
    # for `ses:GetContact` on the contact list, in addition to
    # `ses:ListContacts`. Without that permission, the request fails with an
    # `AccessDeniedException`.
    member attributes_to_get : ::Array(::String), "AttributesToGet"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contact_list_name="
      @contact_list_name.inspect(io)
      io << ", filter="
      io << "[REDACTED]"
      io << ", page_size="
      @page_size.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", attributes_to_get="
      @attributes_to_get.inspect(io)
      io << ">"
    end
  end

  class ListContactsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The contacts present in a specific contact list.
    member contacts : ::Array(AWS::SESV2::Contact), "Contacts"

    # A string token indicating that there might be additional contacts
    # available to be listed. Copy this token to a subsequent call to
    # `ListContacts` with the same parameters to retrieve the next page of
    # contacts.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contacts="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Represents a request to list the existing custom verification email
  # templates for your account.
  class ListCustomVerificationEmailTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token returned from a previous call to
    # `ListCustomVerificationEmailTemplates` to indicate the position in the
    # list of custom verification email templates.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to show in a single call to
    # `ListCustomVerificationEmailTemplates`. If the number of results is
    # larger than the number you specified in this parameter, then the
    # response includes a `NextToken` element, which you can use to obtain
    # additional results.
    #
    # The value you specify has to be at least 1, and can be no more than
    # 50.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # The following elements are returned by the service.
  class ListCustomVerificationEmailTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the custom verification email templates that exist in your
    # account.
    member custom_verification_email_templates : ::Array(AWS::SESV2::CustomVerificationEmailTemplateMetadata), "CustomVerificationEmailTemplates"

    # A token indicating that there are additional custom verification email
    # templates available to be listed. Pass this token to a subsequent call
    # to `ListCustomVerificationEmailTemplates` to retrieve the next 50
    # custom verification email templates.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A request to obtain a list of dedicated IP pools.
  class ListDedicatedIpPoolsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token returned from a previous call to `ListDedicatedIpPools` to
    # indicate the position in the list of dedicated IP pools.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to show in a single call to
    # `ListDedicatedIpPools`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # A list of dedicated IP pools.
  class ListDedicatedIpPoolsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all of the dedicated IP pools that are associated with your
    # Amazon Web Services account in the current Region.
    member dedicated_ip_pools : ::Array(::String), "DedicatedIpPools"

    # A token that indicates that there are additional IP pools to list. To
    # view additional IP pools, issue another request to
    # `ListDedicatedIpPools`, passing this token in the `NextToken`
    # parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A request to list all of the predictive inbox placement tests that
  # you've performed.
  class ListDeliverabilityTestReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token returned from a previous call to
    # `ListDeliverabilityTestReports` to indicate the position in the list
    # of predictive inbox placement tests.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to show in a single call to
    # `ListDeliverabilityTestReports`. If the number of results is larger
    # than the number you specified in this parameter, then the response
    # includes a `NextToken` element, which you can use to obtain additional
    # results.
    #
    # The value you specify has to be at least 0, and can be no more than
    # 1000.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # A list of the predictive inbox placement test reports that are available
  # for your account, regardless of whether or not those tests are complete.
  class ListDeliverabilityTestReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains a lists of predictive inbox placement tests
    # that you've performed.
    member deliverability_test_reports : ::Array(AWS::SESV2::DeliverabilityTestReport), "DeliverabilityTestReports", required: true

    # A token that indicates that there are additional predictive inbox
    # placement tests to list. To view additional predictive inbox placement
    # tests, issue another request to `ListDeliverabilityTestReports`, and
    # pass this token in the `NextToken` parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Retrieve deliverability data for all the campaigns that used a specific
  # domain to send email during a specified time range. This data is
  # available for a domain only if you enabled the Deliverability dashboard.
  class ListDomainDeliverabilityCampaignsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The first day that you want to obtain deliverability data for.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "StartDate"}

    # **Required.**
    # The last day that you want to obtain deliverability data for. This
    # value has to be less than or equal to 30 days after the value of the
    # `StartDate` parameter.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "EndDate"}

    # **Required.**
    # The domain to obtain deliverability data for.
    member subscribed_domain : ::String, "SubscribedDomain", ignore_serialize: true, required: true, http: {location: :label, wire: "SubscribedDomain"}

    # A token that’s returned from a previous call to the
    # `ListDomainDeliverabilityCampaigns` operation. This token indicates
    # the position of a campaign in the list of campaigns.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to include in response to a single call
    # to the `ListDomainDeliverabilityCampaigns` operation. If the number of
    # results is larger than the number that you specify in this parameter,
    # the response includes a `NextToken` element, which you can use to
    # obtain additional results.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # An array of objects that provide deliverability data for all the
  # campaigns that used a specific domain to send email during a specified
  # time range. This data is available for a domain only if you enabled the
  # Deliverability dashboard for the domain.
  class ListDomainDeliverabilityCampaignsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each campaign that used the domain to
    # send email during the specified time range.
    member domain_deliverability_campaigns : ::Array(AWS::SESV2::DomainDeliverabilityCampaign), "DomainDeliverabilityCampaigns", required: true

    # A token that’s returned from a previous call to the
    # `ListDomainDeliverabilityCampaigns` operation. This token indicates
    # the position of the campaign in the list of campaigns.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A request to list all of the email identities associated with your
  # Amazon Web Services account. This list includes identities that you've
  # already verified, identities that are unverified, and identities that
  # were verified in the past, but are no longer verified.
  class ListEmailIdentitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that contains filters to apply when listing email
    # identities. You can filter by a substring of the identity name, by
    # identity type, or by verification status.
    member filter : ::Hash((AWS::SESV2::IdentityFilterKey | ::String), ::String), "Filter", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::SESV2::IdentityFilterKey, AWS::JSON::IdentityConverter(::String))

    # A token returned from a previous call to `ListEmailIdentities` to
    # indicate the position in the list of identities.
    member next_token : ::String, "NextToken"

    # The number of results to show in a single call to
    # `ListEmailIdentities`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    #
    # The value you specify has to be at least 0, and can be no more than
    # 1000.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # A list of all of the identities that you've attempted to verify,
  # regardless of whether or not those identities were successfully
  # verified.
  class ListEmailIdentitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that includes all of the email identities associated with
    # your Amazon Web Services account.
    member email_identities : ::Array(AWS::SESV2::IdentityInfo), "EmailIdentities"

    # A token that indicates that there are additional configuration sets to
    # list. To view additional configuration sets, issue another request to
    # `ListEmailIdentities`, and pass this token in the `NextToken`
    # parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A request to list the S/MIME certificates that are associated with an
  # email identity.
  class ListEmailIdentityCertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity whose certificate associations you want to list.
    member email_identity : ::String, "EmailIdentity", required: true

    # A token returned from a previous call to
    # `ListEmailIdentityCertificates` to indicate the position in the list
    # of certificates.
    member next_token : ::String, "NextToken"

    # The number of results to show in a single call to
    # `ListEmailIdentityCertificates`. If the number of results is larger
    # than the number you specified in this parameter, then the response
    # includes a `NextToken` element, which you can use to obtain additional
    # results.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # Information about the S/MIME certificates that are associated with an
  # email identity.
  class ListEmailIdentityCertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains the certificate associations for the email
    # identity. Each entry includes the from address, the certificate's
    # status, its Amazon Resource Name (ARN), and its expiry time.
    member certificates : ::Array(AWS::SESV2::IdentityCertificate), "Certificates"

    # A token that indicates that there are additional certificates to list.
    # To view additional certificates, issue another request to
    # `ListEmailIdentityCertificates`, and pass this token in the
    # `NextToken` parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents a request to list the email templates present in your Amazon
  # SES account in the current Amazon Web Services Region. For more
  # information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html).
  class ListEmailTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token returned from a previous call to `ListEmailTemplates` to
    # indicate the position in the list of email templates.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to show in a single call to
    # `ListEmailTemplates`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    #
    # The value you specify has to be at least 1, and can be no more than
    # 100.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # The following elements are returned by the service.
  class ListEmailTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array the contains the name and creation time stamp for each
    # template in your Amazon SES account.
    member templates_metadata : ::Array(AWS::SESV2::EmailTemplateMetadata), "TemplatesMetadata"

    # A token indicating that there are additional email templates available
    # to be listed. Pass this token to a subsequent `ListEmailTemplates`
    # call to retrieve the next 10 email templates.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents a request to list all export jobs with filters.
  class ListExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token returned from a previous call to `ListExportJobs`
    # to indicate the position in the list of export jobs.
    member next_token : ::String, "NextToken"

    # Maximum number of export jobs to return at once. Use this parameter to
    # paginate results. If additional export jobs exist beyond the specified
    # limit, the `NextToken` element is sent in the response. Use the
    # `NextToken` value in subsequent calls to `ListExportJobs` to retrieve
    # additional export jobs.
    member page_size : ::Int32, "PageSize"

    # A value used to list export jobs that have a certain
    # `ExportSourceType`.
    member export_source_type : (AWS::SESV2::ExportSourceType | ::String), "ExportSourceType", converter: AWS::SESV2::Converters::ExportSourceType

    # A value used to list export jobs that have a certain `JobStatus`.
    member job_status : (AWS::SESV2::JobStatus | ::String), "JobStatus", converter: AWS::SESV2::Converters::JobStatus

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class ListExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the export job summaries.
    member export_jobs : ::Array(AWS::SESV2::ExportJobSummary), "ExportJobs"

    # A string token indicating that there might be additional export jobs
    # available to be listed. Use this token to a subsequent call to
    # `ListExportJobs` with the same parameters to retrieve the next page of
    # export jobs.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents a request to list all of the import jobs for a data
  # destination within the specified maximum number of import jobs.
  class ListImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The destination of the import job, which can be used to list import
    # jobs that have a certain `ImportDestinationType`.
    member import_destination_type : (AWS::SESV2::ImportDestinationType | ::String), "ImportDestinationType", converter: AWS::SESV2::Converters::ImportDestinationType

    # A string token indicating that there might be additional import jobs
    # available to be listed. Copy this token to a subsequent call to
    # `ListImportJobs` with the same parameters to retrieve the next page of
    # import jobs.
    member next_token : ::String, "NextToken"

    # Maximum number of import jobs to return at once. Use this parameter to
    # paginate results. If additional import jobs exist beyond the specified
    # limit, the `NextToken` element is sent in the response. Use the
    # `NextToken` value in subsequent requests to retrieve additional
    # addresses.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class ListImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the import job summaries.
    member import_jobs : ::Array(AWS::SESV2::ImportJobSummary), "ImportJobs"

    # A string token indicating that there might be additional import jobs
    # available to be listed. Copy this token to a subsequent call to
    # `ListImportJobs` with the same parameters to retrieve the next page of
    # import jobs.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # An object used to specify a list or topic to which an email belongs,
  # which will be used when a contact chooses to unsubscribe.
  class ListManagementOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName", required: true

    # The name of the topic.
    member topic_name : ::String, "TopicName"

    define_shape_methods
  end

  # Represents a request to list all the multi-region endpoints
  # (global-endpoints) whose primary region is the AWS-Region where
  # operation is executed.
  class ListMultiRegionEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token returned from a previous call to `ListMultiRegionEndpoints` to
    # indicate the position in the list of multi-region endpoints
    # (global-endpoints).
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to show in a single call to
    # `ListMultiRegionEndpoints`. If the number of results is larger than
    # the number you specified in this parameter, the response includes a
    # `NextToken` element that you can use to retrieve the next page of
    # results.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # The following elements are returned by the service.
  class ListMultiRegionEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains key multi-region endpoint (global-endpoint)
    # properties.
    member multi_region_endpoints : ::Array(AWS::SESV2::MultiRegionEndpoint), "MultiRegionEndpoints"

    # A token indicating that there are additional multi-region endpoints
    # (global-endpoints) available to be listed. Pass this token to a
    # subsequent `ListMultiRegionEndpoints` call to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A request to list the history of a recommendation.
  class ListRecommendationEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the recommendation whose history you want to list.
    member recommendation_id : ::String, "RecommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommendationId"}

    # Lists only the events of this type. Without it, the list has every
    # type.
    member type_ : (AWS::SESV2::RecommendationEventType | ::String), "Type", converter: AWS::SESV2::Converters::RecommendationEventType

    # The order of the events by `Timestamp`. The default is `DESCENDING`,
    # which lists the newest event first.
    member sort_order : (AWS::SESV2::SortOrder | ::String), "SortOrder", converter: AWS::SESV2::Converters::SortOrder

    # A token returned from a previous call to `ListRecommendationEvents` to
    # indicate the position in the list of events.
    member next_token : ::String, "NextToken"

    # The maximum number of events to return in one call. Specify a value
    # between 1 and 100. If the response includes a `NextToken`, use it to
    # continue listing events.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # A page of events from the history of a recommendation.
  class ListRecommendationEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The events on this page. An empty page can still include a
    # `NextToken`.
    member events : ::Array(AWS::SESV2::RecommendationEvent), "Events", required: true

    # A token that indicates that there are additional events to list. To
    # view additional events, issue another request to
    # `ListRecommendationEvents`, and pass this token in the `NextToken`
    # parameter. A page can contain fewer events than the page size, or
    # none, and still include a token. The last page has no token.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " events="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The `ListRecommendations` filter type. This can be one of the following:
  #
  # - `TYPE` – The recommendation type, with values like `DKIM`, `SPF`,
  #   `DMARC`, `BIMI`, or `COMPLAINT`.
  # - `IMPACT` – The impact of the recommendation on your sending, such as
  #   `HIGH` or `LOW`.
  # - `STATUS` – The status of the recommendation, such as `OPEN` or
  #   `FIXED`.
  # - `RESOURCE_ARN` – The resource affected by the recommendation, with
  #   values like `arn:aws:ses:us-east-1:123456789012:identity/example.com`.
  # - `VITAL` – The deliverability category that the recommendation
  #   concerns. The categories are `READINESS`, `DELIVERY`, and
  #   `ENGAGEMENT`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ListRecommendationsFilterKey, ListRecommendationsFilterKey,
    {Type, "TYPE", ""},
    {Impact, "IMPACT", ""},
    {Status, "STATUS", ""},
    {ResourceArn, "RESOURCE_ARN", ""},
    {Vital, "VITAL", ""},
  )

  # Represents a request to list the existing recommendations for your
  # account.
  class ListRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use a single filter, or combine `STATUS` with `IMPACT` or `TYPE`. See
    # `ListRecommendationsFilterKey` for the filter keys and their values.
    #
    # Eligible accounts can combine the listed filter keys and use
    # comma-separated `STATUS` values to match any of the specified
    # statuses. The filter
    # `{"VITAL":"DELIVERY","STATUS":"OPEN,PENDING_REVIEW"}` matches delivery
    # recommendations with either status.
    member filter : ::Hash((AWS::SESV2::ListRecommendationsFilterKey | ::String), ::String), "Filter", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::SESV2::ListRecommendationsFilterKey, AWS::JSON::IdentityConverter(::String))

    # A token returned from a previous call to `ListRecommendations` to
    # indicate the position in the list of recommendations.
    member next_token : ::String, "NextToken"

    # The number of results to show in a single call to
    # `ListRecommendations`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    #
    # The value you specify has to be at least 1, and can be no more than
    # 100.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # Contains the response to your request to retrieve the list of
  # recommendations for your account.
  class ListRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recommendations applicable to your account.
    member recommendations : ::Array(AWS::SESV2::Recommendation), "Recommendations"

    # A string token indicating that there might be additional
    # recommendations available to be listed. Use the token provided in the
    # `ListRecommendationsResponse` to use in the subsequent call to
    # `ListRecommendations` with the same parameters to retrieve the next
    # page of recommendations.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents a request to list reputation entities with optional
  # filtering.
  class ListReputationEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that contains filters to apply when listing reputation
    # entities. You can filter by entity type, reputation impact, sending
    # status, or entity reference prefix.
    member filter : ::Hash((AWS::SESV2::ReputationEntityFilterKey | ::String), ::String), "Filter", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::SESV2::ReputationEntityFilterKey, AWS::JSON::IdentityConverter(::String))

    # A token returned from a previous call to `ListReputationEntities` to
    # indicate the position in the list of reputation entities.
    member next_token : ::String, "NextToken"

    # The number of results to show in a single call to
    # `ListReputationEntities`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # A list of reputation entities in your account.
  class ListReputationEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains information about the reputation entities in
    # your account.
    member reputation_entities : ::Array(AWS::SESV2::ReputationEntity), "ReputationEntities"

    # A token that indicates that there are additional reputation entities
    # to list. To view additional reputation entities, issue another request
    # to `ListReputationEntities`, and pass this token in the `NextToken`
    # parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents a request to list tenants associated with a specific
  # resource.
  class ListResourceTenantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list associated
    # tenants for.
    member resource_arn : ::String, "ResourceArn", required: true

    # The number of results to show in a single call to
    # `ListResourceTenants`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    member page_size : ::Int32, "PageSize"

    # A token returned from a previous call to `ListResourceTenants` to
    # indicate the position in the list of resource tenants.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Information about tenants associated with a specific resource.
  class ListResourceTenantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains information about each tenant associated with
    # the resource.
    member resource_tenants : ::Array(AWS::SESV2::ResourceTenantMetadata), "ResourceTenants"

    # A token that indicates that there are additional tenants to list. To
    # view additional tenants, issue another request to
    # `ListResourceTenants`, and pass this token in the `NextToken`
    # parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A request to obtain a list of email destinations that are on the
  # suppression list for your account or for a specific tenant.
  class ListSuppressedDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the tenant whose suppression list you want to retrieve. If
    # you omit this parameter, the operation targets the account-level
    # suppression list.
    member tenant_name : ::String, "TenantName", ignore_serialize: true, http: {location: :query, wire: "TenantName"}

    # The factors that caused the email address to be added to the
    # suppression list for your account or for a specific tenant.
    member reasons : ::Array((AWS::SESV2::SuppressionListReason | ::String)), "Reasons", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::SuppressionListReason), ignore_serialize: true, http: {location: :query, wire: "Reason", list: true}

    # Used to filter the list of suppressed email destinations so that it
    # only includes addresses that were added to the list after a specific
    # date.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "StartDate"}

    # Used to filter the list of suppressed email destinations so that it
    # only includes addresses that were added to the list before a specific
    # date.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "EndDate"}

    # A token returned from a previous call to `ListSuppressedDestinations`
    # to indicate the position in the list of suppressed email addresses.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to show in a single call to
    # `ListSuppressedDestinations`. If the number of results is larger than
    # the number you specified in this parameter, then the response includes
    # a `NextToken` element, which you can use to obtain additional results.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # A list of suppressed email addresses.
  class ListSuppressedDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of summaries, each containing a summary for a suppressed email
    # destination.
    member suppressed_destination_summaries : ::Array(AWS::SESV2::SuppressedDestinationSummary), "SuppressedDestinationSummaries"

    # A token that indicates that there are additional email addresses on
    # the suppression list for your account or for the specified tenant. To
    # view additional suppressed addresses, issue another request to
    # `ListSuppressedDestinations`, and pass this token in the `NextToken`
    # parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to
    # retrieve tag information for.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array that lists all the tags that are associated with the
    # resource. Each tag consists of a required tag key (`Key`) and an
    # associated tag value (`Value`)
    member tags : ::Array(AWS::SESV2::Tag), "Tags", required: true

    define_shape_methods
  end

  # The key used to filter tenant resources. Currently, the only supported
  # filter key is `RESOURCE_TYPE`.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ListTenantResourcesFilterKey, ListTenantResourcesFilterKey,
    {ResourceType, "RESOURCE_TYPE", ""},
  )

  # Represents a request to list resources associated with a specific
  # tenant.
  class ListTenantResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tenant to list resources for.
    member tenant_name : ::String, "TenantName", required: true

    # A map of filter keys and values for filtering the list of tenant
    # resources. Currently, the only supported filter key is
    # `RESOURCE_TYPE`.
    member filter : ::Hash((AWS::SESV2::ListTenantResourcesFilterKey | ::String), ::String), "Filter", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::SESV2::ListTenantResourcesFilterKey, AWS::JSON::IdentityConverter(::String))

    # The number of results to show in a single call to
    # `ListTenantResources`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    member page_size : ::Int32, "PageSize"

    # A token returned from a previous call to `ListTenantResources` to
    # indicate the position in the list of tenant resources.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Information about resources associated with a specific tenant.
  class ListTenantResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains information about each resource associated with
    # the tenant.
    member tenant_resources : ::Array(AWS::SESV2::TenantResource), "TenantResources"

    # A token that indicates that there are additional resources to list. To
    # view additional resources, issue another request to
    # `ListTenantResources`, and pass this token in the `NextToken`
    # parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The filter key to use when listing tenants. This can be one of the
  # following:
  #
  # - `TENANT_NAME_CONTAINS` – Filter by a substring of the tenant name.
  # - `SENDING_STATUS` – Filter by sending status.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ListTenantsFilterKey, ListTenantsFilterKey,
    {TenantNameContains, "TENANT_NAME_CONTAINS", ""},
    {SendingStatus, "SENDING_STATUS", ""},
  )

  # Represents a request to list all tenants associated with your account in
  # the current Amazon Web Services Region.
  class ListTenantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that contains filters to apply when listing tenants. You can
    # filter by a substring of the tenant name or by sending status.
    member filter : ::Hash((AWS::SESV2::ListTenantsFilterKey | ::String), ::String), "Filter", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::SESV2::ListTenantsFilterKey, AWS::JSON::IdentityConverter(::String))

    # A token returned from a previous call to `ListTenants` to indicate the
    # position in the list of tenants.
    member next_token : ::String, "NextToken"

    # The number of results to show in a single call to `ListTenants`. If
    # the number of results is larger than the number you specified in this
    # parameter, then the response includes a `NextToken` element, which you
    # can use to obtain additional results.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  # Information about tenants associated with your account.
  class ListTenantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains basic information about each tenant.
    member tenants : ::Array(AWS::SESV2::TenantInfo), "Tenants"

    # A token that indicates that there are additional tenants to list. To
    # view additional tenants, issue another request to `ListTenants`, and
    # pass this token in the `NextToken` parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A list of attributes that are associated with a MAIL FROM domain.
  class MailFromAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a domain that an email identity uses as a custom MAIL FROM
    # domain.
    member mail_from_domain : ::String, "MailFromDomain", required: true

    # **Required.**
    # The status of the MAIL FROM domain. This status can have the following
    # values:
    #
    # - `PENDING` – Amazon SES hasn't started searching for the MX record
    #   yet.
    # - `SUCCESS` – Amazon SES detected the required MX record for the
    #   MAIL FROM domain.
    # - `FAILED` – Amazon SES can't find the required MX record, or the
    #   record no longer exists.
    # - `TEMPORARY_FAILURE` – A temporary issue occurred, which prevented
    #   Amazon SES from determining the status of the MAIL FROM domain.
    member mail_from_domain_status : (AWS::SESV2::MailFromDomainStatus | ::String), "MailFromDomainStatus", converter: AWS::SESV2::Converters::MailFromDomainStatus, required: true

    # **Required.**
    # The action to take if the required MX record can't be found when you
    # send an email. When you set this value to `USE_DEFAULT_VALUE`, the
    # mail is sent using *amazonses.com* as the MAIL FROM domain. When you
    # set this value to `REJECT_MESSAGE`, the Amazon SES API v2 returns a
    # `MailFromDomainNotVerifiedException` error, and doesn't attempt to
    # deliver the email.
    #
    # These behaviors are taken when the custom MAIL FROM domain
    # configuration is in the `PENDING`, `FAILED`, and `TEMPORARY_FAILURE`
    # states.
    member behavior_on_mx_failure : (AWS::SESV2::BehaviorOnMxFailure | ::String), "BehaviorOnMxFailure", converter: AWS::SESV2::Converters::BehaviorOnMxFailure, required: true

    define_shape_methods
  end

  struct MailFromDomainNotVerifiedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The message can't be sent because the sending domain isn't verified.
  class MailFromDomainNotVerifiedException < ServiceError
    json_error MailFromDomainNotVerifiedExceptionPayload, message: message, message_key: "message"
  end

  # The status of the MAIL FROM domain. This status can have the following
  # values:
  #
  # - `PENDING` – Amazon SES hasn't started searching for the MX record
  #   yet.
  # - `SUCCESS` – Amazon SES detected the required MX record for the MAIL
  #   FROM domain.
  # - `FAILED` – Amazon SES can't find the required MX record, or the
  #   record no longer exists.
  # - `TEMPORARY_FAILURE` – A temporary issue occurred, which prevented
  #   Amazon SES from determining the status of the MAIL FROM domain.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::MailFromDomainStatus, MailFromDomainStatus,
    {Pending, "PENDING", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {TemporaryFailure, "TEMPORARY_FAILURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::MailType, MailType,
    {Marketing, "MARKETING", ""},
    {Transactional, "TRANSACTIONAL", ""},
  )

  # Contains detailed validation information about an email address.
  class MailboxValidation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Overall validity assessment with a conﬁdence verdict.
    member is_valid : AWS::SESV2::EmailAddressInsightsVerdict, "IsValid"

    # Specific validation checks performed on the email address.
    member evaluations : AWS::SESV2::EmailAddressInsightsMailboxEvaluations, "Evaluations"

    define_shape_methods
  end

  # Represents the email message that you're sending. The `Message` object
  # consists of a subject line and a message body.
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subject line of the email. The subject line can only contain 7-bit
    # ASCII characters. However, you can specify non-ASCII characters in the
    # subject line by using encoded-word syntax, as described in [RFC
    # 2047](https://tools.ietf.org/html/rfc2047).
    member subject : AWS::SESV2::Content, "Subject", required: true

    # **Required.**
    # The body of the message. You can specify an HTML version of the
    # message, a text-only version of the message, or both.
    member body : AWS::SESV2::Body, "Body", required: true

    # The list of message headers that will be added to the email message.
    member headers : ::Array(AWS::SESV2::MessageHeader), "Headers"

    # The List of attachments to include in your email. All recipients will
    # receive the same attachments.
    member attachments : ::Array(AWS::SESV2::Attachment), "Attachments"

    define_shape_methods
  end

  # Contains the name and value of a message header that you add to an
  # email.
  class MessageHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message header. The message header name has to meet
    # the following criteria:
    #
    # - Can contain any printable ASCII character (33 - 126) except for
    #   colon (:).
    # - Can contain no more than 126 characters.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value of the message header. The message header value has to meet
    # the following criteria:
    #
    # - Can contain any printable ASCII character.
    # - Can contain no more than 995 characters.
    # - The combined length of the header name and value must not exceed 996
    #   characters.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # An object that contains filters applied when performing the Message
  # Insights export.
  class MessageInsightsDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents the start date for the export interval as a timestamp. The
    # start date is inclusive.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Represents the end date for the export interval as a timestamp. The
    # end date is inclusive.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Filters for results to be included in the export file.
    member include_ : AWS::SESV2::MessageInsightsFilters, "Include"

    # Filters for results to be excluded from the export file.
    member exclude : AWS::SESV2::MessageInsightsFilters, "Exclude"

    # The maximum number of results.
    #
    # **Note:**
    #
    # If you don't specify `MaxResults`, the export returns a maximum of
    # 1,000 results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " start_date="
      @start_date.inspect(io)
      io << ", end_date="
      @end_date.inspect(io)
      io << ", include_="
      io << "[REDACTED]"
      io << ", exclude="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  # An object containing Message Insights filters.
  #
  # If you specify multiple filters, the filters are joined by AND.
  #
  # If you specify multiple values for a filter, the values are joined by
  # OR. Filter values are case-sensitive.
  #
  # `FromEmailAddress`, `Destination`, and `Subject` filters support partial
  # match. A partial match is performed by using the `*` wildcard character
  # placed at the beginning (suffix match), the end (prefix match) or both
  # ends of the string (contains match). In order to match the literal
  # characters `*` or `\`, they must be escaped using the `\` character. If
  # no wildcard character is present, an exact match is performed.
  class MessageInsightsFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The from address used to send the message.
    member from_email_address : ::Array(::String), "FromEmailAddress"

    # The recipient's email address.
    member destination : ::Array(::String), "Destination"

    # The subject line of the message.
    member subject : ::Array(::String), "Subject"

    # The recipient's ISP (e.g., `Gmail`, `Yahoo`, etc.).
    member isp : ::Array(::String), "Isp"

    # The name of the tenant used when sending the message.
    member tenant_name : ::Array(::String), "TenantName"

    # The last delivery-related event for the email, where the ordering is
    # as follows: `SEND` < `BOUNCE` < `DELIVERY` < `COMPLAINT`.
    member last_delivery_event : ::Array((AWS::SESV2::DeliveryEventType | ::String)), "LastDeliveryEvent", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::DeliveryEventType)

    # The last engagement-related event for the email, where the ordering is
    # as follows: `OPEN` < `CLICK`.
    #
    # Engagement events are only available if [Engagement
    # tracking](https://docs.aws.amazon.com/ses/latest/dg/vdm-settings.html)
    # is enabled.
    member last_engagement_event : ::Array((AWS::SESV2::EngagementEventType | ::String)), "LastEngagementEvent", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::EngagementEventType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " from_email_address="
      io << "[REDACTED]"
      io << ", destination="
      io << "[REDACTED]"
      io << ", subject="
      io << "[REDACTED]"
      io << ", isp="
      @isp.inspect(io)
      io << ", tenant_name="
      @tenant_name.inspect(io)
      io << ", last_delivery_event="
      @last_delivery_event.inspect(io)
      io << ", last_engagement_event="
      @last_engagement_event.inspect(io)
      io << ">"
    end
  end

  struct MessageRejectedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The message can't be sent because it contains invalid content.
  class MessageRejected < ServiceError
    json_error MessageRejectedPayload, message: message, message_key: "message"
  end

  # An object that defines the message-level security options that apply to
  # messages that you send using the configuration set. Currently, these
  # options determine whether Amazon SES API v2 adds an S/MIME signature to
  # your messages and, if so, the format of that signature.
  class MessageSecurityOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The signing scheme that Amazon SES API v2 applies to messages sent
    # with the configuration set.
    member signing_scheme : AWS::SESV2::SigningScheme::Type, "SigningScheme", converter: AWS::SESV2::SigningScheme

    define_shape_methods
  end

  # Contains the name and value of a tag that you apply to an email. You can
  # use message tags when you publish email sending events.
  class MessageTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message tag. The message tag name has to meet the
    # following criteria:
    #
    # - It can only contain ASCII letters (a–z, A–Z), numbers (0–9),
    #   underscores (_), or dashes (-).
    # - It can contain no more than 256 characters.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value of the message tag. The message tag value has to meet the
    # following criteria:
    #
    # - It can only contain ASCII letters (a–z, A–Z), numbers (0–9),
    #   underscores (_), or dashes (-).
    # - It can contain no more than 256 characters.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # An object that defines the message threading options for a configuration
  # set. When message threading is enabled, Amazon SES API v2 does the
  # following for each email that you send with the configuration set:
  #
  # - Replaces the `Reply-To` header of the email with a unique address. The
  #   local part of the address has the format `-`. The is generated by
  #   Amazon SES API v2. If you do not specify a prefix, the local part is
  #   the token only. The domain of the address is the custom MAIL FROM
  #   domain of the email identity that sends the email.
  # - Adds an `X-SES-CONVERSATION-ID` header that identifies the
  #   conversation of the email. To add an email to an existing
  #   conversation, set this header to the conversation ID of that
  #   conversation.
  #
  # Example: With `ReplyToLocalPartPrefix` set to `support` and the custom
  # MAIL FROM domain `mail.example.com`, the `Reply-To` address is
  # `support-kNq7z3xQ1FbTvY8m_cPqRs2LwXaHdEuJgVoTiZbK@mail.example.com`.
  #
  # When a recipient replies to the email, Amazon SES API v2 processes the
  # reply with the Mail Manager rule set that you specify in
  # `ReplyRuleSetArn`.
  class MessageThreading
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether message threading is enabled for the configuration
    # set. If the value is `ENABLED`, Amazon SES API v2 applies message
    # threading to the emails that you send using the configuration set. If
    # the value is `DISABLED`, Amazon SES API v2 does not apply message
    # threading, and removes any `X-SES-CONVERSATION-ID` header from your
    # emails. You must specify this value when you create a configuration
    # set that uses message threading.
    member status : (AWS::SESV2::FeatureStatus | ::String), "Status", converter: AWS::SESV2::Converters::FeatureStatus

    # The prefix of the local part of the `Reply-To` address that Amazon SES
    # API v2 adds to your emails. Amazon SES API v2 adds a hyphen and a
    # unique token after the prefix. For example, the prefix `support`
    # results in a local part such as
    # `support-kNq7z3xQ1FbTvY8m_cPqRs2LwXaHdEuJgVoTiZbK`.
    #
    # The prefix can have a maximum of 16 characters. It can contain letters
    # (A-Z, a-z), digits (0-9), hyphens (-), and underscores (_). It must
    # start and end with a letter or a digit. An empty value, or no value,
    # means that the local part has the token only.
    member reply_to_local_part_prefix : ::String, "ReplyToLocalPartPrefix"

    # The display name that Amazon SES API v2 adds to the `Reply-To` header
    # of your emails. Email clients show this name next to the reply
    # address. For example, the display name `Example Support` results in
    # the header `Reply-To: Example Support`.
    #
    # The display name can have a maximum of 64 characters. It cannot
    # contain carriage returns, line feeds, double quotes ("), or
    # backslashes (\). An empty value, or no value, means that Amazon SES
    # API v2 does not add a display name.
    member reply_to_display_name : ::String, "ReplyToDisplayName"

    # The Amazon Resource Name (ARN) of the Mail Manager rule set that
    # processes the replies to your emails. The rule set must exist in your
    # account, in the same Amazon Web Services Region and partition as the
    # configuration set. For example,
    # `arn:aws:ses:us-east-1:123456789012:mailmanager-rule-set/rs-wpdy6onuostm2jc5eluoqv61`.
    #
    # You must specify this value when you create a configuration set that
    # uses message threading.
    member reply_rule_set_arn : ::String, "ReplyRuleSetArn"

    define_shape_methods
  end

  # The metric to export, can be one of the following:
  #
  # - `SEND` - Emails sent eligible for tracking in the VDM dashboard. This
  #   excludes emails sent to the mailbox simulator and emails addressed to
  #   more than one recipient.
  # - `COMPLAINT` - Complaints received for your account. This excludes
  #   complaints from the mailbox simulator, those originating from your
  #   account-level suppression list (if enabled), and those for emails
  #   addressed to more than one recipient
  # - `PERMANENT_BOUNCE` - Permanent bounces - i.e., feedback received for
  #   emails sent to non-existent mailboxes. Excludes bounces from the
  #   mailbox simulator, those originating from your account-level
  #   suppression list (if enabled), and those for emails addressed to more
  #   than one recipient.
  # - `TRANSIENT_BOUNCE` - Transient bounces - i.e., feedback received for
  #   delivery failures excluding issues with non-existent mailboxes.
  #   Excludes bounces from the mailbox simulator, and those for emails
  #   addressed to more than one recipient.
  # - `OPEN` - Unique open events for emails including open trackers.
  #   Excludes opens for emails addressed to more than one recipient.
  # - `CLICK` - Unique click events for emails including wrapped links.
  #   Excludes clicks for emails addressed to more than one recipient.
  # - `DELIVERY` - Successful deliveries for email sending attempts.
  #   Excludes deliveries to the mailbox simulator and for emails addressed
  #   to more than one recipient.
  # - `DELIVERY_OPEN` - Successful deliveries for email sending attempts.
  #   Excludes deliveries to the mailbox simulator, for emails addressed to
  #   more than one recipient, and emails without open trackers.
  # - `DELIVERY_CLICK` - Successful deliveries for email sending attempts.
  #   Excludes deliveries to the mailbox simulator, for emails addressed to
  #   more than one recipient, and emails without click trackers.
  # - `DELIVERY_COMPLAINT` - Successful deliveries for email sending
  #   attempts. Excludes deliveries to the mailbox simulator, for emails
  #   addressed to more than one recipient, and emails addressed to
  #   recipients hosted by ISPs with which Amazon SES does not have a
  #   feedback loop agreement.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::Metric, Metric,
    {Send, "SEND", ""},
    {Complaint, "COMPLAINT", ""},
    {PermanentBounce, "PERMANENT_BOUNCE", ""},
    {TransientBounce, "TRANSIENT_BOUNCE", ""},
    {Open, "OPEN", ""},
    {Click, "CLICK", ""},
    {Delivery, "DELIVERY", ""},
    {DeliveryOpen, "DELIVERY_OPEN", ""},
    {DeliveryClick, "DELIVERY_CLICK", ""},
    {DeliveryComplaint, "DELIVERY_COMPLAINT", ""},
  )

  # The aggregation to apply to a metric, can be one of the following:
  #
  # - `VOLUME` - The volume of events for this metric.
  # - `RATE` - The rate for this metric relative to the `SEND` metric
  #   volume.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::MetricAggregation, MetricAggregation,
    {Rate, "RATE", ""},
    {Volume, "VOLUME", ""},
  )

  # An error corresponding to the unsuccessful processing of a single metric
  # data query.
  class MetricDataError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query identifier.
    member id : ::String, "Id"

    # The query error code. Can be one of:
    #
    # - `INTERNAL_FAILURE` – Amazon SES has failed to process one of the
    #   queries.
    # - `ACCESS_DENIED` – You have insufficient access to retrieve metrics
    #   based on the given query.
    member code : (AWS::SESV2::QueryErrorCode | ::String), "Code", converter: AWS::SESV2::Converters::QueryErrorCode

    # The error message associated with the current query error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The result of a single metric data query.
  class MetricDataResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query identifier.
    member id : ::String, "Id"

    # A list of timestamps for the metric data results.
    member timestamps : ::Array(::Time), "Timestamps", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter)

    # A list of values (cumulative / sum) for the metric data results.
    member values : ::Array(::Int64), "Values"

    define_shape_methods
  end

  # The `BatchGetMetricDataQuery` dimension name. This can be one of the
  # following:
  #
  # - `EMAIL_IDENTITY` – The email identity used when sending messages.
  # - `CONFIGURATION_SET` – The configuration set used when sending
  #   messages (if one was used).
  # - `ISP` – The recipient ISP (e.g. `Gmail`, `Yahoo`, etc.).
  # - `TENANT_NAME` – The name of the tenant used when sending messages
  #   (if one was used).
  ::AWS::Core.define_aws_enum(::AWS::SESV2::MetricDimensionName, MetricDimensionName,
    {EmailIdentity, "EMAIL_IDENTITY", ""},
    {ConfigurationSet, "CONFIGURATION_SET", ""},
    {Isp, "ISP", ""},
    {TenantName, "TENANT_NAME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::MetricNamespace, MetricNamespace,
    {Vdm, "VDM", ""},
  )

  # An object that contains details about the data source for the metrics
  # export.
  class MetricsDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An object that contains a mapping between a `MetricDimensionName` and
    # `MetricDimensionValue` to filter metrics by. Must contain a least 1
    # dimension but no more than 3 unique ones.
    member dimensions : ::Hash((AWS::SESV2::MetricDimensionName | ::String), ::Array(::String)), "Dimensions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::SESV2::MetricDimensionName, AWS::JSON::IdentityConverter(::Array(::String))), required: true

    # **Required.**
    # The metrics namespace - e.g., `VDM`.
    member namespace : (AWS::SESV2::MetricNamespace | ::String), "Namespace", converter: AWS::SESV2::Converters::MetricNamespace, required: true

    # **Required.**
    # A list of `ExportMetric` objects to export.
    member metrics : ::Array(AWS::SESV2::ExportMetric), "Metrics", required: true

    # **Required.**
    # Represents the start date for the export interval as a timestamp.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Represents the end date for the export interval as a timestamp.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An object that contains multi-region endpoint (global-endpoint)
  # properties.
  class MultiRegionEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the multi-region endpoint (global-endpoint).
    member endpoint_name : ::String, "EndpointName"

    # The status of the multi-region endpoint (global-endpoint).
    #
    # - `CREATING` – The resource is being provisioned.
    # - `READY` – The resource is ready to use.
    # - `FAILED` – The resource failed to be provisioned.
    # - `DELETING` – The resource is being deleted as requested.
    member status : (AWS::SESV2::Status | ::String), "Status", converter: AWS::SESV2::Converters::Status

    # The ID of the multi-region endpoint (global-endpoint).
    member endpoint_id : ::String, "EndpointId"

    # Primary and secondary regions between which multi-region endpoint
    # splits sending traffic.
    member regions : ::Array(::String), "Regions"

    # The time stamp of when the multi-region endpoint (global-endpoint) was
    # created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time stamp of when the multi-region endpoint (global-endpoint) was
    # last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Specifies that Amazon SES applies no contact list or topic to emails
  # that you send using a configuration set.
  class NoContactListOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource you attempted to access doesn't exist.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # An object that contains information about email that was sent from the
  # selected domain.
  class OverallVolume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about the numbers of messages that
    # arrived in recipients' inboxes and junk mail folders.
    member volume_statistics : AWS::SESV2::VolumeStatistics, "VolumeStatistics"

    # The percentage of emails that were sent from the domain that were read
    # by their recipients.
    member read_rate_percent : ::Float64, "ReadRatePercent", converter: AWS::JSON::Float64Converter

    # An object that contains inbox and junk mail placement metrics for
    # individual email providers.
    member domain_isp_placements : ::Array(AWS::SESV2::DomainIspPlacement), "DomainIspPlacements"

    define_shape_methods
  end

  # An object that defines an Amazon Pinpoint project destination for email
  # events. You can send email event data to a Amazon Pinpoint project to
  # view metrics using the Transactional Messaging dashboards that are built
  # in to Amazon Pinpoint. For more information, see [Transactional
  # Messaging
  # Charts](https://docs.aws.amazon.com/pinpoint/latest/userguide/analytics-transactional-messages.html)
  # in the *Amazon Pinpoint User Guide*.
  class PinpointDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the Amazon Pinpoint project to send
    # email events to.
    member application_arn : ::String, "ApplicationArn"

    define_shape_methods
  end

  # An object that contains inbox placement data for an email provider.
  class PlacementStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The percentage of emails that arrived in recipients' inboxes during
    # the predictive inbox placement test.
    member inbox_percentage : ::Float64, "InboxPercentage", converter: AWS::JSON::Float64Converter

    # The percentage of emails that arrived in recipients' spam or junk mail
    # folders during the predictive inbox placement test.
    member spam_percentage : ::Float64, "SpamPercentage", converter: AWS::JSON::Float64Converter

    # The percentage of emails that didn't arrive in recipients' inboxes at
    # all during the predictive inbox placement test.
    member missing_percentage : ::Float64, "MissingPercentage", converter: AWS::JSON::Float64Converter

    # The percentage of emails that were authenticated by using Sender
    # Policy Framework (SPF) during the predictive inbox placement test.
    member spf_percentage : ::Float64, "SpfPercentage", converter: AWS::JSON::Float64Converter

    # The percentage of emails that were authenticated by using DomainKeys
    # Identified Mail (DKIM) during the predictive inbox placement test.
    member dkim_percentage : ::Float64, "DkimPercentage", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The pricing attributes that apply to your Amazon SES account, including
  # the currently active pricing plan and any scheduled change.
  class PricingAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pricing plan that is currently active on your Amazon SES account.
    member current_plan : (AWS::SESV2::PricingPlan | ::String), "CurrentPlan", converter: AWS::SESV2::Converters::PricingPlan

    # The pricing plan that will become active at the start of the next
    # monthly cycle, if a scheduled change has been requested. This field is
    # empty when no scheduled change is pending.
    member next_plan : (AWS::SESV2::PricingPlan | ::String), "NextPlan", converter: AWS::SESV2::Converters::PricingPlan

    define_shape_methods
  end

  # Identifies an Amazon SES pricing plan. See
  # `PutAccountPricingAttributesRequest$Plan` for the list of supported
  # values and their meanings.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::PricingPlan, PricingPlan,
    {None, "NONE", ""},
    {Essentials, "ESSENTIALS", ""},
    {Pro, "PRO", ""},
    {Enterprise, "ENTERPRISE", ""},
  )

  # A request to enable or disable the automatic IP address warm-up feature.
  class PutAccountDedicatedIpWarmupAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables or disables the automatic warm-up feature for dedicated IP
    # addresses that are associated with your Amazon SES account in the
    # current Amazon Web Services Region. Set to `true` to enable the
    # automatic warm-up feature, or set to `false` to disable it.
    member auto_warmup_enabled : ::Bool, "AutoWarmupEnabled"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutAccountDedicatedIpWarmupAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to set the shared pool delivery mode for your Amazon SES
  # account.
  class PutAccountDeliveryAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The shared pool delivery mode for your Amazon SES account in the
    # current Amazon Web Services Region. This mode applies to email that
    # you send from shared IP addresses. Can be one of the following:
    #
    # - `GLOBAL` – Amazon SES delivers from your sending Region first and,
    #   when it improves your deliverability, also uses Amazon SES shared IP
    #   addresses with established sending history in other Amazon Web
    #   Services Regions within the same Amazon Web Services partition.
    # - `REGIONAL` – Amazon SES delivers your email only from shared IP
    #   addresses in your sending Region.
    member shared_pool_delivery_mode : (AWS::SESV2::AccountSharedPoolDeliveryMode | ::String), "SharedPoolDeliveryMode", converter: AWS::SESV2::Converters::AccountSharedPoolDeliveryMode, required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error response if
  # the request fails.
  class PutAccountDeliveryAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to submit new account details.
  class PutAccountDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of email your account will send.
    member mail_type : (AWS::SESV2::MailType | ::String), "MailType", converter: AWS::SESV2::Converters::MailType, required: true

    # **Required.**
    # The URL of your website. This information helps us better understand
    # the type of content that you plan to send.
    member website_url : ::String, "WebsiteURL", required: true

    # The language you would prefer to be contacted with. The contact
    # language can be one of `EN` or `JA`.
    member contact_language : (AWS::SESV2::ContactLanguage | ::String), "ContactLanguage", converter: AWS::SESV2::Converters::ContactLanguage

    # A description of the types of email that you plan to send.
    member use_case_description : ::String, "UseCaseDescription"

    # Additional email addresses that you would like to be notified
    # regarding Amazon SES matters.
    member additional_contact_email_addresses : ::Array(::String), "AdditionalContactEmailAddresses"

    # Indicates whether or not your account should have production access in
    # the current Amazon Web Services Region.
    #
    # If the value is `false`, then your account is in the *sandbox*. When
    # your account is in the sandbox, you can only send email to verified
    # identities.
    #
    # If the value is `true`, then your account has production access. When
    # your account has production access, you can send email to any address.
    # The sending quota and maximum sending rate for your account vary based
    # on your specific use case.
    member production_access_enabled : ::Bool, "ProductionAccessEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mail_type="
      @mail_type.inspect(io)
      io << ", website_url="
      io << "[REDACTED]"
      io << ", contact_language="
      @contact_language.inspect(io)
      io << ", use_case_description="
      io << "[REDACTED]"
      io << ", additional_contact_email_addresses="
      io << "[REDACTED]"
      io << ", production_access_enabled="
      @production_access_enabled.inspect(io)
      io << ">"
    end
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutAccountDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to set the pricing plan for your Amazon SES account.
  class PutAccountPricingAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pricing plan to apply to your Amazon SES account. For details
    # about each plan, see [Amazon SES
    # Pricing](http://aws.amazon.com/ses/pricing/). Can be one of the
    # following:
    #
    # - `NONE`
    # - `ESSENTIALS`
    # - `PRO`
    # - `ENTERPRISE`
    member plan : (AWS::SESV2::PricingPlan | ::String), "Plan", converter: AWS::SESV2::Converters::PricingPlan, required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error response if
  # the request fails.
  class PutAccountPricingAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to change the ability of your account to send email.
  class PutAccountSendingAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables or disables your account's ability to send email. Set to
    # `true` to enable email sending, or set to `false` to disable email
    # sending.
    #
    # **Note:**
    #
    # If Amazon Web Services paused your account's ability to send email,
    # you can't use this operation to resume your account's ability to send
    # email.
    member sending_enabled : ::Bool, "SendingEnabled"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutAccountSendingAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to change your account's suppression preferences.
  class PutAccountSuppressionAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list that contains the reasons that email addresses will be
    # automatically added to the suppression list for your account. This
    # list can contain any or all of the following:
    #
    # - `COMPLAINT` – Amazon SES adds an email address to the suppression
    #   list for your account when a message sent to that address results in
    #   a complaint.
    # - `BOUNCE` – Amazon SES adds an email address to the suppression
    #   list for your account when a message sent to that address results in
    #   a hard bounce.
    member suppressed_reasons : ::Array((AWS::SESV2::SuppressionListReason | ::String)), "SuppressedReasons", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::SuppressionListReason)

    # An object that contains additional suppression attributes for your
    # account.
    member validation_attributes : AWS::SESV2::SuppressionValidationAttributes, "ValidationAttributes"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutAccountSuppressionAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to submit new account VDM attributes.
  class PutAccountVdmAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The VDM attributes that you wish to apply to your Amazon SES account.
    member vdm_attributes : AWS::SESV2::VdmAttributes, "VdmAttributes", required: true

    define_shape_methods
  end

  class PutAccountVdmAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to associate a configuration set with a MailManager archive.
  class PutConfigurationSetArchivingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set to associate with a MailManager
    # archive.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # The Amazon Resource Name (ARN) of the MailManager archive that the
    # Amazon SES API v2 sends email to.
    member archive_arn : ::String, "ArchiveArn"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutConfigurationSetArchivingOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to change the delivery options for a configuration set.
  class PutConfigurationSetDeliveryOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set to change the delivery options for.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # Specifies whether messages that use the configuration set are required
    # to use Transport Layer Security (TLS). If the value is `REQUIRE`,
    # messages are only delivered if a TLS connection can be established. If
    # the value is `OPTIONAL`, messages can be delivered in plain text if a
    # TLS connection can't be established.
    member tls_policy : (AWS::SESV2::TlsPolicy | ::String), "TlsPolicy", converter: AWS::SESV2::Converters::TlsPolicy

    # The name of the dedicated IP pool to associate with the configuration
    # set.
    member sending_pool_name : ::String, "SendingPoolName"

    # The maximum amount of time, in seconds, that Amazon SES API v2 will
    # attempt delivery of email. If specified, the value must greater than
    # or equal to 300 seconds (5 minutes) and less than or equal to 50400
    # seconds (840 minutes).
    member max_delivery_seconds : ::Int64, "MaxDeliverySeconds"

    # The shared pool delivery mode for email that you send with the
    # configuration set from shared IP addresses. This setting overrides the
    # shared pool delivery mode of your account. Can be one of the
    # following:
    #
    # - `GLOBAL` – Amazon SES delivers from your sending Region first and,
    #   when it improves your deliverability, also uses Amazon SES shared IP
    #   addresses with established sending history in other Amazon Web
    #   Services Regions within the same Amazon Web Services partition.
    # - `REGIONAL` – Amazon SES delivers your email only from shared IP
    #   addresses in your sending Region.
    # - `ACCOUNT` – The configuration set uses the shared pool delivery
    #   mode of your account.
    #
    # If you don't specify a value, the current value doesn't change.
    member shared_pool_delivery_mode : (AWS::SESV2::SharedPoolDeliveryMode | ::String), "SharedPoolDeliveryMode", converter: AWS::SESV2::Converters::SharedPoolDeliveryMode

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutConfigurationSetDeliveryOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to enable or disable tracking of reputation metrics for a
  # configuration set.
  class PutConfigurationSetReputationOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # If `true`, tracking of reputation metrics is enabled for the
    # configuration set. If `false`, tracking of reputation metrics is
    # disabled for the configuration set.
    member reputation_metrics_enabled : ::Bool, "ReputationMetricsEnabled"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutConfigurationSetReputationOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to enable or disable the ability of Amazon SES to send emails
  # that use a specific configuration set.
  class PutConfigurationSetSendingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set to enable or disable email sending
    # for.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # If `true`, email sending is enabled for the configuration set. If
    # `false`, email sending is disabled for the configuration set.
    member sending_enabled : ::Bool, "SendingEnabled"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutConfigurationSetSendingOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to change the suppression list preferences for a specific
  # configuration set.
  class PutConfigurationSetSuppressionOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set to change the suppression list
    # preferences for.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # The suppression scope for the configuration set. This overrides the
    # tenant or account suppression scope for emails sent using this
    # configuration set. Can be one of the following:
    #
    # - `TENANT` – Use the tenant's suppression list.
    # - `ACCOUNT` – Use the account-level suppression list.
    member suppression_scope : (AWS::SESV2::SuppressionListScope | ::String), "SuppressionScope", converter: AWS::SESV2::Converters::SuppressionListScope

    # A list that contains the reasons that email addresses are
    # automatically added to the suppression list for your account or for a
    # specific tenant. This list can contain any or all of the following:
    #
    # - `COMPLAINT` – Amazon SES adds an email address to the suppression
    #   list for your account or for a specific tenant when a message sent
    #   to that address results in a complaint.
    # - `BOUNCE` – Amazon SES adds an email address to the suppression
    #   list for your account or for a specific tenant when a message sent
    #   to that address results in a hard bounce.
    member suppressed_reasons : ::Array((AWS::SESV2::SuppressionListReason | ::String)), "SuppressedReasons", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::SuppressionListReason)

    # An object that contains information about the email address
    # suppression preferences for the configuration set in the current
    # Amazon Web Services Region.
    member validation_options : AWS::SESV2::SuppressionValidationOptions, "ValidationOptions"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutConfigurationSetSuppressionOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to add a custom domain for tracking open and click events to a
  # configuration set.
  class PutConfigurationSetTrackingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # The domain to use to track open and click events.
    member custom_redirect_domain : ::String, "CustomRedirectDomain"

    member https_policy : (AWS::SESV2::HttpsPolicy | ::String), "HttpsPolicy", converter: AWS::SESV2::Converters::HttpsPolicy

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutConfigurationSetTrackingOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to add specific VDM settings to a configuration set.
  class PutConfigurationSetVdmOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # The VDM options to apply to the configuration set.
    member vdm_options : AWS::SESV2::VdmOptions, "VdmOptions"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutConfigurationSetVdmOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to move a dedicated IP address to a dedicated IP pool.
  class PutDedicatedIpInPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IP address that you want to move to the dedicated IP pool. The
    # value you specify has to be a dedicated IP address that's associated
    # with your Amazon Web Services account.
    member ip : ::String, "Ip", ignore_serialize: true, required: true, http: {location: :label, wire: "Ip"}

    # **Required.**
    # The name of the IP pool that you want to add the dedicated IP address
    # to. You have to specify an IP pool that already exists.
    member destination_pool_name : ::String, "DestinationPoolName", required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutDedicatedIpInPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to convert a dedicated IP pool to a different scaling mode.
  class PutDedicatedIpPoolScalingAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dedicated IP pool.
    member pool_name : ::String, "PoolName", ignore_serialize: true, required: true, http: {location: :label, wire: "PoolName"}

    # **Required.**
    # The scaling mode to apply to the dedicated IP pool.
    #
    # **Note:**
    #
    # Changing the scaling mode from `MANAGED` to `STANDARD` is not
    # supported.
    member scaling_mode : (AWS::SESV2::ScalingMode | ::String), "ScalingMode", converter: AWS::SESV2::Converters::ScalingMode, required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutDedicatedIpPoolScalingAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to change the warm-up attributes for a dedicated IP address.
  # This operation is useful when you want to resume the warm-up process for
  # an existing IP address.
  class PutDedicatedIpWarmupAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The dedicated IP address that you want to update the warm-up
    # attributes for.
    member ip : ::String, "Ip", ignore_serialize: true, required: true, http: {location: :label, wire: "Ip"}

    # **Required.**
    # The warm-up percentage that you want to associate with the dedicated
    # IP address.
    member warmup_percentage : ::Int32, "WarmupPercentage", required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutDedicatedIpWarmupAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Enable or disable the Deliverability dashboard. When you enable the
  # Deliverability dashboard, you gain access to reputation, deliverability,
  # and other metrics for the domains that you use to send email using
  # Amazon SES API v2. You also gain the ability to perform predictive inbox
  # placement tests.
  #
  # When you use the Deliverability dashboard, you pay a monthly
  # subscription charge, in addition to any other fees that you accrue by
  # using Amazon SES and other Amazon Web Services services. For more
  # information about the features and cost of a Deliverability dashboard
  # subscription, see [Amazon Pinpoint
  # Pricing](http://aws.amazon.com/pinpoint/pricing/).
  class PutDeliverabilityDashboardOptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to enable the Deliverability dashboard. To enable
    # the dashboard, set this value to `true`.
    member dashboard_enabled : ::Bool, "DashboardEnabled", required: true

    # An array of objects, one for each verified domain that you use to send
    # email and enabled the Deliverability dashboard for.
    member subscribed_domains : ::Array(AWS::SESV2::DomainDeliverabilityTrackingOption), "SubscribedDomains"

    define_shape_methods
  end

  # A response that indicates whether the Deliverability dashboard is
  # enabled.
  class PutDeliverabilityDashboardOptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to associate a configuration set with an email identity.
  class PutEmailIdentityConfigurationSetAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email address or domain to associate with a configuration set.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # The configuration set to associate with an email identity.
    member configuration_set_name : ::String, "ConfigurationSetName"

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class PutEmailIdentityConfigurationSetAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to enable or disable DKIM signing of email that you send from
  # an email identity.
  class PutEmailIdentityDkimAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # Sets the DKIM signing configuration for the identity.
    #
    # When you set this value `true`, then the messages that are sent from
    # the identity are signed using DKIM. If you set this value to `false`,
    # your messages are sent without DKIM signing.
    member signing_enabled : ::Bool, "SigningEnabled"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutEmailIdentityDkimAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to change the DKIM attributes for an email identity.
  class PutEmailIdentityDkimSigningAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # **Required.**
    # The method to use to configure DKIM for the identity. There are the
    # following possible values:
    #
    # - `AWS_SES` – Configure DKIM for the identity by using [Easy
    #   DKIM](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html).
    # - `EXTERNAL` – Configure DKIM for the identity by using Bring Your
    #   Own DKIM (BYODKIM).
    member signing_attributes_origin : (AWS::SESV2::DkimSigningAttributesOrigin | ::String), "SigningAttributesOrigin", converter: AWS::SESV2::Converters::DkimSigningAttributesOrigin, required: true

    # An object that contains information about the private key and selector
    # that you want to use to configure DKIM for the identity for Bring Your
    # Own DKIM (BYODKIM) for the identity, or, configures the key length to
    # be used for [Easy
    # DKIM](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html).
    member signing_attributes : AWS::SESV2::DkimSigningAttributes, "SigningAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email_identity="
      @email_identity.inspect(io)
      io << ", signing_attributes_origin="
      @signing_attributes_origin.inspect(io)
      io << ", signing_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # If the action is successful, the service sends back an HTTP 200
  # response.
  #
  # The following data is returned in JSON format by the service.
  class PutEmailIdentityDkimSigningAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DKIM authentication status of the identity. Amazon SES determines
    # the authentication status by searching for specific records in the DNS
    # configuration for your domain. If you used [Easy
    # DKIM](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html)
    # to set up DKIM authentication, Amazon SES tries to find three unique
    # CNAME records in the DNS configuration for your domain.
    #
    # If you provided a public key to perform DKIM authentication, Amazon
    # SES tries to find a TXT record that uses the selector that you
    # specified. The value of the TXT record must be a public key that's
    # paired with the private key that you specified in the process of
    # creating the identity.
    #
    # The status can be one of the following:
    #
    # - `PENDING` – The verification process was initiated, but Amazon SES
    #   hasn't yet detected the DKIM records in the DNS configuration for
    #   the domain.
    # - `SUCCESS` – The verification process completed successfully.
    # - `FAILED` – The verification process failed. This typically occurs
    #   when Amazon SES fails to find the DKIM records in the DNS
    #   configuration of the domain.
    # - `TEMPORARY_FAILURE` – A temporary issue is preventing Amazon SES
    #   from determining the DKIM authentication status of the domain.
    # - `NOT_STARTED` – The DKIM verification process hasn't been
    #   initiated for the domain.
    member dkim_status : (AWS::SESV2::DkimStatus | ::String), "DkimStatus", converter: AWS::SESV2::Converters::DkimStatus

    # If you used [Easy
    # DKIM](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html)
    # to configure DKIM authentication for the domain, then this object
    # contains a set of unique strings that you use to create a set of CNAME
    # records that you add to the DNS configuration for your domain. When
    # Amazon SES detects these records in the DNS configuration for your
    # domain, the DKIM authentication process is complete.
    #
    # If you configured DKIM authentication for the domain by providing your
    # own public-private key pair, then this object contains the selector
    # that's associated with your public key.
    #
    # Regardless of the DKIM authentication method you use, Amazon SES
    # searches for the appropriate records in the DNS configuration of the
    # domain for up to 72 hours.
    member dkim_tokens : ::Array(::String), "DkimTokens"

    # The hosted zone where Amazon SES publishes the DKIM public key TXT
    # records for this email identity. This value indicates the DNS zone
    # that customers must reference when configuring their CNAME records for
    # DKIM authentication.
    #
    # When configuring DKIM for your domain, create CNAME records in your
    # DNS that point to the selectors in this hosted zone. For example:
    #
    # `selector1._domainkey.yourdomain.com CNAME selector1.`
    #
    # `selector2._domainkey.yourdomain.com CNAME selector2.`
    #
    # `selector3._domainkey.yourdomain.com CNAME selector3.`
    member signing_hosted_zone : ::String, "SigningHostedZone"

    define_shape_methods
  end

  # A request to set the attributes that control how bounce and complaint
  # events are processed.
  class PutEmailIdentityFeedbackAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # Sets the feedback forwarding configuration for the identity.
    #
    # If the value is `true`, you receive email notifications when bounce or
    # complaint events occur. These notifications are sent to the address
    # that you specified in the `Return-Path` header of the original email.
    #
    # You're required to have a method of tracking bounces and complaints.
    # If you haven't set up another mechanism for receiving bounce or
    # complaint notifications (for example, by setting up an event
    # destination), you receive an email notification when these events
    # occur (even if this setting is disabled).
    member email_forwarding_enabled : ::Bool, "EmailForwardingEnabled"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutEmailIdentityFeedbackAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to configure the custom MAIL FROM domain for a verified
  # identity.
  class PutEmailIdentityMailFromAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The verified email identity.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # The custom MAIL FROM domain that you want the verified identity to
    # use. The MAIL FROM domain must meet the following criteria:
    #
    # - It has to be a subdomain of the verified identity.
    # - It can't be used to receive email.
    # - It can't be used in a "From" address if the MAIL FROM domain is a
    #   destination for feedback forwarding emails.
    member mail_from_domain : ::String, "MailFromDomain"

    # The action to take if the required MX record isn't found when you send
    # an email. When you set this value to `USE_DEFAULT_VALUE`, the mail is
    # sent using *amazonses.com* as the MAIL FROM domain. When you set this
    # value to `REJECT_MESSAGE`, the Amazon SES API v2 returns a
    # `MailFromDomainNotVerifiedException` error, and doesn't attempt to
    # deliver the email.
    #
    # These behaviors are taken when the custom MAIL FROM domain
    # configuration is in the `PENDING`, `FAILED`, and `TEMPORARY_FAILURE`
    # states.
    member behavior_on_mx_failure : (AWS::SESV2::BehaviorOnMxFailure | ::String), "BehaviorOnMxFailure", converter: AWS::SESV2::Converters::BehaviorOnMxFailure

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutEmailIdentityMailFromAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to add an email destination to the suppression list for your
  # account or for a specific tenant.
  class PutSuppressedDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email address that should be added to the suppression list for
    # your account or for the specified tenant.
    member email_address : ::String, "EmailAddress", required: true

    # **Required.**
    # The factors that should cause the email address to be added to the
    # suppression list for your account or for the specified tenant.
    member reason : (AWS::SESV2::SuppressionListReason | ::String), "Reason", converter: AWS::SESV2::Converters::SuppressionListReason, required: true

    # The name of the tenant whose suppression list you want to add the
    # address to. If you omit this parameter, the address is added to the
    # account-level suppression list.
    member tenant_name : ::String, "TenantName"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutSuppressedDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to configure the suppression list preferences for a tenant.
  class PutTenantSuppressionAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the tenant to configure suppression list preferences for.
    member tenant_name : ::String, "TenantName", required: true

    # A list that contains the reasons that email addresses are
    # automatically added to the suppression list for the tenant. This list
    # can contain any or all of the following:
    #
    # - `COMPLAINT` – Amazon SES adds an email address to the suppression
    #   list when a message sent to that address results in a complaint.
    # - `BOUNCE` – Amazon SES adds an email address to the suppression
    #   list when a message sent to that address results in a hard bounce.
    member suppressed_reasons : ::Array((AWS::SESV2::SuppressionListReason | ::String)), "SuppressedReasons", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::SuppressionListReason)

    # The suppression scope for the tenant. Specify `TENANT` to use the
    # tenant's own suppression list, or `ACCOUNT` to use the account-level
    # suppression list.
    #
    # **Note:**
    #
    # If you don't specify a suppression scope, the tenant defaults to
    # `ACCOUNT` scope and uses the account-level suppression list.
    member suppression_scope : (AWS::SESV2::SuppressionListScope | ::String), "SuppressionScope", converter: AWS::SESV2::Converters::SuppressionListScope

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class PutTenantSuppressionAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::QueryErrorCode, QueryErrorCode,
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
  )

  # Represents the raw content of an email message.
  class RawMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The raw email message. The message has to meet the following criteria:
    #
    # - The message has to contain a header and a body, separated by one
    #   blank line.
    # - All of the required header fields must be present in the message.
    # - Each part of a multipart MIME message must be formatted properly.
    # - Attachments must be in a file format that the Amazon SES supports.
    # - The raw data of the message needs to base64-encoded if you are
    #   accessing Amazon SES directly through the HTTPS interface. If you
    #   are accessing Amazon SES using an Amazon Web Services SDK, the SDK
    #   takes care of the base 64-encoding for you.
    # - If any of the MIME parts in your message contain content that is
    #   outside of the 7-bit ASCII character range, you should encode that
    #   content to ensure that recipients' email clients render the message
    #   properly.
    # - The length of any single line of text in the message can't exceed
    #   1,000 characters. This restriction is defined in [RFC
    #   5321](https://tools.ietf.org/html/rfc5321).
    member data : ::Bytes, "Data", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # A recommendation generated for your account.
  #
  # `RecommendationId`, `Title`, and `Vital` are optional fields.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The optional `ARN` of the resource affected by the recommendation, for
    # example `arn:aws:ses:us-east-1:123456789012:identity/example.com`.
    member resource_arn : ::String, "ResourceArn"

    # The recommendation type, with values like `DKIM`, `SPF`, `DMARC`,
    # `BIMI`, or `COMPLAINT`.
    member type_ : (AWS::SESV2::RecommendationType | ::String), "Type", converter: AWS::SESV2::Converters::RecommendationType

    # A description of the problem or a code identifying the specific issue,
    # such as `DKIM1` or `DKIM2`.
    member description : ::String, "Description"

    # The status of the recommendation. See `RecommendationStatus` for
    # possible values.
    member status : (AWS::SESV2::RecommendationStatus | ::String), "Status", converter: AWS::SESV2::Converters::RecommendationStatus

    # The first time this issue was encountered and the recommendation was
    # generated.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The last time the recommendation was updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # How much the recommendation affects your sending. Possible values are
    # `NONE`, `LOW`, `MEDIUM`, `HIGH`, and `CRITICAL`.
    member impact : (AWS::SESV2::RecommendationImpact | ::String), "Impact", converter: AWS::SESV2::Converters::RecommendationImpact

    # The ID of the recommendation, when available. Use an ID returned by
    # Amazon SES to call `GetRecommendation`, `UpdateRecommendation`, and
    # `ListRecommendationEvents`. `GetHealth` also returns IDs for
    # recommendations associated with a health issue. The recommendation ID
    # is the only identifier these operations accept.
    member recommendation_id : ::String, "RecommendationId"

    # A one-line summary of the recommendation.
    member title : ::String, "Title"

    # The aspect of email deliverability that the recommendation concerns:
    # `READINESS`, `DELIVERY`, or `ENGAGEMENT`.
    member vital : (AWS::SESV2::HealthVitalName | ::String), "Vital", converter: AWS::SESV2::Converters::HealthVitalName

    define_shape_methods
  end

  # The change that Amazon SES proposes to fix a recommendation.
  class RecommendationAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the proposed change.
    member description : ::String, "Description", required: true

    # **Required.**
    # Amazon SES returns `SES_MANAGED` for changes it can make.
    # `CUSTOMER_MANAGED` is reserved.
    member action_type : (AWS::SESV2::RecommendationActionType | ::String), "ActionType", converter: AWS::SESV2::Converters::RecommendationActionType, required: true

    # **Required.**
    # The execution status of the action. Amazon SES returns `PENDING`,
    # `IN_PROGRESS`, or `SUCCESS`. `FAILED` is reserved. `SUCCESS` means the
    # action completed. The recommendation becomes `FIXED` when its success
    # condition is met. The recommendation's status reflects its lifecycle,
    # including any decision you record.
    member status : (AWS::SESV2::RecommendationActionStatus | ::String), "Status", converter: AWS::SESV2::Converters::RecommendationActionStatus, required: true

    # Whether the change itself is reversible. Undo through
    # `UpdateRecommendation` is unavailable, including for actions marked
    # `REVERSIBLE`.
    member reversibility : (AWS::SESV2::RecommendationActionReversibility | ::String), "Reversibility", converter: AWS::SESV2::Converters::RecommendationActionReversibility

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::RecommendationActionMode, RecommendationActionMode,
    {Manual, "MANUAL", ""},
    {Auto, "AUTO", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::RecommendationActionReversibility, RecommendationActionReversibility,
    {Reversible, "REVERSIBLE", ""},
    {NotReversible, "NOT_REVERSIBLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::RecommendationActionStatus, RecommendationActionStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::RecommendationActionType, RecommendationActionType,
    {SesManaged, "SES_MANAGED", ""},
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::RecommendationDecision, RecommendationDecision,
    {Accepted, "ACCEPTED", ""},
    {Rejected, "REJECTED", ""},
    {Reverted, "REVERTED", ""},
  )

  # Details about a recommendation, including its deliverability category,
  # success condition, and proposed action.
  class RecommendationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the recommendation.
    member recommendation_id : ::String, "RecommendationId", required: true

    # **Required.**
    # The status of the recommendation.
    member status : (AWS::SESV2::RecommendationStatus | ::String), "Status", converter: AWS::SESV2::Converters::RecommendationStatus, required: true

    # A one-line summary of the recommendation.
    member title : ::String, "Title"

    # The optional `ARN` of the resource affected by the recommendation.
    member resource_arn : ::String, "ResourceArn"

    # The recommendation type.
    member type_ : (AWS::SESV2::RecommendationType | ::String), "Type", converter: AWS::SESV2::Converters::RecommendationType

    # A description of the problem and how to address it.
    member description : ::String, "Description"

    # How much the problem affects your sending: `NONE`, `LOW`, `MEDIUM`,
    # `HIGH`, or `CRITICAL`.
    member impact : (AWS::SESV2::RecommendationImpact | ::String), "Impact", converter: AWS::SESV2::Converters::RecommendationImpact

    # The aspect of email deliverability that the recommendation concerns:
    # `READINESS`, `DELIVERY`, or `ENGAGEMENT`.
    member vital : (AWS::SESV2::HealthVitalName | ::String), "Vital", converter: AWS::SESV2::Converters::HealthVitalName

    # The condition that must be met for Amazon SES to mark the
    # recommendation `FIXED`.
    member success_condition : ::String, "SuccessCondition"

    # The time when Amazon SES first found the problem.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the recommendation last changed.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The optional change that Amazon SES proposes to fix the
    # recommendation.
    member action : AWS::SESV2::RecommendationAction, "Action"

    define_shape_methods
  end

  # An event in the history of a recommendation.
  class RecommendationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the event.
    member event_id : ::String, "EventId", required: true

    # **Required.**
    # The type of the event: `EVIDENCE`, `ACTION`, or `OUTCOME`.
    member type_ : (AWS::SESV2::RecommendationEventType | ::String), "Type", converter: AWS::SESV2::Converters::RecommendationEventType, required: true

    # **Required.**
    # The time when the event occurred.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A sentence that describes the event.
    member description : ::String, "Description", required: true

    # Data about the event that depends on the recommendation type, such as
    # the email addresses or message IDs in the evidence. Each name has one
    # or more values.
    member metadata : ::Hash(::String, ::Array(::String)), "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_id="
      @event_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The type of a recommendation event. `EVIDENCE` records what Amazon SES
  # observed. `ACTION` records a decision or a change. `OUTCOME` records
  # what Amazon SES observed after a change.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::RecommendationEventType, RecommendationEventType,
    {Evidence, "EVIDENCE", ""},
    {Action, "ACTION", ""},
    {Outcome, "OUTCOME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::RecommendationImpact, RecommendationImpact,
    {Low, "LOW", ""},
    {High, "HIGH", ""},
    {None, "NONE", ""},
    {Medium, "MEDIUM", ""},
    {Critical, "CRITICAL", ""},
  )

  # The status of a recommendation. `OPEN` means the issue is outstanding.
  # `PENDING_REVIEW` means a proposed action awaits your decision.
  # `ACCEPTED` and `REJECTED` record your decision. `MONITORING` means that
  # Amazon SES is checking whether the change resolves the issue. `FIXED`
  # means the issue is resolved. `REVERTED` is reserved.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::RecommendationStatus, RecommendationStatus,
    {Open, "OPEN", ""},
    {Fixed, "FIXED", ""},
    {PendingReview, "PENDING_REVIEW", ""},
    {Accepted, "ACCEPTED", ""},
    {Rejected, "REJECTED", ""},
    {Monitoring, "MONITORING", ""},
    {Reverted, "REVERTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SESV2::RecommendationType, RecommendationType,
    {Dkim, "DKIM", ""},
    {Dmarc, "DMARC", ""},
    {Spf, "SPF", ""},
    {Bimi, "BIMI", ""},
    {Complaint, "COMPLAINT", ""},
    {Bounce, "BOUNCE", ""},
    {Feedback3P, "FEEDBACK_3P", ""},
    {IpListing, "IP_LISTING", ""},
  )

  # The `ReplacementEmailContent` object to be used for a specific
  # `BulkEmailEntry`. The `ReplacementTemplate` can be specified within this
  # object.
  class ReplacementEmailContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `ReplacementTemplate` associated with `ReplacementEmailContent`.
    member replacement_template : AWS::SESV2::ReplacementTemplate, "ReplacementTemplate"

    define_shape_methods
  end

  # An object which contains `ReplacementTemplateData` to be used for a
  # specific `BulkEmailEntry`.
  class ReplacementTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of replacement values to apply to the template. This parameter
    # is a JSON object, typically consisting of key-value pairs in which the
    # keys correspond to replacement tags in the email template.
    member replacement_template_data : ::String, "ReplacementTemplateData"

    define_shape_methods
  end

  # An object that contains information about a reputation entity, including
  # its reference, type, policy, status records, and reputation impact.
  class ReputationEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the reputation entity. For resource-type
    # entities, this is the Amazon Resource Name (ARN) of the resource.
    member reputation_entity_reference : ::String, "ReputationEntityReference"

    # The type of reputation entity. Currently, only `RESOURCE` type
    # entities are supported.
    member reputation_entity_type : (AWS::SESV2::ReputationEntityType | ::String), "ReputationEntityType", converter: AWS::SESV2::Converters::ReputationEntityType

    # The Amazon Resource Name (ARN) of the reputation management policy
    # applied to this entity. This is an Amazon Web Services Amazon
    # SES-managed policy.
    member reputation_management_policy : ::String, "ReputationManagementPolicy"

    # The customer-managed status record for this reputation entity,
    # including the current status, cause description, and last updated
    # timestamp.
    member customer_managed_status : AWS::SESV2::StatusRecord, "CustomerManagedStatus"

    # The Amazon Web Services Amazon SES-managed status record for this
    # reputation entity, including the current status, cause description,
    # and last updated timestamp.
    member aws_ses_managed_status : AWS::SESV2::StatusRecord, "AwsSesManagedStatus"

    # The aggregate sending status that determines whether the entity is
    # allowed to send emails. This status is derived from both the
    # customer-managed and Amazon Web Services Amazon SES-managed statuses.
    # If either the customer-managed status or the Amazon Web Services
    # Amazon SES-managed status is `DISABLED`, the aggregate status will be
    # `DISABLED` and the entity will not be allowed to send emails. When the
    # customer-managed status is set to `REINSTATED`, the entity can
    # continue sending even if there are active reputation findings,
    # provided the Amazon Web Services Amazon SES-managed status also
    # permits sending. The entity can only send emails when both statuses
    # permit sending.
    member sending_status_aggregate : (AWS::SESV2::SendingStatus | ::String), "SendingStatusAggregate", converter: AWS::SESV2::Converters::SendingStatus

    # The reputation impact level for this entity, representing the highest
    # impact reputation finding currently active. Reputation findings can be
    # retrieved using the `ListRecommendations` operation.
    member reputation_impact : (AWS::SESV2::RecommendationImpact | ::String), "ReputationImpact", converter: AWS::SESV2::Converters::RecommendationImpact

    define_shape_methods
  end

  # The filter key to use when listing reputation entities. This can be one
  # of the following:
  #
  # - `ENTITY_TYPE` – Filter by entity type.
  # - `REPUTATION_IMPACT` – Filter by reputation impact level.
  # - `SENDING_STATUS` – Filter by aggregate sending status.
  # - `ENTITY_REFERENCE_PREFIX` – Filter by entity reference prefix.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ReputationEntityFilterKey, ReputationEntityFilterKey,
    {EntityType, "ENTITY_TYPE", ""},
    {ReputationImpact, "REPUTATION_IMPACT", ""},
    {Status, "SENDING_STATUS", ""},
    {EntityReferencePrefix, "ENTITY_REFERENCE_PREFIX", ""},
  )

  # The type of reputation entity. Currently, only `RESOURCE` type entities
  # are supported, which represent resources in your Amazon SES account that
  # have reputation tracking capabilities.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ReputationEntityType, ReputationEntityType,
    {Resource, "RESOURCE", ""},
  )

  # Enable or disable collection of reputation metrics for emails that you
  # send using this configuration set in the current Amazon Web Services
  # Region.
  class ReputationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If `true`, tracking of reputation metrics is enabled for the
    # configuration set. If `false`, tracking of reputation metrics is
    # disabled for the configuration set.
    member reputation_metrics_enabled : ::Bool, "ReputationMetricsEnabled", default: false

    # The date and time (in Unix time) when the reputation metrics were last
    # given a fresh start. When your account is given a fresh start, your
    # reputation metrics are calculated starting from the date of the fresh
    # start.
    member last_fresh_start : ::Time, "LastFreshStart", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A structure that contains information about a tenant associated with a
  # resource.
  class ResourceTenantMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the tenant associated with the resource.
    member tenant_name : ::String, "TenantName"

    # A unique identifier for the tenant associated with the resource.
    member tenant_id : ::String, "TenantId"

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn"

    # The date and time when the resource was associated with the tenant.
    member associated_timestamp : ::Time, "AssociatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The type of resource that can be associated with a tenant. Can be one of
  # the following:
  #
  # - `EMAIL_IDENTITY` - An email address or domain that you use to send
  #   email.
  # - `CONFIGURATION_SET` - A set of rules that you can apply to emails you
  #   send.
  # - `EMAIL_TEMPLATE` - A template that defines the content of an email
  #   message.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::ResourceType, ResourceType,
    {EmailIdentity, "EMAIL_IDENTITY", ""},
    {ConfigurationSet, "CONFIGURATION_SET", ""},
    {EmailTemplate, "EMAIL_TEMPLATE", ""},
  )

  # An object that contains information about your account details review.
  class ReviewDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the latest review of your account. The status can be one
    # of the following:
    #
    # - `PENDING` – We have received your appeal and are in the process of
    #   reviewing it.
    # - `GRANTED` – Your appeal has been reviewed and your production
    #   access has been granted.
    # - `DENIED` – Your appeal has been reviewed and your production
    #   access has been denied.
    # - `FAILED` – An internal error occurred and we didn't receive your
    #   appeal. You can submit your appeal again.
    member status : (AWS::SESV2::ReviewStatus | ::String), "Status", converter: AWS::SESV2::Converters::ReviewStatus

    # The associated support center case ID (if any).
    member case_id : ::String, "CaseId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::ReviewStatus, ReviewStatus,
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
    {Granted, "GRANTED", ""},
    {Denied, "DENIED", ""},
  )

  # An object which contains an AWS-Region and routing status.
  class Route
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of an AWS-Region.
    member region : ::String, "Region", required: true

    define_shape_methods
  end

  # An object that contains route configuration. Includes secondary region
  # name.
  class RouteDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an AWS-Region to be a secondary region for the
    # multi-region endpoint (global-endpoint).
    member region : ::String, "Region", required: true

    define_shape_methods
  end

  # An object that contains information about the start of authority (SOA)
  # record associated with the identity.
  class SOARecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Primary name server specified in the SOA record.
    member primary_name_server : ::String, "PrimaryNameServer"

    # Administrative contact email from the SOA record.
    member admin_email : ::String, "AdminEmail"

    # Serial number from the SOA record.
    member serial_number : ::Int64, "SerialNumber", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::ScalingMode, ScalingMode,
    {Standard, "STANDARD", ""},
    {Managed, "MANAGED", ""},
  )

  # Represents a request to send email messages to multiple destinations
  # using Amazon SES. For more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html).
  class SendBulkEmailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The email address to use as the "From" address for the email. The
    # address that you specify has to be verified.
    member from_email_address : ::String, "FromEmailAddress"

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to use the email address specified in the
    # `FromEmailAddress` parameter.
    #
    # For example, if the owner of example.com (which has ARN
    # arn:aws:ses:us-east-1:123456789012:identity/example.com) attaches a
    # policy to it that authorizes you to use sender@example.com, then you
    # would specify the `FromEmailAddressIdentityArn` to be
    # arn:aws:ses:us-east-1:123456789012:identity/example.com, and the
    # `FromEmailAddress` to be sender@example.com.
    #
    # For more information about sending authorization, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html).
    member from_email_address_identity_arn : ::String, "FromEmailAddressIdentityArn"

    # The "Reply-to" email addresses for the message. When the recipient
    # replies to the message, each Reply-to address receives the reply.
    member reply_to_addresses : ::Array(::String), "ReplyToAddresses"

    # The address that you want bounce and complaint notifications to be
    # sent to.
    member feedback_forwarding_email_address : ::String, "FeedbackForwardingEmailAddress"

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to use the email address specified in the
    # `FeedbackForwardingEmailAddress` parameter.
    #
    # For example, if the owner of example.com (which has ARN
    # arn:aws:ses:us-east-1:123456789012:identity/example.com) attaches a
    # policy to it that authorizes you to use feedback@example.com, then you
    # would specify the `FeedbackForwardingEmailAddressIdentityArn` to be
    # arn:aws:ses:us-east-1:123456789012:identity/example.com, and the
    # `FeedbackForwardingEmailAddress` to be feedback@example.com.
    #
    # For more information about sending authorization, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html).
    member feedback_forwarding_email_address_identity_arn : ::String, "FeedbackForwardingEmailAddressIdentityArn"

    # A list of tags, in the form of name/value pairs, to apply to an email
    # that you send using the `SendBulkEmail` operation. Tags correspond to
    # characteristics of the email that you define, so that you can publish
    # email sending events.
    member default_email_tags : ::Array(AWS::SESV2::MessageTag), "DefaultEmailTags"

    # **Required.**
    # An object that contains the body of the message. You can specify a
    # template message.
    member default_content : AWS::SESV2::BulkEmailContent, "DefaultContent", required: true

    # **Required.**
    # The list of bulk email entry objects.
    member bulk_email_entries : ::Array(AWS::SESV2::BulkEmailEntry), "BulkEmailEntries", required: true

    # The name of the configuration set to use when sending the email.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The ID of the multi-region endpoint (global-endpoint).
    member endpoint_id : ::String, "EndpointId"

    # The name of the tenant through which this bulk email will be sent.
    #
    # **Note:**
    #
    # The email sending operation will only succeed if all referenced
    # resources (identities, configuration sets, and templates) are
    # associated with this tenant.
    member tenant_name : ::String, "TenantName"

    # An object that overrides, for the messages in this request only,
    # settings that would otherwise apply to them. The overrides apply to
    # every message in the request. Each setting that you don't override
    # keeps the value that already applies.
    member configuration_overrides : AWS::SESV2::ConfigurationOverrides, "ConfigurationOverrides"

    define_shape_methods

    def context_params : ::AWS::SESV2::Client::EndpointParams
      ::AWS::SESV2::Client::EndpointParams.new(
        endpoint_id: @endpoint_id,
      )
    end
  end

  # The following data is returned in JSON format by the service.
  class SendBulkEmailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One object per intended recipient. Check each response object and
    # retry any messages with a failure status.
    member bulk_email_entry_results : ::Array(AWS::SESV2::BulkEmailEntryResult), "BulkEmailEntryResults", required: true

    define_shape_methods
  end

  # Represents a request to send a custom verification email to a specified
  # recipient.
  class SendCustomVerificationEmailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email address to verify.
    member email_address : ::String, "EmailAddress", required: true

    # **Required.**
    # The name of the custom verification email template to use when sending
    # the verification email.
    member template_name : ::String, "TemplateName", required: true

    # Name of a configuration set to use when sending the verification
    # email.
    member configuration_set_name : ::String, "ConfigurationSetName"

    define_shape_methods
  end

  # The following element is returned by the service.
  class SendCustomVerificationEmailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique message identifier returned from the
    # `SendCustomVerificationEmail` operation.
    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  # Represents a request to send a single formatted email using Amazon SES.
  # For more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-email-formatted.html).
  class SendEmailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The email address to use as the "From" address for the email. The
    # address that you specify has to be verified.
    member from_email_address : ::String, "FromEmailAddress"

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to use the email address specified in the
    # `FromEmailAddress` parameter.
    #
    # For example, if the owner of example.com (which has ARN
    # arn:aws:ses:us-east-1:123456789012:identity/example.com) attaches a
    # policy to it that authorizes you to use sender@example.com, then you
    # would specify the `FromEmailAddressIdentityArn` to be
    # arn:aws:ses:us-east-1:123456789012:identity/example.com, and the
    # `FromEmailAddress` to be sender@example.com.
    #
    # For more information about sending authorization, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html).
    #
    # For Raw emails, the `FromEmailAddressIdentityArn` value overrides the
    # X-SES-SOURCE-ARN and X-SES-FROM-ARN headers specified in raw email
    # message content.
    member from_email_address_identity_arn : ::String, "FromEmailAddressIdentityArn"

    # An object that contains the recipients of the email message.
    member destination : AWS::SESV2::Destination, "Destination"

    # The "Reply-to" email addresses for the message. When the recipient
    # replies to the message, each Reply-to address receives the reply.
    member reply_to_addresses : ::Array(::String), "ReplyToAddresses"

    # The address that you want bounce and complaint notifications to be
    # sent to.
    member feedback_forwarding_email_address : ::String, "FeedbackForwardingEmailAddress"

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to use the email address specified in the
    # `FeedbackForwardingEmailAddress` parameter.
    #
    # For example, if the owner of example.com (which has ARN
    # arn:aws:ses:us-east-1:123456789012:identity/example.com) attaches a
    # policy to it that authorizes you to use feedback@example.com, then you
    # would specify the `FeedbackForwardingEmailAddressIdentityArn` to be
    # arn:aws:ses:us-east-1:123456789012:identity/example.com, and the
    # `FeedbackForwardingEmailAddress` to be feedback@example.com.
    #
    # For more information about sending authorization, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html).
    member feedback_forwarding_email_address_identity_arn : ::String, "FeedbackForwardingEmailAddressIdentityArn"

    # **Required.**
    # An object that contains the body of the message. You can send either a
    # Simple message, Raw message, or a Templated message.
    member content : AWS::SESV2::EmailContent, "Content", required: true

    # A list of tags, in the form of name/value pairs, to apply to an email
    # that you send using the `SendEmail` operation. Tags correspond to
    # characteristics of the email that you define, so that you can publish
    # email sending events.
    member email_tags : ::Array(AWS::SESV2::MessageTag), "EmailTags"

    # The name of the configuration set to use when sending the email.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The ID of the multi-region endpoint (global-endpoint).
    member endpoint_id : ::String, "EndpointId"

    # The name of the tenant through which this email will be sent.
    #
    # **Note:**
    #
    # The email sending operation will only succeed if all referenced
    # resources (identities, configuration sets, and templates) are
    # associated with this tenant.
    member tenant_name : ::String, "TenantName"

    # An object used to specify a list or topic to which an email belongs,
    # which will be used when a contact chooses to unsubscribe. If the
    # configuration set that the email uses specifies `ContactListOptions`,
    # this value overrides it for this email.
    member list_management_options : AWS::SESV2::ListManagementOptions, "ListManagementOptions"

    # An object that overrides, for this message only, settings that would
    # otherwise apply to it. Each setting that you don't override keeps the
    # value that already applies.
    member configuration_overrides : AWS::SESV2::ConfigurationOverrides, "ConfigurationOverrides"

    define_shape_methods

    def context_params : ::AWS::SESV2::Client::EndpointParams
      ::AWS::SESV2::Client::EndpointParams.new(
        endpoint_id: @endpoint_id,
      )
    end
  end

  # A unique message ID that you receive when an email is accepted for
  # sending.
  class SendEmailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the message that is generated when the message
    # is accepted.
    #
    # **Note:**
    #
    # It's possible for Amazon SES to accept a message without sending it.
    # For example, this can happen when the message that you're trying to
    # send has an attachment that contains a virus, or when you send a
    # templated email that contains invalid personalization content.
    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  # An object that contains information about the per-day and per-second
  # sending limits for your Amazon SES account in the current Amazon Web
  # Services Region.
  class SendQuota
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of emails that you can send in the current Amazon
    # Web Services Region over a 24-hour period. A value of -1 signifies an
    # unlimited quota. (This value is also referred to as your *sending
    # quota*.)
    member max24_hour_send : ::Float64, "Max24HourSend", default: 0.0, converter: AWS::JSON::Float64Converter

    # The maximum number of emails that you can send per second in the
    # current Amazon Web Services Region. This value is also called your
    # *maximum sending rate* or your *maximum TPS (transactions per second)
    # rate*.
    member max_send_rate : ::Float64, "MaxSendRate", default: 0.0, converter: AWS::JSON::Float64Converter

    # The number of emails sent from your Amazon SES account in the current
    # Amazon Web Services Region over the past 24 hours.
    member sent_last24_hours : ::Float64, "SentLast24Hours", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Used to enable or disable email sending for messages that use this
  # configuration set in the current Amazon Web Services Region.
  class SendingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If `true`, email sending is enabled for the configuration set. If
    # `false`, email sending is disabled for the configuration set.
    member sending_enabled : ::Bool, "SendingEnabled", default: false

    define_shape_methods
  end

  struct SendingPausedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The message can't be sent because the account's ability to send email is
  # currently paused.
  class SendingPausedException < ServiceError
    json_error SendingPausedExceptionPayload, message: message, message_key: "message"
  end

  # The sending status for a reputation entity. This can be one of the
  # following:
  #
  # - `ENABLED` – Sending is allowed for this entity.
  # - `DISABLED` – Sending is prevented for this entity.
  # - `REINSTATED` – Sending is allowed even if there are active
  #   reputation findings.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::SendingStatus, SendingStatus,
    {Enabled, "ENABLED", ""},
    {Reinstated, "REINSTATED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The shared pool delivery mode for a configuration set. See
  # `DeliveryOptions$SharedPoolDeliveryMode` for the list of supported
  # values and their meanings.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::SharedPoolDeliveryMode, SharedPoolDeliveryMode,
    {Global, "GLOBAL", ""},
    {Regional, "REGIONAL", ""},
    {Account, "ACCOUNT", ""},
  )

  # The format of the S/MIME signature that's applied to a message. The
  # following value is supported:
  #
  # - `DETACHED` – The signature is carried in a separate MIME part
  #   alongside the signed content.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::SignatureFormat, SignatureFormat,
    {Detached, "DETACHED", ""},
  )

  # Specifies the signing scheme to apply to messages sent with a
  # configuration set. This is a union type, so you specify exactly one of its
  # members.
  module SigningScheme
    module Readers
      define_variant_readers(
        {as_default_scheme, Variants::DefaultScheme, AWS::SESV2::DefaultSigningScheme},
        {as_smime_scheme, Variants::SmimeScheme, AWS::SESV2::SmimeSigningScheme},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Use the default signing behavior. When you select this option, Amazon
      # SES API v2 doesn't add an S/MIME signature to messages sent with the
      # configuration set.
      class DefaultScheme
        getter value : AWS::SESV2::DefaultSigningScheme

        def initialize(@value : AWS::SESV2::DefaultSigningScheme)
        end

        include Readers
        override_variant_reader(as_default_scheme, AWS::SESV2::DefaultSigningScheme)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SESV2::DefaultSigningScheme.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Sign messages sent with the configuration set using S/MIME. For
      # signing to apply, the email identity used to send a message must have
      # an active S/MIME certificate association.
      class SmimeScheme
        getter value : AWS::SESV2::SmimeSigningScheme

        def initialize(@value : AWS::SESV2::SmimeSigningScheme)
        end

        include Readers
        override_variant_reader(as_smime_scheme, AWS::SESV2::SmimeSigningScheme)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SESV2::SmimeSigningScheme.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DefaultScheme | Variants::SmimeScheme | Unknown

    define_variant_factories(
      {default_scheme, DefaultScheme, AWS::SESV2::DefaultSigningScheme},
      {smime_scheme, SmimeScheme, AWS::SESV2::SmimeSigningScheme},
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
                 when "DefaultScheme" then Variants::DefaultScheme.new(pull)
                 when "SmimeScheme"   then Variants::SmimeScheme.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SigningScheme",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SigningScheme",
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
              in Variants::DefaultScheme then "DefaultScheme"
              in Variants::SmimeScheme   then "SmimeScheme"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SESV2::SigningScheme::Unknown"))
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
        pull.read_array { arr << ::AWS::SESV2::SigningScheme.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SESV2::SigningScheme.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SESV2::SigningScheme.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SESV2::SigningScheme.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies that Amazon SES API v2 signs messages sent with the
  # configuration set using S/MIME.
  class SmimeSigningScheme
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The format of the S/MIME signature that Amazon SES API v2 applies to
    # messages.
    member signature_format : (AWS::SESV2::SignatureFormat | ::String), "SignatureFormat", converter: AWS::SESV2::Converters::SignatureFormat

    define_shape_methods
  end

  # An object that defines an Amazon SNS destination for email events. You
  # can use Amazon SNS to send notifications when certain email events
  # occur.
  class SnsDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic to publish
    # email events to. For more information about Amazon SNS topics, see the
    # [Amazon SNS Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html).
    member topic_arn : ::String, "TopicArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # The status of the multi-region endpoint (global-endpoint).
  #
  # - `CREATING` – The resource is being provisioned.
  # - `READY` – The resource is ready to use.
  # - `FAILED` – The resource failed to be provisioned.
  # - `DELETING` – The resource is being deleted as requested.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::Status, Status,
    {Creating, "CREATING", ""},
    {Ready, "READY", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # An object that contains status information for a reputation entity,
  # including the current status, cause description, and timestamp.
  class StatusRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current sending status. This can be one of the following:
    #
    # - `ENABLED` – Sending is allowed.
    # - `DISABLED` – Sending is prevented.
    # - `REINSTATED` – Sending is allowed even with active reputation
    #   findings.
    member status : (AWS::SESV2::SendingStatus | ::String), "Status", converter: AWS::SESV2::Converters::SendingStatus

    # A description of the reason for the current status, or null if no
    # specific cause is available.
    member cause : ::String, "Cause"

    # The timestamp when this status was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::SubscriptionStatus, SubscriptionStatus,
    {OptIn, "OPT_IN", ""},
    {OptOut, "OPT_OUT", ""},
  )

  # An object that contains information about an email address that is on
  # the suppression list for your account or for a specific tenant.
  class SuppressedDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The email address that is on the suppression list for your account or
    # for a specific tenant.
    member email_address : ::String, "EmailAddress", required: true

    # **Required.**
    # The reason that the address was added to the suppression list for your
    # account or for a specific tenant.
    member reason : (AWS::SESV2::SuppressionListReason | ::String), "Reason", converter: AWS::SESV2::Converters::SuppressionListReason, required: true

    # **Required.**
    # The date and time when the suppressed destination was last updated,
    # shown in Unix time format.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An optional value that can contain additional information about the
    # reasons that the address was added to the suppression list for your
    # account or for a specific tenant.
    member attributes : AWS::SESV2::SuppressedDestinationAttributes, "Attributes"

    # The name of the tenant that the suppressed destination belongs to.
    # This field is present only when the suppressed destination is on a
    # tenant's suppression list.
    member tenant_name : ::String, "TenantName"

    define_shape_methods
  end

  # An object that contains additional attributes that are related an email
  # address that is on the suppression list for your account or for a
  # specific tenant.
  class SuppressedDestinationAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the email message that caused the email
    # address to be added to the suppression list for your account or for a
    # specific tenant.
    member message_id : ::String, "MessageId"

    # A unique identifier that's generated when an email address is added to
    # the suppression list for your account or for a specific tenant.
    member feedback_id : ::String, "FeedbackId"

    define_shape_methods
  end

  # A summary that describes the suppressed email address.
  class SuppressedDestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The email address that's on the suppression list for your account or
    # for a specific tenant.
    member email_address : ::String, "EmailAddress", required: true

    # **Required.**
    # The reason that the address was added to the suppression list for your
    # account or for a specific tenant.
    member reason : (AWS::SESV2::SuppressionListReason | ::String), "Reason", converter: AWS::SESV2::Converters::SuppressionListReason, required: true

    # **Required.**
    # The date and time when the suppressed destination was last updated,
    # shown in Unix time format.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An object that contains information about the email address suppression
  # preferences for your account in the current Amazon Web Services Region.
  class SuppressionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that contains the reasons that email addresses will be
    # automatically added to the suppression list for your account. This
    # list can contain any or all of the following:
    #
    # - `COMPLAINT` – Amazon SES adds an email address to the suppression
    #   list for your account when a message sent to that address results in
    #   a complaint.
    # - `BOUNCE` – Amazon SES adds an email address to the suppression
    #   list for your account when a message sent to that address results in
    #   a hard bounce.
    member suppressed_reasons : ::Array((AWS::SESV2::SuppressionListReason | ::String)), "SuppressedReasons", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::SuppressionListReason)

    member validation_attributes : AWS::SESV2::SuppressionValidationAttributes, "ValidationAttributes"

    define_shape_methods
  end

  # Contains Auto Validation settings, allowing you to suppress sending to
  # specific destination(s) if they do not meet required threshold. For
  # details on Auto Validation, see [Auto
  # Validation](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/email-validation.html).
  class SuppressionConditionThreshold
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether Auto Validation is enabled for suppression. Set to
    # `ENABLED` to enable the Auto Validation feature, or set to `DISABLED`
    # to disable it.
    member condition_threshold_enabled : (AWS::SESV2::FeatureStatus | ::String), "ConditionThresholdEnabled", converter: AWS::SESV2::Converters::FeatureStatus, required: true

    # The overall confidence threshold used to determine suppression
    # decisions.
    member overall_confidence_threshold : AWS::SESV2::SuppressionConfidenceThreshold, "OverallConfidenceThreshold"

    define_shape_methods
  end

  # Contains the confidence threshold settings for Auto Validation.
  class SuppressionConfidenceThreshold
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The confidence level threshold for suppression decisions.
    member confidence_verdict_threshold : (AWS::SESV2::SuppressionConfidenceVerdictThreshold | ::String), "ConfidenceVerdictThreshold", converter: AWS::SESV2::Converters::SuppressionConfidenceVerdictThreshold, required: true

    define_shape_methods
  end

  # The confidence level threshold for suppression validation:
  #
  # - `MEDIUM` – Allows emails to be sent to addresses with medium or high
  #   delivery likelihood.
  # - `HIGH` – Allows emails to be sent only to addresses with high
  #   delivery likelihood.
  # - `MANAGED` – Managed confidence threshold where Amazon SES
  #   automatically determines the appropriate level.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::SuppressionConfidenceVerdictThreshold, SuppressionConfidenceVerdictThreshold,
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {Managed, "MANAGED", ""},
  )

  # An object that contains details about the action of suppression list.
  class SuppressionListDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of action to perform on the address. The following are
    # possible values:
    #
    # - PUT: add the addresses to the suppression list. If the record
    #   already exists, it will override it with the new value.
    # - DELETE: remove the addresses from the suppression list.
    member suppression_list_import_action : (AWS::SESV2::SuppressionListImportAction | ::String), "SuppressionListImportAction", converter: AWS::SESV2::Converters::SuppressionListImportAction, required: true

    define_shape_methods
  end

  # The type of action to perform on the address. The following are possible
  # values:
  #
  # - PUT: add the addresses to the suppression list.
  # - DELETE: remove the address from the suppression list.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::SuppressionListImportAction, SuppressionListImportAction,
    {Delete, "DELETE", ""},
    {Put, "PUT", ""},
  )

  # The reason that the address was added to the suppression list for your
  # account or for a specific tenant. The value can be one of the following:
  #
  # - `COMPLAINT` – Amazon SES added an email address to the suppression
  #   list for your account or for a specific tenant because a message sent
  #   to that address results in a complaint.
  # - `BOUNCE` – Amazon SES added an email address to the suppression list
  #   for your account or for a specific tenant because a message sent to
  #   that address results in a hard bounce.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::SuppressionListReason, SuppressionListReason,
    {Bounce, "BOUNCE", ""},
    {Complaint, "COMPLAINT", ""},
  )

  # The suppression scope that determines which suppression list Amazon SES
  # uses. Can be one of the following:
  #
  # - `TENANT` – Use the tenant's own suppression list.
  # - `ACCOUNT` – Use the account-level suppression list.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::SuppressionListScope, SuppressionListScope,
    {Account, "ACCOUNT", ""},
    {Tenant, "TENANT", ""},
  )

  # An object that contains information about the suppression list
  # preferences for your account or for a specific tenant.
  class SuppressionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list that contains the reasons that email addresses are
    # automatically added to the suppression list for your account or for a
    # specific tenant. This list can contain any or all of the following:
    #
    # - `COMPLAINT` – Amazon SES adds an email address to the suppression
    #   list for your account or for a specific tenant when a message sent
    #   to that address results in a complaint.
    # - `BOUNCE` – Amazon SES adds an email address to the suppression
    #   list for your account or for a specific tenant when a message sent
    #   to that address results in a hard bounce.
    member suppressed_reasons : ::Array((AWS::SESV2::SuppressionListReason | ::String)), "SuppressedReasons", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::SuppressionListReason)

    # The suppression scope for the configuration set. This overrides the
    # tenant or account suppression scope for emails sent using this
    # configuration set. Can be one of the following:
    #
    # - `TENANT` – Use the tenant's suppression list.
    # - `ACCOUNT` – Use the account-level suppression list.
    member suppression_scope : (AWS::SESV2::SuppressionListScope | ::String), "SuppressionScope", converter: AWS::SESV2::Converters::SuppressionListScope

    member validation_options : AWS::SESV2::SuppressionValidationOptions, "ValidationOptions"

    define_shape_methods
  end

  # Structure containing validation attributes used for suppressing sending
  # to specific destination on account level.
  class SuppressionValidationAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the condition threshold settings for account-level
    # suppression.
    member condition_threshold : AWS::SESV2::SuppressionConditionThreshold, "ConditionThreshold", required: true

    define_shape_methods
  end

  # Contains validation options for email address suppression.
  class SuppressionValidationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the condition threshold settings for suppression validation.
    member condition_threshold : AWS::SESV2::SuppressionConditionThreshold, "ConditionThreshold", required: true

    define_shape_methods
  end

  # An object that defines the tags that are associated with a resource.
  # A *tag* is a label that you optionally define and associate with a
  # resource. Tags can help you categorize and manage resources in different
  # ways, such as by purpose, owner, environment, or other criteria. A
  # resource can have as many as 50 tags.
  #
  # Each tag consists of a required *tag key* and an associated *tag
  # value*, both of which you define. A tag key is a general label that acts
  # as a category for a more specific tag value. A tag value acts as a
  # descriptor within a tag key. A tag key can contain as many as 128
  # characters. A tag value can contain as many as 256 characters. The
  # characters can be Unicode letters, digits, white space, or one of the
  # following symbols: _ . : / = + -. The following additional restrictions
  # apply to tags:
  #
  # - Tag keys and values are case sensitive.
  # - For each associated resource, each tag key must be unique and it can
  #   have only one value.
  # - The `aws:` prefix is reserved for use by Amazon Web Services; you
  #   can’t use it in any tag keys or values that you define. In addition,
  #   you can't edit or remove tag keys or values that use this prefix. Tags
  #   that use this prefix don’t count against the limit of 50 tags per
  #   resource.
  # - You can associate tags with public or shared resources, but the tags
  #   are available only for your Amazon Web Services account, not any other
  #   accounts that share the resource. In addition, the tags are available
  #   only for resources that are located in the specified Amazon Web
  #   Services Region for your Amazon Web Services account.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # One part of a key-value pair that defines a tag. The maximum length of
    # a tag key is 128 characters. The minimum length is 1 character.
    member key : ::String, "Key", required: true

    # **Required.**
    # The optional part of a key-value pair that defines a tag. The maximum
    # length of a tag value is 256 characters. The minimum length is 0
    # characters. If you don't want a resource to have a specific tag value,
    # don't specify a value for this parameter. If you don't specify a
    # value, Amazon SES sets the value to an empty string.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to add
    # one or more tags to.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A list of the tags that you want to add to the resource. A tag
    # consists of a required tag key (`Key`) and an associated tag value
    # (`Value`). The maximum length of a tag key is 128 characters. The
    # maximum length of a tag value is 256 characters.
    member tags : ::Array(AWS::SESV2::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An object that defines the email template to use for an email message,
  # and the values to use for any message variables in that template. An
  # *email template* is a type of message template that contains content
  # that you want to reuse in email messages that you send. You can specifiy
  # the email template by providing the name or ARN of an *email template*
  # previously saved in your Amazon SES account or by providing the full
  # template content.
  class Template
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the template. You will refer to this name when you send
    # email using the `SendEmail` or `SendBulkEmail` operations.
    member template_name : ::String, "TemplateName"

    # The Amazon Resource Name (ARN) of the template.
    member template_arn : ::String, "TemplateArn"

    # The content of the template.
    #
    # **Note:**
    #
    # Amazon SES supports only simple substitions when you send email using
    # the `SendEmail` or `SendBulkEmail` operations and you provide the full
    # template content in the request.
    member template_content : AWS::SESV2::EmailTemplateContent, "TemplateContent"

    # An object that defines the values to use for message variables in the
    # template. This object is a set of key-value pairs. Each key defines a
    # message variable in the template. The corresponding value defines the
    # value to use for that variable.
    member template_data : ::String, "TemplateData"

    # The list of message headers that will be added to the email message.
    member headers : ::Array(AWS::SESV2::MessageHeader), "Headers"

    # The List of attachments to include in your email. All recipients will
    # receive the same attachments.
    member attachments : ::Array(AWS::SESV2::Attachment), "Attachments"

    define_shape_methods
  end

  # A structure that contains details about a tenant.
  class Tenant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the tenant.
    member tenant_name : ::String, "TenantName"

    # A unique identifier for the tenant.
    member tenant_id : ::String, "TenantId"

    # The Amazon Resource Name (ARN) of the tenant.
    member tenant_arn : ::String, "TenantArn"

    # The date and time when the tenant was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # An array of objects that define the tags (keys and values) associated
    # with the tenant.
    member tags : ::Array(AWS::SESV2::Tag), "Tags"

    # The status of sending capability for the tenant:
    #
    # - `ENABLED` – Sending is allowed for the tenant.
    # - `DISABLED` – Sending is prevented for the tenant.
    # - `REINSTATED` – Sending is allowed even if there are active
    #   reputation findings.
    member sending_status : (AWS::SESV2::SendingStatus | ::String), "SendingStatus", converter: AWS::SESV2::Converters::SendingStatus

    # An object that contains information about the suppression list
    # preferences for the tenant.
    member suppression_attributes : AWS::SESV2::TenantSuppressionAttributes, "SuppressionAttributes"

    define_shape_methods
  end

  # A structure that contains basic information about a tenant.
  class TenantInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the tenant.
    member tenant_name : ::String, "TenantName"

    # A unique identifier for the tenant.
    member tenant_id : ::String, "TenantId"

    # The Amazon Resource Name (ARN) of the tenant.
    member tenant_arn : ::String, "TenantArn"

    # The date and time when the tenant was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The status of sending capability for the tenant:
    #
    # - `ENABLED` – Sending is allowed for the tenant.
    # - `DISABLED` – Sending is prevented for the tenant.
    # - `REINSTATED` – Sending is allowed even if there are active
    #   reputation findings.
    member sending_status : (AWS::SESV2::SendingStatus | ::String), "SendingStatus", converter: AWS::SESV2::Converters::SendingStatus

    define_shape_methods
  end

  # A structure that contains information about a resource associated with a
  # tenant.
  class TenantResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of resource associated with the tenant. Valid values are
    # `EMAIL_IDENTITY`, `CONFIGURATION_SET`, or `EMAIL_TEMPLATE`.
    member resource_type : (AWS::SESV2::ResourceType | ::String), "ResourceType", converter: AWS::SESV2::Converters::ResourceType

    # The Amazon Resource Name (ARN) of the resource associated with the
    # tenant.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  # An object that contains the suppression list preferences for a tenant.
  class TenantSuppressionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list that contains the reasons that email addresses are
    # automatically added to the suppression list for the tenant. This list
    # can contain any or all of the following:
    #
    # - `COMPLAINT` – Amazon SES adds an email address to the suppression
    #   list when a message sent to that address results in a complaint.
    # - `BOUNCE` – Amazon SES adds an email address to the suppression
    #   list when a message sent to that address results in a hard bounce.
    member suppressed_reasons : ::Array((AWS::SESV2::SuppressionListReason | ::String)), "SuppressedReasons", converter: ::JSON::ArrayConverter(AWS::SESV2::Converters::SuppressionListReason)

    # The suppression scope for the tenant. Can be one of the following:
    #
    # - `TENANT` – The tenant uses its own suppression list.
    # - `ACCOUNT` – The tenant uses the account-level suppression list.
    #
    # **Note:**
    #
    # If you don't specify a suppression scope, the tenant defaults to
    # `ACCOUNT` scope and uses the account-level suppression list.
    member suppression_scope : (AWS::SESV2::SuppressionListScope | ::String), "SuppressionScope", converter: AWS::SESV2::Converters::SuppressionListScope

    define_shape_methods
  end

  # >Represents a request to create a preview of the MIME content of an
  # email when provided with a template and a set of replacement data.
  class TestRenderEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the template.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # **Required.**
    # A list of replacement values to apply to the template. This parameter
    # is a JSON object, typically consisting of key-value pairs in which the
    # keys correspond to replacement tags in the email template.
    member template_data : ::String, "TemplateData", required: true

    define_shape_methods
  end

  # The following element is returned by the service.
  class TestRenderEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The complete MIME message rendered by applying the data in the
    # `TemplateData` parameter to the template specified in the TemplateName
    # parameter.
    member rendered_template : ::String, "RenderedTemplate", required: true

    define_shape_methods
  end

  # Specifies whether messages that use the configuration set are required
  # to use Transport Layer Security (TLS). If the value is `REQUIRE`,
  # messages are only delivered if a TLS connection can be established. If
  # the value is `OPTIONAL`, messages can be delivered in plain text if a
  # TLS connection can't be established.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::TlsPolicy, TlsPolicy,
    {Require, "REQUIRE", ""},
    {Optional, "OPTIONAL", ""},
  )

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Too many requests have been made to the operation.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  # An interest group, theme, or label within a list. Lists can have
  # multiple topics.
  class Topic
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the topic.
    member topic_name : ::String, "TopicName", required: true

    # **Required.**
    # The name of the topic the contact will see.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The default subscription status to be applied to a contact if the
    # contact has not noted their preference for subscribing to a topic.
    member default_subscription_status : (AWS::SESV2::SubscriptionStatus | ::String), "DefaultSubscriptionStatus", converter: AWS::SESV2::Converters::SubscriptionStatus, required: true

    # A description of what the topic is about, which the contact will see.
    member description : ::String, "Description"

    # Specifies whether Amazon SES manages subscriptions for the topic. If
    # the value is `DISABLED`, Amazon SES doesn't add an unsubscribe link or
    # unsubscribe headers for the topic to your emails, and doesn't check
    # subscriptions to the topic before it sends. If you don't specify a
    # value, the topic uses `ENABLED`.
    #
    # You set this value when you create the topic. An `UpdateContactList`
    # request that specifies a different value for an existing topic fails.
    # If you don't specify a value, or you specify the stored value, the
    # stored value doesn't change.
    #
    # A topic whose value is `DISABLED` isn't in `TopicDefaultPreferences`,
    # and isn't in the `TopicPreferences` of a `GetContact` or
    # `ListContacts` response, even when the contact has an explicit
    # preference for it. Amazon SES still stores that preference.
    member subscription_management : (AWS::SESV2::FeatureStatus | ::String), "SubscriptionManagement", converter: AWS::SESV2::Converters::FeatureStatus

    define_shape_methods
  end

  # Used for filtering by a specific topic preference.
  class TopicFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of a topic on which you wish to apply the filter.
    member topic_name : ::String, "TopicName"

    # Notes that the default subscription status should be applied to a
    # contact because the contact has not noted their preference for
    # subscribing to a topic.
    member use_default_if_preference_unavailable : ::Bool, "UseDefaultIfPreferenceUnavailable", default: false

    define_shape_methods
  end

  # The contact's preference for being opted-in to or opted-out of a topic.
  class TopicPreference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the topic.
    member topic_name : ::String, "TopicName", required: true

    # **Required.**
    # The contact's subscription status to a topic which is either `OPT_IN`
    # or `OPT_OUT`.
    member subscription_status : (AWS::SESV2::SubscriptionStatus | ::String), "SubscriptionStatus", converter: AWS::SESV2::Converters::SubscriptionStatus, required: true

    define_shape_methods
  end

  # An object that overrides, for a single email sending request, the
  # engagement tracking settings that would otherwise apply. Use these
  # overrides to turn open tracking or click tracking on or off for an
  # individual message, for example to suppress tracking in a transactional
  # message that you send from an account or a configuration set that has
  # tracking enabled.
  #
  # Without an override, engagement tracking is determined by your
  # account-level `EngagementMetrics` setting, which you configure using the
  # `PutAccountVdmAttributes` operation, by the `EngagementMetrics` setting
  # of the configuration set that the message uses, which you configure
  # using the `PutConfigurationSetVdmOptions` operation, and by whether that
  # configuration set has an event destination whose `MatchingEventTypes`
  # include the `OPEN` or `CLICK` event types.
  #
  # For more information about tracking open and click events, see the
  # [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/event-publishing.html).
  class TrackingConfigurationOverrides
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether Amazon SES tracks when the recipient opens this
    # message. Can be one of the following:
    #
    # - `ENABLED` – Amazon SES tracks opens for this message, even when
    #   your account-level and configuration set settings don't enable open
    #   tracking.
    # - `DISABLED` – Amazon SES doesn't track opens for this message, even
    #   when your account-level or configuration set settings enable open
    #   tracking. Amazon SES doesn't add the tracking image to the message.
    #
    # If you don't specify this value, Amazon SES uses the open tracking
    # setting that would otherwise apply to the message.
    member open_tracking_enabled : (AWS::SESV2::FeatureStatus | ::String), "OpenTrackingEnabled", converter: AWS::SESV2::Converters::FeatureStatus

    # Specifies whether Amazon SES tracks when the recipient clicks a link
    # in this message. Can be one of the following:
    #
    # - `ENABLED` – Amazon SES tracks clicks for this message, even when
    #   your account-level and configuration set settings don't enable click
    #   tracking.
    # - `DISABLED` – Amazon SES doesn't track clicks for this message,
    #   even when your account-level or configuration set settings enable
    #   click tracking. Amazon SES doesn't rewrite the links in the message.
    #
    # If you don't specify this value, Amazon SES uses the click tracking
    # setting that would otherwise apply to the message.
    #
    # **Note:**
    #
    # Enabling open or click tracking with an override doesn't create an
    # event destination. Amazon SES records the resulting open and click
    # events in VDM, where you can review them using VDM metrics and Message
    # Insights. To also receive these events at a destination that you own,
    # the configuration set that the message uses must have an event
    # destination that publishes open and click events.
    member click_tracking_enabled : (AWS::SESV2::FeatureStatus | ::String), "ClickTrackingEnabled", converter: AWS::SESV2::Converters::FeatureStatus

    define_shape_methods
  end

  # An object that defines the tracking options for a configuration set.
  # When you use the Amazon SES API v2 to send an email, it contains an
  # invisible image that's used to track when recipients open your email. If
  # your email contains links, those links are changed slightly in order to
  # track when recipients click them.
  #
  # These images and links include references to a domain operated by Amazon
  # Web Services. You can optionally configure the Amazon SES to use a
  # domain that you operate for these images and links.
  #
  # This object also holds the message threading options of the
  # configuration set. You must specify `CustomRedirectDomain`,
  # `MessageThreading`, or both.
  class TrackingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The domain to use for tracking open and click events. This value is
    # optional when you specify `MessageThreading`.
    member custom_redirect_domain : ::String, "CustomRedirectDomain", default: ""

    # The https policy to use for tracking open and click events.
    member https_policy : (AWS::SESV2::HttpsPolicy | ::String), "HttpsPolicy", converter: AWS::SESV2::Converters::HttpsPolicy

    # An object that defines the message threading options for emails that
    # you send using the configuration set. When you enable message
    # threading, Amazon SES API v2 adds a `Reply-To` header and an
    # `X-SES-CONVERSATION-ID` header to each email. Replies from your
    # recipients go to the Mail Manager rule set that you specify.
    member message_threading : AWS::SESV2::MessageThreading, "MessageThreading"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to remove
    # one or more tags from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "ResourceArn"}

    # **Required.**
    # The tags (tag keys) that you want to remove from the resource. When
    # you specify a tag key, the action removes both that key and its
    # associated tag value.
    #
    # To remove more than one tag from the resource, append the `TagKeys`
    # parameter and argument for each additional tag to remove, separated by
    # an ampersand. For example:
    # `/v2/email/tags?ResourceArn=ResourceArn&TagKeys=Key1&TagKeys=Key2`
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "TagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to change the settings for an event destination for a
  # configuration set.
  class UpdateConfigurationSetEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set that contains the event destination
    # to modify.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # **Required.**
    # The name of the event destination.
    member event_destination_name : ::String, "EventDestinationName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventDestinationName"}

    # **Required.**
    # An object that defines the event destination.
    member event_destination : AWS::SESV2::EventDestinationDefinition, "EventDestination", required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class UpdateConfigurationSetEventDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to update the configuration of an existing configuration set.
  class UpdateConfigurationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set to update.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # The security options that apply to the MIME message itself for
    # messages sent with the configuration set.
    member message_security_options : AWS::SESV2::MessageSecurityOptions, "MessageSecurityOptions"

    # The tracking options to update for the configuration set. Use the
    # `MessageThreading` member to change the message threading options. You
    # can specify only the message threading members that you want to
    # change. Amazon SES API v2 does not change the members that you omit.
    #
    # To change the custom tracking domain, use
    # `PutConfigurationSetTrackingOptions`.
    member tracking_options : AWS::SESV2::TrackingOptions, "TrackingOptions"

    # An object that contains the contact list, and optionally the topic,
    # that Amazon SES applies to emails that you send using the
    # configuration set. If you specify this value, it replaces the stored
    # value. To stop applying a contact list or topic, specify
    # `NoContactListOptions`.
    #
    # If the contact list or the topic that you specify doesn't exist, the
    # request fails with a `NotFoundException`.
    #
    # When you specify a contact list, Amazon SES API v2 authorizes the
    # request against both the configuration set and the contact list. Your
    # IAM policy must allow `ses:UpdateConfigurationSet` on the contact
    # list's ARN as well as on the configuration set's ARN. Otherwise, the
    # request fails with an `AccessDeniedException`.
    member contact_list_options : AWS::SESV2::ContactListOptions::Type, "ContactListOptions", converter: AWS::SESV2::ContactListOptions

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class UpdateConfigurationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateContactListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName", ignore_serialize: true, required: true, http: {location: :label, wire: "ContactListName"}

    # An interest group, theme, or label within a list. A contact list can
    # have multiple topics.
    member topics : ::Array(AWS::SESV2::Topic), "Topics"

    # A description of what the contact list is about.
    member description : ::String, "Description"

    # The contact attributes schema of the contact list. The schema maps
    # each attribute name to its type.
    #
    # - If you don't specify this value, Amazon SES API v2 doesn't change
    #   the schema.
    # - If you specify a map, it replaces the schema of the contact list. A
    #   map with the same names and types as the current schema doesn't
    #   change the schema.
    # - If you specify an empty map, Amazon SES API v2 removes the schema
    #   from the contact list.
    #
    # An attribute that you add, or whose type you change, is `PENDING`
    # until Amazon SES API v2 indexes the existing contacts of the contact
    # list. You can't use a `PENDING` attribute in a `ListContacts` filter.
    # While any attribute is `PENDING`, a request that changes the schema
    # fails with a `ConcurrentModificationException`.
    #
    # Adding a schema to a contact list that already has contacts doesn't
    # change those contacts.
    #
    # The schema can have a maximum of 20 attributes. An attribute name can
    # have from 1 to 64 characters. It can't contain spaces or other
    # separator characters, control or format characters, private-use or
    # unassigned characters, or a dollar sign ($). It can't start with
    # `ses:`. An attribute can't be named `*`, because `ListContacts`
    # reserves that name in `AttributesToGet`. Each type must be `STRING`,
    # `NUMBER`, `BOOLEAN`, or `DATE`. Amazon SES API v2 rejects a schema
    # that doesn't meet these requirements with a `BadRequestException`.
    #
    # In an attribute name, a period (.) separates nesting levels. For
    # example, `address.city` names the `city` value inside `address`,
    # written as `{"address": {"city": ...}}`. A name can have at most 5
    # levels, a level can't be empty or contain `[`, `]`, or `\`, and a
    # level can't have whitespace at its start or end. In a schema, a name
    # can't also be the parent of another name, such as `address` together
    # with `address.city`.
    member attributes_schema : ::Hash(::String, (AWS::SESV2::ContactAttributeType | ::String)), "AttributesSchema", converter: ::JSON::HashValueConverter(AWS::SESV2::Converters::ContactAttributeType)

    define_shape_methods
  end

  class UpdateContactListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the contact list.
    member contact_list_name : ::String, "ContactListName", ignore_serialize: true, required: true, http: {location: :label, wire: "ContactListName"}

    # **Required.**
    # The contact's email address.
    member email_address : ::String, "EmailAddress", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailAddress"}

    # The contact's preference for being opted-in to or opted-out of a
    # topic.
    member topic_preferences : ::Array(AWS::SESV2::TopicPreference), "TopicPreferences"

    # A boolean value status noting if the contact is unsubscribed from all
    # contact list topics.
    member unsubscribe_all : ::Bool, "UnsubscribeAll"

    # The attribute data attached to a contact. The value can have a maximum
    # of 1,000 characters.
    #
    # If the contact list has a non-empty contact attributes schema, Amazon
    # SES API v2 rejects the request with a `BadRequestException` and
    # doesn't change the contact in any of the following cases:
    #
    # - The attribute data isn't a single JSON object. Amazon SES API v2
    #   rejects duplicate keys.
    # - The attribute data has a key, at any nesting level, that isn't in
    #   the schema.
    # - A schema attribute's value isn't of its declared type. Attribute
    #   values can't be arrays. To store several values, use separate
    #   attributes.
    # - A nested schema attribute is sent as one dotted key, such as
    #   `{"address.city": "Seattle"}` instead of `{"address": {"city":
    #   "Seattle"}}`.
    #
    # Schema attributes are optional, and a null value counts as an absent
    # attribute.
    member attributes_data : ::String, "AttributesData"

    # The default subscription status of the contact. If you don't specify a
    # value, the stored value doesn't change.
    member default_subscription_status : (AWS::SESV2::DefaultContactSubscriptionStatus | ::String), "DefaultSubscriptionStatus", converter: AWS::SESV2::Converters::DefaultContactSubscriptionStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contact_list_name="
      @contact_list_name.inspect(io)
      io << ", email_address="
      @email_address.inspect(io)
      io << ", topic_preferences="
      @topic_preferences.inspect(io)
      io << ", unsubscribe_all="
      @unsubscribe_all.inspect(io)
      io << ", attributes_data="
      io << "[REDACTED]"
      io << ", default_subscription_status="
      @default_subscription_status.inspect(io)
      io << ">"
    end
  end

  class UpdateContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to update an existing custom verification email
  # template.
  class UpdateCustomVerificationEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom verification email template that you want to
    # update.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # **Required.**
    # The email address that the custom verification email is sent from.
    member from_email_address : ::String, "FromEmailAddress", required: true

    # **Required.**
    # The subject line of the custom verification email.
    member template_subject : ::String, "TemplateSubject", required: true

    # **Required.**
    # The content of the custom verification email. The total size of the
    # email must be less than 10 MB. The message body may contain HTML, with
    # some limitations. For more information, see [Custom verification email
    # frequently asked
    # questions](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom-faq)
    # in the *Amazon SES Developer Guide*.
    member template_content : ::String, "TemplateContent", required: true

    # **Required.**
    # The URL that the recipient of the verification email is sent to if his
    # or her address is successfully verified.
    member success_redirection_url : ::String, "SuccessRedirectionURL", required: true

    # **Required.**
    # The URL that the recipient of the verification email is sent to if his
    # or her address is not successfully verified.
    member failure_redirection_url : ::String, "FailureRedirectionURL", required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class UpdateCustomVerificationEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to update a sending authorization policy for an
  # identity. Sending authorization is an Amazon SES feature that enables
  # you to authorize other senders to use your identities. For information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization-identity-owner-tasks-management.html).
  class UpdateEmailIdentityPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # **Required.**
    # The name of the policy.
    #
    # The policy name cannot exceed 64 characters and can only include
    # alphanumeric characters, dashes, and underscores.
    member policy_name : ::String, "PolicyName", ignore_serialize: true, required: true, http: {location: :label, wire: "PolicyName"}

    # **Required.**
    # The text of the policy in JSON format. The policy cannot exceed 4 KB.
    #
    # For information about the syntax of sending authorization policies,
    # see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization-policies.html).
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class UpdateEmailIdentityPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to update an email template. For more information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html).
  class UpdateEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the template.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # **Required.**
    # The content of the email template, composed of a subject line, an HTML
    # part, and a text-only part.
    member template_content : AWS::SESV2::EmailTemplateContent, "TemplateContent", required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class UpdateEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A request to record your decision on a recommendation. You must specify
  # `Status`. Omitting it returns `BadRequestException`.
  class UpdateRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the recommendation that you decide on.
    member recommendation_id : ::String, "RecommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommendationId"}

    # Your decision. Specify `ACCEPTED` or `REJECTED`. Omitting `Status`
    # returns `BadRequestException`.
    #
    # `REVERTED` is reserved. Sending it for an existing action returns
    # `ConflictException`.
    member status : (AWS::SESV2::RecommendationDecision | ::String), "Status", converter: AWS::SESV2::Converters::RecommendationDecision

    define_shape_methods
  end

  # An HTTP 200 response confirms that your decision is recorded. Action
  # execution is asynchronous.
  class UpdateRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to update the customer-managed sending status for a
  # reputation entity.
  class UpdateReputationEntityCustomerManagedStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of reputation entity. Currently, only `RESOURCE` type
    # entities are supported.
    member reputation_entity_type : (AWS::SESV2::ReputationEntityType | ::String), "ReputationEntityType", converter: AWS::SESV2::Converters::ReputationEntityType, ignore_serialize: true, required: true, http: {location: :label, wire: "ReputationEntityType"}

    # **Required.**
    # The unique identifier for the reputation entity. For resource-type
    # entities, this is the Amazon Resource Name (ARN) of the resource.
    member reputation_entity_reference : ::String, "ReputationEntityReference", ignore_serialize: true, required: true, http: {location: :label, wire: "ReputationEntityReference"}

    # **Required.**
    # The new customer-managed sending status for the reputation entity.
    # This can be one of the following:
    #
    # - `ENABLED` – Allow sending for this entity.
    # - `DISABLED` – Prevent sending for this entity.
    # - `REINSTATED` – Allow sending even if there are active reputation
    #   findings.
    member sending_status : (AWS::SESV2::SendingStatus | ::String), "SendingStatus", converter: AWS::SESV2::Converters::SendingStatus, required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class UpdateReputationEntityCustomerManagedStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a request to update the reputation management policy for a
  # reputation entity.
  class UpdateReputationEntityPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of reputation entity. Currently, only `RESOURCE` type
    # entities are supported.
    member reputation_entity_type : (AWS::SESV2::ReputationEntityType | ::String), "ReputationEntityType", converter: AWS::SESV2::Converters::ReputationEntityType, ignore_serialize: true, required: true, http: {location: :label, wire: "ReputationEntityType"}

    # **Required.**
    # The unique identifier for the reputation entity. For resource-type
    # entities, this is the Amazon Resource Name (ARN) of the resource.
    member reputation_entity_reference : ::String, "ReputationEntityReference", ignore_serialize: true, required: true, http: {location: :label, wire: "ReputationEntityReference"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the reputation management policy to
    # apply to this entity. This is an Amazon Web Services Amazon
    # SES-managed policy.
    member reputation_entity_policy : ::String, "ReputationEntityPolicy", required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class UpdateReputationEntityPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The VDM attributes that apply to your Amazon SES account.
  class VdmAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the status of your VDM configuration. Can be one of the
    # following:
    #
    # - `ENABLED` – Amazon SES enables VDM for your account.
    # - `DISABLED` – Amazon SES disables VDM for your account.
    member vdm_enabled : (AWS::SESV2::FeatureStatus | ::String), "VdmEnabled", converter: AWS::SESV2::Converters::FeatureStatus, required: true

    # Specifies additional settings for your VDM configuration as applicable
    # to the Dashboard.
    member dashboard_attributes : AWS::SESV2::DashboardAttributes, "DashboardAttributes"

    # Specifies additional settings for your VDM configuration as applicable
    # to the Guardian.
    member guardian_attributes : AWS::SESV2::GuardianAttributes, "GuardianAttributes"

    define_shape_methods
  end

  # An object that defines the VDM settings that apply to emails that you
  # send using the configuration set.
  class VdmOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies additional settings for your VDM configuration as applicable
    # to the Dashboard.
    member dashboard_options : AWS::SESV2::DashboardOptions, "DashboardOptions"

    # Specifies additional settings for your VDM configuration as applicable
    # to the Guardian.
    member guardian_options : AWS::SESV2::GuardianOptions, "GuardianOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::VerificationError, VerificationError,
    {ServiceError, "SERVICE_ERROR", ""},
    {DnsServerError, "DNS_SERVER_ERROR", ""},
    {HostNotFound, "HOST_NOT_FOUND", ""},
    {TypeNotFound, "TYPE_NOT_FOUND", ""},
    {InvalidValue, "INVALID_VALUE", ""},
    {ReplicationAccessDenied, "REPLICATION_ACCESS_DENIED", ""},
    {ReplicationPrimaryNotFound, "REPLICATION_PRIMARY_NOT_FOUND", ""},
    {ReplicationPrimaryByoDkimNotSupported, "REPLICATION_PRIMARY_BYO_DKIM_NOT_SUPPORTED", ""},
    {ReplicationReplicaAsPrimaryNotSupported, "REPLICATION_REPLICA_AS_PRIMARY_NOT_SUPPORTED", ""},
    {ReplicationPrimaryInvalidRegion, "REPLICATION_PRIMARY_INVALID_REGION", ""},
  )

  # An object that contains additional information about the verification
  # status for the identity.
  class VerificationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The last time a verification attempt was made for this identity.
    member last_checked_timestamp : ::Time, "LastCheckedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The last time a successful verification was made for this identity.
    member last_success_timestamp : ::Time, "LastSuccessTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Provides the reason for the failure describing why Amazon SES was not
    # able to successfully verify the identity. Below are the possible
    # values:
    #
    # - `INVALID_VALUE` – Amazon SES was able to find the record, but the
    #   value contained within the record was invalid. Ensure you have
    #   published the correct values for the record.
    # - `TYPE_NOT_FOUND` – The queried hostname exists but does not have
    #   the requested type of DNS record. Ensure that you have published the
    #   correct type of DNS record.
    # - `HOST_NOT_FOUND` – The queried hostname does not exist or was not
    #   reachable at the time of the request. Ensure that you have published
    #   the required DNS record(s).
    # - `SERVICE_ERROR` – A temporary issue is preventing Amazon SES from
    #   determining the verification status of the domain.
    # - `DNS_SERVER_ERROR` – The DNS server encountered an issue and was
    #   unable to complete the request.
    # - `REPLICATION_ACCESS_DENIED` – The verification failed because the
    #   user does not have the required permissions to replicate the DKIM
    #   key from the primary region. Ensure you have the necessary
    #   permissions in both primary and replica regions.
    # - `REPLICATION_PRIMARY_NOT_FOUND` – The verification failed because
    #   no corresponding identity was found in the specified primary region.
    #   Ensure the identity exists in the primary region before attempting
    #   replication.
    # - `REPLICATION_PRIMARY_BYO_DKIM_NOT_SUPPORTED` – The verification
    #   failed because the identity in the primary region is configured with
    #   Bring Your Own DKIM (BYODKIM). DKIM key replication is only
    #   supported for identities using Easy DKIM.
    # - `REPLICATION_REPLICA_AS_PRIMARY_NOT_SUPPORTED` – The verification
    #   failed because the specified primary identity is a replica of
    #   another identity, and multi-level replication is not supported; the
    #   primary identity must be a non-replica identity.
    # - `REPLICATION_PRIMARY_INVALID_REGION` – The verification failed due
    #   to an invalid primary region specified. Ensure you provide a valid
    #   Amazon Web Services region where Amazon SES is available and
    #   different from the replica region.
    member error_type : (AWS::SESV2::VerificationError | ::String), "ErrorType", converter: AWS::SESV2::Converters::VerificationError

    # An object that contains information about the start of authority (SOA)
    # record associated with the identity.
    member soa_record : AWS::SESV2::SOARecord, "SOARecord"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SESV2::VerificationStatus, VerificationStatus,
    {Pending, "PENDING", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {TemporaryFailure, "TEMPORARY_FAILURE", ""},
    {NotStarted, "NOT_STARTED", ""},
  )

  # An object that contains information about the amount of email that was
  # delivered to recipients.
  class VolumeStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of emails that arrived in recipients' inboxes.
    member inbox_raw_count : ::Int64, "InboxRawCount"

    # The total number of emails that arrived in recipients' spam or junk
    # mail folders.
    member spam_raw_count : ::Int64, "SpamRawCount"

    # An estimate of the percentage of emails sent from the current domain
    # that will arrive in recipients' inboxes.
    member projected_inbox : ::Int64, "ProjectedInbox"

    # An estimate of the percentage of emails sent from the current domain
    # that will arrive in recipients' spam or junk mail folders.
    member projected_spam : ::Int64, "ProjectedSpam"

    define_shape_methods
  end

  # The warmup status of a dedicated IP.
  ::AWS::Core.define_aws_enum(::AWS::SESV2::WarmupStatus, WarmupStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Done, "DONE", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
  )
end
