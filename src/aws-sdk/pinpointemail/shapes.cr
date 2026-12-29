require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PinpointEmail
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

  # The action that you want Amazon Pinpoint to take if it can't read the
  # required MX record for a custom MAIL FROM domain. When you set this
  # value to `UseDefaultValue`, Amazon Pinpoint uses *amazonses.com* as the
  # MAIL FROM domain. When you set this value to `RejectMessage`, Amazon
  # Pinpoint returns a `MailFromDomainNotVerified` error, and doesn't
  # attempt to deliver the email.
  #
  # These behaviors are taken when the custom MAIL FROM domain configuration
  # is in the `Pending`, `Failed`, and `TemporaryFailure` states.
  ::AWS::Core.define_aws_enum(::AWS::PinpointEmail::BehaviorOnMxFailure, BehaviorOnMxFailure,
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

    # The time when the blacklisting event occurred, shown in Unix time
    # format.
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
    member text : AWS::PinpointEmail::Content, "Text"

    # An object that represents the version of the message that is displayed
    # in email clients that support HTML. HTML messages can include
    # formatted text, hyperlinks, images, and more.
    member html : AWS::PinpointEmail::Content, "Html"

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
    member dimension_configurations : ::Array(AWS::PinpointEmail::CloudWatchDimensionConfiguration), "DimensionConfigurations", required: true

    define_shape_methods
  end

  # An object that defines the dimension configuration to use when you send
  # Amazon Pinpoint email events to Amazon CloudWatch.
  class CloudWatchDimensionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an Amazon CloudWatch dimension associated with an email
    # sending metric. The name has to meet the following criteria:
    #
    # - It can only contain ASCII letters (a-z, A-Z), numbers (0-9),
    #   underscores (_), or dashes (-).
    # - It can contain no more than 256 characters.
    member dimension_name : ::String, "DimensionName", required: true

    # **Required.**
    # The location where Amazon Pinpoint finds the value of a dimension to
    # publish to Amazon CloudWatch. If you want Amazon Pinpoint to use the
    # message tags that you specify using an X-SES-MESSAGE-TAGS header or a
    # parameter to the SendEmail/SendRawEmail API, choose `messageTag`. If
    # you want Amazon Pinpoint to use your own email headers, choose
    # `emailHeader`. If you want Amazon Pinpoint to use link tags, choose
    # `linkTags`.
    member dimension_value_source : (AWS::PinpointEmail::DimensionValueSource | ::String), "DimensionValueSource", converter: AWS::PinpointEmail::Converters::DimensionValueSource, required: true

    # **Required.**
    # The default value of the dimension that is published to Amazon
    # CloudWatch if you don't provide the value of the dimension when you
    # send an email. This value has to meet the following criteria:
    #
    # - It can only contain ASCII letters (a-z, A-Z), numbers (0-9),
    #   underscores (_), or dashes (-).
    # - It can contain no more than 256 characters.
    member default_dimension_value : ::String, "DefaultDimensionValue", required: true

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
    # SMTP protocol, Amazon Pinpoint uses 7-bit ASCII by default. If the
    # text includes characters outside of the ASCII range, you have to
    # specify a character set. For example, you could specify `UTF-8`,
    # `ISO-8859-1`, or `Shift_JIS`.
    member charset : ::String, "Charset"

    define_shape_methods
  end

  # A request to add an event destination to a configuration set.
  class CreateConfigurationSetEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set that you want to add an event
    # destination to.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # **Required.**
    # A name that identifies the event destination within the configuration
    # set.
    member event_destination_name : ::String, "EventDestinationName", required: true

    # **Required.**
    # An object that defines the event destination.
    member event_destination : AWS::PinpointEmail::EventDestinationDefinition, "EventDestination", required: true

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
    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # An object that defines the open and click tracking options for emails
    # that you send using the configuration set.
    member tracking_options : AWS::PinpointEmail::TrackingOptions, "TrackingOptions"

    # An object that defines the dedicated IP pool that is used to send
    # emails that you send using the configuration set.
    member delivery_options : AWS::PinpointEmail::DeliveryOptions, "DeliveryOptions"

    # An object that defines whether or not Amazon Pinpoint collects
    # reputation metrics for the emails that you send that use the
    # configuration set.
    member reputation_options : AWS::PinpointEmail::ReputationOptions, "ReputationOptions"

    # An object that defines whether or not Amazon Pinpoint can send email
    # that you send using the configuration set.
    member sending_options : AWS::PinpointEmail::SendingOptions, "SendingOptions"

    # An array of objects that define the tags (keys and values) that you
    # want to associate with the configuration set.
    member tags : ::Array(AWS::PinpointEmail::Tag), "Tags"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class CreateConfigurationSetResponse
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
    member tags : ::Array(AWS::PinpointEmail::Tag), "Tags"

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
  # contains the content that you plan to send to your customers. Amazon
  # Pinpoint then sends that message to special email addresses spread
  # across several major email providers. After about 24 hours, the test is
  # complete, and you can use the `GetDeliverabilityTestReport` operation to
  # view the results of the test.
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
    member content : AWS::PinpointEmail::EmailContent, "Content", required: true

    # An array of objects that define the tags (keys and values) that you
    # want to associate with the predictive inbox placement test.
    member tags : ::Array(AWS::PinpointEmail::Tag), "Tags"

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
    # 24 hours of creating the test. If the status is `COMPLETE`, then the
    # test is finished, and you can use the `GetDeliverabilityTestReport` to
    # view the results of the test.
    member deliverability_test_status : (AWS::PinpointEmail::DeliverabilityTestStatus | ::String), "DeliverabilityTestStatus", converter: AWS::PinpointEmail::Converters::DeliverabilityTestStatus, required: true

    define_shape_methods
  end

  # A request to begin the verification process for an email identity (an
  # email address or domain).
  class CreateEmailIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email address or domain that you want to verify.
    member email_identity : ::String, "EmailIdentity", required: true

    # An array of objects that define the tags (keys and values) that you
    # want to associate with the email identity.
    member tags : ::Array(AWS::PinpointEmail::Tag), "Tags"

    define_shape_methods
  end

  # If the email identity is a domain, this object contains tokens that you
  # can use to create a set of CNAME records. To sucessfully verify your
  # domain, you have to add these records to the DNS configuration for your
  # domain.
  #
  # If the email identity is an email address, this object is empty.
  class CreateEmailIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email identity type.
    member identity_type : (AWS::PinpointEmail::IdentityType | ::String), "IdentityType", converter: AWS::PinpointEmail::Converters::IdentityType

    # Specifies whether or not the identity is verified. In Amazon Pinpoint,
    # you can only send email from verified email addresses or domains. For
    # more information about verifying identities, see the [Amazon Pinpoint
    # User
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/userguide/channels-email-manage-verify.html).
    member verified_for_sending_status : ::Bool, "VerifiedForSendingStatus", default: false

    # An object that contains information about the DKIM attributes for the
    # identity. This object includes the tokens that you use to create the
    # CNAME records that are required to complete the DKIM verification
    # process.
    member dkim_attributes : AWS::PinpointEmail::DkimAttributes, "DkimAttributes"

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
    member volume_statistics : AWS::PinpointEmail::VolumeStatistics, "VolumeStatistics"

    # An object that contains inbox placement metrics for a specified day in
    # the analysis period, broken out by the recipient's email provider.
    member domain_isp_placements : ::Array(AWS::PinpointEmail::DomainIspPlacement), "DomainIspPlacements"

    define_shape_methods
  end

  # Contains information about a dedicated IP address that is associated
  # with your Amazon Pinpoint account.
  class DedicatedIp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An IP address that is reserved for use by your Amazon Pinpoint
    # account.
    member ip : ::String, "Ip", required: true

    # **Required.**
    # The warm-up status of a dedicated IP address. The status can have one
    # of the following values:
    #
    # - `IN_PROGRESS` – The IP address isn't ready to use because the
    #   dedicated IP warm-up process is ongoing.
    # - `DONE` – The dedicated IP warm-up process is complete, and the IP
    #   address is ready to use.
    member warmup_status : (AWS::PinpointEmail::WarmupStatus | ::String), "WarmupStatus", converter: AWS::PinpointEmail::Converters::WarmupStatus, required: true

    # **Required.**
    # Indicates how complete the dedicated IP warm-up process is. When this
    # value equals 1, the address has completed the warm-up process and is
    # ready for use.
    member warmup_percentage : ::Int32, "WarmupPercentage", required: true

    # The name of the dedicated IP pool that the IP address is associated
    # with.
    member pool_name : ::String, "PoolName"

    define_shape_methods
  end

  # A request to delete an event destination from a configuration set.
  class DeleteConfigurationSetEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set that contains the event destination
    # that you want to delete.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # **Required.**
    # The name of the event destination that you want to delete.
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
    # The name of the configuration set that you want to delete.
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

  # A request to delete an existing email identity. When you delete an
  # identity, you lose the ability to use Amazon Pinpoint to send email from
  # that identity. You can restore your ability to send email by completing
  # the verification process for the identity again.
  class DeleteEmailIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identity (that is, the email address or domain) that you want to
    # delete from your Amazon Pinpoint account.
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

  # The current status of your Deliverability dashboard subscription. If
  # this value is `PENDING_EXPIRATION`, your subscription is scheduled to
  # expire at the end of the current calendar month.
  ::AWS::Core.define_aws_enum(::AWS::PinpointEmail::DeliverabilityDashboardAccountStatus, DeliverabilityDashboardAccountStatus,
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
    # created, in Unix time format.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The status of the predictive inbox placement test. If the status is
    # `IN_PROGRESS`, then the predictive inbox placement test is currently
    # running. Predictive inbox placement tests are usually complete within
    # 24 hours of creating the test. If the status is `COMPLETE`, then the
    # test is finished, and you can use the `GetDeliverabilityTestReport` to
    # view the results of the test.
    member deliverability_test_status : (AWS::PinpointEmail::DeliverabilityTestStatus | ::String), "DeliverabilityTestStatus", converter: AWS::PinpointEmail::Converters::DeliverabilityTestStatus

    define_shape_methods
  end

  # The status of a predictive inbox placement test. If the status is
  # `IN_PROGRESS`, then the predictive inbox placement test is currently
  # running. Predictive inbox placement tests are usually complete within 24
  # hours of creating the test. If the status is `COMPLETE`, then the test
  # is finished, and you can use the `GetDeliverabilityTestReport` operation
  # to view the results of the test.
  ::AWS::Core.define_aws_enum(::AWS::PinpointEmail::DeliverabilityTestStatus, DeliverabilityTestStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
  )

  # Used to associate a configuration set with a dedicated IP pool.
  class DeliveryOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether messages that use the configuration set are required
    # to use Transport Layer Security (TLS). If the value is `Require`,
    # messages are only delivered if a TLS connection can be established. If
    # the value is `Optional`, messages can be delivered in plain text if a
    # TLS connection can't be established.
    member tls_policy : (AWS::PinpointEmail::TlsPolicy | ::String), "TlsPolicy", converter: AWS::PinpointEmail::Converters::TlsPolicy

    # The name of the dedicated IP pool that you want to associate with the
    # configuration set.
    member sending_pool_name : ::String, "SendingPoolName"

    define_shape_methods
  end

  # An object that describes the recipients for an email.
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

  # The location where Amazon Pinpoint finds the value of a dimension to
  # publish to Amazon CloudWatch. If you want Amazon Pinpoint to use the
  # message tags that you specify using an X-SES-MESSAGE-TAGS header or a
  # parameter to the SendEmail/SendRawEmail API, choose `messageTag`. If you
  # want Amazon Pinpoint to use your own email headers, choose
  # `emailHeader`. If you want Amazon Pinpoint to use link tags, choose
  # `linkTags`.
  ::AWS::Core.define_aws_enum(::AWS::PinpointEmail::DimensionValueSource, DimensionValueSource,
    {MessageTag, "MESSAGE_TAG", ""},
    {EmailHeader, "EMAIL_HEADER", ""},
    {LinkTag, "LINK_TAG", ""},
  )

  # An object that contains information about the DKIM configuration for an
  # email identity.
  class DkimAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the value is `true`, then the messages that Amazon Pinpoint sends
    # from the identity are DKIM-signed. If the value is `false`, then the
    # messages that Amazon Pinpoint sends from the identity aren't
    # DKIM-signed.
    member signing_enabled : ::Bool, "SigningEnabled", default: false

    # Describes whether or not Amazon Pinpoint has successfully located the
    # DKIM records in the DNS records for the domain. The status can be one
    # of the following:
    #
    # - `PENDING` – Amazon Pinpoint hasn't yet located the DKIM records in
    #   the DNS configuration for the domain, but will continue to attempt
    #   to locate them.
    # - `SUCCESS` – Amazon Pinpoint located the DKIM records in the DNS
    #   configuration for the domain and determined that they're correct.
    #   Amazon Pinpoint can now send DKIM-signed email from the identity.
    # - `FAILED` – Amazon Pinpoint was unable to locate the DKIM records
    #   in the DNS settings for the domain, and won't continue to search for
    #   them.
    # - `TEMPORARY_FAILURE` – A temporary issue occurred, which prevented
    #   Amazon Pinpoint from determining the DKIM status for the domain.
    # - `NOT_STARTED` – Amazon Pinpoint hasn't yet started searching for
    #   the DKIM records in the DKIM records for the domain.
    member status : (AWS::PinpointEmail::DkimStatus | ::String), "Status", converter: AWS::PinpointEmail::Converters::DkimStatus

    # A set of unique strings that you use to create a set of CNAME records
    # that you add to the DNS configuration for your domain. When Amazon
    # Pinpoint detects these records in the DNS configuration for your
    # domain, the DKIM authentication process is complete. Amazon Pinpoint
    # usually detects these records within about 72 hours of adding them to
    # the DNS configuration for your domain.
    member tokens : ::Array(::String), "Tokens"

    define_shape_methods
  end

  # The DKIM authentication status of the identity. The status can be one of
  # the following:
  #
  # - `PENDING` – The DKIM verification process was initiated, and Amazon
  #   Pinpoint is still waiting for the required CNAME records to appear in
  #   the DNS configuration for the domain.
  # - `SUCCESS` – The DKIM authentication process completed successfully.
  # - `FAILED` – The DKIM authentication process failed. This can happen
  #   when Amazon Pinpoint fails to find the required CNAME records in the
  #   DNS configuration of the domain.
  # - `TEMPORARY_FAILURE` – A temporary issue is preventing Amazon
  #   Pinpoint from determining the DKIM authentication status of the
  #   domain.
  # - `NOT_STARTED` – The DKIM verification process hasn't been initiated
  #   for the domain.
  ::AWS::Core.define_aws_enum(::AWS::PinpointEmail::DkimStatus, DkimStatus,
    {Pending, "PENDING", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {TemporaryFailure, "TEMPORARY_FAILURE", ""},
    {NotStarted, "NOT_STARTED", ""},
  )

  # An object that contains the deliverability data for a specific campaign.
  # This data is available for a campaign only if the campaign sent email by
  # using a domain that the Deliverability dashboard is enabled for
  # (`PutDeliverabilityDashboardOption` operation).
  class DomainDeliverabilityCampaign
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the campaign. Amazon Pinpoint automatically
    # generates and assigns this identifier to a campaign. This value is not
    # the same as the campaign identifier that Amazon Pinpoint assigns to
    # campaigns that you create and manage by using the Amazon Pinpoint API
    # or the Amazon Pinpoint console.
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

    # The first time, in Unix time format, when the email message was
    # delivered to any recipient's inbox. This value can help you determine
    # how long it took for a campaign to deliver an email message.
    member first_seen_date_time : ::Time, "FirstSeenDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time, in Unix time format, when the email message was
    # delivered to any recipient's inbox. This value can help you determine
    # how long it took for a campaign to deliver an email message.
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

    # A verified domain that’s associated with your AWS account and
    # currently has an active Deliverability dashboard subscription.
    member domain : ::String, "Domain"

    # The date, in Unix time format, when you enabled the Deliverability
    # dashboard for the domain.
    member subscription_start_date : ::Time, "SubscriptionStartDate", converter: AWS::JSON::EpochSecondsConverter

    # An object that contains information about the inbox placement data
    # settings for the domain.
    member inbox_placement_tracking_option : AWS::PinpointEmail::InboxPlacementTrackingOption, "InboxPlacementTrackingOption"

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

  # An object that defines the entire content of the email, including the
  # message headers and the body content. You can create a simple email
  # message, in which you specify the subject and the text and HTML versions
  # of the message body. You can also create raw messages, in which you
  # specify a complete MIME-formatted message. Raw messages can include
  # attachments and custom headers.
  class EmailContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The simple email message. The message consists of a subject and a
    # message body.
    member simple : AWS::PinpointEmail::Message, "Simple"

    # The raw email message. The message has to meet the following criteria:
    #
    # - The message has to contain a header and a body, separated by one
    #   blank line.
    # - All of the required header fields must be present in the message.
    # - Each part of a multipart MIME message must be formatted properly.
    # - If you include attachments, they must be in a file format that
    #   Amazon Pinpoint supports.
    # - The entire message must be Base64 encoded.
    # - If any of the MIME parts in your message contain content that is
    #   outside of the 7-bit ASCII character range, you should encode that
    #   content to ensure that recipients' email clients render the message
    #   properly.
    # - The length of any single line of text in the message can't exceed
    #   1,000 characters. This restriction is defined in [RFC
    #   5321](https://tools.ietf.org/html/rfc5321).
    member raw : AWS::PinpointEmail::RawMessage, "Raw"

    # The template to use for the email message.
    member template : AWS::PinpointEmail::Template, "Template"

    define_shape_methods
  end

  # In Amazon Pinpoint, *events* include message sends, deliveries, opens,
  # clicks, bounces, and complaints. *Event destinations* are places that
  # you can send information about these events to. For example, you can
  # send event data to Amazon SNS to receive notifications when you receive
  # bounces or complaints, or you can use Amazon Kinesis Data Firehose to
  # stream data to Amazon S3 for long-term storage.
  class EventDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name that identifies the event destination.
    member name : ::String, "Name", required: true

    # **Required.**
    # The types of events that Amazon Pinpoint sends to the specified event
    # destinations.
    member matching_event_types : ::Array((AWS::PinpointEmail::EventType | ::String)), "MatchingEventTypes", converter: ::JSON::ArrayConverter(AWS::PinpointEmail::Converters::EventType), required: true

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
    member kinesis_firehose_destination : AWS::PinpointEmail::KinesisFirehoseDestination, "KinesisFirehoseDestination"

    # An object that defines an Amazon CloudWatch destination for email
    # events. You can use Amazon CloudWatch to monitor and gain insights on
    # your email sending metrics.
    member cloud_watch_destination : AWS::PinpointEmail::CloudWatchDestination, "CloudWatchDestination"

    # An object that defines an Amazon SNS destination for email events. You
    # can use Amazon SNS to send notification when certain email events
    # occur.
    member sns_destination : AWS::PinpointEmail::SnsDestination, "SnsDestination"

    # An object that defines a Amazon Pinpoint destination for email events.
    # You can use Amazon Pinpoint events to create attributes in Amazon
    # Pinpoint projects. You can use these attributes to create segments for
    # your campaigns.
    member pinpoint_destination : AWS::PinpointEmail::PinpointDestination, "PinpointDestination"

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

    # An array that specifies which events Amazon Pinpoint should send to
    # the destinations in this `EventDestinationDefinition`.
    member matching_event_types : ::Array((AWS::PinpointEmail::EventType | ::String)), "MatchingEventTypes", converter: ::JSON::ArrayConverter(AWS::PinpointEmail::Converters::EventType)

    # An object that defines an Amazon Kinesis Data Firehose destination for
    # email events. You can use Amazon Kinesis Data Firehose to stream data
    # to other services, such as Amazon S3 and Amazon Redshift.
    member kinesis_firehose_destination : AWS::PinpointEmail::KinesisFirehoseDestination, "KinesisFirehoseDestination"

    # An object that defines an Amazon CloudWatch destination for email
    # events. You can use Amazon CloudWatch to monitor and gain insights on
    # your email sending metrics.
    member cloud_watch_destination : AWS::PinpointEmail::CloudWatchDestination, "CloudWatchDestination"

    # An object that defines an Amazon SNS destination for email events. You
    # can use Amazon SNS to send notification when certain email events
    # occur.
    member sns_destination : AWS::PinpointEmail::SnsDestination, "SnsDestination"

    # An object that defines a Amazon Pinpoint destination for email events.
    # You can use Amazon Pinpoint events to create attributes in Amazon
    # Pinpoint projects. You can use these attributes to create segments for
    # your campaigns.
    member pinpoint_destination : AWS::PinpointEmail::PinpointDestination, "PinpointDestination"

    define_shape_methods
  end

  # An email sending event type. For example, email sends, opens, and
  # bounces are all email events.
  ::AWS::Core.define_aws_enum(::AWS::PinpointEmail::EventType, EventType,
    {Send, "SEND", ""},
    {Reject, "REJECT", ""},
    {Bounce, "BOUNCE", ""},
    {Complaint, "COMPLAINT", ""},
    {Delivery, "DELIVERY", ""},
    {Open, "OPEN", ""},
    {Click, "CLICK", ""},
    {RenderingFailure, "RENDERING_FAILURE", ""},
  )

  # A request to obtain information about the email-sending capabilities of
  # your Amazon Pinpoint account.
  class GetAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # A list of details about the email-sending capabilities of your Amazon
  # Pinpoint account in the current AWS Region.
  class GetAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about the per-day and per-second
    # sending limits for your Amazon Pinpoint account in the current AWS
    # Region.
    member send_quota : AWS::PinpointEmail::SendQuota, "SendQuota"

    # Indicates whether or not email sending is enabled for your Amazon
    # Pinpoint account in the current AWS Region.
    member sending_enabled : ::Bool, "SendingEnabled", default: false

    # Indicates whether or not the automatic warm-up feature is enabled for
    # dedicated IP addresses that are associated with your account.
    member dedicated_ip_auto_warmup_enabled : ::Bool, "DedicatedIpAutoWarmupEnabled", default: false

    # The reputation status of your Amazon Pinpoint account. The status can
    # be one of the following:
    #
    # - `HEALTHY` – There are no reputation-related issues that currently
    #   impact your account.
    # - `PROBATION` – We've identified some issues with your Amazon
    #   Pinpoint account. We're placing your account under review while you
    #   work on correcting these issues.
    # - `SHUTDOWN` – Your account's ability to send email is currently
    #   paused because of an issue with the email sent from your account.
    #   When you correct the issue, you can contact us and request that your
    #   account's ability to send email is resumed.
    member enforcement_status : ::String, "EnforcementStatus"

    # Indicates whether or not your account has production access in the
    # current AWS Region.
    #
    # If the value is `false`, then your account is in the *sandbox*. When
    # your account is in the sandbox, you can only send email to verified
    # identities. Additionally, the maximum number of emails you can send in
    # a 24-hour period (your sending quota) is 200, and the maximum number
    # of emails you can send per second (your maximum sending rate) is 1.
    #
    # If the value is `true`, then your account has production access. When
    # your account has production access, you can send email to any address.
    # The sending quota and maximum sending rate for your account vary based
    # on your specific use case.
    member production_access_enabled : ::Bool, "ProductionAccessEnabled", default: false

    define_shape_methods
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
    # send email using Amazon Pinpoint or Amazon SES.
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
    member blacklist_report : ::Hash(::String, ::Array(AWS::PinpointEmail::BlacklistEntry)), "BlacklistReport", required: true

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
    member event_destinations : ::Array(AWS::PinpointEmail::EventDestination), "EventDestinations"

    define_shape_methods
  end

  # A request to obtain information about a configuration set.
  class GetConfigurationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set that you want to obtain more
    # information about.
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
    member tracking_options : AWS::PinpointEmail::TrackingOptions, "TrackingOptions"

    # An object that defines the dedicated IP pool that is used to send
    # emails that you send using the configuration set.
    member delivery_options : AWS::PinpointEmail::DeliveryOptions, "DeliveryOptions"

    # An object that defines whether or not Amazon Pinpoint collects
    # reputation metrics for the emails that you send that use the
    # configuration set.
    member reputation_options : AWS::PinpointEmail::ReputationOptions, "ReputationOptions"

    # An object that defines whether or not Amazon Pinpoint can send email
    # that you send using the configuration set.
    member sending_options : AWS::PinpointEmail::SendingOptions, "SendingOptions"

    # An array of objects that define the tags (keys and values) that are
    # associated with the configuration set.
    member tags : ::Array(AWS::PinpointEmail::Tag), "Tags"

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
    # with your Amazon Pinpoint account.
    member ip : ::String, "Ip", ignore_serialize: true, required: true, http: {location: :label, wire: "Ip"}

    define_shape_methods
  end

  # Information about a dedicated IP address.
  class GetDedicatedIpResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about a dedicated IP address.
    member dedicated_ip : AWS::PinpointEmail::DedicatedIp, "DedicatedIp"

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
  # your Amazon Pinpoint account.
  class GetDedicatedIpsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of dedicated IP addresses that are reserved for use by your
    # Amazon Pinpoint account.
    member dedicated_ips : ::Array(AWS::PinpointEmail::DedicatedIp), "DedicatedIps"

    # A token that indicates that there are additional dedicated IP
    # addresses to list. To view additional addresses, issue another request
    # to `GetDedicatedIps`, passing this token in the `NextToken` parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Retrieve information about the status of the Deliverability dashboard
  # for your Amazon Pinpoint account. When the Deliverability dashboard is
  # enabled, you gain access to reputation, deliverability, and other
  # metrics for the domains that you use to send email using Amazon
  # Pinpoint. You also gain the ability to perform predictive inbox
  # placement tests.
  #
  # When you use the Deliverability dashboard, you pay a monthly
  # subscription charge, in addition to any other fees that you accrue by
  # using Amazon Pinpoint. For more information about the features and cost
  # of a Deliverability dashboard subscription, see [Amazon Pinpoint
  # Pricing](http://aws.amazon.com/pinpoint/pricing/).
  class GetDeliverabilityDashboardOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # An object that shows the status of the Deliverability dashboard for your
  # Amazon Pinpoint account.
  class GetDeliverabilityDashboardOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether the Deliverability dashboard is enabled for your
    # Amazon Pinpoint account. If this value is `true`, the dashboard is
    # enabled.
    member dashboard_enabled : ::Bool, "DashboardEnabled", default: false, required: true

    # The date, in Unix time format, when your current subscription to the
    # Deliverability dashboard is scheduled to expire, if your subscription
    # is scheduled to expire at the end of the current calendar month. This
    # value is null if you have an active subscription that isn’t due to
    # expire at the end of the month.
    member subscription_expiry_date : ::Time, "SubscriptionExpiryDate", converter: AWS::JSON::EpochSecondsConverter

    # The current status of your Deliverability dashboard subscription. If
    # this value is `PENDING_EXPIRATION`, your subscription is scheduled to
    # expire at the end of the current calendar month.
    member account_status : (AWS::PinpointEmail::DeliverabilityDashboardAccountStatus | ::String), "AccountStatus", converter: AWS::PinpointEmail::Converters::DeliverabilityDashboardAccountStatus

    # An array of objects, one for each verified domain that you use to send
    # email and currently has an active Deliverability dashboard
    # subscription that isn’t scheduled to expire at the end of the
    # current calendar month.
    member active_subscribed_domains : ::Array(AWS::PinpointEmail::DomainDeliverabilityTrackingOption), "ActiveSubscribedDomains"

    # An array of objects, one for each verified domain that you use to send
    # email and currently has an active Deliverability dashboard
    # subscription that's scheduled to expire at the end of the current
    # calendar month.
    member pending_expiration_subscribed_domains : ::Array(AWS::PinpointEmail::DomainDeliverabilityTrackingOption), "PendingExpirationSubscribedDomains"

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
    member deliverability_test_report : AWS::PinpointEmail::DeliverabilityTestReport, "DeliverabilityTestReport", required: true

    # **Required.**
    # An object that specifies how many test messages that were sent during
    # the predictive inbox placement test were delivered to recipients'
    # inboxes, how many were sent to recipients' spam folders, and how many
    # weren't delivered.
    member overall_placement : AWS::PinpointEmail::PlacementStatistics, "OverallPlacement", required: true

    # **Required.**
    # An object that describes how the test email was handled by several
    # email providers, including Gmail, Hotmail, Yahoo, AOL, and others.
    member isp_placements : ::Array(AWS::PinpointEmail::IspPlacement), "IspPlacements", required: true

    # An object that contains the message that you sent when you performed
    # this predictive inbox placement test.
    member message : ::String, "Message"

    # An array of objects that define the tags (keys and values) that are
    # associated with the predictive inbox placement test.
    member tags : ::Array(AWS::PinpointEmail::Tag), "Tags"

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
    # The unique identifier for the campaign. Amazon Pinpoint automatically
    # generates and assigns this identifier to a campaign. This value is not
    # the same as the campaign identifier that Amazon Pinpoint assigns to
    # campaigns that you create and manage by using the Amazon Pinpoint API
    # or the Amazon Pinpoint console.
    member campaign_id : ::String, "CampaignId", ignore_serialize: true, required: true, http: {location: :label, wire: "CampaignId"}

    define_shape_methods
  end

  # An object that contains all the deliverability data for a specific
  # campaign. This data is available for a campaign only if the campaign
  # sent email by using a domain that the Deliverability dashboard is
  # enabled for (`PutDeliverabilityDashboardOption` operation).
  class GetDomainDeliverabilityCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that contains the deliverability data for the campaign.
    member domain_deliverability_campaign : AWS::PinpointEmail::DomainDeliverabilityCampaign, "DomainDeliverabilityCampaign", required: true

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
    member overall_volume : AWS::PinpointEmail::OverallVolume, "OverallVolume", required: true

    # **Required.**
    # An object that contains deliverability metrics for the domain that you
    # specified. This object contains data for each day, starting on the
    # `StartDate` and ending on the `EndDate`.
    member daily_volumes : ::Array(AWS::PinpointEmail::DailyVolume), "DailyVolumes", required: true

    define_shape_methods
  end

  # A request to return details about an email identity.
  class GetEmailIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity that you want to retrieve details for.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    define_shape_methods
  end

  # Details about an email identity.
  class GetEmailIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email identity type.
    member identity_type : (AWS::PinpointEmail::IdentityType | ::String), "IdentityType", converter: AWS::PinpointEmail::Converters::IdentityType

    # The feedback forwarding configuration for the identity.
    #
    # If the value is `true`, Amazon Pinpoint sends you email notifications
    # when bounce or complaint events occur. Amazon Pinpoint sends this
    # notification to the address that you specified in the Return-Path
    # header of the original email.
    #
    # When you set this value to `false`, Amazon Pinpoint sends
    # notifications through other mechanisms, such as by notifying an Amazon
    # SNS topic or another event destination. You're required to have a
    # method of tracking bounces and complaints. If you haven't set up
    # another mechanism for receiving bounce or complaint notifications,
    # Amazon Pinpoint sends an email notification when these events occur
    # (even if this setting is disabled).
    member feedback_forwarding_status : ::Bool, "FeedbackForwardingStatus", default: false

    # Specifies whether or not the identity is verified. In Amazon Pinpoint,
    # you can only send email from verified email addresses or domains. For
    # more information about verifying identities, see the [Amazon Pinpoint
    # User
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/userguide/channels-email-manage-verify.html).
    member verified_for_sending_status : ::Bool, "VerifiedForSendingStatus", default: false

    # An object that contains information about the DKIM attributes for the
    # identity. This object includes the tokens that you use to create the
    # CNAME records that are required to complete the DKIM verification
    # process.
    member dkim_attributes : AWS::PinpointEmail::DkimAttributes, "DkimAttributes"

    # An object that contains information about the Mail-From attributes for
    # the email identity.
    member mail_from_attributes : AWS::PinpointEmail::MailFromAttributes, "MailFromAttributes"

    # An array of objects that define the tags (keys and values) that are
    # associated with the email identity.
    member tags : ::Array(AWS::PinpointEmail::Tag), "Tags"

    define_shape_methods
  end

  # Information about an email identity.
  class IdentityInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email identity type. The identity type can be one of the
    # following:
    #
    # - `EMAIL_ADDRESS` – The identity is an email address.
    # - `DOMAIN` – The identity is a domain.
    # - `MANAGED_DOMAIN` – The identity is a domain that is managed by
    #   AWS.
    member identity_type : (AWS::PinpointEmail::IdentityType | ::String), "IdentityType", converter: AWS::PinpointEmail::Converters::IdentityType

    # The address or domain of the identity.
    member identity_name : ::String, "IdentityName"

    # Indicates whether or not you can send email from the identity.
    #
    # In Amazon Pinpoint, an identity is an email address or domain that you
    # send email from. Before you can send email from an identity, you have
    # to demostrate that you own the identity, and that you authorize Amazon
    # Pinpoint to send email from that identity.
    member sending_enabled : ::Bool, "SendingEnabled", default: false

    define_shape_methods
  end

  # The email identity type. The identity type can be one of the following:
  #
  # - `EMAIL_ADDRESS` – The identity is an email address.
  # - `DOMAIN` – The identity is a domain.
  ::AWS::Core.define_aws_enum(::AWS::PinpointEmail::IdentityType, IdentityType,
    {EmailAddress, "EMAIL_ADDRESS", ""},
    {Domain, "DOMAIN", ""},
    {ManagedDomain, "MANAGED_DOMAIN", ""},
  )

  # An object that contains information about the inbox placement data
  # settings for a verified domain that’s associated with your AWS
  # account. This data is available only if you enabled the Deliverability
  # dashboard for the domain (`PutDeliverabilityDashboardOption` operation).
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
    member placement_statistics : AWS::PinpointEmail::PlacementStatistics, "PlacementStatistics"

    define_shape_methods
  end

  # An object that defines an Amazon Kinesis Data Firehose destination for
  # email events. You can use Amazon Kinesis Data Firehose to stream data to
  # other services, such as Amazon S3 and Amazon Redshift.
  class KinesisFirehoseDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that Amazon Pinpoint
    # uses when sending email events to the Amazon Kinesis Data Firehose
    # stream.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Kinesis Data Firehose
    # stream that Amazon Pinpoint sends email events to.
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

  # A request to obtain a list of configuration sets for your Amazon
  # Pinpoint account in the current AWS Region.
  class ListConfigurationSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token returned from a previous call to `ListConfigurationSets` to
    # indicate the position in the list of configuration sets.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to show in a single call to
    # `ListConfigurationSets`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # A list of configuration sets in your Amazon Pinpoint account in the
  # current AWS Region.
  class ListConfigurationSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that contains all of the configuration sets in your Amazon
    # Pinpoint account in the current AWS Region.
    member configuration_sets : ::Array(::String), "ConfigurationSets"

    # A token that indicates that there are additional configuration sets to
    # list. To view additional configuration sets, issue another request to
    # `ListConfigurationSets`, and pass this token in the `NextToken`
    # parameter.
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
    # Amazon Pinpoint account.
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
    member deliverability_test_reports : ::Array(AWS::PinpointEmail::DeliverabilityTestReport), "DeliverabilityTestReports", required: true

    # A token that indicates that there are additional predictive inbox
    # placement tests to list. To view additional predictive inbox placement
    # tests, issue another request to `ListDeliverabilityTestReports`, and
    # pass this token in the `NextToken` parameter.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Retrieve deliverability data for all the campaigns that used a specific
  # domain to send email during a specified time range. This data is
  # available for a domain only if you enabled the Deliverability dashboard
  # (`PutDeliverabilityDashboardOption` operation) for the domain.
  class ListDomainDeliverabilityCampaignsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The first day, in Unix time format, that you want to obtain
    # deliverability data for.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "StartDate"}

    # **Required.**
    # The last day, in Unix time format, that you want to obtain
    # deliverability data for. This value has to be less than or equal to 30
    # days after the value of the `StartDate` parameter.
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
  # Deliverability dashboard (`PutDeliverabilityDashboardOption` operation)
  # for the domain.
  class ListDomainDeliverabilityCampaignsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each campaign that used the domain to
    # send email during the specified time range.
    member domain_deliverability_campaigns : ::Array(AWS::PinpointEmail::DomainDeliverabilityCampaign), "DomainDeliverabilityCampaigns", required: true

    # A token that’s returned from a previous call to the
    # `ListDomainDeliverabilityCampaigns` operation. This token indicates
    # the position of the campaign in the list of campaigns.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A request to list all of the email identities associated with your
  # Amazon Pinpoint account. This list includes identities that you've
  # already verified, identities that are unverified, and identities that
  # were verified in the past, but are no longer verified.
  class ListEmailIdentitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token returned from a previous call to `ListEmailIdentities` to
    # indicate the position in the list of identities.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The number of results to show in a single call to
    # `ListEmailIdentities`. If the number of results is larger than the
    # number you specified in this parameter, then the response includes a
    # `NextToken` element, which you can use to obtain additional results.
    #
    # The value you specify has to be at least 0, and can be no more than
    # 1000.
    member page_size : ::Int32, "PageSize", ignore_serialize: true, http: {location: :query, wire: "PageSize"}

    define_shape_methods
  end

  # A list of all of the identities that you've attempted to verify for use
  # with Amazon Pinpoint, regardless of whether or not those identities were
  # successfully verified.
  class ListEmailIdentitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array that includes all of the identities associated with your
    # Amazon Pinpoint account.
    member email_identities : ::Array(AWS::PinpointEmail::IdentityInfo), "EmailIdentities"

    # A token that indicates that there are additional configuration sets to
    # list. To view additional configuration sets, issue another request to
    # `ListEmailIdentities`, and pass this token in the `NextToken`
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
    member tags : ::Array(AWS::PinpointEmail::Tag), "Tags", required: true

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
    # - `PENDING` – Amazon Pinpoint hasn't started searching for the MX
    #   record yet.
    # - `SUCCESS` – Amazon Pinpoint detected the required MX record for
    #   the MAIL FROM domain.
    # - `FAILED` – Amazon Pinpoint can't find the required MX record, or
    #   the record no longer exists.
    # - `TEMPORARY_FAILURE` – A temporary issue occurred, which prevented
    #   Amazon Pinpoint from determining the status of the MAIL FROM domain.
    member mail_from_domain_status : (AWS::PinpointEmail::MailFromDomainStatus | ::String), "MailFromDomainStatus", converter: AWS::PinpointEmail::Converters::MailFromDomainStatus, required: true

    # **Required.**
    # The action that Amazon Pinpoint to takes if it can't read the required
    # MX record for a custom MAIL FROM domain. When you set this value to
    # `UseDefaultValue`, Amazon Pinpoint uses *amazonses.com* as the MAIL
    # FROM domain. When you set this value to `RejectMessage`, Amazon
    # Pinpoint returns a `MailFromDomainNotVerified` error, and doesn't
    # attempt to deliver the email.
    #
    # These behaviors are taken when the custom MAIL FROM domain
    # configuration is in the `Pending`, `Failed`, and `TemporaryFailure`
    # states.
    member behavior_on_mx_failure : (AWS::PinpointEmail::BehaviorOnMxFailure | ::String), "BehaviorOnMxFailure", converter: AWS::PinpointEmail::Converters::BehaviorOnMxFailure, required: true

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
  # - `PENDING` – Amazon Pinpoint hasn't started searching for the MX
  #   record yet.
  # - `SUCCESS` – Amazon Pinpoint detected the required MX record for the
  #   MAIL FROM domain.
  # - `FAILED` – Amazon Pinpoint can't find the required MX record, or the
  #   record no longer exists.
  # - `TEMPORARY_FAILURE` – A temporary issue occurred, which prevented
  #   Amazon Pinpoint from determining the status of the MAIL FROM domain.
  ::AWS::Core.define_aws_enum(::AWS::PinpointEmail::MailFromDomainStatus, MailFromDomainStatus,
    {Pending, "PENDING", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {TemporaryFailure, "TEMPORARY_FAILURE", ""},
  )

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
    member subject : AWS::PinpointEmail::Content, "Subject", required: true

    # **Required.**
    # The body of the message. You can specify an HTML version of the
    # message, a text-only version of the message, or both.
    member body : AWS::PinpointEmail::Body, "Body", required: true

    define_shape_methods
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
    member volume_statistics : AWS::PinpointEmail::VolumeStatistics, "VolumeStatistics"

    # The percentage of emails that were sent from the domain that were read
    # by their recipients.
    member read_rate_percent : ::Float64, "ReadRatePercent", converter: AWS::JSON::Float64Converter

    # An object that contains inbox and junk mail placement metrics for
    # individual email providers.
    member domain_isp_placements : ::Array(AWS::PinpointEmail::DomainIspPlacement), "DomainIspPlacements"

    define_shape_methods
  end

  # An object that defines a Amazon Pinpoint destination for email events.
  # You can use Amazon Pinpoint events to create attributes in Amazon
  # Pinpoint projects. You can use these attributes to create segments for
  # your campaigns.
  class PinpointDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the Amazon Pinpoint project that you
    # want to send email events to.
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

  # A request to enable or disable the automatic IP address warm-up feature.
  class PutAccountDedicatedIpWarmupAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables or disables the automatic warm-up feature for dedicated IP
    # addresses that are associated with your Amazon Pinpoint account in the
    # current AWS Region. Set to `true` to enable the automatic warm-up
    # feature, or set to `false` to disable it.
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
    # If AWS paused your account's ability to send email, you can't use this
    # operation to resume your account's ability to send email.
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

  # A request to associate a configuration set with a dedicated IP pool.
  class PutConfigurationSetDeliveryOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set that you want to associate with a
    # dedicated IP pool.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # Specifies whether messages that use the configuration set are required
    # to use Transport Layer Security (TLS). If the value is `Require`,
    # messages are only delivered if a TLS connection can be established. If
    # the value is `Optional`, messages can be delivered in plain text if a
    # TLS connection can't be established.
    member tls_policy : (AWS::PinpointEmail::TlsPolicy | ::String), "TlsPolicy", converter: AWS::PinpointEmail::Converters::TlsPolicy

    # The name of the dedicated IP pool that you want to associate with the
    # configuration set.
    member sending_pool_name : ::String, "SendingPoolName"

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
    # The name of the configuration set that you want to enable or disable
    # reputation metric tracking for.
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

  # A request to enable or disable the ability of Amazon Pinpoint to send
  # emails that use a specific configuration set.
  class PutConfigurationSetSendingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set that you want to enable or disable
    # email sending for.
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

  # A request to add a custom domain for tracking open and click events to a
  # configuration set.
  class PutConfigurationSetTrackingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the configuration set that you want to add a custom
    # tracking domain to.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # The domain that you want to use to track open and click events.
    member custom_redirect_domain : ::String, "CustomRedirectDomain"

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutConfigurationSetTrackingOptionsResponse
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
    # with your Amazon Pinpoint account.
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

  # Enable or disable the Deliverability dashboard for your Amazon Pinpoint
  # account. When you enable the Deliverability dashboard, you gain access
  # to reputation, deliverability, and other metrics for the domains that
  # you use to send email using Amazon Pinpoint. You also gain the ability
  # to perform predictive inbox placement tests.
  #
  # When you use the Deliverability dashboard, you pay a monthly
  # subscription charge, in addition to any other fees that you accrue by
  # using Amazon Pinpoint. For more information about the features and cost
  # of a Deliverability dashboard subscription, see [Amazon Pinpoint
  # Pricing](http://aws.amazon.com/pinpoint/pricing/).
  class PutDeliverabilityDashboardOptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to enable the Deliverability dashboard for your
    # Amazon Pinpoint account. To enable the dashboard, set this value to
    # `true`.
    member dashboard_enabled : ::Bool, "DashboardEnabled", required: true

    # An array of objects, one for each verified domain that you use to send
    # email and enabled the Deliverability dashboard for.
    member subscribed_domains : ::Array(AWS::PinpointEmail::DomainDeliverabilityTrackingOption), "SubscribedDomains"

    define_shape_methods
  end

  # A response that indicates whether the Deliverability dashboard is
  # enabled for your Amazon Pinpoint account.
  class PutDeliverabilityDashboardOptionResponse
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
    # The email identity that you want to change the DKIM settings for.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # Sets the DKIM signing configuration for the identity.
    #
    # When you set this value `true`, then the messages that Amazon Pinpoint
    # sends from the identity are DKIM-signed. When you set this value to
    # `false`, then the messages that Amazon Pinpoint sends from the
    # identity aren't DKIM-signed.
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

  # A request to set the attributes that control how bounce and complaint
  # events are processed.
  class PutEmailIdentityFeedbackAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The email identity that you want to configure bounce and complaint
    # feedback forwarding for.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # Sets the feedback forwarding configuration for the identity.
    #
    # If the value is `true`, Amazon Pinpoint sends you email notifications
    # when bounce or complaint events occur. Amazon Pinpoint sends this
    # notification to the address that you specified in the Return-Path
    # header of the original email.
    #
    # When you set this value to `false`, Amazon Pinpoint sends
    # notifications through other mechanisms, such as by notifying an Amazon
    # SNS topic or another event destination. You're required to have a
    # method of tracking bounces and complaints. If you haven't set up
    # another mechanism for receiving bounce or complaint notifications,
    # Amazon Pinpoint sends an email notification when these events occur
    # (even if this setting is disabled).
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
    # The verified email identity that you want to set up the custom MAIL
    # FROM domain for.
    member email_identity : ::String, "EmailIdentity", ignore_serialize: true, required: true, http: {location: :label, wire: "EmailIdentity"}

    # The custom MAIL FROM domain that you want the verified identity to
    # use. The MAIL FROM domain must meet the following criteria:
    #
    # - It has to be a subdomain of the verified identity.
    # - It can't be used to receive email.
    # - It can't be used in a "From" address if the MAIL FROM domain is a
    #   destination for feedback forwarding emails.
    member mail_from_domain : ::String, "MailFromDomain"

    # The action that you want Amazon Pinpoint to take if it can't read the
    # required MX record when you send an email. When you set this value to
    # `UseDefaultValue`, Amazon Pinpoint uses *amazonses.com* as the MAIL
    # FROM domain. When you set this value to `RejectMessage`, Amazon
    # Pinpoint returns a `MailFromDomainNotVerified` error, and doesn't
    # attempt to deliver the email.
    #
    # These behaviors are taken when the custom MAIL FROM domain
    # configuration is in the `Pending`, `Failed`, and `TemporaryFailure`
    # states.
    member behavior_on_mx_failure : (AWS::PinpointEmail::BehaviorOnMxFailure | ::String), "BehaviorOnMxFailure", converter: AWS::PinpointEmail::Converters::BehaviorOnMxFailure

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class PutEmailIdentityMailFromAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The raw email message.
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
    # - Attachments must be in a file format that Amazon Pinpoint supports.
    # - The entire message must be Base64 encoded.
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

  # Enable or disable collection of reputation metrics for emails that you
  # send using this configuration set in the current AWS Region.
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

  # A request to send an email message.
  class SendEmailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The email address that you want to use as the "From" address for the
    # email. The address that you specify has to be verified.
    member from_email_address : ::String, "FromEmailAddress"

    # **Required.**
    # An object that contains the recipients of the email message.
    member destination : AWS::PinpointEmail::Destination, "Destination", required: true

    # The "Reply-to" email addresses for the message. When the recipient
    # replies to the message, each Reply-to address receives the reply.
    member reply_to_addresses : ::Array(::String), "ReplyToAddresses"

    # The address that Amazon Pinpoint should send bounce and complaint
    # notifications to.
    member feedback_forwarding_email_address : ::String, "FeedbackForwardingEmailAddress"

    # **Required.**
    # An object that contains the body of the message. You can send either a
    # Simple message or a Raw message.
    member content : AWS::PinpointEmail::EmailContent, "Content", required: true

    # A list of tags, in the form of name/value pairs, to apply to an email
    # that you send using the `SendEmail` operation. Tags correspond to
    # characteristics of the email that you define, so that you can publish
    # email sending events.
    member email_tags : ::Array(AWS::PinpointEmail::MessageTag), "EmailTags"

    # The name of the configuration set that you want to use when sending
    # the email.
    member configuration_set_name : ::String, "ConfigurationSetName"

    define_shape_methods
  end

  # A unique message ID that you receive when Amazon Pinpoint accepts an
  # email for sending.
  class SendEmailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the message that is generated when Amazon
    # Pinpoint accepts the message.
    #
    # **Note:**
    #
    # It is possible for Amazon Pinpoint to accept a message without sending
    # it. This can happen when the message you're trying to send has an
    # attachment doesn't pass a virus check, or when you send a templated
    # email that contains invalid personalization content, for example.
    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  # An object that contains information about the per-day and per-second
  # sending limits for your Amazon Pinpoint account in the current AWS
  # Region.
  class SendQuota
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of emails that you can send in the current AWS
    # Region over a 24-hour period. This value is also called your *sending
    # quota*.
    member max24_hour_send : ::Float64, "Max24HourSend", default: 0.0, converter: AWS::JSON::Float64Converter

    # The maximum number of emails that you can send per second in the
    # current AWS Region. This value is also called your *maximum sending
    # rate* or your *maximum TPS (transactions per second) rate*.
    member max_send_rate : ::Float64, "MaxSendRate", default: 0.0, converter: AWS::JSON::Float64Converter

    # The number of emails sent from your Amazon Pinpoint account in the
    # current AWS Region over the past 24 hours.
    member sent_last24_hours : ::Float64, "SentLast24Hours", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Used to enable or disable email sending for messages that use this
  # configuration set in the current AWS Region.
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

  # An object that defines an Amazon SNS destination for email events. You
  # can use Amazon SNS to send notification when certain email events occur.
  class SnsDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic that you want
    # to publish email events to. For more information about Amazon SNS
    # topics, see the [Amazon SNS Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html).
    member topic_arn : ::String, "TopicArn", required: true

    define_shape_methods
  end

  # An object that defines the tags that are associated with a resource.
  # A *tag* is a label that you optionally define and associate with a
  # resource in Amazon Pinpoint. Tags can help you categorize and manage
  # resources in different ways, such as by purpose, owner, environment, or
  # other criteria. A resource can have as many as 50 tags.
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
  # - The `aws:` prefix is reserved for use by AWS; you can’t use it in
  #   any tag keys or values that you define. In addition, you can't edit or
  #   remove tag keys or values that use this prefix. Tags that use this
  #   prefix don’t count against the limit of 50 tags per resource.
  # - You can associate tags with public or shared resources, but the tags
  #   are available only for your AWS account, not any other accounts that
  #   share the resource. In addition, the tags are available only for
  #   resources that are located in the specified AWS Region for your AWS
  #   account.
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
    # characters. If you don’t want a resource to have a specific tag
    # value, don’t specify a value for this parameter. Amazon Pinpoint
    # will set the value to an empty string.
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
    member tags : ::Array(AWS::PinpointEmail::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class Template
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the template.
    member template_arn : ::String, "TemplateArn"

    # An object that defines the values to use for message variables in the
    # template. This object is a set of key-value pairs. Each key defines a
    # message variable in the template. The corresponding value defines the
    # value to use for that variable.
    member template_data : ::String, "TemplateData"

    define_shape_methods
  end

  # Specifies whether messages that use the configuration set are required
  # to use Transport Layer Security (TLS). If the value is `Require`,
  # messages are only delivered if a TLS connection can be established. If
  # the value is `Optional`, messages can be delivered in plain text if a
  # TLS connection can't be established.
  ::AWS::Core.define_aws_enum(::AWS::PinpointEmail::TlsPolicy, TlsPolicy,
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

  # An object that defines the tracking options for a configuration set.
  # When you use Amazon Pinpoint to send an email, it contains an invisible
  # image that's used to track when recipients open your email. If your
  # email contains links, those links are changed slightly in order to track
  # when recipients click them.
  #
  # These images and links include references to a domain operated by AWS.
  # You can optionally configure Amazon Pinpoint to use a domain that you
  # operate for these images and links.
  class TrackingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain that you want to use for tracking open and click events.
    member custom_redirect_domain : ::String, "CustomRedirectDomain", required: true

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
    # `/v1/email/tags?ResourceArn=ResourceArn&TagKeys=Key1&TagKeys=Key2`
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
    # that you want to modify.
    member configuration_set_name : ::String, "ConfigurationSetName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationSetName"}

    # **Required.**
    # The name of the event destination that you want to modify.
    member event_destination_name : ::String, "EventDestinationName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventDestinationName"}

    # **Required.**
    # An object that defines the event destination.
    member event_destination : AWS::PinpointEmail::EventDestinationDefinition, "EventDestination", required: true

    define_shape_methods
  end

  # An HTTP 200 response if the request succeeds, or an error message if the
  # request fails.
  class UpdateConfigurationSetEventDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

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
  ::AWS::Core.define_aws_enum(::AWS::PinpointEmail::WarmupStatus, WarmupStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Done, "DONE", ""},
  )
end
