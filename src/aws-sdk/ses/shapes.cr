require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SES
  # Indicates that email sending is disabled for your entire Amazon SES
  # account.
  #
  # You can enable or disable email sending for your Amazon SES account
  # using UpdateAccountSendingEnabled.
  class AccountSendingPausedException < ServiceError
    query_error
  end

  # When included in a receipt rule, this action adds a header to the
  # received email.
  #
  # For information about adding a header using a receipt rule, see the
  # [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-action-add-header.html).
  class AddHeaderAction
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the header to add to the incoming message. The name must
    # contain at least one character, and can contain up to 50 characters.
    # It consists of alphanumeric (a–z, A–Z, 0–9) characters and
    # dashes.
    member header_name : ::String, "HeaderName", required: true,
      query: {key: "HeaderName", kind: :scalar},
      xml_read: {name: "HeaderName", kind: :read_text}

    # **Required.**
    # The content to include in the header. This value can contain up to
    # 2048 characters. It can't contain newline (`\n`) or carriage return
    # (`\r`) characters.
    member header_value : ::String, "HeaderValue", required: true,
      query: {key: "HeaderValue", kind: :scalar},
      xml_read: {name: "HeaderValue", kind: :read_text}

    define_shape_methods
  end

  class AlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that a resource could not be created because the resource
    # name already exists.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # Indicates that a resource could not be created because of a naming
  # conflict.
  class AlreadyExistsException < ServiceError
    query_error AlreadyExistsExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::BehaviorOnMXFailure, BehaviorOnMXFailure,
    {UseDefaultValue, "UseDefaultValue", ""},
    {RejectMessage, "RejectMessage", ""},
  )

  # Represents the body of the message. You can specify text, HTML, or both.
  # If you use both, then the message should display correctly in the widest
  # variety of email clients.
  class Body
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The content of the message, in text format. Use this for text-based
    # email clients, or clients on high-latency networks (such as mobile
    # devices).
    member text : AWS::SES::Content, "Text",
      query: {key: "Text", kind: :nested}

    # The content of the message, in HTML format. Use this for email clients
    # that can process HTML. You can include clickable links, formatted
    # text, and much more in an HTML message.
    member html : AWS::SES::Content, "Html",
      query: {key: "Html", kind: :nested}

    define_shape_methods
  end

  # When included in a receipt rule, this action rejects the received email
  # by returning a bounce response to the sender and, optionally, publishes
  # a notification to Amazon Simple Notification Service (Amazon SNS).
  #
  # For information about sending a bounce message in response to a received
  # email, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-action-bounce.html).
  class BounceAction
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The SMTP reply code, as defined by [RFC
    # 5321](https://tools.ietf.org/html/rfc5321).
    member smtp_reply_code : ::String, "SmtpReplyCode", required: true,
      query: {key: "SmtpReplyCode", kind: :scalar},
      xml_read: {name: "SmtpReplyCode", kind: :read_text}

    # **Required.**
    # Human-readable text to include in the bounce message.
    member message : ::String, "Message", required: true,
      query: {key: "Message", kind: :scalar},
      xml_read: {name: "Message", kind: :read_text}

    # **Required.**
    # The email address of the sender of the bounced email. This is the
    # address from which the bounce message is sent.
    member sender : ::String, "Sender", required: true,
      query: {key: "Sender", kind: :scalar},
      xml_read: {name: "Sender", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Amazon SNS topic to notify when
    # the bounce action is taken. You can find the ARN of a topic by using
    # the
    # [ListTopics](https://docs.aws.amazon.com/sns/latest/api/API_ListTopics.html)
    # operation in Amazon SNS.
    #
    # For more information about Amazon SNS topics, see the [Amazon SNS
    # Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html).
    member topic_arn : ::String, "TopicArn",
      query: {key: "TopicArn", kind: :scalar},
      xml_read: {name: "TopicArn", kind: :read_text}

    # The SMTP enhanced status code, as defined by [RFC
    # 3463](https://tools.ietf.org/html/rfc3463).
    member status_code : ::String, "StatusCode",
      query: {key: "StatusCode", kind: :scalar},
      xml_read: {name: "StatusCode", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::BounceType, BounceType,
    {DoesNotExist, "DoesNotExist", ""},
    {MessageTooLarge, "MessageTooLarge", ""},
    {ExceededQuota, "ExceededQuota", ""},
    {ContentRejected, "ContentRejected", ""},
    {Undefined, "Undefined", ""},
    {TemporaryFailure, "TemporaryFailure", ""},
  )

  # Recipient-related information to include in the Delivery Status
  # Notification (DSN) when an email that Amazon SES receives on your behalf
  # bounces.
  #
  # For information about receiving email through Amazon SES, see the
  # [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email.html).
  class BouncedRecipientInfo
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The email address of the recipient of the bounced email.
    member recipient : ::String, "Recipient", required: true,
      query: {key: "Recipient", kind: :scalar}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to receive email for the recipient of the
    # bounced email. For more information about sending authorization, see
    # the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    member recipient_arn : ::String, "RecipientArn",
      query: {key: "RecipientArn", kind: :scalar}

    # The reason for the bounce. You must provide either this parameter or
    # `RecipientDsnFields`.
    member bounce_type : (AWS::SES::BounceType | ::String), "BounceType",
      query: {key: "BounceType", kind: :scalar}

    # Recipient-related DSN fields, most of which would normally be filled
    # in automatically when provided with a `BounceType`. You must provide
    # either this parameter or `BounceType`.
    member recipient_dsn_fields : AWS::SES::RecipientDsnFields, "RecipientDsnFields",
      query: {key: "RecipientDsnFields", kind: :nested}

    define_shape_methods
  end

  # An array that contains one or more Destinations, as well as the tags and
  # replacement data associated with each of those Destinations.
  class BulkEmailDestination
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member destination : AWS::SES::Destination, "Destination", required: true,
      query: {key: "Destination", kind: :nested}

    # A list of tags, in the form of name/value pairs, to apply to an email
    # that you send using `SendBulkTemplatedEmail`. Tags correspond to
    # characteristics of the email that you define, so that you can publish
    # email sending events.
    member replacement_tags : ::Array(AWS::SES::MessageTag), "ReplacementTags",
      query: {key: "ReplacementTags", kind: :list}

    # A list of replacement values to apply to the template. This parameter
    # is a JSON object, typically consisting of key-value pairs in which the
    # keys correspond to replacement tags in the email template.
    member replacement_template_data : ::String, "ReplacementTemplateData",
      query: {key: "ReplacementTemplateData", kind: :scalar}

    define_shape_methods
  end

  # An object that contains the response from the `SendBulkTemplatedEmail`
  # operation.
  class BulkEmailDestinationStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status of a message sent using the `SendBulkTemplatedEmail`
    # operation.
    #
    # Possible values for this parameter include:
    #
    # - `Success`: Amazon SES accepted the message, and attempts to deliver
    #   it to the recipients.
    # - `MessageRejected`: The message was rejected because it contained a
    #   virus.
    # - `MailFromDomainNotVerified`: The sender's email address or domain
    #   was not verified.
    # - `ConfigurationSetDoesNotExist`: The configuration set you specified
    #   does not exist.
    # - `TemplateDoesNotExist`: The template you specified does not exist.
    # - `AccountSuspended`: Your account has been shut down because of
    #   issues related to your email sending practices.
    # - `AccountThrottled`: The number of emails you can send has been
    #   reduced because your account has exceeded its allocated sending
    #   limit.
    # - `AccountDailyQuotaExceeded`: You have reached or exceeded the
    #   maximum number of emails you can send from your account in a 24-hour
    #   period.
    # - `InvalidSendingPoolName`: The configuration set you specified refers
    #   to an IP pool that does not exist.
    # - `AccountSendingPaused`: Email sending for the Amazon SES account was
    #   disabled using the UpdateAccountSendingEnabled operation.
    # - `ConfigurationSetSendingPaused`: Email sending for this
    #   configuration set was disabled using the
    #   UpdateConfigurationSetSendingEnabled operation.
    # - `InvalidParameterValue`: One or more of the parameters you specified
    #   when calling this operation was invalid. See the error message for
    #   additional information.
    # - `TransientFailure`: Amazon SES was unable to process your request
    #   because of a temporary issue.
    # - `Failed`: Amazon SES was unable to process your request. See the
    #   error message for additional information.
    member status : (AWS::SES::BulkEmailStatus | ::String), "Status",
      xml_read: {name: "Status", kind: :enum}

    # A description of an error that prevented a message being sent using
    # the `SendBulkTemplatedEmail` operation.
    member error : ::String, "Error",
      xml_read: {name: "Error", kind: :read_text}

    # The unique message identifier returned from the
    # `SendBulkTemplatedEmail` operation.
    member message_id : ::String, "MessageId",
      xml_read: {name: "MessageId", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::BulkEmailStatus, BulkEmailStatus,
    {Success, "Success", ""},
    {MessageRejected, "MessageRejected", ""},
    {MailFromDomainNotVerified, "MailFromDomainNotVerified", ""},
    {ConfigurationSetDoesNotExist, "ConfigurationSetDoesNotExist", ""},
    {TemplateDoesNotExist, "TemplateDoesNotExist", ""},
    {AccountSuspended, "AccountSuspended", ""},
    {AccountThrottled, "AccountThrottled", ""},
    {AccountDailyQuotaExceeded, "AccountDailyQuotaExceeded", ""},
    {InvalidSendingPoolName, "InvalidSendingPoolName", ""},
    {AccountSendingPaused, "AccountSendingPaused", ""},
    {ConfigurationSetSendingPaused, "ConfigurationSetSendingPaused", ""},
    {InvalidParameterValue, "InvalidParameterValue", ""},
    {TransientFailure, "TransientFailure", ""},
    {Failed, "Failed", ""},
  )

  class CannotDeleteExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that a resource could not be deleted because no resource
    # with the specified name exists.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the delete operation could not be completed.
  class CannotDeleteException < ServiceError
    query_error CannotDeleteExceptionPayload
  end

  # Represents a request to create a receipt rule set by cloning an existing
  # one. You use receipt rule sets to receive email with Amazon SES. For
  # more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class CloneReceiptRuleSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the rule set to create. The name must meet the following
    # requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), underscores
    #   (_), or dashes (-).
    # - Start and end with a letter or number.
    # - Contain 64 characters or fewer.
    member rule_set_name : ::String, "RuleSetName", required: true,
      query: {key: "RuleSetName", kind: :scalar}

    # **Required.**
    # The name of the rule set to clone.
    member original_rule_set_name : ::String, "OriginalRuleSetName", required: true,
      query: {key: "OriginalRuleSetName", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class CloneReceiptRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains information associated with an Amazon CloudWatch event
  # destination to which email sending events are published.
  #
  # Event destinations, such as Amazon CloudWatch, are associated with
  # configuration sets, which enable you to publish email sending events.
  # For information about using configuration sets, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class CloudWatchDestination
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of dimensions upon which to categorize your emails when you
    # publish email sending events to Amazon CloudWatch.
    member dimension_configurations : ::Array(AWS::SES::CloudWatchDimensionConfiguration), "DimensionConfigurations", required: true,
      query: {key: "DimensionConfigurations", kind: :list},
      xml_read: {name: "DimensionConfigurations", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Contains the dimension configuration to use when you publish email
  # sending events to Amazon CloudWatch.
  #
  # For information about publishing email sending events to Amazon
  # CloudWatch, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class CloudWatchDimensionConfiguration
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of an Amazon CloudWatch dimension associated with an email
    # sending metric. The name must meet the following requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), underscores
    #   (_), dashes (-), or colons (:).
    # - Contain 256 characters or fewer.
    member dimension_name : ::String, "DimensionName", required: true,
      query: {key: "DimensionName", kind: :scalar},
      xml_read: {name: "DimensionName", kind: :read_text}

    # **Required.**
    # The place where Amazon SES finds the value of a dimension to publish
    # to Amazon CloudWatch. To use the message tags that you specify using
    # an `X-SES-MESSAGE-TAGS` header or a parameter to the
    # `SendEmail`/`SendRawEmail` API, specify `messageTag`. To use your own
    # email headers, specify `emailHeader`. To put a custom tag on any link
    # included in your email, specify `linkTag`.
    member dimension_value_source : (AWS::SES::DimensionValueSource | ::String), "DimensionValueSource", required: true,
      query: {key: "DimensionValueSource", kind: :scalar},
      xml_read: {name: "DimensionValueSource", kind: :enum}

    # **Required.**
    # The default value of the dimension that is published to Amazon
    # CloudWatch if you do not provide the value of the dimension when you
    # send an email. The default value must meet the following requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), underscores
    #   (_), dashes (-), at signs (@), or periods (.).
    # - Contain 256 characters or fewer.
    member default_dimension_value : ::String, "DefaultDimensionValue", required: true,
      query: {key: "DefaultDimensionValue", kind: :scalar},
      xml_read: {name: "DefaultDimensionValue", kind: :read_text}

    define_shape_methods
  end

  # The name of the configuration set.
  #
  # Configuration sets let you create groups of rules that you can apply to
  # the emails you send using Amazon SES. For more information about using
  # configuration sets, see [Using Amazon SES Configuration
  # Sets](https://docs.aws.amazon.com/ses/latest/dg/using-configuration-sets.html)
  # in the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/).
  class ConfigurationSet
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the configuration set. The name must meet the following
    # requirements:
    #
    # - Contain only letters (a-z, A-Z), numbers (0-9), underscores (_), or
    #   dashes (-).
    # - Contain 64 characters or fewer.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar},
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  class ConfigurationSetAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the configuration set does not exist.
    member configuration_set_name : ::String, "ConfigurationSetName",
      xml_read: {name: "ConfigurationSetName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the configuration set could not be created because of a
  # naming conflict.
  class ConfigurationSetAlreadyExistsException < ServiceError
    query_error ConfigurationSetAlreadyExistsExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::ConfigurationSetAttribute, ConfigurationSetAttribute,
    {EventDestinations, "eventDestinations", ""},
    {TrackingOptions, "trackingOptions", ""},
    {DeliveryOptions, "deliveryOptions", ""},
    {ReputationOptions, "reputationOptions", ""},
  )

  class ConfigurationSetDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the configuration set does not exist.
    member configuration_set_name : ::String, "ConfigurationSetName",
      xml_read: {name: "ConfigurationSetName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the configuration set does not exist.
  class ConfigurationSetDoesNotExistException < ServiceError
    query_error ConfigurationSetDoesNotExistExceptionPayload
  end

  class ConfigurationSetSendingPausedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the configuration set for which email sending is disabled.
    member configuration_set_name : ::String, "ConfigurationSetName",
      xml_read: {name: "ConfigurationSetName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that email sending is disabled for the configuration set.
  #
  # You can enable or disable email sending for a configuration set using
  # UpdateConfigurationSetSendingEnabled.
  class ConfigurationSetSendingPausedException < ServiceError
    query_error ConfigurationSetSendingPausedExceptionPayload
  end

  # When included in a receipt rule, this action parses the received message
  # and starts an email contact in Amazon Connect on your behalf.
  #
  # **Note:**
  #
  # When you receive emails, the maximum email size (including headers) is
  # 40 MB. Additionally, emails may only have up to 10 attachments. Emails
  # larger than 40 MB or with more than 10 attachments will be bounced.
  #
  # We recommend that you configure this action via Amazon Connect.
  class ConnectAction
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) for the Amazon Connect instance that
    # Amazon SES integrates with for starting email contacts.
    #
    # For more information about Amazon Connect instances, see the [Amazon
    # Connect Administrator
    # Guide](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-instances.html)
    member instance_arn : ::String, "InstanceARN", required: true,
      query: {key: "InstanceARN", kind: :scalar},
      xml_read: {name: "InstanceARN", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to be used by Amazon
    # Simple Email Service while starting email contacts to the Amazon
    # Connect instance. This role should have permission to invoke
    # `connect:StartEmailContact` for the given Amazon Connect instance.
    member iam_role_arn : ::String, "IAMRoleARN", required: true,
      query: {key: "IAMRoleARN", kind: :scalar},
      xml_read: {name: "IAMRoleARN", kind: :read_text}

    define_shape_methods
  end

  # Represents textual data, plus an optional character set specification.
  #
  # By default, the text must be 7-bit ASCII, due to the constraints of the
  # SMTP protocol. If the text must contain any other characters, then you
  # must also specify a character set. Examples include UTF-8, ISO-8859-1,
  # and Shift_JIS.
  class Content
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The textual data of the content.
    member data : ::String, "Data", required: true,
      query: {key: "Data", kind: :scalar}

    # The character set of the content.
    member charset : ::String, "Charset",
      query: {key: "Charset", kind: :scalar}

    define_shape_methods
  end

  # Represents a request to create a configuration set event destination. A
  # configuration set event destination, which can be either Amazon
  # CloudWatch or Amazon Kinesis Firehose, describes an Amazon Web Services
  # service in which Amazon SES publishes the email sending events
  # associated with a configuration set. For information about using
  # configuration sets, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class CreateConfigurationSetEventDestinationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set that the event destination should be
    # associated with.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    # **Required.**
    # An object that describes the Amazon Web Services service that email
    # sending event where information is published.
    member event_destination : AWS::SES::EventDestination, "EventDestination", required: true,
      query: {key: "EventDestination", kind: :nested}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class CreateConfigurationSetEventDestinationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to create a configuration set. Configuration sets
  # enable you to publish email sending events. For information about using
  # configuration sets, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class CreateConfigurationSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A data structure that contains the name of the configuration set.
    member configuration_set : AWS::SES::ConfigurationSet, "ConfigurationSet", required: true,
      query: {key: "ConfigurationSet", kind: :nested}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class CreateConfigurationSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to create an open and click tracking option object
  # in a configuration set.
  class CreateConfigurationSetTrackingOptionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set that the tracking options should be
    # associated with.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    # **Required.**
    member tracking_options : AWS::SES::TrackingOptions, "TrackingOptions", required: true,
      query: {key: "TrackingOptions", kind: :nested}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class CreateConfigurationSetTrackingOptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to create a custom verification email template.
  class CreateCustomVerificationEmailTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the custom verification email template.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    # **Required.**
    # The email address that the custom verification email is sent from.
    member from_email_address : ::String, "FromEmailAddress", required: true,
      query: {key: "FromEmailAddress", kind: :scalar}

    # **Required.**
    # The subject line of the custom verification email.
    member template_subject : ::String, "TemplateSubject", required: true,
      query: {key: "TemplateSubject", kind: :scalar}

    # **Required.**
    # The content of the custom verification email. The total size of the
    # email must be less than 10 MB. The message body may contain HTML, with
    # some limitations. For more information, see [Custom Verification Email
    # Frequently Asked
    # Questions](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom)
    # in the *Amazon SES Developer Guide*.
    member template_content : ::String, "TemplateContent", required: true,
      query: {key: "TemplateContent", kind: :scalar}

    # **Required.**
    # The URL that the recipient of the verification email is sent to if his
    # or her address is successfully verified.
    member success_redirection_url : ::String, "SuccessRedirectionURL", required: true,
      query: {key: "SuccessRedirectionURL", kind: :scalar}

    # **Required.**
    # The URL that the recipient of the verification email is sent to if his
    # or her address is not successfully verified.
    member failure_redirection_url : ::String, "FailureRedirectionURL", required: true,
      query: {key: "FailureRedirectionURL", kind: :scalar}

    define_shape_methods
  end

  # Represents a request to create a new IP address filter. You use IP
  # address filters when you receive email with Amazon SES. For more
  # information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class CreateReceiptFilterRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A data structure that describes the IP address filter to create, which
    # consists of a name, an IP address range, and whether to allow or block
    # mail from it.
    member filter : AWS::SES::ReceiptFilter, "Filter", required: true,
      query: {key: "Filter", kind: :nested}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class CreateReceiptFilterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to create a receipt rule. You use receipt rules to
  # receive email with Amazon SES. For more information, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class CreateReceiptRuleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the rule set where the receipt rule is added.
    member rule_set_name : ::String, "RuleSetName", required: true,
      query: {key: "RuleSetName", kind: :scalar}

    # The name of an existing rule after which the new rule is placed. If
    # this parameter is null, the new rule is inserted at the beginning of
    # the rule list.
    member after : ::String, "After",
      query: {key: "After", kind: :scalar}

    # **Required.**
    # A data structure that contains the specified rule's name, actions,
    # recipients, domains, enabled status, scan status, and TLS policy.
    member rule : AWS::SES::ReceiptRule, "Rule", required: true,
      query: {key: "Rule", kind: :nested}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class CreateReceiptRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to create an empty receipt rule set. You use
  # receipt rule sets to receive email with Amazon SES. For more
  # information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class CreateReceiptRuleSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the rule set to create. The name must meet the following
    # requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), underscores
    #   (_), or dashes (-).
    # - Start and end with a letter or number.
    # - Contain 64 characters or fewer.
    member rule_set_name : ::String, "RuleSetName", required: true,
      query: {key: "RuleSetName", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class CreateReceiptRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to create an email template. For more information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-personalized-email-api.html).
  class CreateTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The content of the email, composed of a subject line and either an
    # HTML part or a text-only part.
    member template : AWS::SES::Template, "Template", required: true,
      query: {key: "Template", kind: :nested}

    define_shape_methods
  end

  class CreateTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::CustomMailFromStatus, CustomMailFromStatus,
    {Pending, "Pending", ""},
    {Success, "Success", ""},
    {Failed, "Failed", ""},
    {TemporaryFailure, "TemporaryFailure", ""},
  )

  # Indicates that custom verification email template provided content is
  # invalid.
  class CustomVerificationEmailInvalidContentException < ServiceError
    query_error
  end

  # Contains information about a custom verification email template.
  class CustomVerificationEmailTemplate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the custom verification email template.
    member template_name : ::String, "TemplateName",
      xml_read: {name: "TemplateName", kind: :read_text}

    # The email address that the custom verification email is sent from.
    member from_email_address : ::String, "FromEmailAddress",
      xml_read: {name: "FromEmailAddress", kind: :read_text}

    # The subject line of the custom verification email.
    member template_subject : ::String, "TemplateSubject",
      xml_read: {name: "TemplateSubject", kind: :read_text}

    # The URL that the recipient of the verification email is sent to if his
    # or her address is successfully verified.
    member success_redirection_url : ::String, "SuccessRedirectionURL",
      xml_read: {name: "SuccessRedirectionURL", kind: :read_text}

    # The URL that the recipient of the verification email is sent to if his
    # or her address is not successfully verified.
    member failure_redirection_url : ::String, "FailureRedirectionURL",
      xml_read: {name: "FailureRedirectionURL", kind: :read_text}

    define_shape_methods
  end

  class CustomVerificationEmailTemplateAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the provided custom verification email template with
    # the specified template name already exists.
    member custom_verification_email_template_name : ::String, "CustomVerificationEmailTemplateName",
      xml_read: {name: "CustomVerificationEmailTemplateName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that a custom verification email template with the name you
  # specified already exists.
  class CustomVerificationEmailTemplateAlreadyExistsException < ServiceError
    query_error CustomVerificationEmailTemplateAlreadyExistsExceptionPayload
  end

  class CustomVerificationEmailTemplateDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the provided custom verification email template does
    # not exist.
    member custom_verification_email_template_name : ::String, "CustomVerificationEmailTemplateName",
      xml_read: {name: "CustomVerificationEmailTemplateName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that a custom verification email template with the name you
  # specified does not exist.
  class CustomVerificationEmailTemplateDoesNotExistException < ServiceError
    query_error CustomVerificationEmailTemplateDoesNotExistExceptionPayload
  end

  # Represents a request to delete a configuration set event destination.
  # Configuration set event destinations are associated with configuration
  # sets, which enable you to publish email sending events. For information
  # about using configuration sets, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class DeleteConfigurationSetEventDestinationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set from which to delete the event
    # destination.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    # **Required.**
    # The name of the event destination to delete.
    member event_destination_name : ::String, "EventDestinationName", required: true,
      query: {key: "EventDestinationName", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class DeleteConfigurationSetEventDestinationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to delete a configuration set. Configuration sets
  # enable you to publish email sending events. For information about using
  # configuration sets, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class DeleteConfigurationSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set to delete.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class DeleteConfigurationSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to delete open and click tracking options in a
  # configuration set.
  class DeleteConfigurationSetTrackingOptionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class DeleteConfigurationSetTrackingOptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to delete an existing custom verification email
  # template.
  class DeleteCustomVerificationEmailTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the custom verification email template to delete.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    define_shape_methods
  end

  # Represents a request to delete a sending authorization policy for an
  # identity. Sending authorization is an Amazon SES feature that enables
  # you to authorize other senders to use your identities. For information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
  class DeleteIdentityPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identity that is associated with the policy to delete. You can
    # specify the identity by using its name or by using its Amazon Resource
    # Name (ARN). Examples: `user@example.com`, `example.com`,
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`.
    #
    # To successfully call this operation, you must own the identity.
    member identity : ::String, "Identity", required: true,
      query: {key: "Identity", kind: :scalar}

    # **Required.**
    # The name of the policy to be deleted.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class DeleteIdentityPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to delete one of your Amazon SES identities (an
  # email address or domain).
  class DeleteIdentityRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identity to be removed from the list of identities for the Amazon
    # Web Services account.
    member identity : ::String, "Identity", required: true,
      query: {key: "Identity", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class DeleteIdentityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to delete an IP address filter. You use IP address
  # filters when you receive email with Amazon SES. For more information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class DeleteReceiptFilterRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the IP address filter to delete.
    member filter_name : ::String, "FilterName", required: true,
      query: {key: "FilterName", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class DeleteReceiptFilterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to delete a receipt rule. You use receipt rules to
  # receive email with Amazon SES. For more information, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class DeleteReceiptRuleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the receipt rule set that contains the receipt rule to
    # delete.
    member rule_set_name : ::String, "RuleSetName", required: true,
      query: {key: "RuleSetName", kind: :scalar}

    # **Required.**
    # The name of the receipt rule to delete.
    member rule_name : ::String, "RuleName", required: true,
      query: {key: "RuleName", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class DeleteReceiptRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to delete a receipt rule set and all of the receipt
  # rules it contains. You use receipt rule sets to receive email with
  # Amazon SES. For more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class DeleteReceiptRuleSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the receipt rule set to delete.
    member rule_set_name : ::String, "RuleSetName", required: true,
      query: {key: "RuleSetName", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class DeleteReceiptRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to delete an email template. For more information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-personalized-email-api.html).
  class DeleteTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the template to be deleted.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    define_shape_methods
  end

  class DeleteTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to delete an email address from the list of email
  # addresses you have attempted to verify under your Amazon Web Services
  # account.
  class DeleteVerifiedEmailAddressRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # An email address to be removed from the list of verified addresses.
    member email_address : ::String, "EmailAddress", required: true,
      query: {key: "EmailAddress", kind: :scalar}

    define_shape_methods
  end

  # Specifies whether messages that use the configuration set are required
  # to use Transport Layer Security (TLS).
  class DeliveryOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Specifies whether messages that use the configuration set are required
    # to use Transport Layer Security (TLS). If the value is `Require`,
    # messages are only delivered if a TLS connection can be established. If
    # the value is `Optional`, messages can be delivered in plain text if a
    # TLS connection can't be established.
    member tls_policy : (AWS::SES::TlsPolicy | ::String), "TlsPolicy",
      query: {key: "TlsPolicy", kind: :scalar},
      xml_read: {name: "TlsPolicy", kind: :enum}

    define_shape_methods
  end

  # Represents a request to return the metadata and receipt rules for the
  # receipt rule set that is currently active. You use receipt rule sets to
  # receive email with Amazon SES. For more information, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class DescribeActiveReceiptRuleSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  # Represents the metadata and receipt rules for the receipt rule set that
  # is currently active.
  class DescribeActiveReceiptRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The metadata for the currently active receipt rule set. The metadata
    # consists of the rule set name and a timestamp of when the rule set was
    # created.
    member metadata : AWS::SES::ReceiptRuleSetMetadata, "Metadata",
      xml_read: {name: "Metadata", kind: :struct}

    # The receipt rules that belong to the active rule set.
    member rules : ::Array(AWS::SES::ReceiptRule), "Rules",
      xml_read: {name: "Rules", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents a request to return the details of a configuration set.
  # Configuration sets enable you to publish email sending events. For
  # information about using configuration sets, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class DescribeConfigurationSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set to describe.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    # A list of configuration set attributes to return.
    member configuration_set_attribute_names : ::Array((AWS::SES::ConfigurationSetAttribute | ::String)), "ConfigurationSetAttributeNames",
      query: {key: "ConfigurationSetAttributeNames", kind: :list}

    define_shape_methods
  end

  # Represents the details of a configuration set. Configuration sets enable
  # you to publish email sending events. For information about using
  # configuration sets, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class DescribeConfigurationSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The configuration set object associated with the specified
    # configuration set.
    member configuration_set : AWS::SES::ConfigurationSet, "ConfigurationSet",
      xml_read: {name: "ConfigurationSet", kind: :struct}

    # A list of event destinations associated with the configuration set.
    member event_destinations : ::Array(AWS::SES::EventDestination), "EventDestinations",
      xml_read: {name: "EventDestinations", kind: :list, elem: :struct}

    # The name of the custom open and click tracking domain associated with
    # the configuration set.
    member tracking_options : AWS::SES::TrackingOptions, "TrackingOptions",
      xml_read: {name: "TrackingOptions", kind: :struct}

    member delivery_options : AWS::SES::DeliveryOptions, "DeliveryOptions",
      xml_read: {name: "DeliveryOptions", kind: :struct}

    # An object that represents the reputation settings for the
    # configuration set.
    member reputation_options : AWS::SES::ReputationOptions, "ReputationOptions",
      xml_read: {name: "ReputationOptions", kind: :struct}

    define_shape_methods
  end

  # Represents a request to return the details of a receipt rule. You use
  # receipt rules to receive email with Amazon SES. For more information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class DescribeReceiptRuleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the receipt rule set that the receipt rule belongs to.
    member rule_set_name : ::String, "RuleSetName", required: true,
      query: {key: "RuleSetName", kind: :scalar}

    # **Required.**
    # The name of the receipt rule.
    member rule_name : ::String, "RuleName", required: true,
      query: {key: "RuleName", kind: :scalar}

    define_shape_methods
  end

  # Represents the details of a receipt rule.
  class DescribeReceiptRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A data structure that contains the specified receipt rule's name,
    # actions, recipients, domains, enabled status, scan status, and
    # Transport Layer Security (TLS) policy.
    member rule : AWS::SES::ReceiptRule, "Rule",
      xml_read: {name: "Rule", kind: :struct}

    define_shape_methods
  end

  # Represents a request to return the details of a receipt rule set. You
  # use receipt rule sets to receive email with Amazon SES. For more
  # information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class DescribeReceiptRuleSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the receipt rule set to describe.
    member rule_set_name : ::String, "RuleSetName", required: true,
      query: {key: "RuleSetName", kind: :scalar}

    define_shape_methods
  end

  # Represents the details of the specified receipt rule set.
  class DescribeReceiptRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The metadata for the receipt rule set, which consists of the rule set
    # name and the timestamp of when the rule set was created.
    member metadata : AWS::SES::ReceiptRuleSetMetadata, "Metadata",
      xml_read: {name: "Metadata", kind: :struct}

    # A list of the receipt rules that belong to the specified receipt rule
    # set.
    member rules : ::Array(AWS::SES::ReceiptRule), "Rules",
      xml_read: {name: "Rules", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents the destination of the message, consisting of To:, CC:, and
  # BCC: fields.
  #
  # **Note:**
  #
  # Amazon SES does not support the SMTPUTF8 extension, as described in
  # [RFC6531](https://tools.ietf.org/html/rfc6531). For this reason, the
  # email address string must be 7-bit ASCII. If you want to send to or from
  # email addresses that contain Unicode characters in the domain part of an
  # address, you must encode the domain using Punycode. Punycode is not
  # permitted in the local part of the email address (the part before the @
  # sign) nor in the "friendly from" name. If you want to use Unicode
  # characters in the "friendly from" name, you must encode the "friendly
  # from" name using MIME encoded-word syntax, as described in [Sending raw
  # email using the Amazon SES
  # API](https://docs.aws.amazon.com/ses/latest/dg/send-email-raw.html). For
  # more information about Punycode, see [RFC
  # 3492](http://tools.ietf.org/html/rfc3492).
  class Destination
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The recipients to place on the To: line of the message.
    member to_addresses : ::Array(::String), "ToAddresses",
      query: {key: "ToAddresses", kind: :list}

    # The recipients to place on the CC: line of the message.
    member cc_addresses : ::Array(::String), "CcAddresses",
      query: {key: "CcAddresses", kind: :list}

    # The recipients to place on the BCC: line of the message.
    member bcc_addresses : ::Array(::String), "BccAddresses",
      query: {key: "BccAddresses", kind: :list}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::DimensionValueSource, DimensionValueSource,
    {MessageTag, "messageTag", ""},
    {EmailHeader, "emailHeader", ""},
    {LinkTag, "linkTag", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SES::DsnAction, DsnAction,
    {Failed, "failed", ""},
    {Delayed, "delayed", ""},
    {Delivered, "delivered", ""},
    {Relayed, "relayed", ""},
    {Expanded, "expanded", ""},
  )

  # Contains information about an event destination.
  #
  # **Note:**
  #
  # When you create or update an event destination, you must provide one,
  # and only one, destination. The destination can be Amazon CloudWatch,
  # Amazon Kinesis Firehose or Amazon Simple Notification Service (Amazon
  # SNS).
  #
  # Event destinations are associated with configuration sets, which enable
  # you to publish email sending events to Amazon CloudWatch, Amazon Kinesis
  # Firehose, or Amazon Simple Notification Service (Amazon SNS). For
  # information about using configuration sets, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class EventDestination
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the event destination. The name must meet the following
    # requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), underscores
    #   (_), or dashes (-).
    # - Contain 64 characters or fewer.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar},
      xml_read: {name: "Name", kind: :read_text}

    # **Required.**
    # The type of email sending events to publish to the event destination.
    #
    # - `send` - The call was successful and Amazon SES is attempting to
    #   deliver the email.
    # - `reject` - Amazon SES determined that the email contained a virus
    #   and rejected it.
    # - `bounce` - The recipient's mail server permanently rejected the
    #   email. This corresponds to a hard bounce.
    # - `complaint` - The recipient marked the email as spam.
    # - `delivery` - Amazon SES successfully delivered the email to the
    #   recipient's mail server.
    # - `open` - The recipient received the email and opened it in their
    #   email client.
    # - `click` - The recipient clicked one or more links in the email.
    # - `renderingFailure` - Amazon SES did not send the email because of a
    #   template rendering issue.
    member matching_event_types : ::Array((AWS::SES::EventType | ::String)), "MatchingEventTypes", required: true,
      query: {key: "MatchingEventTypes", kind: :list},
      xml_read: {name: "MatchingEventTypes", kind: :list, elem: :enum}

    # Sets whether Amazon SES publishes events to this destination when you
    # send an email with the associated configuration set. Set to `true` to
    # enable publishing to this destination; set to `false` to prevent
    # publishing to this destination. The default value is `false`.
    member enabled : ::Bool, "Enabled", default: false,
      query: {key: "Enabled", kind: :scalar},
      xml_read: {name: "Enabled", kind: :read_bool}

    # An object that contains the delivery stream ARN and the IAM role ARN
    # associated with an Amazon Kinesis Firehose event destination.
    member kinesis_firehose_destination : AWS::SES::KinesisFirehoseDestination, "KinesisFirehoseDestination",
      query: {key: "KinesisFirehoseDestination", kind: :nested},
      xml_read: {name: "KinesisFirehoseDestination", kind: :struct}

    # An object that contains the names, default values, and sources of the
    # dimensions associated with an Amazon CloudWatch event destination.
    member cloud_watch_destination : AWS::SES::CloudWatchDestination, "CloudWatchDestination",
      query: {key: "CloudWatchDestination", kind: :nested},
      xml_read: {name: "CloudWatchDestination", kind: :struct}

    # An object that contains the topic ARN associated with an Amazon Simple
    # Notification Service (Amazon SNS) event destination.
    member sns_destination : AWS::SES::SNSDestination, "SNSDestination",
      query: {key: "SNSDestination", kind: :nested},
      xml_read: {name: "SNSDestination", kind: :struct}

    define_shape_methods
  end

  class EventDestinationAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the configuration set does not exist.
    member configuration_set_name : ::String, "ConfigurationSetName",
      xml_read: {name: "ConfigurationSetName", kind: :read_text}

    # Indicates that the event destination does not exist.
    member event_destination_name : ::String, "EventDestinationName",
      xml_read: {name: "EventDestinationName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the event destination could not be created because of a
  # naming conflict.
  class EventDestinationAlreadyExistsException < ServiceError
    query_error EventDestinationAlreadyExistsExceptionPayload
  end

  class EventDestinationDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the configuration set does not exist.
    member configuration_set_name : ::String, "ConfigurationSetName",
      xml_read: {name: "ConfigurationSetName", kind: :read_text}

    # Indicates that the event destination does not exist.
    member event_destination_name : ::String, "EventDestinationName",
      xml_read: {name: "EventDestinationName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the event destination does not exist.
  class EventDestinationDoesNotExistException < ServiceError
    query_error EventDestinationDoesNotExistExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::EventType, EventType,
    {Send, "send", ""},
    {Reject, "reject", ""},
    {Bounce, "bounce", ""},
    {Complaint, "complaint", ""},
    {Delivery, "delivery", ""},
    {Open, "open", ""},
    {Click, "click", ""},
    {RenderingFailure, "renderingFailure", ""},
  )

  # Additional X-headers to include in the Delivery Status Notification
  # (DSN) when an email that Amazon SES receives on your behalf bounces.
  #
  # For information about receiving email through Amazon SES, see the
  # [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email.html).
  class ExtensionField
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the header to add. Must be between 1 and 50 characters,
    # inclusive, and consist of alphanumeric (a-z, A-Z, 0-9) characters and
    # dashes only.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # **Required.**
    # The value of the header to add. Must contain 2048 characters or fewer,
    # and must not contain newline characters ("\r" or "\n").
    member value : ::String, "Value", required: true,
      query: {key: "Value", kind: :scalar}

    define_shape_methods
  end

  class FromEmailAddressNotVerifiedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the from email address associated with the custom
    # verification email template is not verified.
    member from_email_address : ::String, "FromEmailAddress",
      xml_read: {name: "FromEmailAddress", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the sender address specified for a custom verification
  # email is not verified, and is therefore not eligible to send the custom
  # verification email.
  class FromEmailAddressNotVerifiedException < ServiceError
    query_error FromEmailAddressNotVerifiedExceptionPayload
  end

  # Represents a request to return the email sending status for your Amazon
  # SES account in the current Amazon Web Services Region.
  class GetAccountSendingEnabledResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Describes whether email sending is enabled or disabled for your Amazon
    # SES account in the current Amazon Web Services Region.
    member enabled : ::Bool, "Enabled", default: false,
      xml_read: {name: "Enabled", kind: :read_bool}

    define_shape_methods
  end

  # Represents a request to retrieve an existing custom verification email
  # template.
  class GetCustomVerificationEmailTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the custom verification email template to retrieve.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    define_shape_methods
  end

  # The content of the custom verification email template.
  class GetCustomVerificationEmailTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the custom verification email template.
    member template_name : ::String, "TemplateName",
      xml_read: {name: "TemplateName", kind: :read_text}

    # The email address that the custom verification email is sent from.
    member from_email_address : ::String, "FromEmailAddress",
      xml_read: {name: "FromEmailAddress", kind: :read_text}

    # The subject line of the custom verification email.
    member template_subject : ::String, "TemplateSubject",
      xml_read: {name: "TemplateSubject", kind: :read_text}

    # The content of the custom verification email.
    member template_content : ::String, "TemplateContent",
      xml_read: {name: "TemplateContent", kind: :read_text}

    # The URL that the recipient of the verification email is sent to if his
    # or her address is successfully verified.
    member success_redirection_url : ::String, "SuccessRedirectionURL",
      xml_read: {name: "SuccessRedirectionURL", kind: :read_text}

    # The URL that the recipient of the verification email is sent to if his
    # or her address is not successfully verified.
    member failure_redirection_url : ::String, "FailureRedirectionURL",
      xml_read: {name: "FailureRedirectionURL", kind: :read_text}

    define_shape_methods
  end

  # Represents a request for the status of Amazon SES Easy DKIM signing for
  # an identity. For domain identities, this request also returns the DKIM
  # tokens that are required for Easy DKIM signing, and whether Amazon SES
  # successfully verified that these tokens were published. For more
  # information about Easy DKIM, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-email-authentication-dkim-easy.html).
  class GetIdentityDkimAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A list of one or more verified identities - email addresses, domains,
    # or both.
    member identities : ::Array(::String), "Identities", required: true,
      query: {key: "Identities", kind: :list}

    define_shape_methods
  end

  # Represents the status of Amazon SES Easy DKIM signing for an identity.
  # For domain identities, this response also contains the DKIM tokens that
  # are required for Easy DKIM signing, and whether Amazon SES successfully
  # verified that these tokens were published.
  class GetIdentityDkimAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The DKIM attributes for an email address or a domain.
    member dkim_attributes : ::Hash(::String, AWS::SES::IdentityDkimAttributes), "DkimAttributes", required: true,
      xml_read: {name: "DkimAttributes", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { IdentityDkimAttributes.from_xml(reader) })}

    define_shape_methods
  end

  # Represents a request to return the Amazon SES custom MAIL FROM
  # attributes for a list of identities. For information about using a
  # custom MAIL FROM domain, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/mail-from.html).
  class GetIdentityMailFromDomainAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A list of one or more identities.
    member identities : ::Array(::String), "Identities", required: true,
      query: {key: "Identities", kind: :list}

    define_shape_methods
  end

  # Represents the custom MAIL FROM attributes for a list of identities.
  class GetIdentityMailFromDomainAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A map of identities to custom MAIL FROM attributes.
    member mail_from_domain_attributes : ::Hash(::String, AWS::SES::IdentityMailFromDomainAttributes), "MailFromDomainAttributes", required: true,
      xml_read: {name: "MailFromDomainAttributes", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { IdentityMailFromDomainAttributes.from_xml(reader) })}

    define_shape_methods
  end

  # Represents a request to return the notification attributes for a list of
  # identities you verified with Amazon SES. For information about Amazon
  # SES notifications, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity-using-notifications.html).
  class GetIdentityNotificationAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A list of one or more identities. You can specify an identity by using
    # its name or by using its Amazon Resource Name (ARN). Examples:
    # `user@example.com`, `example.com`,
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`.
    member identities : ::Array(::String), "Identities", required: true,
      query: {key: "Identities", kind: :list}

    define_shape_methods
  end

  # Represents the notification attributes for a list of identities.
  class GetIdentityNotificationAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A map of Identity to IdentityNotificationAttributes.
    member notification_attributes : ::Hash(::String, AWS::SES::IdentityNotificationAttributes), "NotificationAttributes", required: true,
      xml_read: {name: "NotificationAttributes", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { IdentityNotificationAttributes.from_xml(reader) })}

    define_shape_methods
  end

  # Represents a request to return the requested sending authorization
  # policies for an identity. Sending authorization is an Amazon SES feature
  # that enables you to authorize other senders to use your identities. For
  # information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
  class GetIdentityPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identity for which the policies are retrieved. You can specify an
    # identity by using its name or by using its Amazon Resource Name (ARN).
    # Examples: `user@example.com`, `example.com`,
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`.
    #
    # To successfully call this operation, you must own the identity.
    member identity : ::String, "Identity", required: true,
      query: {key: "Identity", kind: :scalar}

    # **Required.**
    # A list of the names of policies to be retrieved. You can retrieve a
    # maximum of 20 policies at a time. If you do not know the names of the
    # policies that are attached to the identity, you can use
    # `ListIdentityPolicies`.
    member policy_names : ::Array(::String), "PolicyNames", required: true,
      query: {key: "PolicyNames", kind: :list}

    define_shape_methods
  end

  # Represents the requested sending authorization policies.
  class GetIdentityPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A map of policy names to policies.
    member policies : ::Hash(::String, ::String), "Policies", required: true,
      xml_read: {name: "Policies", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })}

    define_shape_methods
  end

  # Represents a request to return the Amazon SES verification status of a
  # list of identities. For domain identities, this request also returns the
  # verification token. For information about verifying identities with
  # Amazon SES, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html).
  class GetIdentityVerificationAttributesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A list of identities.
    member identities : ::Array(::String), "Identities", required: true,
      query: {key: "Identities", kind: :list}

    define_shape_methods
  end

  # The Amazon SES verification status of a list of identities. For domain
  # identities, this response also contains the verification token.
  class GetIdentityVerificationAttributesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A map of Identities to IdentityVerificationAttributes objects.
    member verification_attributes : ::Hash(::String, AWS::SES::IdentityVerificationAttributes), "VerificationAttributes", required: true,
      xml_read: {name: "VerificationAttributes", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { IdentityVerificationAttributes.from_xml(reader) })}

    define_shape_methods
  end

  # Represents your Amazon SES daily sending quota, maximum send rate, and
  # the number of emails you have sent in the last 24 hours.
  class GetSendQuotaResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The maximum number of emails the user is allowed to send in a 24-hour
    # interval. A value of -1 signifies an unlimited quota.
    member max24_hour_send : ::Float64, "Max24HourSend", default: 0.0,
      xml_read: {name: "Max24HourSend", kind: :read_f64}

    # The maximum number of emails that Amazon SES can accept from the
    # user's account per second.
    #
    # **Note:**
    #
    # The rate at which Amazon SES accepts the user's messages might be less
    # than the maximum send rate.
    member max_send_rate : ::Float64, "MaxSendRate", default: 0.0,
      xml_read: {name: "MaxSendRate", kind: :read_f64}

    # The number of emails sent during the previous 24 hours.
    member sent_last24_hours : ::Float64, "SentLast24Hours", default: 0.0,
      xml_read: {name: "SentLast24Hours", kind: :read_f64}

    define_shape_methods
  end

  # Represents a list of data points. This list contains aggregated data
  # from the previous two weeks of your sending activity with Amazon SES.
  class GetSendStatisticsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of data points, each of which represents 15 minutes of
    # activity.
    member send_data_points : ::Array(AWS::SES::SendDataPoint), "SendDataPoints",
      xml_read: {name: "SendDataPoints", kind: :list, elem: :struct}

    define_shape_methods
  end

  class GetTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the template to retrieve.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    define_shape_methods
  end

  class GetTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member template : AWS::SES::Template, "Template",
      xml_read: {name: "Template", kind: :struct}

    define_shape_methods
  end

  # Represents the DKIM attributes of a verified email address or a domain.
  class IdentityDkimAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Is true if DKIM signing is enabled for email sent from the identity.
    # It's false otherwise. The default value is true.
    member dkim_enabled : ::Bool, "DkimEnabled", default: false, required: true,
      xml_read: {name: "DkimEnabled", kind: :read_bool}

    # **Required.**
    # Describes whether Amazon SES has successfully verified the DKIM DNS
    # records (tokens) published in the domain name's DNS. (This only
    # applies to domain identities, not email address identities.)
    member dkim_verification_status : (AWS::SES::VerificationStatus | ::String), "DkimVerificationStatus", required: true,
      xml_read: {name: "DkimVerificationStatus", kind: :enum}

    # A set of character strings that represent the domain's identity. Using
    # these tokens, you need to create DNS CNAME records that point to DKIM
    # public keys that are hosted by Amazon SES. Amazon Web Services
    # eventually detects that you've updated your DNS records. This
    # detection process might take up to 72 hours. After successful
    # detection, Amazon SES is able to DKIM-sign email originating from that
    # domain. (This only applies to domain identities, not email address
    # identities.)
    #
    # For more information about creating DNS records using DKIM tokens, see
    # the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-email-authentication-dkim-easy.html).
    member dkim_tokens : ::Array(::String), "DkimTokens",
      xml_read: {name: "DkimTokens", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Represents the custom MAIL FROM domain attributes of a verified identity
  # (email address or domain).
  class IdentityMailFromDomainAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The custom MAIL FROM domain that the identity is configured to use.
    member mail_from_domain : ::String, "MailFromDomain", required: true,
      xml_read: {name: "MailFromDomain", kind: :read_text}

    # **Required.**
    # The state that indicates whether Amazon SES has successfully read the
    # MX record required for custom MAIL FROM domain setup. If the state is
    # `Success`, Amazon SES uses the specified custom MAIL FROM domain when
    # the verified identity sends an email. All other states indicate that
    # Amazon SES takes the action described by `BehaviorOnMXFailure`.
    member mail_from_domain_status : (AWS::SES::CustomMailFromStatus | ::String), "MailFromDomainStatus", required: true,
      xml_read: {name: "MailFromDomainStatus", kind: :enum}

    # **Required.**
    # The action that Amazon SES takes if it cannot successfully read the
    # required MX record when you send an email. A value of
    # `UseDefaultValue` indicates that if Amazon SES cannot read the
    # required MX record, it uses amazonses.com (or a subdomain of that) as
    # the MAIL FROM domain. A value of `RejectMessage` indicates that if
    # Amazon SES cannot read the required MX record, Amazon SES returns a
    # `MailFromDomainNotVerified` error and does not send the email.
    #
    # The custom MAIL FROM setup states that result in this behavior are
    # `Pending`, `Failed`, and `TemporaryFailure`.
    member behavior_on_mx_failure : (AWS::SES::BehaviorOnMXFailure | ::String), "BehaviorOnMXFailure", required: true,
      xml_read: {name: "BehaviorOnMXFailure", kind: :enum}

    define_shape_methods
  end

  # Represents the notification attributes of an identity, including whether
  # an identity has Amazon Simple Notification Service (Amazon SNS) topics
  # set for bounce, complaint, and/or delivery notifications, and whether
  # feedback forwarding is enabled for bounce and complaint notifications.
  class IdentityNotificationAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic where Amazon
    # SES publishes bounce notifications.
    member bounce_topic : ::String, "BounceTopic", required: true,
      xml_read: {name: "BounceTopic", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic where Amazon
    # SES publishes complaint notifications.
    member complaint_topic : ::String, "ComplaintTopic", required: true,
      xml_read: {name: "ComplaintTopic", kind: :read_text}

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic where Amazon
    # SES publishes delivery notifications.
    member delivery_topic : ::String, "DeliveryTopic", required: true,
      xml_read: {name: "DeliveryTopic", kind: :read_text}

    # **Required.**
    # Describes whether Amazon SES forwards bounce and complaint
    # notifications as email. `true` indicates that Amazon SES forwards
    # bounce and complaint notifications as email, while `false` indicates
    # that bounce and complaint notifications are published only to the
    # specified bounce and complaint Amazon SNS topics.
    member forwarding_enabled : ::Bool, "ForwardingEnabled", default: false, required: true,
      xml_read: {name: "ForwardingEnabled", kind: :read_bool}

    # Describes whether Amazon SES includes the original email headers in
    # Amazon SNS notifications of type `Bounce`. A value of `true` specifies
    # that Amazon SES includes headers in bounce notifications, and a value
    # of `false` specifies that Amazon SES does not include headers in
    # bounce notifications.
    member headers_in_bounce_notifications_enabled : ::Bool, "HeadersInBounceNotificationsEnabled", default: false,
      xml_read: {name: "HeadersInBounceNotificationsEnabled", kind: :read_bool}

    # Describes whether Amazon SES includes the original email headers in
    # Amazon SNS notifications of type `Complaint`. A value of `true`
    # specifies that Amazon SES includes headers in complaint notifications,
    # and a value of `false` specifies that Amazon SES does not include
    # headers in complaint notifications.
    member headers_in_complaint_notifications_enabled : ::Bool, "HeadersInComplaintNotificationsEnabled", default: false,
      xml_read: {name: "HeadersInComplaintNotificationsEnabled", kind: :read_bool}

    # Describes whether Amazon SES includes the original email headers in
    # Amazon SNS notifications of type `Delivery`. A value of `true`
    # specifies that Amazon SES includes headers in delivery notifications,
    # and a value of `false` specifies that Amazon SES does not include
    # headers in delivery notifications.
    member headers_in_delivery_notifications_enabled : ::Bool, "HeadersInDeliveryNotificationsEnabled", default: false,
      xml_read: {name: "HeadersInDeliveryNotificationsEnabled", kind: :read_bool}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::IdentityType, IdentityType,
    {EmailAddress, "EmailAddress", ""},
    {Domain, "Domain", ""},
  )

  # Represents the verification attributes of a single identity.
  class IdentityVerificationAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The verification status of the identity: "Pending", "Success",
    # "Failed", or "TemporaryFailure".
    member verification_status : (AWS::SES::VerificationStatus | ::String), "VerificationStatus", required: true,
      xml_read: {name: "VerificationStatus", kind: :enum}

    # The verification token for a domain identity. Null for email address
    # identities.
    member verification_token : ::String, "VerificationToken",
      xml_read: {name: "VerificationToken", kind: :read_text}

    define_shape_methods
  end

  class InvalidCloudWatchDestinationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the configuration set does not exist.
    member configuration_set_name : ::String, "ConfigurationSetName",
      xml_read: {name: "ConfigurationSetName", kind: :read_text}

    # Indicates that the event destination does not exist.
    member event_destination_name : ::String, "EventDestinationName",
      xml_read: {name: "EventDestinationName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the Amazon CloudWatch destination is invalid. See the
  # error message for details.
  class InvalidCloudWatchDestinationException < ServiceError
    query_error InvalidCloudWatchDestinationExceptionPayload
  end

  # Indicates that the configuration set is invalid. See the error message
  # for details.
  class InvalidConfigurationSetException < ServiceError
    query_error
  end

  # Indicates that provided delivery option is invalid.
  class InvalidDeliveryOptionsException < ServiceError
    query_error
  end

  class InvalidFirehoseDestinationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the configuration set does not exist.
    member configuration_set_name : ::String, "ConfigurationSetName",
      xml_read: {name: "ConfigurationSetName", kind: :read_text}

    # Indicates that the event destination does not exist.
    member event_destination_name : ::String, "EventDestinationName",
      xml_read: {name: "EventDestinationName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the Amazon Kinesis Firehose destination is invalid. See
  # the error message for details.
  class InvalidFirehoseDestinationException < ServiceError
    query_error InvalidFirehoseDestinationExceptionPayload
  end

  class InvalidLambdaFunctionExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the ARN of the function was not found.
    member function_arn : ::String, "FunctionArn",
      xml_read: {name: "FunctionArn", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the provided Amazon Web Services Lambda function is
  # invalid, or that Amazon SES could not execute the provided function,
  # possibly due to permissions issues. For information about giving
  # permissions, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/receiving-email-permissions.html).
  class InvalidLambdaFunctionException < ServiceError
    query_error InvalidLambdaFunctionExceptionPayload
  end

  # Indicates that the provided policy is invalid. Check the error stack for
  # more information about what caused the error.
  class InvalidPolicyException < ServiceError
    query_error
  end

  class InvalidRenderingParameterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member template_name : ::String, "TemplateName",
      xml_read: {name: "TemplateName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that one or more of the replacement values you provided is
  # invalid. This error may occur when the TemplateData object contains
  # invalid JSON.
  class InvalidRenderingParameterException < ServiceError
    query_error InvalidRenderingParameterExceptionPayload
  end

  class InvalidS3ConfigurationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicated that the S3 Bucket was not found.
    member bucket : ::String, "Bucket",
      xml_read: {name: "Bucket", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the provided Amazon S3 bucket or Amazon Web Services KMS
  # encryption key is invalid, or that Amazon SES could not publish to the
  # bucket, possibly due to permissions issues. For information about giving
  # permissions, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/receiving-email-permissions.html).
  class InvalidS3ConfigurationException < ServiceError
    query_error InvalidS3ConfigurationExceptionPayload
  end

  class InvalidSNSDestinationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the configuration set does not exist.
    member configuration_set_name : ::String, "ConfigurationSetName",
      xml_read: {name: "ConfigurationSetName", kind: :read_text}

    # Indicates that the event destination does not exist.
    member event_destination_name : ::String, "EventDestinationName",
      xml_read: {name: "EventDestinationName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the Amazon Simple Notification Service (Amazon SNS)
  # destination is invalid. See the error message for details.
  class InvalidSNSDestinationException < ServiceError
    query_error InvalidSNSDestinationExceptionPayload
  end

  class InvalidSnsTopicExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the topic does not exist.
    member topic : ::String, "Topic",
      xml_read: {name: "Topic", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the provided Amazon SNS topic is invalid, or that Amazon
  # SES could not publish to the topic, possibly due to permissions issues.
  # For information about giving permissions, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/receiving-email-permissions.html).
  class InvalidSnsTopicException < ServiceError
    query_error InvalidSnsTopicExceptionPayload
  end

  class InvalidTemplateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member template_name : ::String, "TemplateName",
      xml_read: {name: "TemplateName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the template that you specified could not be rendered.
  # This issue may occur when a template refers to a partial that does not
  # exist.
  class InvalidTemplateException < ServiceError
    query_error InvalidTemplateExceptionPayload
  end

  # Indicates that the custom domain to be used for open and click tracking
  # redirects is invalid. This error appears most often in the following
  # situations:
  #
  # - When the tracking domain you specified is not verified in Amazon SES.
  # - When the tracking domain you specified is not a valid domain or
  #   subdomain.
  class InvalidTrackingOptionsException < ServiceError
    query_error
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::InvocationType, InvocationType,
    {Event, "Event", ""},
    {RequestResponse, "RequestResponse", ""},
  )

  # Contains the delivery stream ARN and the IAM role ARN associated with an
  # Amazon Kinesis Firehose event destination.
  #
  # Event destinations, such as Amazon Kinesis Firehose, are associated with
  # configuration sets, which enable you to publish email sending events.
  # For information about using configuration sets, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class KinesisFirehoseDestination
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ARN of the IAM role under which Amazon SES publishes email sending
    # events to the Amazon Kinesis Firehose stream.
    member iam_role_arn : ::String, "IAMRoleARN", required: true,
      query: {key: "IAMRoleARN", kind: :scalar},
      xml_read: {name: "IAMRoleARN", kind: :read_text}

    # **Required.**
    # The ARN of the Amazon Kinesis Firehose stream that email sending
    # events should be published to.
    member delivery_stream_arn : ::String, "DeliveryStreamARN", required: true,
      query: {key: "DeliveryStreamARN", kind: :scalar},
      xml_read: {name: "DeliveryStreamARN", kind: :read_text}

    define_shape_methods
  end

  # When included in a receipt rule, this action calls an Amazon Web
  # Services Lambda function and, optionally, publishes a notification to
  # Amazon Simple Notification Service (Amazon SNS).
  #
  # To enable Amazon SES to call your Amazon Web Services Lambda function or
  # to publish to an Amazon SNS topic of another account, Amazon SES must
  # have permission to access those resources. For information about giving
  # permissions, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-permissions.html).
  #
  # For information about using Amazon Web Services Lambda actions in
  # receipt rules, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-action-lambda.html).
  class LambdaAction
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services Lambda
    # function. An example of an Amazon Web Services Lambda function ARN is
    # `arn:aws:lambda:us-west-2:account-id:function:MyFunction`. For more
    # information about Amazon Web Services Lambda, see the [Amazon Web
    # Services Lambda Developer
    # Guide](https://docs.aws.amazon.com/lambda/latest/dg/welcome.html).
    member function_arn : ::String, "FunctionArn", required: true,
      query: {key: "FunctionArn", kind: :scalar},
      xml_read: {name: "FunctionArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Amazon SNS topic to notify when
    # the Lambda action is executed. You can find the ARN of a topic by
    # using the
    # [ListTopics](https://docs.aws.amazon.com/sns/latest/api/API_ListTopics.html)
    # operation in Amazon SNS.
    #
    # For more information about Amazon SNS topics, see the [Amazon SNS
    # Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html).
    member topic_arn : ::String, "TopicArn",
      query: {key: "TopicArn", kind: :scalar},
      xml_read: {name: "TopicArn", kind: :read_text}

    # The invocation type of the Amazon Web Services Lambda function. An
    # invocation type of `RequestResponse` means that the execution of the
    # function immediately results in a response, and a value of `Event`
    # means that the function is invoked asynchronously. The default value
    # is `Event`. For information about Amazon Web Services Lambda
    # invocation types, see the [Amazon Web Services Lambda Developer
    # Guide](https://docs.aws.amazon.com/lambda/latest/dg/API_Invoke.html).
    #
    # **Important:**
    #
    # There is a 30-second timeout on `RequestResponse` invocations. You
    # should use `Event` invocation in most cases. Use `RequestResponse`
    # only to make a mail flow decision, such as whether to stop the receipt
    # rule or the receipt rule set.
    member invocation_type : (AWS::SES::InvocationType | ::String), "InvocationType",
      query: {key: "InvocationType", kind: :scalar},
      xml_read: {name: "InvocationType", kind: :enum}

    define_shape_methods
  end

  # Indicates that a resource could not be created because of service
  # limits. For a list of Amazon SES limits, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/limits.html).
  class LimitExceededException < ServiceError
    query_error
  end

  # Represents a request to list the configuration sets associated with your
  # Amazon Web Services account. Configuration sets enable you to publish
  # email sending events. For information about using configuration sets,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class ListConfigurationSetsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A token returned from a previous call to `ListConfigurationSets` to
    # indicate the position of the configuration set in the configuration
    # set list.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The number of configuration sets to return.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # A list of configuration sets associated with your Amazon Web Services
  # account. Configuration sets enable you to publish email sending events.
  # For information about using configuration sets, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class ListConfigurationSetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of configuration sets.
    member configuration_sets : ::Array(AWS::SES::ConfigurationSet), "ConfigurationSets",
      xml_read: {name: "ConfigurationSets", kind: :list, elem: :struct}

    # A token indicating that there are additional configuration sets
    # available to be listed. Pass this token to successive calls of
    # `ListConfigurationSets`.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Represents a request to list the existing custom verification email
  # templates for your account.
  #
  # For more information about custom verification email templates, see
  # [Using Custom Verification Email
  # Templates](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom)
  # in the *Amazon SES Developer Guide*.
  class ListCustomVerificationEmailTemplatesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # An array the contains the name and creation time stamp for each
    # template in your Amazon SES account.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of custom verification email templates to return.
    # This value must be at least 1 and less than or equal to 50. If you do
    # not specify a value, or if you specify a value less than 1 or greater
    # than 50, the operation returns up to 50 results.
    member max_results : ::Int32, "MaxResults",
      query: {key: "MaxResults", kind: :scalar}

    define_shape_methods
  end

  # A paginated list of custom verification email templates.
  class ListCustomVerificationEmailTemplatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of the custom verification email templates that exist in your
    # account.
    member custom_verification_email_templates : ::Array(AWS::SES::CustomVerificationEmailTemplate), "CustomVerificationEmailTemplates",
      xml_read: {name: "CustomVerificationEmailTemplates", kind: :list, elem: :struct}

    # A token indicating that there are additional custom verification email
    # templates available to be listed. Pass this token to a subsequent call
    # to `ListTemplates` to retrieve the next 50 custom verification email
    # templates.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Represents a request to return a list of all identities (email addresses
  # and domains) that you have attempted to verify under your Amazon Web
  # Services account, regardless of verification status.
  class ListIdentitiesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The type of the identities to list. Possible values are "EmailAddress"
    # and "Domain". If this parameter is omitted, then all identities are
    # listed.
    member identity_type : (AWS::SES::IdentityType | ::String), "IdentityType",
      query: {key: "IdentityType", kind: :scalar}

    # The token to use for pagination.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of identities per page. Possible values are 1-1000
    # inclusive.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  # A list of all identities that you have attempted to verify under your
  # Amazon Web Services account, regardless of verification status.
  class ListIdentitiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of identities.
    member identities : ::Array(::String), "Identities", required: true,
      xml_read: {name: "Identities", kind: :list, elem: :read_text}

    # The token used for pagination.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # Represents a request to return a list of sending authorization policies
  # that are attached to an identity. Sending authorization is an Amazon SES
  # feature that enables you to authorize other senders to use your
  # identities. For information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
  class ListIdentityPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identity that is associated with the policy for which the policies
    # are listed. You can specify an identity by using its name or by using
    # its Amazon Resource Name (ARN). Examples: `user@example.com`,
    # `example.com`,
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`.
    #
    # To successfully call this operation, you must own the identity.
    member identity : ::String, "Identity", required: true,
      query: {key: "Identity", kind: :scalar}

    define_shape_methods
  end

  # A list of names of sending authorization policies that apply to an
  # identity.
  class ListIdentityPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A list of names of policies that apply to the specified identity.
    member policy_names : ::Array(::String), "PolicyNames", required: true,
      xml_read: {name: "PolicyNames", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Represents a request to list the IP address filters that exist under
  # your Amazon Web Services account. You use IP address filters when you
  # receive email with Amazon SES. For more information, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class ListReceiptFiltersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    define_shape_methods
  end

  # A list of IP address filters that exist under your Amazon Web Services
  # account.
  class ListReceiptFiltersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of IP address filter data structures, which each consist of a
    # name, an IP address range, and whether to allow or block mail from it.
    member filters : ::Array(AWS::SES::ReceiptFilter), "Filters",
      xml_read: {name: "Filters", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents a request to list the receipt rule sets that exist under your
  # Amazon Web Services account. You use receipt rule sets to receive email
  # with Amazon SES. For more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class ListReceiptRuleSetsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A token returned from a previous call to `ListReceiptRuleSets` to
    # indicate the position in the receipt rule set list.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    define_shape_methods
  end

  # A list of receipt rule sets that exist under your Amazon Web Services
  # account.
  class ListReceiptRuleSetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The metadata for the currently active receipt rule set. The metadata
    # consists of the rule set name and the timestamp of when the rule set
    # was created.
    member rule_sets : ::Array(AWS::SES::ReceiptRuleSetMetadata), "RuleSets",
      xml_read: {name: "RuleSets", kind: :list, elem: :struct}

    # A token indicating that there are additional receipt rule sets
    # available to be listed. Pass this token to successive calls of
    # `ListReceiptRuleSets` to retrieve up to 100 receipt rule sets at a
    # time.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  class ListTemplatesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # A token returned from a previous call to `ListTemplates` to indicate
    # the position in the list of email templates.
    member next_token : ::String, "NextToken",
      query: {key: "NextToken", kind: :scalar}

    # The maximum number of templates to return. This value must be at least
    # 1 and less than or equal to 100. If more than 100 items are requested,
    # the page size will automatically set to 100. If you do not specify a
    # value, 10 is the default page size.
    member max_items : ::Int32, "MaxItems",
      query: {key: "MaxItems", kind: :scalar}

    define_shape_methods
  end

  class ListTemplatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # An array the contains the name and creation time stamp for each
    # template in your Amazon SES account.
    member templates_metadata : ::Array(AWS::SES::TemplateMetadata), "TemplatesMetadata",
      xml_read: {name: "TemplatesMetadata", kind: :list, elem: :struct}

    # A token indicating that there are additional email templates available
    # to be listed. Pass this token to a subsequent call to `ListTemplates`
    # to retrieve the next set of email templates within your page size.
    member next_token : ::String, "NextToken",
      xml_read: {name: "NextToken", kind: :read_text}

    define_shape_methods
  end

  # A list of email addresses that you have verified with Amazon SES under
  # your Amazon Web Services account.
  class ListVerifiedEmailAddressesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A list of email addresses that have been verified.
    member verified_email_addresses : ::Array(::String), "VerifiedEmailAddresses",
      xml_read: {name: "VerifiedEmailAddresses", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Indicates that the message could not be sent because Amazon SES could
  # not read the MX record required to use the specified MAIL FROM domain.
  # For information about editing the custom MAIL FROM domain settings for
  # an identity, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/mail-from-edit.html).
  class MailFromDomainNotVerifiedException < ServiceError
    query_error
  end

  # Represents the message to be sent, composed of a subject and a body.
  class Message
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The subject of the message: A short summary of the content, which
    # appears in the recipient's inbox.
    member subject : AWS::SES::Content, "Subject", required: true,
      query: {key: "Subject", kind: :nested}

    # **Required.**
    # The message body.
    member body : AWS::SES::Body, "Body", required: true,
      query: {key: "Body", kind: :nested}

    define_shape_methods
  end

  # Message-related information to include in the Delivery Status
  # Notification (DSN) when an email that Amazon SES receives on your behalf
  # bounces.
  #
  # For information about receiving email through Amazon SES, see the
  # [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email.html).
  class MessageDsn
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The reporting MTA that attempted to deliver the message, formatted as
    # specified in [RFC 3464](https://tools.ietf.org/html/rfc3464)
    # (`mta-name-type; mta-name`). The default value is `dns;
    # inbound-smtp.[region].amazonaws.com`.
    member reporting_mta : ::String, "ReportingMta", required: true,
      query: {key: "ReportingMta", kind: :scalar}

    # When the message was received by the reporting mail transfer agent
    # (MTA), in [RFC 822](https://www.ietf.org/rfc/rfc0822.txt) date-time
    # format.
    member arrival_date : ::Time, "ArrivalDate",
      query: {key: "ArrivalDate", kind: :scalar}

    # Additional X-headers to include in the DSN.
    member extension_fields : ::Array(AWS::SES::ExtensionField), "ExtensionFields",
      query: {key: "ExtensionFields", kind: :list}

    define_shape_methods
  end

  # Indicates that the action failed, and the message could not be sent.
  # Check the error stack for more information about what caused the error.
  class MessageRejected < ServiceError
    query_error
  end

  # Contains the name and value of a tag that you can provide to `SendEmail`
  # or `SendRawEmail` to apply to an email.
  #
  # Message tags, which you use with configuration sets, enable you to
  # publish email sending events. For information about using configuration
  # sets, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class MessageTag
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the tag. The name must meet the following requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), underscores
    #   (_), or dashes (-).
    # - Contain 256 characters or fewer.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar}

    # **Required.**
    # The value of the tag. The value must meet the following requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), underscores
    #   (_), or dashes (-).
    # - Contain 256 characters or fewer.
    member value : ::String, "Value", required: true,
      query: {key: "Value", kind: :scalar}

    define_shape_methods
  end

  class MissingRenderingAttributeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member template_name : ::String, "TemplateName",
      xml_read: {name: "TemplateName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that one or more of the replacement values for the specified
  # template was not specified. Ensure that the TemplateData object contains
  # references to all of the replacement tags in the specified template.
  class MissingRenderingAttributeException < ServiceError
    query_error MissingRenderingAttributeExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::NotificationType, NotificationType,
    {Bounce, "Bounce", ""},
    {Complaint, "Complaint", ""},
    {Delivery, "Delivery", ""},
  )

  # Indicates that the account has not been granted production access.
  class ProductionAccessNotGrantedException < ServiceError
    query_error
  end

  # A request to modify the delivery options for a configuration set.
  class PutConfigurationSetDeliveryOptionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    # Specifies whether messages that use the configuration set are required
    # to use Transport Layer Security (TLS).
    member delivery_options : AWS::SES::DeliveryOptions, "DeliveryOptions",
      query: {key: "DeliveryOptions", kind: :nested}

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutConfigurationSetDeliveryOptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to add or update a sending authorization policy for
  # an identity. Sending authorization is an Amazon SES feature that enables
  # you to authorize other senders to use your identities. For information,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
  class PutIdentityPolicyRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identity to which that the policy applies. You can specify an
    # identity by using its name or by using its Amazon Resource Name (ARN).
    # Examples: `user@example.com`, `example.com`,
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`.
    #
    # To successfully call this operation, you must own the identity.
    member identity : ::String, "Identity", required: true,
      query: {key: "Identity", kind: :scalar}

    # **Required.**
    # The name of the policy.
    #
    # The policy name cannot exceed 64 characters and can only include
    # alphanumeric characters, dashes, and underscores.
    member policy_name : ::String, "PolicyName", required: true,
      query: {key: "PolicyName", kind: :scalar}

    # **Required.**
    # The text of the policy in JSON format. The policy cannot exceed 4 KB.
    #
    # For information about the syntax of sending authorization policies,
    # see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization-policies.html).
    member policy : ::String, "Policy", required: true,
      query: {key: "Policy", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class PutIdentityPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents the raw data of the message.
  class RawMessage
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The raw data of the message. This data needs to base64-encoded if you
    # are accessing Amazon SES directly through the HTTPS interface. If you
    # are accessing Amazon SES using an Amazon Web Services SDK, the SDK
    # takes care of the base 64-encoding for you. In all cases, the client
    # must ensure that the message format complies with Internet email
    # standards regarding email header fields, MIME types, and MIME
    # encoding.
    #
    # The To:, CC:, and BCC: headers in the raw message can contain a group
    # list.
    #
    # If you are using `SendRawEmail` with sending authorization, you can
    # include X-headers in the raw message to specify the "Source," "From,"
    # and "Return-Path" addresses. For more information, see the
    # documentation for `SendRawEmail`.
    #
    # **Important:**
    #
    # Do not include these X-headers in the DKIM signature, because they are
    # removed by Amazon SES before sending the email.
    #
    # For more information, go to the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-email-raw.html).
    member data : ::Bytes, "Data", required: true,
      query: {key: "Data", kind: :scalar}

    define_shape_methods
  end

  # An action that Amazon SES can take when it receives an email on behalf
  # of one or more email addresses or domains that you own. An instance of
  # this data type can represent only one action.
  #
  # For information about setting up receipt rules, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-receipt-rules-console-walkthrough.html).
  class ReceiptAction
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Saves the received message to an Amazon Simple Storage Service (Amazon
    # S3) bucket and, optionally, publishes a notification to Amazon SNS.
    member s3_action : AWS::SES::S3Action, "S3Action",
      query: {key: "S3Action", kind: :nested},
      xml_read: {name: "S3Action", kind: :struct}

    # Rejects the received email by returning a bounce response to the
    # sender and, optionally, publishes a notification to Amazon Simple
    # Notification Service (Amazon SNS).
    member bounce_action : AWS::SES::BounceAction, "BounceAction",
      query: {key: "BounceAction", kind: :nested},
      xml_read: {name: "BounceAction", kind: :struct}

    # Calls Amazon WorkMail and, optionally, publishes a notification to
    # Amazon Amazon SNS.
    member workmail_action : AWS::SES::WorkmailAction, "WorkmailAction",
      query: {key: "WorkmailAction", kind: :nested},
      xml_read: {name: "WorkmailAction", kind: :struct}

    # Calls an Amazon Web Services Lambda function, and optionally,
    # publishes a notification to Amazon SNS.
    member lambda_action : AWS::SES::LambdaAction, "LambdaAction",
      query: {key: "LambdaAction", kind: :nested},
      xml_read: {name: "LambdaAction", kind: :struct}

    # Terminates the evaluation of the receipt rule set and optionally
    # publishes a notification to Amazon SNS.
    member stop_action : AWS::SES::StopAction, "StopAction",
      query: {key: "StopAction", kind: :nested},
      xml_read: {name: "StopAction", kind: :struct}

    # Adds a header to the received email.
    member add_header_action : AWS::SES::AddHeaderAction, "AddHeaderAction",
      query: {key: "AddHeaderAction", kind: :nested},
      xml_read: {name: "AddHeaderAction", kind: :struct}

    # Publishes the email content within a notification to Amazon SNS.
    member sns_action : AWS::SES::SNSAction, "SNSAction",
      query: {key: "SNSAction", kind: :nested},
      xml_read: {name: "SNSAction", kind: :struct}

    # Parses the received message and starts an email contact in Amazon
    # Connect on your behalf.
    member connect_action : AWS::SES::ConnectAction, "ConnectAction",
      query: {key: "ConnectAction", kind: :nested},
      xml_read: {name: "ConnectAction", kind: :struct}

    define_shape_methods
  end

  # A receipt IP address filter enables you to specify whether to accept or
  # reject mail originating from an IP address or range of IP addresses.
  #
  # For information about setting up IP address filters, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-ip-filtering-console-walkthrough.html).
  class ReceiptFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the IP address filter. The name must meet the following
    # requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), underscores
    #   (_), or dashes (-).
    # - Start and end with a letter or number.
    # - Contain 64 characters or fewer.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar},
      xml_read: {name: "Name", kind: :read_text}

    # **Required.**
    # A structure that provides the IP addresses to block or allow, and
    # whether to block or allow incoming mail from them.
    member ip_filter : AWS::SES::ReceiptIpFilter, "IpFilter", required: true,
      query: {key: "IpFilter", kind: :nested},
      xml_read: {name: "IpFilter", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::ReceiptFilterPolicy, ReceiptFilterPolicy,
    {Block, "Block", ""},
    {Allow, "Allow", ""},
  )

  # A receipt IP address filter enables you to specify whether to accept or
  # reject mail originating from an IP address or range of IP addresses.
  #
  # For information about setting up IP address filters, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-ip-filtering-console-walkthrough.html).
  class ReceiptIpFilter
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # Indicates whether to block or allow incoming mail from the specified
    # IP addresses.
    member policy : (AWS::SES::ReceiptFilterPolicy | ::String), "Policy", required: true,
      query: {key: "Policy", kind: :scalar},
      xml_read: {name: "Policy", kind: :enum}

    # **Required.**
    # A single IP address or a range of IP addresses to block or allow,
    # specified in Classless Inter-Domain Routing (CIDR) notation. An
    # example of a single email address is 10.0.0.1. An example of a range
    # of IP addresses is 10.0.0.1/24. For more information about CIDR
    # notation, see [RFC 2317](https://tools.ietf.org/html/rfc2317).
    member cidr : ::String, "Cidr", required: true,
      query: {key: "Cidr", kind: :scalar},
      xml_read: {name: "Cidr", kind: :read_text}

    define_shape_methods
  end

  # Receipt rules enable you to specify which actions Amazon SES should take
  # when it receives mail on behalf of one or more email addresses or
  # domains that you own.
  #
  # Each receipt rule defines a set of email addresses or domains that it
  # applies to. If the email addresses or domains match at least one
  # recipient address of the message, Amazon SES executes all of the receipt
  # rule's actions on the message.
  #
  # For information about setting up receipt rules, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-receipt-rules-console-walkthrough.html).
  class ReceiptRule
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the receipt rule. The name must meet the following
    # requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), underscores
    #   (_), dashes (-), or periods (.).
    # - Start and end with a letter or number.
    # - Contain 64 characters or fewer.
    member name : ::String, "Name", required: true,
      query: {key: "Name", kind: :scalar},
      xml_read: {name: "Name", kind: :read_text}

    # If `true`, the receipt rule is active. The default value is `false`.
    member enabled : ::Bool, "Enabled", default: false,
      query: {key: "Enabled", kind: :scalar},
      xml_read: {name: "Enabled", kind: :read_bool}

    # Specifies whether Amazon SES should require that incoming email is
    # delivered over a connection encrypted with Transport Layer Security
    # (TLS). If this parameter is set to `Require`, Amazon SES bounces
    # emails that are not received over TLS. The default is `Optional`.
    member tls_policy : (AWS::SES::TlsPolicy | ::String), "TlsPolicy",
      query: {key: "TlsPolicy", kind: :scalar},
      xml_read: {name: "TlsPolicy", kind: :enum}

    # The recipient domains and email addresses that the receipt rule
    # applies to. If this field is not specified, this rule matches all
    # recipients on all verified domains.
    member recipients : ::Array(::String), "Recipients",
      query: {key: "Recipients", kind: :list},
      xml_read: {name: "Recipients", kind: :list, elem: :read_text}

    # An ordered list of actions to perform on messages that match at least
    # one of the recipient email addresses or domains specified in the
    # receipt rule.
    member actions : ::Array(AWS::SES::ReceiptAction), "Actions",
      query: {key: "Actions", kind: :list},
      xml_read: {name: "Actions", kind: :list, elem: :struct}

    # If `true`, then messages that this receipt rule applies to are scanned
    # for spam and viruses. The default value is `false`.
    member scan_enabled : ::Bool, "ScanEnabled", default: false,
      query: {key: "ScanEnabled", kind: :scalar},
      xml_read: {name: "ScanEnabled", kind: :read_bool}

    define_shape_methods
  end

  # Information about a receipt rule set.
  #
  # A receipt rule set is a collection of rules that specify what Amazon SES
  # should do with mail it receives on behalf of your account's verified
  # domains.
  #
  # For information about setting up receipt rule sets, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html#receiving-email-concepts-rules).
  class ReceiptRuleSetMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the receipt rule set. The name must meet the following
    # requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), underscores
    #   (_), or dashes (-).
    # - Start and end with a letter or number.
    # - Contain 64 characters or fewer.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The date and time the receipt rule set was created.
    member created_timestamp : ::Time, "CreatedTimestamp",
      xml_read: {name: "CreatedTimestamp", kind: :read_time}

    define_shape_methods
  end

  # Recipient-related information to include in the Delivery Status
  # Notification (DSN) when an email that Amazon SES receives on your behalf
  # bounces.
  #
  # For information about receiving email through Amazon SES, see the
  # [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email.html).
  class RecipientDsnFields
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The action performed by the reporting mail transfer agent (MTA) as a
    # result of its attempt to deliver the message to the recipient address.
    # This is required by [RFC 3464](https://tools.ietf.org/html/rfc3464).
    member action : (AWS::SES::DsnAction | ::String), "Action", required: true,
      query: {key: "Action", kind: :scalar}

    # **Required.**
    # The status code that indicates what went wrong. This is required by
    # [RFC 3464](https://tools.ietf.org/html/rfc3464).
    member status : ::String, "Status", required: true,
      query: {key: "Status", kind: :scalar}

    # The email address that the message was ultimately delivered to. This
    # corresponds to the `Final-Recipient` in the DSN. If not specified,
    # `FinalRecipient` is set to the `Recipient` specified in the
    # `BouncedRecipientInfo` structure. Either `FinalRecipient` or the
    # recipient in `BouncedRecipientInfo` must be a recipient of the
    # original bounced message.
    #
    # **Note:**
    #
    # Do not prepend the `FinalRecipient` email address with `rfc 822;`, as
    # described in [RFC 3798](https://tools.ietf.org/html/rfc3798).
    member final_recipient : ::String, "FinalRecipient",
      query: {key: "FinalRecipient", kind: :scalar}

    # The MTA to which the remote MTA attempted to deliver the message,
    # formatted as specified in [RFC
    # 3464](https://tools.ietf.org/html/rfc3464) (`mta-name-type;
    # mta-name`). This parameter typically applies only to propagating
    # synchronous bounces.
    member remote_mta : ::String, "RemoteMta",
      query: {key: "RemoteMta", kind: :scalar}

    # An extended explanation of what went wrong; this is usually an SMTP
    # response. See [RFC 3463](https://tools.ietf.org/html/rfc3463) for the
    # correct formatting of this parameter.
    member diagnostic_code : ::String, "DiagnosticCode",
      query: {key: "DiagnosticCode", kind: :scalar}

    # The time the final delivery attempt was made, in [RFC
    # 822](https://www.ietf.org/rfc/rfc0822.txt) date-time format.
    member last_attempt_date : ::Time, "LastAttemptDate",
      query: {key: "LastAttemptDate", kind: :scalar}

    # Additional X-headers to include in the DSN.
    member extension_fields : ::Array(AWS::SES::ExtensionField), "ExtensionFields",
      query: {key: "ExtensionFields", kind: :list}

    define_shape_methods
  end

  # Represents a request to reorder the receipt rules within a receipt rule
  # set. You use receipt rule sets to receive email with Amazon SES. For
  # more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class ReorderReceiptRuleSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the receipt rule set to reorder.
    member rule_set_name : ::String, "RuleSetName", required: true,
      query: {key: "RuleSetName", kind: :scalar}

    # **Required.**
    # The specified receipt rule set's receipt rules, in order.
    member rule_names : ::Array(::String), "RuleNames", required: true,
      query: {key: "RuleNames", kind: :list}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class ReorderReceiptRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Contains information about the reputation settings for a configuration
  # set.
  class ReputationOptions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Describes whether email sending is enabled or disabled for the
    # configuration set. If the value is `true`, then Amazon SES sends
    # emails that use the configuration set. If the value is `false`, Amazon
    # SES does not send emails that use the configuration set. The default
    # value is `true`. You can change this setting using
    # UpdateConfigurationSetSendingEnabled.
    member sending_enabled : ::Bool, "SendingEnabled", default: false,
      xml_read: {name: "SendingEnabled", kind: :read_bool}

    # Describes whether or not Amazon SES publishes reputation metrics for
    # the configuration set, such as bounce and complaint rates, to Amazon
    # CloudWatch.
    #
    # If the value is `true`, reputation metrics are published. If the value
    # is `false`, reputation metrics are not published. The default value is
    # `false`.
    member reputation_metrics_enabled : ::Bool, "ReputationMetricsEnabled", default: false,
      xml_read: {name: "ReputationMetricsEnabled", kind: :read_bool}

    # The date and time at which the reputation metrics for the
    # configuration set were last reset. Resetting these metrics is known as
    # a *fresh start*.
    #
    # When you disable email sending for a configuration set using
    # UpdateConfigurationSetSendingEnabled and later re-enable it, the
    # reputation metrics for the configuration set (but not for the entire
    # Amazon SES account) are reset.
    #
    # If email sending for the configuration set has never been disabled and
    # later re-enabled, the value of this attribute is `null`.
    member last_fresh_start : ::Time, "LastFreshStart",
      xml_read: {name: "LastFreshStart", kind: :read_time}

    define_shape_methods
  end

  class RuleDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the named receipt rule does not exist.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the provided receipt rule does not exist.
  class RuleDoesNotExistException < ServiceError
    query_error RuleDoesNotExistExceptionPayload
  end

  class RuleSetDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that the named receipt rule set does not exist.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the provided receipt rule set does not exist.
  class RuleSetDoesNotExistException < ServiceError
    query_error RuleSetDoesNotExistExceptionPayload
  end

  # When included in a receipt rule, this action saves the received message
  # to an Amazon Simple Storage Service (Amazon S3) bucket and, optionally,
  # publishes a notification to Amazon Simple Notification Service (Amazon
  # SNS).
  #
  # To enable Amazon SES to write emails to your Amazon S3 bucket, use an
  # Amazon Web Services KMS key to encrypt your emails, or publish to an
  # Amazon SNS topic of another account, Amazon SES must have permission to
  # access those resources. For information about granting permissions, see
  # the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-permissions.html).
  #
  # **Note:**
  #
  # When you save your emails to an Amazon S3 bucket, the maximum email size
  # (including headers) is 40 MB. Emails larger than that bounces.
  #
  # For information about specifying Amazon S3 actions in receipt rules, see
  # the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-action-s3.html).
  class S3Action
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the Amazon S3 bucket for incoming email.
    member bucket_name : ::String, "BucketName", required: true,
      query: {key: "BucketName", kind: :scalar},
      xml_read: {name: "BucketName", kind: :read_text}

    # The ARN of the Amazon SNS topic to notify when the message is saved to
    # the Amazon S3 bucket. You can find the ARN of a topic by using the
    # [ListTopics](https://docs.aws.amazon.com/sns/latest/api/API_ListTopics.html)
    # operation in Amazon SNS.
    #
    # For more information about Amazon SNS topics, see the [Amazon SNS
    # Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html).
    member topic_arn : ::String, "TopicArn",
      query: {key: "TopicArn", kind: :scalar},
      xml_read: {name: "TopicArn", kind: :read_text}

    # The key prefix of the Amazon S3 bucket. The key prefix is similar to a
    # directory name that enables you to store similar data under the same
    # directory in a bucket.
    member object_key_prefix : ::String, "ObjectKeyPrefix",
      query: {key: "ObjectKeyPrefix", kind: :scalar},
      xml_read: {name: "ObjectKeyPrefix", kind: :read_text}

    # The customer managed key that Amazon SES should use to encrypt your
    # emails before saving them to the Amazon S3 bucket. You can use the
    # Amazon Web Services managed key or a customer managed key that you
    # created in Amazon Web Services KMS as follows:
    #
    # - To use the Amazon Web Services managed key, provide an ARN in the
    #   form of
    #   `arn:aws:kms:REGION:ACCOUNT-ID-WITHOUT-HYPHENS:alias/aws/ses`. For
    #   example, if your Amazon Web Services account ID is 123456789012 and
    #   you want to use the Amazon Web Services managed key in the US West
    #   (Oregon) Region, the ARN of the Amazon Web Services managed key
    #   would be `arn:aws:kms:us-west-2:123456789012:alias/aws/ses`. If you
    #   use the Amazon Web Services managed key, you don't need to perform
    #   any extra steps to give Amazon SES permission to use the key.
    # - To use a customer managed key that you created in Amazon Web
    #   Services KMS, provide the ARN of the customer managed key and ensure
    #   that you add a statement to your key's policy to give Amazon SES
    #   permission to use it. For more information about giving permissions,
    #   see the [Amazon SES Developer
    #   Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-permissions.html).
    #
    # For more information about key policies, see the [Amazon Web Services
    # KMS Developer
    # Guide](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html).
    # If you do not specify an Amazon Web Services KMS key, Amazon SES does
    # not encrypt your emails.
    #
    # **Important:**
    #
    # Your mail is encrypted by Amazon SES using the Amazon S3 encryption
    # client before the mail is submitted to Amazon S3 for storage. It is
    # not encrypted using Amazon S3 server-side encryption. This means that
    # you must use the Amazon S3 encryption client to decrypt the email
    # after retrieving it from Amazon S3, as the service has no access to
    # use your Amazon Web Services KMS keys for decryption. This encryption
    # client is currently available with the [Amazon Web Services SDK for
    # Java](http://aws.amazon.com/sdk-for-java/) and [Amazon Web Services
    # SDK for Ruby](http://aws.amazon.com/sdk-for-ruby/) only. For more
    # information about client-side encryption using Amazon Web Services KMS
    # managed keys, see the [Amazon S3 Developer
    # Guide](https://docs.aws.amazon.com/AmazonS3/latest/dev/UsingClientSideEncryption.html).
    member kms_key_arn : ::String, "KmsKeyArn",
      query: {key: "KmsKeyArn", kind: :scalar},
      xml_read: {name: "KmsKeyArn", kind: :read_text}

    # The ARN of the IAM role to be used by Amazon Simple Email Service
    # while writing to the Amazon S3 bucket, optionally encrypting your mail
    # via the provided customer managed key, and publishing to the Amazon
    # SNS topic. This role should have access to the following APIs:
    #
    # - `s3:PutObject`, `kms:Encrypt` and `kms:GenerateDataKey` for the
    #   given Amazon S3 bucket.
    # - `kms:GenerateDataKey` for the given Amazon Web Services KMS customer
    #   managed key.
    # - `sns:Publish` for the given Amazon SNS topic.
    #
    # **Note:**
    #
    # If an IAM role ARN is provided, the role (and only the role) is used
    # to access all the given resources (Amazon S3 bucket, Amazon Web
    # Services KMS customer managed key and Amazon SNS topic). Therefore,
    # setting up individual resource access permissions is not required.
    member iam_role_arn : ::String, "IamRoleArn",
      query: {key: "IamRoleArn", kind: :scalar},
      xml_read: {name: "IamRoleArn", kind: :read_text}

    define_shape_methods
  end

  # When included in a receipt rule, this action publishes a notification to
  # Amazon Simple Notification Service (Amazon SNS). This action includes a
  # complete copy of the email content in the Amazon SNS notifications.
  # Amazon SNS notifications for all other actions simply provide
  # information about the email. They do not include the email content
  # itself.
  #
  # If you own the Amazon SNS topic, you don't need to do anything to give
  # Amazon SES permission to publish emails to it. However, if you don't own
  # the Amazon SNS topic, you need to attach a policy to the topic to give
  # Amazon SES permissions to access it. For information about giving
  # permissions, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-permissions.html).
  #
  # **Important:**
  #
  # You can only publish emails that are 150 KB or less (including the
  # header) to Amazon SNS. Larger emails bounce. If you anticipate emails
  # larger than 150 KB, use the S3 action instead.
  #
  # For information about using a receipt rule to publish an Amazon SNS
  # notification, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-action-sns.html).
  class SNSAction
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic to notify. You
    # can find the ARN of a topic by using the
    # [ListTopics](https://docs.aws.amazon.com/sns/latest/api/API_ListTopics.html)
    # operation in Amazon SNS.
    #
    # For more information about Amazon SNS topics, see the [Amazon SNS
    # Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html).
    member topic_arn : ::String, "TopicArn", required: true,
      query: {key: "TopicArn", kind: :scalar},
      xml_read: {name: "TopicArn", kind: :read_text}

    # The encoding to use for the email within the Amazon SNS notification.
    # UTF-8 is easier to use, but may not preserve all special characters
    # when a message was encoded with a different encoding format. Base64
    # preserves all special characters. The default value is UTF-8.
    member encoding : (AWS::SES::SNSActionEncoding | ::String), "Encoding",
      query: {key: "Encoding", kind: :scalar},
      xml_read: {name: "Encoding", kind: :enum}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::SNSActionEncoding, SNSActionEncoding,
    {Utf8, "UTF-8", ""},
    {Base64, "Base64", ""},
  )

  # Contains the topic ARN associated with an Amazon Simple Notification
  # Service (Amazon SNS) event destination.
  #
  # Event destinations, such as Amazon SNS, are associated with
  # configuration sets, which enable you to publish email sending events.
  # For information about using configuration sets, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class SNSDestination
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The ARN of the Amazon SNS topic for email sending events. You can find
    # the ARN of a topic by using the
    # [ListTopics](https://docs.aws.amazon.com/sns/latest/api/API_ListTopics.html)
    # Amazon SNS operation.
    #
    # For more information about Amazon SNS topics, see the [Amazon SNS
    # Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html).
    member topic_arn : ::String, "TopicARN", required: true,
      query: {key: "TopicARN", kind: :scalar},
      xml_read: {name: "TopicARN", kind: :read_text}

    define_shape_methods
  end

  # Represents a request to send a bounce message to the sender of an email
  # you received through Amazon SES.
  class SendBounceRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The message ID of the message to be bounced.
    member original_message_id : ::String, "OriginalMessageId", required: true,
      query: {key: "OriginalMessageId", kind: :scalar}

    # **Required.**
    # The address to use in the "From" header of the bounce message. This
    # must be an identity that you have verified with Amazon SES.
    member bounce_sender : ::String, "BounceSender", required: true,
      query: {key: "BounceSender", kind: :scalar}

    # Human-readable text for the bounce message to explain the failure. If
    # not specified, the text is auto-generated based on the bounced
    # recipient information.
    member explanation : ::String, "Explanation",
      query: {key: "Explanation", kind: :scalar}

    # Message-related DSN fields. If not specified, Amazon SES chooses the
    # values.
    member message_dsn : AWS::SES::MessageDsn, "MessageDsn",
      query: {key: "MessageDsn", kind: :nested}

    # **Required.**
    # A list of recipients of the bounced message, including the information
    # required to create the Delivery Status Notifications (DSNs) for the
    # recipients. You must specify at least one `BouncedRecipientInfo` in
    # the list.
    member bounced_recipient_info_list : ::Array(AWS::SES::BouncedRecipientInfo), "BouncedRecipientInfoList", required: true,
      query: {key: "BouncedRecipientInfoList", kind: :list}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to use the address in the "From" header of the
    # bounce. For more information about sending authorization, see the
    # [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    member bounce_sender_arn : ::String, "BounceSenderArn",
      query: {key: "BounceSenderArn", kind: :scalar}

    define_shape_methods
  end

  # Represents a unique message ID.
  class SendBounceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The message ID of the bounce message.
    member message_id : ::String, "MessageId",
      xml_read: {name: "MessageId", kind: :read_text}

    define_shape_methods
  end

  # Represents a request to send a templated email to multiple destinations
  # using Amazon SES. For more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-personalized-email-api.html).
  class SendBulkTemplatedEmailRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The email address that is sending the email. This email address must
    # be either individually verified with Amazon SES, or from a domain that
    # has been verified with Amazon SES. For information about verifying
    # identities, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html).
    #
    # If you are sending on behalf of another user and have been permitted
    # to do so by a sending authorization policy, then you must also specify
    # the `SourceArn` parameter. For more information about sending
    # authorization, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    #
    # **Note:**
    #
    # Amazon SES does not support the SMTPUTF8 extension, as described in
    # [RFC6531](https://tools.ietf.org/html/rfc6531). For this reason, the
    # email address string must be 7-bit ASCII. If you want to send to or
    # from email addresses that contain Unicode characters in the domain
    # part of an address, you must encode the domain using Punycode.
    # Punycode is not permitted in the local part of the email address (the
    # part before the @ sign) nor in the "friendly from" name. If you want
    # to use Unicode characters in the "friendly from" name, you must encode
    # the "friendly from" name using MIME encoded-word syntax, as described
    # in [Sending raw email using the Amazon SES
    # API](https://docs.aws.amazon.com/ses/latest/dg/send-email-raw.html).
    # For more information about Punycode, see [RFC
    # 3492](http://tools.ietf.org/html/rfc3492).
    member source : ::String, "Source", required: true,
      query: {key: "Source", kind: :scalar}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to send for the email address specified in the
    # `Source` parameter.
    #
    # For example, if the owner of `example.com` (which has ARN
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`) attaches a
    # policy to it that authorizes you to send from `user@example.com`, then
    # you would specify the `SourceArn` to be
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`, and the
    # `Source` to be `user@example.com`.
    #
    # For more information about sending authorization, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    member source_arn : ::String, "SourceArn",
      query: {key: "SourceArn", kind: :scalar}

    # The reply-to email address(es) for the message. If the recipient
    # replies to the message, each reply-to address receives the reply.
    member reply_to_addresses : ::Array(::String), "ReplyToAddresses",
      query: {key: "ReplyToAddresses", kind: :list}

    # The email address that bounces and complaints are forwarded to when
    # feedback forwarding is enabled. If the message cannot be delivered to
    # the recipient, then an error message is returned from the recipient's
    # ISP; this message is forwarded to the email address specified by the
    # `ReturnPath` parameter. The `ReturnPath` parameter is never
    # overwritten. This email address must be either individually verified
    # with Amazon SES, or from a domain that has been verified with Amazon
    # SES.
    member return_path : ::String, "ReturnPath",
      query: {key: "ReturnPath", kind: :scalar}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to use the email address specified in the
    # `ReturnPath` parameter.
    #
    # For example, if the owner of `example.com` (which has ARN
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`) attaches a
    # policy to it that authorizes you to use `feedback@example.com`, then
    # you would specify the `ReturnPathArn` to be
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`, and the
    # `ReturnPath` to be `feedback@example.com`.
    #
    # For more information about sending authorization, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    member return_path_arn : ::String, "ReturnPathArn",
      query: {key: "ReturnPathArn", kind: :scalar}

    # The name of the configuration set to use when you send an email using
    # `SendBulkTemplatedEmail`.
    member configuration_set_name : ::String, "ConfigurationSetName",
      query: {key: "ConfigurationSetName", kind: :scalar}

    # A list of tags, in the form of name/value pairs, to apply to an email
    # that you send to a destination using `SendBulkTemplatedEmail`.
    member default_tags : ::Array(AWS::SES::MessageTag), "DefaultTags",
      query: {key: "DefaultTags", kind: :list}

    # **Required.**
    # The template to use when sending this email.
    member template : ::String, "Template", required: true,
      query: {key: "Template", kind: :scalar}

    # The ARN of the template to use when sending this email.
    member template_arn : ::String, "TemplateArn",
      query: {key: "TemplateArn", kind: :scalar}

    # **Required.**
    # A list of replacement values to apply to the template when replacement
    # data is not specified in a Destination object. These values act as a
    # default or fallback option when no other data is available.
    #
    # The template data is a JSON object, typically consisting of key-value
    # pairs in which the keys correspond to replacement tags in the email
    # template.
    member default_template_data : ::String, "DefaultTemplateData", required: true,
      query: {key: "DefaultTemplateData", kind: :scalar}

    # **Required.**
    # One or more `Destination` objects. All of the recipients in a
    # `Destination` receive the same version of the email. You can specify
    # up to 50 `Destination` objects within a `Destinations` array.
    member destinations : ::Array(AWS::SES::BulkEmailDestination), "Destinations", required: true,
      query: {key: "Destinations", kind: :list}

    define_shape_methods
  end

  class SendBulkTemplatedEmailResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # One object per intended recipient. Check each response object and
    # retry any messages with a failure status. (Note that order of
    # responses will be respective to order of destinations in the
    # request.)Receipt rules enable you to specify which actions
    member status : ::Array(AWS::SES::BulkEmailDestinationStatus), "Status", required: true,
      xml_read: {name: "Status", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Represents a request to send a custom verification email to a specified
  # recipient.
  class SendCustomVerificationEmailRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The email address to verify.
    member email_address : ::String, "EmailAddress", required: true,
      query: {key: "EmailAddress", kind: :scalar}

    # **Required.**
    # The name of the custom verification email template to use when sending
    # the verification email.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    # Name of a configuration set to use when sending the verification
    # email.
    member configuration_set_name : ::String, "ConfigurationSetName",
      query: {key: "ConfigurationSetName", kind: :scalar}

    define_shape_methods
  end

  # The response received when attempting to send the custom verification
  # email.
  class SendCustomVerificationEmailResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The unique message identifier returned from the
    # `SendCustomVerificationEmail` operation.
    member message_id : ::String, "MessageId",
      xml_read: {name: "MessageId", kind: :read_text}

    define_shape_methods
  end

  # Represents sending statistics data. Each `SendDataPoint` contains
  # statistics for a 15-minute period of sending activity.
  class SendDataPoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Time of the data point.
    member timestamp : ::Time, "Timestamp",
      xml_read: {name: "Timestamp", kind: :read_time}

    # Number of emails that have been sent.
    member delivery_attempts : ::Int64, "DeliveryAttempts", default: 0_i64,
      xml_read: {name: "DeliveryAttempts", kind: :read_i64}

    # Number of emails that have bounced.
    member bounces : ::Int64, "Bounces", default: 0_i64,
      xml_read: {name: "Bounces", kind: :read_i64}

    # Number of unwanted emails that were rejected by recipients.
    member complaints : ::Int64, "Complaints", default: 0_i64,
      xml_read: {name: "Complaints", kind: :read_i64}

    # Number of emails rejected by Amazon SES.
    member rejects : ::Int64, "Rejects", default: 0_i64,
      xml_read: {name: "Rejects", kind: :read_i64}

    define_shape_methods
  end

  # Represents a request to send a single formatted email using Amazon SES.
  # For more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-email-formatted.html).
  class SendEmailRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The email address that is sending the email. This email address must
    # be either individually verified with Amazon SES, or from a domain that
    # has been verified with Amazon SES. For information about verifying
    # identities, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html).
    #
    # If you are sending on behalf of another user and have been permitted
    # to do so by a sending authorization policy, then you must also specify
    # the `SourceArn` parameter. For more information about sending
    # authorization, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    #
    # **Note:**
    #
    # Amazon SES does not support the SMTPUTF8 extension, as described in
    # [RFC6531](https://tools.ietf.org/html/rfc6531). For this reason, the
    # email address string must be 7-bit ASCII. If you want to send to or
    # from email addresses that contain Unicode characters in the domain
    # part of an address, you must encode the domain using Punycode.
    # Punycode is not permitted in the local part of the email address (the
    # part before the @ sign) nor in the "friendly from" name. If you want
    # to use Unicode characters in the "friendly from" name, you must encode
    # the "friendly from" name using MIME encoded-word syntax, as described
    # in [Sending raw email using the Amazon SES
    # API](https://docs.aws.amazon.com/ses/latest/dg/send-email-raw.html).
    # For more information about Punycode, see [RFC
    # 3492](http://tools.ietf.org/html/rfc3492).
    member source : ::String, "Source", required: true,
      query: {key: "Source", kind: :scalar}

    # **Required.**
    # The destination for this email, composed of To:, CC:, and BCC: fields.
    member destination : AWS::SES::Destination, "Destination", required: true,
      query: {key: "Destination", kind: :nested}

    # **Required.**
    # The message to be sent.
    member message : AWS::SES::Message, "Message", required: true,
      query: {key: "Message", kind: :nested}

    # The reply-to email address(es) for the message. If the recipient
    # replies to the message, each reply-to address receives the reply.
    member reply_to_addresses : ::Array(::String), "ReplyToAddresses",
      query: {key: "ReplyToAddresses", kind: :list}

    # The email address that bounces and complaints are forwarded to when
    # feedback forwarding is enabled. If the message cannot be delivered to
    # the recipient, then an error message is returned from the recipient's
    # ISP; this message is forwarded to the email address specified by the
    # `ReturnPath` parameter. The `ReturnPath` parameter is never
    # overwritten. This email address must be either individually verified
    # with Amazon SES, or from a domain that has been verified with Amazon
    # SES.
    member return_path : ::String, "ReturnPath",
      query: {key: "ReturnPath", kind: :scalar}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to send for the email address specified in the
    # `Source` parameter.
    #
    # For example, if the owner of `example.com` (which has ARN
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`) attaches a
    # policy to it that authorizes you to send from `user@example.com`, then
    # you would specify the `SourceArn` to be
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`, and the
    # `Source` to be `user@example.com`.
    #
    # For more information about sending authorization, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    member source_arn : ::String, "SourceArn",
      query: {key: "SourceArn", kind: :scalar}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to use the email address specified in the
    # `ReturnPath` parameter.
    #
    # For example, if the owner of `example.com` (which has ARN
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`) attaches a
    # policy to it that authorizes you to use `feedback@example.com`, then
    # you would specify the `ReturnPathArn` to be
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`, and the
    # `ReturnPath` to be `feedback@example.com`.
    #
    # For more information about sending authorization, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    member return_path_arn : ::String, "ReturnPathArn",
      query: {key: "ReturnPathArn", kind: :scalar}

    # A list of tags, in the form of name/value pairs, to apply to an email
    # that you send using `SendEmail`. Tags correspond to characteristics of
    # the email that you define, so that you can publish email sending
    # events.
    member tags : ::Array(AWS::SES::MessageTag), "Tags",
      query: {key: "Tags", kind: :list}

    # The name of the configuration set to use when you send an email using
    # `SendEmail`.
    member configuration_set_name : ::String, "ConfigurationSetName",
      query: {key: "ConfigurationSetName", kind: :scalar}

    define_shape_methods
  end

  # Represents a unique message ID.
  class SendEmailResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The unique message identifier returned from the `SendEmail` action.
    member message_id : ::String, "MessageId", required: true,
      xml_read: {name: "MessageId", kind: :read_text}

    define_shape_methods
  end

  # Represents a request to send a single raw email using Amazon SES. For
  # more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-email-raw.html).
  class SendRawEmailRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The identity's email address. If you do not provide a value for this
    # parameter, you must specify a "From" address in the raw text of the
    # message. (You can also specify both.)
    #
    # **Note:**
    #
    # Amazon SES does not support the SMTPUTF8 extension, as described
    # in[RFC6531](https://tools.ietf.org/html/rfc6531). For this reason, the
    # email address string must be 7-bit ASCII. If you want to send to or
    # from email addresses that contain Unicode characters in the domain
    # part of an address, you must encode the domain using Punycode.
    # Punycode is not permitted in the local part of the email address (the
    # part before the @ sign) nor in the "friendly from" name. If you want
    # to use Unicode characters in the "friendly from" name, you must encode
    # the "friendly from" name using MIME encoded-word syntax, as described
    # in [Sending raw email using the Amazon SES
    # API](https://docs.aws.amazon.com/ses/latest/dg/send-email-raw.html).
    # For more information about Punycode, see [RFC
    # 3492](http://tools.ietf.org/html/rfc3492).
    #
    # If you specify the `Source` parameter and have feedback forwarding
    # enabled, then bounces and complaints are sent to this email address.
    # This takes precedence over any Return-Path header that you might
    # include in the raw text of the message.
    member source : ::String, "Source",
      query: {key: "Source", kind: :scalar}

    # A list of destinations for the message, consisting of To:, CC:, and
    # BCC: addresses.
    member destinations : ::Array(::String), "Destinations",
      query: {key: "Destinations", kind: :list}

    # **Required.**
    # The raw email message itself. The message has to meet the following
    # criteria:
    #
    # - The message has to contain a header and a body, separated by a blank
    #   line.
    # - All of the required header fields must be present in the message.
    # - Each part of a multipart MIME message must be formatted properly.
    # - Attachments must be of a content type that Amazon SES supports. For
    #   a list on unsupported content types, see [Unsupported Attachment
    #   Types](https://docs.aws.amazon.com/ses/latest/dg/mime-types.html) in
    #   the *Amazon SES Developer Guide*.
    # - The entire message must be base64-encoded.
    # - If any of the MIME parts in your message contain content that is
    #   outside of the 7-bit ASCII character range, we highly recommend that
    #   you encode that content. For more information, see [Sending Raw
    #   Email](https://docs.aws.amazon.com/ses/latest/dg/send-email-raw.html)
    #   in the *Amazon SES Developer Guide*.
    # - Per [RFC
    #   5321](https://tools.ietf.org/html/rfc5321#section-4.5.3.1.6), the
    #   maximum length of each line of text, including the , must not exceed
    #   1,000 characters.
    member raw_message : AWS::SES::RawMessage, "RawMessage", required: true,
      query: {key: "RawMessage", kind: :nested}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to specify a particular "From" address in the
    # header of the raw email.
    #
    # Instead of using this parameter, you can use the X-header
    # `X-SES-FROM-ARN` in the raw message of the email. If you use both the
    # `FromArn` parameter and the corresponding X-header, Amazon SES uses
    # the value of the `FromArn` parameter.
    #
    # **Note:**
    #
    # For information about when to use this parameter, see the description
    # of `SendRawEmail` in this guide, or see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization-delegate-sender-tasks-email.html).
    member from_arn : ::String, "FromArn",
      query: {key: "FromArn", kind: :scalar}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to send for the email address specified in the
    # `Source` parameter.
    #
    # For example, if the owner of `example.com` (which has ARN
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`) attaches a
    # policy to it that authorizes you to send from `user@example.com`, then
    # you would specify the `SourceArn` to be
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`, and the
    # `Source` to be `user@example.com`.
    #
    # Instead of using this parameter, you can use the X-header
    # `X-SES-SOURCE-ARN` in the raw message of the email. If you use both
    # the `SourceArn` parameter and the corresponding X-header, Amazon SES
    # uses the value of the `SourceArn` parameter.
    #
    # **Note:**
    #
    # For information about when to use this parameter, see the description
    # of `SendRawEmail` in this guide, or see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization-delegate-sender-tasks-email.html).
    member source_arn : ::String, "SourceArn",
      query: {key: "SourceArn", kind: :scalar}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to use the email address specified in the
    # `ReturnPath` parameter.
    #
    # For example, if the owner of `example.com` (which has ARN
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`) attaches a
    # policy to it that authorizes you to use `feedback@example.com`, then
    # you would specify the `ReturnPathArn` to be
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`, and the
    # `ReturnPath` to be `feedback@example.com`.
    #
    # Instead of using this parameter, you can use the X-header
    # `X-SES-RETURN-PATH-ARN` in the raw message of the email. If you use
    # both the `ReturnPathArn` parameter and the corresponding X-header,
    # Amazon SES uses the value of the `ReturnPathArn` parameter.
    #
    # **Note:**
    #
    # For information about when to use this parameter, see the description
    # of `SendRawEmail` in this guide, or see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization-delegate-sender-tasks-email.html).
    member return_path_arn : ::String, "ReturnPathArn",
      query: {key: "ReturnPathArn", kind: :scalar}

    # A list of tags, in the form of name/value pairs, to apply to an email
    # that you send using `SendRawEmail`. Tags correspond to characteristics
    # of the email that you define, so that you can publish email sending
    # events.
    member tags : ::Array(AWS::SES::MessageTag), "Tags",
      query: {key: "Tags", kind: :list}

    # The name of the configuration set to use when you send an email using
    # `SendRawEmail`.
    member configuration_set_name : ::String, "ConfigurationSetName",
      query: {key: "ConfigurationSetName", kind: :scalar}

    define_shape_methods
  end

  # Represents a unique message ID.
  class SendRawEmailResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The unique message identifier returned from the `SendRawEmail` action.
    member message_id : ::String, "MessageId", required: true,
      xml_read: {name: "MessageId", kind: :read_text}

    define_shape_methods
  end

  # Represents a request to send a templated email using Amazon SES. For
  # more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-personalized-email-api.html).
  class SendTemplatedEmailRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The email address that is sending the email. This email address must
    # be either individually verified with Amazon SES, or from a domain that
    # has been verified with Amazon SES. For information about verifying
    # identities, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html).
    #
    # If you are sending on behalf of another user and have been permitted
    # to do so by a sending authorization policy, then you must also specify
    # the `SourceArn` parameter. For more information about sending
    # authorization, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    #
    # **Note:**
    #
    # Amazon SES does not support the SMTPUTF8 extension, as described in
    # [RFC6531](https://tools.ietf.org/html/rfc6531). for this reason, The
    # email address string must be 7-bit ASCII. If you want to send to or
    # from email addresses that contain Unicode characters in the domain
    # part of an address, you must encode the domain using Punycode.
    # Punycode is not permitted in the local part of the email address (the
    # part before the @ sign) nor in the "friendly from" name. If you want
    # to use Unicode characters in the "friendly from" name, you must encode
    # the "friendly from" name using MIME encoded-word syntax, as described
    # in [Sending raw email using the Amazon SES
    # API](https://docs.aws.amazon.com/ses/latest/dg/send-email-raw.html).
    # For more information about Punycode, see [RFC
    # 3492](http://tools.ietf.org/html/rfc3492).
    member source : ::String, "Source", required: true,
      query: {key: "Source", kind: :scalar}

    # **Required.**
    # The destination for this email, composed of To:, CC:, and BCC: fields.
    # A Destination can include up to 50 recipients across these three
    # fields.
    member destination : AWS::SES::Destination, "Destination", required: true,
      query: {key: "Destination", kind: :nested}

    # The reply-to email address(es) for the message. If the recipient
    # replies to the message, each reply-to address receives the reply.
    member reply_to_addresses : ::Array(::String), "ReplyToAddresses",
      query: {key: "ReplyToAddresses", kind: :list}

    # The email address that bounces and complaints are forwarded to when
    # feedback forwarding is enabled. If the message cannot be delivered to
    # the recipient, then an error message is returned from the recipient's
    # ISP; this message is forwarded to the email address specified by the
    # `ReturnPath` parameter. The `ReturnPath` parameter is never
    # overwritten. This email address must be either individually verified
    # with Amazon SES, or from a domain that has been verified with Amazon
    # SES.
    member return_path : ::String, "ReturnPath",
      query: {key: "ReturnPath", kind: :scalar}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to send for the email address specified in the
    # `Source` parameter.
    #
    # For example, if the owner of `example.com` (which has ARN
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`) attaches a
    # policy to it that authorizes you to send from `user@example.com`, then
    # you would specify the `SourceArn` to be
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`, and the
    # `Source` to be `user@example.com`.
    #
    # For more information about sending authorization, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    member source_arn : ::String, "SourceArn",
      query: {key: "SourceArn", kind: :scalar}

    # This parameter is used only for sending authorization. It is the ARN
    # of the identity that is associated with the sending authorization
    # policy that permits you to use the email address specified in the
    # `ReturnPath` parameter.
    #
    # For example, if the owner of `example.com` (which has ARN
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`) attaches a
    # policy to it that authorizes you to use `feedback@example.com`, then
    # you would specify the `ReturnPathArn` to be
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`, and the
    # `ReturnPath` to be `feedback@example.com`.
    #
    # For more information about sending authorization, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/sending-authorization.html).
    member return_path_arn : ::String, "ReturnPathArn",
      query: {key: "ReturnPathArn", kind: :scalar}

    # A list of tags, in the form of name/value pairs, to apply to an email
    # that you send using `SendTemplatedEmail`. Tags correspond to
    # characteristics of the email that you define, so that you can publish
    # email sending events.
    member tags : ::Array(AWS::SES::MessageTag), "Tags",
      query: {key: "Tags", kind: :list}

    # The name of the configuration set to use when you send an email using
    # `SendTemplatedEmail`.
    member configuration_set_name : ::String, "ConfigurationSetName",
      query: {key: "ConfigurationSetName", kind: :scalar}

    # **Required.**
    # The template to use when sending this email.
    member template : ::String, "Template", required: true,
      query: {key: "Template", kind: :scalar}

    # The ARN of the template to use when sending this email.
    member template_arn : ::String, "TemplateArn",
      query: {key: "TemplateArn", kind: :scalar}

    # **Required.**
    # A list of replacement values to apply to the template. This parameter
    # is a JSON object, typically consisting of key-value pairs in which the
    # keys correspond to replacement tags in the email template.
    member template_data : ::String, "TemplateData", required: true,
      query: {key: "TemplateData", kind: :scalar}

    define_shape_methods
  end

  class SendTemplatedEmailResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The unique message identifier returned from the `SendTemplatedEmail`
    # action.
    member message_id : ::String, "MessageId", required: true,
      xml_read: {name: "MessageId", kind: :read_text}

    define_shape_methods
  end

  # Represents a request to set a receipt rule set as the active receipt
  # rule set. You use receipt rule sets to receive email with Amazon SES.
  # For more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class SetActiveReceiptRuleSetRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The name of the receipt rule set to make active. Setting this value to
    # null disables all email receiving.
    member rule_set_name : ::String, "RuleSetName",
      query: {key: "RuleSetName", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class SetActiveReceiptRuleSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to enable or disable Amazon SES Easy DKIM signing
  # for an identity. For more information about setting up Easy DKIM, see
  # the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-email-authentication-dkim-easy.html).
  class SetIdentityDkimEnabledRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identity for which DKIM signing should be enabled or disabled.
    member identity : ::String, "Identity", required: true,
      query: {key: "Identity", kind: :scalar}

    # **Required.**
    # Sets whether DKIM signing is enabled for an identity. Set to `true` to
    # enable DKIM signing for this identity; `false` to disable it.
    member dkim_enabled : ::Bool, "DkimEnabled", required: true,
      query: {key: "DkimEnabled", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class SetIdentityDkimEnabledResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to enable or disable whether Amazon SES forwards
  # you bounce and complaint notifications through email. For information
  # about email feedback forwarding, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity-using-notifications-email.html).
  class SetIdentityFeedbackForwardingEnabledRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identity for which to set bounce and complaint notification
    # forwarding. Examples: `user@example.com`, `example.com`.
    member identity : ::String, "Identity", required: true,
      query: {key: "Identity", kind: :scalar}

    # **Required.**
    # Sets whether Amazon SES forwards bounce and complaint notifications as
    # email. `true` specifies that Amazon SES forwards bounce and complaint
    # notifications as email, in addition to any Amazon SNS topic publishing
    # otherwise specified. `false` specifies that Amazon SES publishes
    # bounce and complaint notifications only through Amazon SNS. This value
    # can only be set to `false` when Amazon SNS topics are set for both
    # `Bounce` and `Complaint` notification types.
    member forwarding_enabled : ::Bool, "ForwardingEnabled", required: true,
      query: {key: "ForwardingEnabled", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class SetIdentityFeedbackForwardingEnabledResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to set whether Amazon SES includes the original
  # email headers in the Amazon SNS notifications of a specified type. For
  # information about notifications, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity-using-notifications-sns.html).
  class SetIdentityHeadersInNotificationsEnabledRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identity for which to enable or disable headers in notifications.
    # Examples: `user@example.com`, `example.com`.
    member identity : ::String, "Identity", required: true,
      query: {key: "Identity", kind: :scalar}

    # **Required.**
    # The notification type for which to enable or disable headers in
    # notifications.
    member notification_type : (AWS::SES::NotificationType | ::String), "NotificationType", required: true,
      query: {key: "NotificationType", kind: :scalar}

    # **Required.**
    # Sets whether Amazon SES includes the original email headers in Amazon
    # SNS notifications of the specified notification type. A value of
    # `true` specifies that Amazon SES includes headers in notifications,
    # and a value of `false` specifies that Amazon SES does not include
    # headers in notifications.
    #
    # This value can only be set when `NotificationType` is already set to
    # use a particular Amazon SNS topic.
    member enabled : ::Bool, "Enabled", required: true,
      query: {key: "Enabled", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class SetIdentityHeadersInNotificationsEnabledResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to enable or disable the Amazon SES custom MAIL
  # FROM domain setup for a verified identity. For information about using a
  # custom MAIL FROM domain, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/mail-from.html).
  class SetIdentityMailFromDomainRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The verified identity.
    member identity : ::String, "Identity", required: true,
      query: {key: "Identity", kind: :scalar}

    # The custom MAIL FROM domain for the verified identity to use. The MAIL
    # FROM domain must 1) be a subdomain of the verified identity, 2) not be
    # used in a "From" address if the MAIL FROM domain is the destination of
    # email feedback forwarding (for more information, see the [Amazon SES
    # Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/mail-from.html)), and
    # 3) not be used to receive emails. A value of `null` disables the
    # custom MAIL FROM setting for the identity.
    member mail_from_domain : ::String, "MailFromDomain",
      query: {key: "MailFromDomain", kind: :scalar}

    # The action for Amazon SES to take if it cannot successfully read the
    # required MX record when you send an email. If you choose
    # `UseDefaultValue`, Amazon SES uses amazonses.com (or a subdomain of
    # that) as the MAIL FROM domain. If you choose `RejectMessage`, Amazon
    # SES returns a `MailFromDomainNotVerified` error and not send the
    # email.
    #
    # The action specified in `BehaviorOnMXFailure` is taken when the custom
    # MAIL FROM domain setup is in the `Pending`, `Failed`, and
    # `TemporaryFailure` states.
    member behavior_on_mx_failure : (AWS::SES::BehaviorOnMXFailure | ::String), "BehaviorOnMXFailure",
      query: {key: "BehaviorOnMXFailure", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class SetIdentityMailFromDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to specify the Amazon SNS topic to which Amazon SES
  # publishes bounce, complaint, or delivery notifications for emails sent
  # with that identity as the source. For information about Amazon SES
  # notifications, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity-using-notifications-sns.html).
  class SetIdentityNotificationTopicRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The identity (email address or domain) for the Amazon SNS topic.
    #
    # **Important:**
    #
    # You can only specify a verified identity for this parameter.
    #
    # You can specify an identity by using its name or by using its Amazon
    # Resource Name (ARN). The following examples are all valid identities:
    # `sender@example.com`, `example.com`,
    # `arn:aws:ses:us-east-1:123456789012:identity/example.com`.
    member identity : ::String, "Identity", required: true,
      query: {key: "Identity", kind: :scalar}

    # **Required.**
    # The type of notifications that are published to the specified Amazon
    # SNS topic.
    member notification_type : (AWS::SES::NotificationType | ::String), "NotificationType", required: true,
      query: {key: "NotificationType", kind: :scalar}

    # The Amazon Resource Name (ARN) of the Amazon SNS topic. If the
    # parameter is omitted from the request or a null value is passed,
    # `SnsTopic` is cleared and publishing is disabled.
    member sns_topic : ::String, "SnsTopic",
      query: {key: "SnsTopic", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class SetIdentityNotificationTopicResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to set the position of a receipt rule in a receipt
  # rule set. You use receipt rule sets to receive email with Amazon SES.
  # For more information, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class SetReceiptRulePositionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the receipt rule set that contains the receipt rule to
    # reposition.
    member rule_set_name : ::String, "RuleSetName", required: true,
      query: {key: "RuleSetName", kind: :scalar}

    # **Required.**
    # The name of the receipt rule to reposition.
    member rule_name : ::String, "RuleName", required: true,
      query: {key: "RuleName", kind: :scalar}

    # The name of the receipt rule after which to place the specified
    # receipt rule.
    member after : ::String, "After",
      query: {key: "After", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class SetReceiptRulePositionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # When included in a receipt rule, this action terminates the evaluation
  # of the receipt rule set and, optionally, publishes a notification to
  # Amazon Simple Notification Service (Amazon SNS).
  #
  # For information about setting a stop action in a receipt rule, see the
  # [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-action-stop.html).
  class StopAction
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The scope of the StopAction. The only acceptable value is `RuleSet`.
    member scope : (AWS::SES::StopScope | ::String), "Scope", required: true,
      query: {key: "Scope", kind: :scalar},
      xml_read: {name: "Scope", kind: :enum}

    # The Amazon Resource Name (ARN) of the Amazon SNS topic to notify when
    # the stop action is taken. You can find the ARN of a topic by using the
    # [ListTopics](https://docs.aws.amazon.com/sns/latest/api/API_ListTopics.html)
    # Amazon SNS operation.
    #
    # For more information about Amazon SNS topics, see the [Amazon SNS
    # Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html).
    member topic_arn : ::String, "TopicArn",
      query: {key: "TopicArn", kind: :scalar},
      xml_read: {name: "TopicArn", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::StopScope, StopScope,
    {RuleSet, "RuleSet", ""},
  )

  # The content of the email, composed of a subject line and either an HTML
  # part or a text-only part.
  class Template
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the template. You use this name when you send email using
    # the `SendTemplatedEmail` or `SendBulkTemplatedEmail` operations.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar},
      xml_read: {name: "TemplateName", kind: :read_text}

    # The subject line of the email.
    member subject_part : ::String, "SubjectPart",
      query: {key: "SubjectPart", kind: :scalar},
      xml_read: {name: "SubjectPart", kind: :read_text}

    # The email body that is visible to recipients whose email clients do
    # not display HTML content.
    member text_part : ::String, "TextPart",
      query: {key: "TextPart", kind: :scalar},
      xml_read: {name: "TextPart", kind: :read_text}

    # The HTML body of the email.
    member html_part : ::String, "HtmlPart",
      query: {key: "HtmlPart", kind: :scalar},
      xml_read: {name: "HtmlPart", kind: :read_text}

    define_shape_methods
  end

  class TemplateDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member template_name : ::String, "TemplateName",
      xml_read: {name: "TemplateName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the Template object you specified does not exist in your
  # Amazon SES account.
  class TemplateDoesNotExistException < ServiceError
    query_error TemplateDoesNotExistExceptionPayload
  end

  # Contains information about an email template.
  class TemplateMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The name of the template.
    member name : ::String, "Name",
      xml_read: {name: "Name", kind: :read_text}

    # The time and date the template was created.
    member created_timestamp : ::Time, "CreatedTimestamp",
      xml_read: {name: "CreatedTimestamp", kind: :read_time}

    define_shape_methods
  end

  class TestRenderTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the template to render.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    # **Required.**
    # A list of replacement values to apply to the template. This parameter
    # is a JSON object, typically consisting of key-value pairs in which the
    # keys correspond to replacement tags in the email template.
    member template_data : ::String, "TemplateData", required: true,
      query: {key: "TemplateData", kind: :scalar}

    define_shape_methods
  end

  class TestRenderTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The complete MIME message rendered by applying the data in the
    # TemplateData parameter to the template specified in the TemplateName
    # parameter.
    member rendered_template : ::String, "RenderedTemplate",
      xml_read: {name: "RenderedTemplate", kind: :read_text}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::TlsPolicy, TlsPolicy,
    {Require, "Require", ""},
    {Optional, "Optional", ""},
  )

  # A domain that is used to redirect email recipients to an Amazon
  # SES-operated domain. This domain captures open and click events
  # generated by Amazon SES emails.
  #
  # For more information, see [Configuring Custom Domains to Handle Open and
  # Click
  # Tracking](https://docs.aws.amazon.com/ses/latest/dg/configure-custom-open-click-domains.html)
  # in the *Amazon SES Developer Guide*.
  class TrackingOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The custom subdomain that is used to redirect email recipients to the
    # Amazon SES event tracking domain.
    member custom_redirect_domain : ::String, "CustomRedirectDomain",
      query: {key: "CustomRedirectDomain", kind: :scalar},
      xml_read: {name: "CustomRedirectDomain", kind: :read_text}

    define_shape_methods
  end

  class TrackingOptionsAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that a TrackingOptions object already exists in the
    # specified configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName",
      xml_read: {name: "ConfigurationSetName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the configuration set you specified already contains a
  # TrackingOptions object.
  class TrackingOptionsAlreadyExistsException < ServiceError
    query_error TrackingOptionsAlreadyExistsExceptionPayload
  end

  class TrackingOptionsDoesNotExistExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Indicates that a TrackingOptions object does not exist in the
    # specified configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName",
      xml_read: {name: "ConfigurationSetName", kind: :read_text}

    define_shape_methods
  end

  # Indicates that the TrackingOptions object you specified does not exist.
  class TrackingOptionsDoesNotExistException < ServiceError
    query_error TrackingOptionsDoesNotExistExceptionPayload
  end

  # Represents a request to enable or disable the email sending capabilities
  # for your entire Amazon SES account.
  class UpdateAccountSendingEnabledRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # Describes whether email sending is enabled or disabled for your Amazon
    # SES account in the current Amazon Web Services Region.
    member enabled : ::Bool, "Enabled",
      query: {key: "Enabled", kind: :scalar}

    define_shape_methods
  end

  # Represents a request to update the event destination of a configuration
  # set. Configuration sets enable you to publish email sending events. For
  # information about using configuration sets, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/monitor-sending-activity.html).
  class UpdateConfigurationSetEventDestinationRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set that contains the event destination.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    # **Required.**
    # The event destination object.
    member event_destination : AWS::SES::EventDestination, "EventDestination", required: true,
      query: {key: "EventDestination", kind: :nested}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class UpdateConfigurationSetEventDestinationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to modify the reputation metric publishing settings
  # for a configuration set.
  class UpdateConfigurationSetReputationMetricsEnabledRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set to update.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    # **Required.**
    # Describes whether or not Amazon SES publishes reputation metrics for
    # the configuration set, such as bounce and complaint rates, to Amazon
    # CloudWatch.
    member enabled : ::Bool, "Enabled", required: true,
      query: {key: "Enabled", kind: :scalar}

    define_shape_methods
  end

  # Represents a request to enable or disable the email sending capabilities
  # for a specific configuration set.
  class UpdateConfigurationSetSendingEnabledRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set to update.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    # **Required.**
    # Describes whether email sending is enabled or disabled for the
    # configuration set.
    member enabled : ::Bool, "Enabled", required: true,
      query: {key: "Enabled", kind: :scalar}

    define_shape_methods
  end

  # Represents a request to update the tracking options for a configuration
  # set.
  class UpdateConfigurationSetTrackingOptionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true,
      query: {key: "ConfigurationSetName", kind: :scalar}

    # **Required.**
    member tracking_options : AWS::SES::TrackingOptions, "TrackingOptions", required: true,
      query: {key: "TrackingOptions", kind: :nested}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class UpdateConfigurationSetTrackingOptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # Represents a request to update an existing custom verification email
  # template.
  class UpdateCustomVerificationEmailTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the custom verification email template to update.
    member template_name : ::String, "TemplateName", required: true,
      query: {key: "TemplateName", kind: :scalar}

    # The email address that the custom verification email is sent from.
    member from_email_address : ::String, "FromEmailAddress",
      query: {key: "FromEmailAddress", kind: :scalar}

    # The subject line of the custom verification email.
    member template_subject : ::String, "TemplateSubject",
      query: {key: "TemplateSubject", kind: :scalar}

    # The content of the custom verification email. The total size of the
    # email must be less than 10 MB. The message body may contain HTML, with
    # some limitations. For more information, see [Custom Verification Email
    # Frequently Asked
    # Questions](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom)
    # in the *Amazon SES Developer Guide*.
    member template_content : ::String, "TemplateContent",
      query: {key: "TemplateContent", kind: :scalar}

    # The URL that the recipient of the verification email is sent to if his
    # or her address is successfully verified.
    member success_redirection_url : ::String, "SuccessRedirectionURL",
      query: {key: "SuccessRedirectionURL", kind: :scalar}

    # The URL that the recipient of the verification email is sent to if his
    # or her address is not successfully verified.
    member failure_redirection_url : ::String, "FailureRedirectionURL",
      query: {key: "FailureRedirectionURL", kind: :scalar}

    define_shape_methods
  end

  # Represents a request to update a receipt rule. You use receipt rules to
  # receive email with Amazon SES. For more information, see the [Amazon SES
  # Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-concepts.html).
  class UpdateReceiptRuleRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the receipt rule set that the receipt rule belongs to.
    member rule_set_name : ::String, "RuleSetName", required: true,
      query: {key: "RuleSetName", kind: :scalar}

    # **Required.**
    # A data structure that contains the updated receipt rule information.
    member rule : AWS::SES::ReceiptRule, "Rule", required: true,
      query: {key: "Rule", kind: :nested}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class UpdateReceiptRuleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  class UpdateTemplateRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member template : AWS::SES::Template, "Template", required: true,
      query: {key: "Template", kind: :nested}

    define_shape_methods
  end

  class UpdateTemplateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SES::VerificationStatus, VerificationStatus,
    {Pending, "Pending", ""},
    {Success, "Success", ""},
    {Failed, "Failed", ""},
    {TemporaryFailure, "TemporaryFailure", ""},
    {NotStarted, "NotStarted", ""},
  )

  # Represents a request to generate the CNAME records needed to set up Easy
  # DKIM with Amazon SES. For more information about setting up Easy DKIM,
  # see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-email-authentication-dkim-easy.html).
  class VerifyDomainDkimRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the domain to be verified for Easy DKIM signing.
    member domain : ::String, "Domain", required: true,
      query: {key: "Domain", kind: :scalar}

    define_shape_methods
  end

  # Returns CNAME records that you must publish to the DNS server of your
  # domain to set up Easy DKIM with Amazon SES.
  class VerifyDomainDkimResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A set of character strings that represent the domain's identity. If
    # the identity is an email address, the tokens represent the domain of
    # that address.
    #
    # Using these tokens, you need to create DNS CNAME records that point to
    # DKIM public keys that are hosted by Amazon SES. Amazon Web Services
    # eventually detects that you've updated your DNS records. This
    # detection process might take up to 72 hours. After successful
    # detection, Amazon SES is able to DKIM-sign email originating from that
    # domain. (This only applies to domain identities, not email address
    # identities.)
    #
    # For more information about creating DNS records using DKIM tokens, see
    # the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/dg/send-email-authentication-dkim-easy.html).
    member dkim_tokens : ::Array(::String), "DkimTokens", required: true,
      xml_read: {name: "DkimTokens", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Represents a request to begin Amazon SES domain verification and to
  # generate the TXT records that you must publish to the DNS server of your
  # domain to complete the verification. For information about domain
  # verification, see the [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#verify-domain-procedure).
  class VerifyDomainIdentityRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The domain to be verified.
    member domain : ::String, "Domain", required: true,
      query: {key: "Domain", kind: :scalar}

    define_shape_methods
  end

  # Returns a TXT record that you must publish to the DNS server of your
  # domain to complete domain verification with Amazon SES.
  class VerifyDomainIdentityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A TXT record that you must place in the DNS settings of the domain to
    # complete domain verification with Amazon SES.
    #
    # As Amazon SES searches for the TXT record, the domain's verification
    # status is "Pending". When Amazon SES detects the record, the domain's
    # verification status changes to "Success". If Amazon SES is unable to
    # detect the record within 72 hours, the domain's verification status
    # changes to "Failed." In that case, to verify the domain, you must
    # restart the verification process from the beginning. The domain's
    # verification status also changes to "Success" when it is DKIM
    # verified.
    member verification_token : ::String, "VerificationToken", required: true,
      xml_read: {name: "VerificationToken", kind: :read_text}

    define_shape_methods
  end

  # Represents a request to begin email address verification with Amazon
  # SES. For information about email address verification, see the [Amazon
  # SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#verify-email-addresses-procedure).
  class VerifyEmailAddressRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The email address to be verified.
    member email_address : ::String, "EmailAddress", required: true,
      query: {key: "EmailAddress", kind: :scalar}

    define_shape_methods
  end

  # Represents a request to begin email address verification with Amazon
  # SES. For information about email address verification, see the [Amazon
  # SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#verify-email-addresses-procedure).
  class VerifyEmailIdentityRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The email address to be verified.
    member email_address : ::String, "EmailAddress", required: true,
      query: {key: "EmailAddress", kind: :scalar}

    define_shape_methods
  end

  # An empty element returned on a successful request.
  class VerifyEmailIdentityResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    define_shape_methods
  end

  # When included in a receipt rule, this action calls Amazon WorkMail and,
  # optionally, publishes a notification to Amazon Simple Notification
  # Service (Amazon SNS). It usually isn't necessary to set this up
  # manually, because Amazon WorkMail adds the rule automatically during its
  # setup procedure.
  #
  # For information using a receipt rule to call Amazon WorkMail, see the
  # [Amazon SES Developer
  # Guide](https://docs.aws.amazon.com/ses/latest/dg/receiving-email-action-workmail.html).
  class WorkmailAction
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon WorkMail organization.
    # Amazon WorkMail ARNs use the following format:
    #
    # `arn:aws:workmail:::organization/`
    #
    # You can find the ID of your organization by using the
    # [ListOrganizations](https://docs.aws.amazon.com/workmail/latest/APIReference/API_ListOrganizations.html)
    # operation in Amazon WorkMail. Amazon WorkMail organization IDs begin
    # with "`m-`", followed by a string of alphanumeric characters.
    #
    # For information about Amazon WorkMail organizations, see the [Amazon
    # WorkMail Administrator
    # Guide](https://docs.aws.amazon.com/workmail/latest/adminguide/organizations_overview.html).
    member organization_arn : ::String, "OrganizationArn", required: true,
      query: {key: "OrganizationArn", kind: :scalar},
      xml_read: {name: "OrganizationArn", kind: :read_text}

    # The Amazon Resource Name (ARN) of the Amazon SNS topic to notify when
    # the WorkMail action is called. You can find the ARN of a topic by
    # using the
    # [ListTopics](https://docs.aws.amazon.com/sns/latest/api/API_ListTopics.html)
    # operation in Amazon SNS.
    #
    # For more information about Amazon SNS topics, see the [Amazon SNS
    # Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html).
    member topic_arn : ::String, "TopicArn",
      query: {key: "TopicArn", kind: :scalar},
      xml_read: {name: "TopicArn", kind: :read_text}

    define_shape_methods
  end
end
