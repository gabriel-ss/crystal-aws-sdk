require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PinpointEmail
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("email", config, signing_name: "ses", sdk_id: "Pinpoint Email")
    end

    # Create a configuration set. *Configuration sets* are groups of rules
    # that you can apply to the emails you send using Amazon Pinpoint. You
    # apply a configuration set to an email by including a reference to the
    # configuration set in the headers of the email. When you apply a
    # configuration set to an email, all of the rules in that configuration
    # set are applied to the email.
    rest_operation create_configuration_set, "CreateConfigurationSet", ::AWS::PinpointEmail::CreateConfigurationSetRequest, ::AWS::PinpointEmail::CreateConfigurationSetResponse, "POST", "/v1/email/configuration-sets",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, ConcurrentModificationException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Create an event destination. In Amazon Pinpoint, *events* include
    # message sends, deliveries, opens, clicks, bounces, and complaints.
    # *Event destinations* are places that you can send information about
    # these events to. For example, you can send event data to Amazon SNS to
    # receive notifications when you receive bounces or complaints, or you
    # can use Amazon Kinesis Data Firehose to stream data to Amazon S3 for
    # long-term storage.
    #
    # A single configuration set can include more than one event
    # destination.
    rest_operation create_configuration_set_event_destination, "CreateConfigurationSetEventDestination", ::AWS::PinpointEmail::CreateConfigurationSetEventDestinationRequest, ::AWS::PinpointEmail::CreateConfigurationSetEventDestinationResponse, "POST", "/v1/email/configuration-sets/{ConfigurationSetName}/event-destinations", path_shape: "CreateConfigurationSetEventDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Create a new pool of dedicated IP addresses. A pool can include one or
    # more dedicated IP addresses that are associated with your Amazon
    # Pinpoint account. You can associate a pool with a configuration set.
    # When you send an email that uses that configuration set, Amazon
    # Pinpoint sends it using only the IP addresses in the associated pool.
    rest_operation create_dedicated_ip_pool, "CreateDedicatedIpPool", ::AWS::PinpointEmail::CreateDedicatedIpPoolRequest, ::AWS::PinpointEmail::CreateDedicatedIpPoolResponse, "POST", "/v1/email/dedicated-ip-pools",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, ConcurrentModificationException, LimitExceededException, TooManyRequestsException]

    # Create a new predictive inbox placement test. Predictive inbox
    # placement tests can help you predict how your messages will be handled
    # by various email providers around the world. When you perform a
    # predictive inbox placement test, you provide a sample message that
    # contains the content that you plan to send to your customers. Amazon
    # Pinpoint then sends that message to special email addresses spread
    # across several major email providers. After about 24 hours, the test
    # is complete, and you can use the `GetDeliverabilityTestReport`
    # operation to view the results of the test.
    rest_operation create_deliverability_test_report, "CreateDeliverabilityTestReport", ::AWS::PinpointEmail::CreateDeliverabilityTestReportRequest, ::AWS::PinpointEmail::CreateDeliverabilityTestReportResponse, "POST", "/v1/email/deliverability-dashboard/test",
      body: input.to_json, content_type: "application/json",
      errors: [AccountSuspendedException, BadRequestException, ConcurrentModificationException, LimitExceededException, MailFromDomainNotVerifiedException, MessageRejected, NotFoundException, SendingPausedException, TooManyRequestsException]

    # Verifies an email identity for use with Amazon Pinpoint. In Amazon
    # Pinpoint, an identity is an email address or domain that you use when
    # you send email. Before you can use an identity to send email with
    # Amazon Pinpoint, you first have to verify it. By verifying an address,
    # you demonstrate that you're the owner of the address, and that you've
    # given Amazon Pinpoint permission to send email from the address.
    #
    # When you verify an email address, Amazon Pinpoint sends an email to
    # the address. Your email address is verified as soon as you follow the
    # link in the verification email.
    #
    # When you verify a domain, this operation provides a set of DKIM
    # tokens, which you can convert into CNAME tokens. You add these CNAME
    # tokens to the DNS configuration for your domain. Your domain is
    # verified when Amazon Pinpoint detects these records in the DNS
    # configuration for your domain. It usually takes around 72 hours to
    # complete the domain verification process.
    rest_operation create_email_identity, "CreateEmailIdentity", ::AWS::PinpointEmail::CreateEmailIdentityRequest, ::AWS::PinpointEmail::CreateEmailIdentityResponse, "POST", "/v1/email/identities",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, LimitExceededException, TooManyRequestsException]

    # Delete an existing configuration set.
    #
    # In Amazon Pinpoint, *configuration sets* are groups of rules that you
    # can apply to the emails you send. You apply a configuration set to an
    # email by including a reference to the configuration set in the headers
    # of the email. When you apply a configuration set to an email, all of
    # the rules in that configuration set are applied to the email.
    rest_operation delete_configuration_set, "DeleteConfigurationSet", ::AWS::PinpointEmail::DeleteConfigurationSetRequest, ::AWS::PinpointEmail::DeleteConfigurationSetResponse, "DELETE", "/v1/email/configuration-sets/{ConfigurationSetName}", path_shape: "DeleteConfigurationSetRequest",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Delete an event destination.
    #
    # In Amazon Pinpoint, *events* include message sends, deliveries, opens,
    # clicks, bounces, and complaints. *Event destinations* are places that
    # you can send information about these events to. For example, you can
    # send event data to Amazon SNS to receive notifications when you
    # receive bounces or complaints, or you can use Amazon Kinesis Data
    # Firehose to stream data to Amazon S3 for long-term storage.
    rest_operation delete_configuration_set_event_destination, "DeleteConfigurationSetEventDestination", ::AWS::PinpointEmail::DeleteConfigurationSetEventDestinationRequest, ::AWS::PinpointEmail::DeleteConfigurationSetEventDestinationResponse, "DELETE", "/v1/email/configuration-sets/{ConfigurationSetName}/event-destinations/{EventDestinationName}", path_shape: "DeleteConfigurationSetEventDestinationRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Delete a dedicated IP pool.
    rest_operation delete_dedicated_ip_pool, "DeleteDedicatedIpPool", ::AWS::PinpointEmail::DeleteDedicatedIpPoolRequest, ::AWS::PinpointEmail::DeleteDedicatedIpPoolResponse, "DELETE", "/v1/email/dedicated-ip-pools/{PoolName}", path_shape: "DeleteDedicatedIpPoolRequest",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Deletes an email identity that you previously verified for use with
    # Amazon Pinpoint. An identity can be either an email address or a
    # domain name.
    rest_operation delete_email_identity, "DeleteEmailIdentity", ::AWS::PinpointEmail::DeleteEmailIdentityRequest, ::AWS::PinpointEmail::DeleteEmailIdentityResponse, "DELETE", "/v1/email/identities/{EmailIdentity}", path_shape: "DeleteEmailIdentityRequest",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Obtain information about the email-sending status and capabilities of
    # your Amazon Pinpoint account in the current AWS Region.
    rest_operation get_account, "GetAccount", ::AWS::PinpointEmail::GetAccountRequest, ::AWS::PinpointEmail::GetAccountResponse, "GET", "/v1/email/account",
      errors: [BadRequestException, TooManyRequestsException]

    # Retrieve a list of the blacklists that your dedicated IP addresses
    # appear on.
    rest_operation get_blacklist_reports, "GetBlacklistReports", ::AWS::PinpointEmail::GetBlacklistReportsRequest, ::AWS::PinpointEmail::GetBlacklistReportsResponse, "GET", "/v1/email/deliverability-dashboard/blacklist-report",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Get information about an existing configuration set, including the
    # dedicated IP pool that it's associated with, whether or not it's
    # enabled for sending email, and more.
    #
    # In Amazon Pinpoint, *configuration sets* are groups of rules that you
    # can apply to the emails you send. You apply a configuration set to an
    # email by including a reference to the configuration set in the headers
    # of the email. When you apply a configuration set to an email, all of
    # the rules in that configuration set are applied to the email.
    rest_operation get_configuration_set, "GetConfigurationSet", ::AWS::PinpointEmail::GetConfigurationSetRequest, ::AWS::PinpointEmail::GetConfigurationSetResponse, "GET", "/v1/email/configuration-sets/{ConfigurationSetName}", path_shape: "GetConfigurationSetRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve a list of event destinations that are associated with a
    # configuration set.
    #
    # In Amazon Pinpoint, *events* include message sends, deliveries, opens,
    # clicks, bounces, and complaints. *Event destinations* are places that
    # you can send information about these events to. For example, you can
    # send event data to Amazon SNS to receive notifications when you
    # receive bounces or complaints, or you can use Amazon Kinesis Data
    # Firehose to stream data to Amazon S3 for long-term storage.
    rest_operation get_configuration_set_event_destinations, "GetConfigurationSetEventDestinations", ::AWS::PinpointEmail::GetConfigurationSetEventDestinationsRequest, ::AWS::PinpointEmail::GetConfigurationSetEventDestinationsResponse, "GET", "/v1/email/configuration-sets/{ConfigurationSetName}/event-destinations", path_shape: "GetConfigurationSetEventDestinationsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Get information about a dedicated IP address, including the name of
    # the dedicated IP pool that it's associated with, as well information
    # about the automatic warm-up process for the address.
    rest_operation get_dedicated_ip, "GetDedicatedIp", ::AWS::PinpointEmail::GetDedicatedIpRequest, ::AWS::PinpointEmail::GetDedicatedIpResponse, "GET", "/v1/email/dedicated-ips/{Ip}", path_shape: "GetDedicatedIpRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # List the dedicated IP addresses that are associated with your Amazon
    # Pinpoint account.
    rest_operation get_dedicated_ips, "GetDedicatedIps", ::AWS::PinpointEmail::GetDedicatedIpsRequest, ::AWS::PinpointEmail::GetDedicatedIpsResponse, "GET", "/v1/email/dedicated-ips",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve information about the status of the Deliverability dashboard
    # for your Amazon Pinpoint account. When the Deliverability dashboard is
    # enabled, you gain access to reputation, deliverability, and other
    # metrics for the domains that you use to send email using Amazon
    # Pinpoint. You also gain the ability to perform predictive inbox
    # placement tests.
    #
    # When you use the Deliverability dashboard, you pay a monthly
    # subscription charge, in addition to any other fees that you accrue by
    # using Amazon Pinpoint. For more information about the features and
    # cost of a Deliverability dashboard subscription, see [Amazon Pinpoint
    # Pricing](http://aws.amazon.com/pinpoint/pricing/).
    rest_operation get_deliverability_dashboard_options, "GetDeliverabilityDashboardOptions", ::AWS::PinpointEmail::GetDeliverabilityDashboardOptionsRequest, ::AWS::PinpointEmail::GetDeliverabilityDashboardOptionsResponse, "GET", "/v1/email/deliverability-dashboard",
      errors: [BadRequestException, LimitExceededException, TooManyRequestsException]

    # Retrieve the results of a predictive inbox placement test.
    rest_operation get_deliverability_test_report, "GetDeliverabilityTestReport", ::AWS::PinpointEmail::GetDeliverabilityTestReportRequest, ::AWS::PinpointEmail::GetDeliverabilityTestReportResponse, "GET", "/v1/email/deliverability-dashboard/test-reports/{ReportId}", path_shape: "GetDeliverabilityTestReportRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve all the deliverability data for a specific campaign. This
    # data is available for a campaign only if the campaign sent email by
    # using a domain that the Deliverability dashboard is enabled for
    # (`PutDeliverabilityDashboardOption` operation).
    rest_operation get_domain_deliverability_campaign, "GetDomainDeliverabilityCampaign", ::AWS::PinpointEmail::GetDomainDeliverabilityCampaignRequest, ::AWS::PinpointEmail::GetDomainDeliverabilityCampaignResponse, "GET", "/v1/email/deliverability-dashboard/campaigns/{CampaignId}", path_shape: "GetDomainDeliverabilityCampaignRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve inbox placement and engagement rates for the domains that you
    # use to send email.
    rest_operation get_domain_statistics_report, "GetDomainStatisticsReport", ::AWS::PinpointEmail::GetDomainStatisticsReportRequest, ::AWS::PinpointEmail::GetDomainStatisticsReportResponse, "GET", "/v1/email/deliverability-dashboard/statistics-report/{Domain}", path_shape: "GetDomainStatisticsReportRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Provides information about a specific identity associated with your
    # Amazon Pinpoint account, including the identity's verification status,
    # its DKIM authentication status, and its custom Mail-From settings.
    rest_operation get_email_identity, "GetEmailIdentity", ::AWS::PinpointEmail::GetEmailIdentityRequest, ::AWS::PinpointEmail::GetEmailIdentityResponse, "GET", "/v1/email/identities/{EmailIdentity}", path_shape: "GetEmailIdentityRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # List all of the configuration sets associated with your Amazon
    # Pinpoint account in the current region.
    #
    # In Amazon Pinpoint, *configuration sets* are groups of rules that you
    # can apply to the emails you send. You apply a configuration set to an
    # email by including a reference to the configuration set in the headers
    # of the email. When you apply a configuration set to an email, all of
    # the rules in that configuration set are applied to the email.
    rest_operation list_configuration_sets, "ListConfigurationSets", ::AWS::PinpointEmail::ListConfigurationSetsRequest, ::AWS::PinpointEmail::ListConfigurationSetsResponse, "GET", "/v1/email/configuration-sets",
      errors: [BadRequestException, TooManyRequestsException]

    # List all of the dedicated IP pools that exist in your Amazon Pinpoint
    # account in the current AWS Region.
    rest_operation list_dedicated_ip_pools, "ListDedicatedIpPools", ::AWS::PinpointEmail::ListDedicatedIpPoolsRequest, ::AWS::PinpointEmail::ListDedicatedIpPoolsResponse, "GET", "/v1/email/dedicated-ip-pools",
      errors: [BadRequestException, TooManyRequestsException]

    # Show a list of the predictive inbox placement tests that you've
    # performed, regardless of their statuses. For predictive inbox
    # placement tests that are complete, you can use the
    # `GetDeliverabilityTestReport` operation to view the results.
    rest_operation list_deliverability_test_reports, "ListDeliverabilityTestReports", ::AWS::PinpointEmail::ListDeliverabilityTestReportsRequest, ::AWS::PinpointEmail::ListDeliverabilityTestReportsResponse, "GET", "/v1/email/deliverability-dashboard/test-reports",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve deliverability data for all the campaigns that used a
    # specific domain to send email during a specified time range. This data
    # is available for a domain only if you enabled the Deliverability
    # dashboard (`PutDeliverabilityDashboardOption` operation) for the
    # domain.
    rest_operation list_domain_deliverability_campaigns, "ListDomainDeliverabilityCampaigns", ::AWS::PinpointEmail::ListDomainDeliverabilityCampaignsRequest, ::AWS::PinpointEmail::ListDomainDeliverabilityCampaignsResponse, "GET", "/v1/email/deliverability-dashboard/domains/{SubscribedDomain}/campaigns", path_shape: "ListDomainDeliverabilityCampaignsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Returns a list of all of the email identities that are associated with
    # your Amazon Pinpoint account. An identity can be either an email
    # address or a domain. This operation returns identities that are
    # verified as well as those that aren't.
    rest_operation list_email_identities, "ListEmailIdentities", ::AWS::PinpointEmail::ListEmailIdentitiesRequest, ::AWS::PinpointEmail::ListEmailIdentitiesResponse, "GET", "/v1/email/identities",
      errors: [BadRequestException, TooManyRequestsException]

    # Retrieve a list of the tags (keys and values) that are associated with
    # a specified resource. A *tag* is a label that you optionally define
    # and associate with a resource in Amazon Pinpoint. Each tag consists of
    # a required *tag key* and an optional associated *tag value*. A tag
    # key is a general label that acts as a category for more specific tag
    # values. A tag value acts as a descriptor within a tag key.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PinpointEmail::ListTagsForResourceRequest, ::AWS::PinpointEmail::ListTagsForResourceResponse, "GET", "/v1/email/tags",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Enable or disable the automatic warm-up feature for dedicated IP
    # addresses.
    rest_operation put_account_dedicated_ip_warmup_attributes, "PutAccountDedicatedIpWarmupAttributes", ::AWS::PinpointEmail::PutAccountDedicatedIpWarmupAttributesRequest, ::AWS::PinpointEmail::PutAccountDedicatedIpWarmupAttributesResponse, "PUT", "/v1/email/account/dedicated-ips/warmup",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Enable or disable the ability of your account to send email.
    rest_operation put_account_sending_attributes, "PutAccountSendingAttributes", ::AWS::PinpointEmail::PutAccountSendingAttributesRequest, ::AWS::PinpointEmail::PutAccountSendingAttributesResponse, "PUT", "/v1/email/account/sending",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Associate a configuration set with a dedicated IP pool. You can use
    # dedicated IP pools to create groups of dedicated IP addresses for
    # sending specific types of email.
    rest_operation put_configuration_set_delivery_options, "PutConfigurationSetDeliveryOptions", ::AWS::PinpointEmail::PutConfigurationSetDeliveryOptionsRequest, ::AWS::PinpointEmail::PutConfigurationSetDeliveryOptionsResponse, "PUT", "/v1/email/configuration-sets/{ConfigurationSetName}/delivery-options", path_shape: "PutConfigurationSetDeliveryOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Enable or disable collection of reputation metrics for emails that you
    # send using a particular configuration set in a specific AWS Region.
    rest_operation put_configuration_set_reputation_options, "PutConfigurationSetReputationOptions", ::AWS::PinpointEmail::PutConfigurationSetReputationOptionsRequest, ::AWS::PinpointEmail::PutConfigurationSetReputationOptionsResponse, "PUT", "/v1/email/configuration-sets/{ConfigurationSetName}/reputation-options", path_shape: "PutConfigurationSetReputationOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Enable or disable email sending for messages that use a particular
    # configuration set in a specific AWS Region.
    rest_operation put_configuration_set_sending_options, "PutConfigurationSetSendingOptions", ::AWS::PinpointEmail::PutConfigurationSetSendingOptionsRequest, ::AWS::PinpointEmail::PutConfigurationSetSendingOptionsResponse, "PUT", "/v1/email/configuration-sets/{ConfigurationSetName}/sending", path_shape: "PutConfigurationSetSendingOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Specify a custom domain to use for open and click tracking elements in
    # email that you send using Amazon Pinpoint.
    rest_operation put_configuration_set_tracking_options, "PutConfigurationSetTrackingOptions", ::AWS::PinpointEmail::PutConfigurationSetTrackingOptionsRequest, ::AWS::PinpointEmail::PutConfigurationSetTrackingOptionsResponse, "PUT", "/v1/email/configuration-sets/{ConfigurationSetName}/tracking-options", path_shape: "PutConfigurationSetTrackingOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Move a dedicated IP address to an existing dedicated IP pool.
    #
    # **Note:**
    #
    # The dedicated IP address that you specify must already exist, and must
    # be associated with your Amazon Pinpoint account.
    #
    # The dedicated IP pool you specify must already exist. You can create a
    # new pool by using the `CreateDedicatedIpPool` operation.
    rest_operation put_dedicated_ip_in_pool, "PutDedicatedIpInPool", ::AWS::PinpointEmail::PutDedicatedIpInPoolRequest, ::AWS::PinpointEmail::PutDedicatedIpInPoolResponse, "PUT", "/v1/email/dedicated-ips/{Ip}/pool", path_shape: "PutDedicatedIpInPoolRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    rest_operation put_dedicated_ip_warmup_attributes, "PutDedicatedIpWarmupAttributes", ::AWS::PinpointEmail::PutDedicatedIpWarmupAttributesRequest, ::AWS::PinpointEmail::PutDedicatedIpWarmupAttributesResponse, "PUT", "/v1/email/dedicated-ips/{Ip}/warmup", path_shape: "PutDedicatedIpWarmupAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Enable or disable the Deliverability dashboard for your Amazon
    # Pinpoint account. When you enable the Deliverability dashboard, you
    # gain access to reputation, deliverability, and other metrics for the
    # domains that you use to send email using Amazon Pinpoint. You also
    # gain the ability to perform predictive inbox placement tests.
    #
    # When you use the Deliverability dashboard, you pay a monthly
    # subscription charge, in addition to any other fees that you accrue by
    # using Amazon Pinpoint. For more information about the features and
    # cost of a Deliverability dashboard subscription, see [Amazon Pinpoint
    # Pricing](http://aws.amazon.com/pinpoint/pricing/).
    rest_operation put_deliverability_dashboard_option, "PutDeliverabilityDashboardOption", ::AWS::PinpointEmail::PutDeliverabilityDashboardOptionRequest, ::AWS::PinpointEmail::PutDeliverabilityDashboardOptionResponse, "PUT", "/v1/email/deliverability-dashboard",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Used to enable or disable DKIM authentication for an email identity.
    rest_operation put_email_identity_dkim_attributes, "PutEmailIdentityDkimAttributes", ::AWS::PinpointEmail::PutEmailIdentityDkimAttributesRequest, ::AWS::PinpointEmail::PutEmailIdentityDkimAttributesResponse, "PUT", "/v1/email/identities/{EmailIdentity}/dkim", path_shape: "PutEmailIdentityDkimAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Used to enable or disable feedback forwarding for an identity. This
    # setting determines what happens when an identity is used to send an
    # email that results in a bounce or complaint event.
    #
    # When you enable feedback forwarding, Amazon Pinpoint sends you email
    # notifications when bounce or complaint events occur. Amazon Pinpoint
    # sends this notification to the address that you specified in the
    # Return-Path header of the original email.
    #
    # When you disable feedback forwarding, Amazon Pinpoint sends
    # notifications through other mechanisms, such as by notifying an Amazon
    # SNS topic. You're required to have a method of tracking bounces and
    # complaints. If you haven't set up another mechanism for receiving
    # bounce or complaint notifications, Amazon Pinpoint sends an email
    # notification when these events occur (even if this setting is
    # disabled).
    rest_operation put_email_identity_feedback_attributes, "PutEmailIdentityFeedbackAttributes", ::AWS::PinpointEmail::PutEmailIdentityFeedbackAttributesRequest, ::AWS::PinpointEmail::PutEmailIdentityFeedbackAttributesResponse, "PUT", "/v1/email/identities/{EmailIdentity}/feedback", path_shape: "PutEmailIdentityFeedbackAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Used to enable or disable the custom Mail-From domain configuration
    # for an email identity.
    rest_operation put_email_identity_mail_from_attributes, "PutEmailIdentityMailFromAttributes", ::AWS::PinpointEmail::PutEmailIdentityMailFromAttributesRequest, ::AWS::PinpointEmail::PutEmailIdentityMailFromAttributesResponse, "PUT", "/v1/email/identities/{EmailIdentity}/mail-from", path_shape: "PutEmailIdentityMailFromAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Sends an email message. You can use the Amazon Pinpoint Email API to
    # send two types of messages:
    #
    # - **Simple** – A standard email message. When you create this type
    #   of message, you specify the sender, the recipient, and the message
    #   body, and Amazon Pinpoint assembles the message for you.
    # - **Raw** – A raw, MIME-formatted email message. When you send this
    #   type of email, you have to specify all of the message headers, as
    #   well as the message body. You can use this message type to send
    #   messages that contain attachments. The message that you specify has
    #   to be a valid MIME message.
    rest_operation send_email, "SendEmail", ::AWS::PinpointEmail::SendEmailRequest, ::AWS::PinpointEmail::SendEmailResponse, "POST", "/v1/email/outbound-emails",
      body: input.to_json, content_type: "application/json",
      errors: [AccountSuspendedException, BadRequestException, LimitExceededException, MailFromDomainNotVerifiedException, MessageRejected, NotFoundException, SendingPausedException, TooManyRequestsException]

    # Add one or more tags (keys and values) to a specified resource. A
    # *tag* is a label that you optionally define and associate with a
    # resource in Amazon Pinpoint. Tags can help you categorize and manage
    # resources in different ways, such as by purpose, owner, environment,
    # or other criteria. A resource can have as many as 50 tags.
    #
    # Each tag consists of a required *tag key* and an associated *tag
    # value*, both of which you define. A tag key is a general label that
    # acts as a category for more specific tag values. A tag value acts as a
    # descriptor within a tag key.
    rest_operation tag_resource, "TagResource", ::AWS::PinpointEmail::TagResourceRequest, ::AWS::PinpointEmail::TagResourceResponse, "POST", "/v1/email/tags",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Remove one or more tags (keys and values) from a specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::PinpointEmail::UntagResourceRequest, ::AWS::PinpointEmail::UntagResourceResponse, "DELETE", "/v1/email/tags",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Update the configuration of an event destination for a configuration
    # set.
    #
    # In Amazon Pinpoint, *events* include message sends, deliveries, opens,
    # clicks, bounces, and complaints. *Event destinations* are places that
    # you can send information about these events to. For example, you can
    # send event data to Amazon SNS to receive notifications when you
    # receive bounces or complaints, or you can use Amazon Kinesis Data
    # Firehose to stream data to Amazon S3 for long-term storage.
    rest_operation update_configuration_set_event_destination, "UpdateConfigurationSetEventDestination", ::AWS::PinpointEmail::UpdateConfigurationSetEventDestinationRequest, ::AWS::PinpointEmail::UpdateConfigurationSetEventDestinationResponse, "PUT", "/v1/email/configuration-sets/{ConfigurationSetName}/event-destinations/{EventDestinationName}", path_shape: "UpdateConfigurationSetEventDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    def get_dedicated_ips_pages(input : GetDedicatedIpsRequest) : ::Iterator(GetDedicatedIpsResponse)
      Paginators::GetDedicatedIps.new(self, input)
    end

    define_kwargs_overload(:get_dedicated_ips_pages, GetDedicatedIpsRequest, ::Iterator(GetDedicatedIpsResponse))

    def get_dedicated_ips_each_item(input : GetDedicatedIpsRequest) : ::Iterator(DedicatedIp)
      get_dedicated_ips_pages(input).flat_map do |page|
        page.dedicated_ips || ::Array(DedicatedIp?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_dedicated_ips_each_item, GetDedicatedIpsRequest, ::Iterator(DedicatedIp))

    def list_configuration_sets_pages(input : ListConfigurationSetsRequest) : ::Iterator(ListConfigurationSetsResponse)
      Paginators::ListConfigurationSets.new(self, input)
    end

    define_kwargs_overload(:list_configuration_sets_pages, ListConfigurationSetsRequest, ::Iterator(ListConfigurationSetsResponse))

    def list_configuration_sets_each_item(input : ListConfigurationSetsRequest) : ::Iterator(::String)
      list_configuration_sets_pages(input).flat_map do |page|
        page.configuration_sets || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_sets_each_item, ListConfigurationSetsRequest, ::Iterator(::String))

    def list_dedicated_ip_pools_pages(input : ListDedicatedIpPoolsRequest) : ::Iterator(ListDedicatedIpPoolsResponse)
      Paginators::ListDedicatedIpPools.new(self, input)
    end

    define_kwargs_overload(:list_dedicated_ip_pools_pages, ListDedicatedIpPoolsRequest, ::Iterator(ListDedicatedIpPoolsResponse))

    def list_dedicated_ip_pools_each_item(input : ListDedicatedIpPoolsRequest) : ::Iterator(::String)
      list_dedicated_ip_pools_pages(input).flat_map do |page|
        page.dedicated_ip_pools || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dedicated_ip_pools_each_item, ListDedicatedIpPoolsRequest, ::Iterator(::String))

    def list_deliverability_test_reports_pages(input : ListDeliverabilityTestReportsRequest) : ::Iterator(ListDeliverabilityTestReportsResponse)
      Paginators::ListDeliverabilityTestReports.new(self, input)
    end

    define_kwargs_overload(:list_deliverability_test_reports_pages, ListDeliverabilityTestReportsRequest, ::Iterator(ListDeliverabilityTestReportsResponse))

    def list_deliverability_test_reports_each_item(input : ListDeliverabilityTestReportsRequest) : ::Iterator(DeliverabilityTestReport)
      list_deliverability_test_reports_pages(input).flat_map do |page|
        page.deliverability_test_reports || ::Array(DeliverabilityTestReport?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deliverability_test_reports_each_item, ListDeliverabilityTestReportsRequest, ::Iterator(DeliverabilityTestReport))

    def list_domain_deliverability_campaigns_pages(input : ListDomainDeliverabilityCampaignsRequest) : ::Iterator(ListDomainDeliverabilityCampaignsResponse)
      Paginators::ListDomainDeliverabilityCampaigns.new(self, input)
    end

    define_kwargs_overload(:list_domain_deliverability_campaigns_pages, ListDomainDeliverabilityCampaignsRequest, ::Iterator(ListDomainDeliverabilityCampaignsResponse))

    def list_domain_deliverability_campaigns_each_item(input : ListDomainDeliverabilityCampaignsRequest) : ::Iterator(DomainDeliverabilityCampaign)
      list_domain_deliverability_campaigns_pages(input).flat_map do |page|
        page.domain_deliverability_campaigns || ::Array(DomainDeliverabilityCampaign?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_deliverability_campaigns_each_item, ListDomainDeliverabilityCampaignsRequest, ::Iterator(DomainDeliverabilityCampaign))

    def list_email_identities_pages(input : ListEmailIdentitiesRequest) : ::Iterator(ListEmailIdentitiesResponse)
      Paginators::ListEmailIdentities.new(self, input)
    end

    define_kwargs_overload(:list_email_identities_pages, ListEmailIdentitiesRequest, ::Iterator(ListEmailIdentitiesResponse))

    def list_email_identities_each_item(input : ListEmailIdentitiesRequest) : ::Iterator(IdentityInfo)
      list_email_identities_pages(input).flat_map do |page|
        page.email_identities || ::Array(IdentityInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_email_identities_each_item, ListEmailIdentitiesRequest, ::Iterator(IdentityInfo))
    OPERATIONS = {
      {name: :create_configuration_set, input: CreateConfigurationSetRequest, output: CreateConfigurationSetResponse, kind: :request},
      {name: :create_configuration_set_event_destination, input: CreateConfigurationSetEventDestinationRequest, output: CreateConfigurationSetEventDestinationResponse, kind: :request},
      {name: :create_dedicated_ip_pool, input: CreateDedicatedIpPoolRequest, output: CreateDedicatedIpPoolResponse, kind: :request},
      {name: :create_deliverability_test_report, input: CreateDeliverabilityTestReportRequest, output: CreateDeliverabilityTestReportResponse, kind: :request},
      {name: :create_email_identity, input: CreateEmailIdentityRequest, output: CreateEmailIdentityResponse, kind: :request},
      {name: :delete_configuration_set, input: DeleteConfigurationSetRequest, output: DeleteConfigurationSetResponse, kind: :request},
      {name: :delete_configuration_set_event_destination, input: DeleteConfigurationSetEventDestinationRequest, output: DeleteConfigurationSetEventDestinationResponse, kind: :request},
      {name: :delete_dedicated_ip_pool, input: DeleteDedicatedIpPoolRequest, output: DeleteDedicatedIpPoolResponse, kind: :request},
      {name: :delete_email_identity, input: DeleteEmailIdentityRequest, output: DeleteEmailIdentityResponse, kind: :request},
      {name: :get_account, input: GetAccountRequest, output: GetAccountResponse, kind: :request},
      {name: :get_blacklist_reports, input: GetBlacklistReportsRequest, output: GetBlacklistReportsResponse, kind: :request},
      {name: :get_configuration_set, input: GetConfigurationSetRequest, output: GetConfigurationSetResponse, kind: :request},
      {name: :get_configuration_set_event_destinations, input: GetConfigurationSetEventDestinationsRequest, output: GetConfigurationSetEventDestinationsResponse, kind: :request},
      {name: :get_dedicated_ip, input: GetDedicatedIpRequest, output: GetDedicatedIpResponse, kind: :request},
      {name: :get_dedicated_ips, input: GetDedicatedIpsRequest, output: GetDedicatedIpsResponse, kind: :request},
      {name: :get_deliverability_dashboard_options, input: GetDeliverabilityDashboardOptionsRequest, output: GetDeliverabilityDashboardOptionsResponse, kind: :request},
      {name: :get_deliverability_test_report, input: GetDeliverabilityTestReportRequest, output: GetDeliverabilityTestReportResponse, kind: :request},
      {name: :get_domain_deliverability_campaign, input: GetDomainDeliverabilityCampaignRequest, output: GetDomainDeliverabilityCampaignResponse, kind: :request},
      {name: :get_domain_statistics_report, input: GetDomainStatisticsReportRequest, output: GetDomainStatisticsReportResponse, kind: :request},
      {name: :get_email_identity, input: GetEmailIdentityRequest, output: GetEmailIdentityResponse, kind: :request},
      {name: :list_configuration_sets, input: ListConfigurationSetsRequest, output: ListConfigurationSetsResponse, kind: :request},
      {name: :list_dedicated_ip_pools, input: ListDedicatedIpPoolsRequest, output: ListDedicatedIpPoolsResponse, kind: :request},
      {name: :list_deliverability_test_reports, input: ListDeliverabilityTestReportsRequest, output: ListDeliverabilityTestReportsResponse, kind: :request},
      {name: :list_domain_deliverability_campaigns, input: ListDomainDeliverabilityCampaignsRequest, output: ListDomainDeliverabilityCampaignsResponse, kind: :request},
      {name: :list_email_identities, input: ListEmailIdentitiesRequest, output: ListEmailIdentitiesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_account_dedicated_ip_warmup_attributes, input: PutAccountDedicatedIpWarmupAttributesRequest, output: PutAccountDedicatedIpWarmupAttributesResponse, kind: :request},
      {name: :put_account_sending_attributes, input: PutAccountSendingAttributesRequest, output: PutAccountSendingAttributesResponse, kind: :request},
      {name: :put_configuration_set_delivery_options, input: PutConfigurationSetDeliveryOptionsRequest, output: PutConfigurationSetDeliveryOptionsResponse, kind: :request},
      {name: :put_configuration_set_reputation_options, input: PutConfigurationSetReputationOptionsRequest, output: PutConfigurationSetReputationOptionsResponse, kind: :request},
      {name: :put_configuration_set_sending_options, input: PutConfigurationSetSendingOptionsRequest, output: PutConfigurationSetSendingOptionsResponse, kind: :request},
      {name: :put_configuration_set_tracking_options, input: PutConfigurationSetTrackingOptionsRequest, output: PutConfigurationSetTrackingOptionsResponse, kind: :request},
      {name: :put_dedicated_ip_in_pool, input: PutDedicatedIpInPoolRequest, output: PutDedicatedIpInPoolResponse, kind: :request},
      {name: :put_dedicated_ip_warmup_attributes, input: PutDedicatedIpWarmupAttributesRequest, output: PutDedicatedIpWarmupAttributesResponse, kind: :request},
      {name: :put_deliverability_dashboard_option, input: PutDeliverabilityDashboardOptionRequest, output: PutDeliverabilityDashboardOptionResponse, kind: :request},
      {name: :put_email_identity_dkim_attributes, input: PutEmailIdentityDkimAttributesRequest, output: PutEmailIdentityDkimAttributesResponse, kind: :request},
      {name: :put_email_identity_feedback_attributes, input: PutEmailIdentityFeedbackAttributesRequest, output: PutEmailIdentityFeedbackAttributesResponse, kind: :request},
      {name: :put_email_identity_mail_from_attributes, input: PutEmailIdentityMailFromAttributesRequest, output: PutEmailIdentityMailFromAttributesResponse, kind: :request},
      {name: :send_email, input: SendEmailRequest, output: SendEmailResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_configuration_set_event_destination, input: UpdateConfigurationSetEventDestinationRequest, output: UpdateConfigurationSetEventDestinationResponse, kind: :request},
    }
  end
end
