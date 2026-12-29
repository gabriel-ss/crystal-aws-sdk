require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SESV2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("email", config, signing_name: "ses", sdk_id: "SESv2")
    end

    # Associates an S/MIME certificate with an email identity. After the
    # certificate is active, Amazon SES API v2 can add an S/MIME signature
    # to messages that you send from the associated address when signing is
    # enabled on the configuration set used to send the message.
    #
    # The certificate is an X.509 certificate that you manage in Certificate
    # Manager (ACM). You identify it by its Amazon Resource Name (ARN).
    #
    # - If the email identity is a domain, you must specify a `FromAddress`
    #   that belongs to that domain or one of its subdomains. The
    #   certificate applies to messages sent from that address.
    # - If the email identity is an email address, `FromAddress` is
    #   optional. If you specify it, it must exactly match the email
    #   identity.
    #
    # When the association is created, the certificate begins provisioning
    # and its status is `PROVISIONING`. The status changes to `ACTIVE` when
    # the certificate is ready to use for signing. Each email address can
    # have only one certificate association. If an association already
    # exists for the address, this operation returns an error, unless the
    # existing association is in the `DEPROVISIONING` state.
    rest_operation associate_email_identity_certificate, "AssociateEmailIdentityCertificate", ::AWS::SESV2::AssociateEmailIdentityCertificateRequest, ::AWS::SESV2::AssociateEmailIdentityCertificateResponse, "POST", "/v2/email/identity/certificates",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieves batches of metric data collected based on your sending
    # activity.
    #
    # You can execute this operation no more than 16 times per second, and
    # with at most 160 queries from the batches per second (cumulative).
    rest_operation batch_get_metric_data, "BatchGetMetricData", ::AWS::SESV2::BatchGetMetricDataRequest, ::AWS::SESV2::BatchGetMetricDataResponse, "POST", "/v2/email/metrics/batch",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    # Cancels an export job.
    rest_operation cancel_export_job, "CancelExportJob", ::AWS::SESV2::CancelExportJobRequest, ::AWS::SESV2::CancelExportJobResponse, "PUT", "/v2/email/export-jobs/{JobId}/cancel", path_shape: "CancelExportJobRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Create a configuration set. *Configuration sets* are groups of rules
    # that you can apply to the emails that you send. You apply a
    # configuration set to an email by specifying the name of the
    # configuration set when you call the Amazon SES API v2. When you apply
    # a configuration set to an email, all of the rules in that
    # configuration set are applied to the email.
    rest_operation create_configuration_set, "CreateConfigurationSet", ::AWS::SESV2::CreateConfigurationSetRequest, ::AWS::SESV2::CreateConfigurationSetResponse, "POST", "/v2/email/configuration-sets",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, ConcurrentModificationException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Create an event destination. *Events* include message sends,
    # deliveries, opens, clicks, bounces, and complaints. *Event
    # destinations* are places that you can send information about these
    # events to. For example, you can send event data to Amazon EventBridge
    # and associate a rule to send the event to the specified target.
    #
    # A single configuration set can include more than one event
    # destination.
    rest_operation create_configuration_set_event_destination, "CreateConfigurationSetEventDestination", ::AWS::SESV2::CreateConfigurationSetEventDestinationRequest, ::AWS::SESV2::CreateConfigurationSetEventDestinationResponse, "POST", "/v2/email/configuration-sets/{ConfigurationSetName}/event-destinations", path_shape: "CreateConfigurationSetEventDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Creates a contact, which is an end-user who is receiving the email,
    # and adds them to a contact list.
    rest_operation create_contact, "CreateContact", ::AWS::SESV2::CreateContactRequest, ::AWS::SESV2::CreateContactResponse, "POST", "/v2/email/contact-lists/{ContactListName}/contacts", path_shape: "CreateContactRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Creates a contact list.
    rest_operation create_contact_list, "CreateContactList", ::AWS::SESV2::CreateContactListRequest, ::AWS::SESV2::CreateContactListResponse, "POST", "/v2/email/contact-lists",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, LimitExceededException, TooManyRequestsException]

    # Creates a new custom verification email template.
    #
    # For more information about custom verification email templates, see
    # [Using custom verification email
    # templates](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom)
    # in the *Amazon SES Developer Guide*.
    #
    # You can execute this operation no more than once per second.
    rest_operation create_custom_verification_email_template, "CreateCustomVerificationEmailTemplate", ::AWS::SESV2::CreateCustomVerificationEmailTemplateRequest, ::AWS::SESV2::CreateCustomVerificationEmailTemplateResponse, "POST", "/v2/email/custom-verification-email-templates",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Create a new pool of dedicated IP addresses. A pool can include one or
    # more dedicated IP addresses that are associated with your Amazon Web
    # Services account. You can associate a pool with a configuration set.
    # When you send an email that uses that configuration set, the message
    # is sent from one of the addresses in the associated pool.
    rest_operation create_dedicated_ip_pool, "CreateDedicatedIpPool", ::AWS::SESV2::CreateDedicatedIpPoolRequest, ::AWS::SESV2::CreateDedicatedIpPoolResponse, "POST", "/v2/email/dedicated-ip-pools",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, ConcurrentModificationException, LimitExceededException, TooManyRequestsException]

    # Create a new predictive inbox placement test. Predictive inbox
    # placement tests can help you predict how your messages will be handled
    # by various email providers around the world. When you perform a
    # predictive inbox placement test, you provide a sample message that
    # contains the content that you plan to send to your customers. Amazon
    # SES then sends that message to special email addresses spread across
    # several major email providers. After about 24 hours, the test is
    # complete, and you can use the `GetDeliverabilityTestReport` operation
    # to view the results of the test.
    rest_operation create_deliverability_test_report, "CreateDeliverabilityTestReport", ::AWS::SESV2::CreateDeliverabilityTestReportRequest, ::AWS::SESV2::CreateDeliverabilityTestReportResponse, "POST", "/v2/email/deliverability-dashboard/test",
      body: input.to_json, content_type: "application/json",
      errors: [AccountSuspendedException, BadRequestException, ConcurrentModificationException, LimitExceededException, MailFromDomainNotVerifiedException, MessageRejected, NotFoundException, SendingPausedException, TooManyRequestsException]

    # Returns a DNS setup URL that you open at the DNS provider of a domain
    # identity to review and approve the DNS records that Amazon SES
    # recommends. Amazon SES doesn't write any DNS records itself. Your DNS
    # provider publishes them only after you approve them there.
    #
    # To choose which record sets to request, supply the matching block in
    # the request. You can request the following record sets:
    #
    # - `Dkim` – Easy DKIM.
    # - `MailFrom` – A custom MAIL FROM domain.
    # - `Dmarc` – Domain-based Message Authentication, Reporting, and
    #   Conformance (DMARC).
    # - `Tracking` – Open and click tracking.
    # - `Bimi` – Brand Indicators for Message Identification (BIMI).
    #
    # You must supply at least one of these blocks. If you don't, the
    # request returns a `BadRequestException`.
    #
    # For each record set that you request, the `SetupRecords` field in the
    # response reports whether that set was `INCLUDED` in the URL or
    # `SKIPPED`. When a set is skipped, the field also reports the reason.
    #
    # Amazon SES skips a record set for one of the following reasons:
    #
    # - The records already exist, and Amazon SES keeps them.
    # - The records would conflict with records that Amazon SES manages, or
    #   Amazon SES can't resolve the DNS name.
    # - The identity has nothing to publish for the set.
    # - The identity doesn't use Easy DKIM for signing.
    #
    # The response includes `SetupUrl` only when at least one requested
    # record set is `INCLUDED`. When no record set is included, the response
    # omits `SetupUrl` and reports the outcome for each requested set. For
    # manual setup, get the DKIM tokens and MAIL FROM domain from
    # `GetEmailIdentity`.
    #
    # The `EmailIdentity` that you specify must be a domain identity in your
    # account. If you specify an email address identity, the request returns
    # a `BadRequestException`. If the domain identity doesn't exist in your
    # account, the request returns a `NotFoundException`.
    #
    # If the domain's DNS provider doesn't support automatic setup, the
    # request returns a `DnsSetupNotSupportedException`.
    rest_operation create_dns_setup_url, "CreateDnsSetupUrl", ::AWS::SESV2::CreateDnsSetupUrlRequest, ::AWS::SESV2::CreateDnsSetupUrlResponse, "POST", "/v2/email/identities/{EmailIdentity}/dns-setup-url", path_shape: "CreateDnsSetupUrlRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, DnsSetupNotSupportedException, InternalServiceErrorException, NotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Starts the process of verifying an email identity. An *identity* is an
    # email address or domain that you use when you send email. Before you
    # can use an identity to send email, you first have to verify it. By
    # verifying an identity, you demonstrate that you're the owner of the
    # identity, and that you've given Amazon SES API v2 permission to send
    # email from the identity.
    #
    # When you verify an email address, Amazon SES sends an email to the
    # address. Your email address is verified as soon as you follow the link
    # in the verification email.
    #
    # When you verify a domain without specifying the
    # `DkimSigningAttributes` object, this operation provides a set of DKIM
    # tokens. You can convert these tokens into CNAME records, which you
    # then add to the DNS configuration for your domain. Your domain is
    # verified when Amazon SES detects these records in the DNS
    # configuration for your domain. This verification method is known as
    # [Easy
    # DKIM](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html).
    #
    # Alternatively, you can perform the verification process by providing
    # your own public-private key pair. This verification method is known as
    # Bring Your Own DKIM (BYODKIM). To use BYODKIM, your call to the
    # `CreateEmailIdentity` operation has to include the
    # `DkimSigningAttributes` object. When you specify this object, you
    # provide a selector (a component of the DNS record name that identifies
    # the public key to use for DKIM authentication) and a private key.
    #
    # When you verify a domain, this operation provides a set of DKIM
    # tokens, which you can convert into CNAME tokens. You add these CNAME
    # tokens to the DNS configuration for your domain. Your domain is
    # verified when Amazon SES detects these records in the DNS
    # configuration for your domain. For some DNS providers, it can take 72
    # hours or more to complete the domain verification process.
    #
    # Additionally, you can associate an existing configuration set with the
    # email identity that you're verifying.
    rest_operation create_email_identity, "CreateEmailIdentity", ::AWS::SESV2::CreateEmailIdentityRequest, ::AWS::SESV2::CreateEmailIdentityResponse, "POST", "/v2/email/identities",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, ConcurrentModificationException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Creates the specified sending authorization policy for the given
    # identity (an email address or a domain).
    #
    # **Note:**
    #
    # This API is for the identity owner only. If you have not verified the
    # identity, this API will return an error.
    #
    # Sending authorization is a feature that enables an identity owner to
    # authorize other senders to use its identities. For information about
    # using sending authorization, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html).
    #
    # You can execute this operation no more than once per second.
    rest_operation create_email_identity_policy, "CreateEmailIdentityPolicy", ::AWS::SESV2::CreateEmailIdentityPolicyRequest, ::AWS::SESV2::CreateEmailIdentityPolicyResponse, "POST", "/v2/email/identities/{EmailIdentity}/policies/{PolicyName}", path_shape: "CreateEmailIdentityPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Creates an email template. Email templates enable you to send
    # personalized email to one or more destinations in a single API
    # operation. For more information, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html).
    #
    # You can execute this operation no more than once per second.
    rest_operation create_email_template, "CreateEmailTemplate", ::AWS::SESV2::CreateEmailTemplateRequest, ::AWS::SESV2::CreateEmailTemplateResponse, "POST", "/v2/email/templates",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, LimitExceededException, TooManyRequestsException]

    # Creates an export job for a data source and destination.
    #
    # Export jobs run asynchronously. This operation returns a `JobId`. Call
    # `GetExportJob` with that ID until `JobStatus` is `COMPLETED`,
    # `FAILED`, or `CANCELLED`. When the status is `COMPLETED`, download the
    # export file from the pre-signed URL in `ExportDestination.S3Url`. When
    # the status is `FAILED`, see `FailureInfo`. To store a copy in your own
    # bucket, upload the downloaded file to your bucket. Do not include
    # `S3Url` in the request.
    #
    # You can execute this operation no more than once per second.
    rest_operation create_export_job, "CreateExportJob", ::AWS::SESV2::CreateExportJobRequest, ::AWS::SESV2::CreateExportJobResponse, "POST", "/v2/email/export-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Creates an import job for a data destination.
    rest_operation create_import_job, "CreateImportJob", ::AWS::SESV2::CreateImportJobRequest, ::AWS::SESV2::CreateImportJobResponse, "POST", "/v2/email/import-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, LimitExceededException, TooManyRequestsException]

    # Creates a multi-region endpoint (global-endpoint).
    #
    # The primary region is going to be the AWS-Region where the operation
    # is executed. The secondary region has to be provided in request's
    # parameters. From the data flow standpoint there is no difference
    # between primary and secondary regions - sending traffic is divided
    # between the two. The primary region is the region where the resource
    # has been created and where it can be managed.
    rest_operation create_multi_region_endpoint, "CreateMultiRegionEndpoint", ::AWS::SESV2::CreateMultiRegionEndpointRequest, ::AWS::SESV2::CreateMultiRegionEndpointResponse, "POST", "/v2/email/multi-region-endpoints",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, LimitExceededException, TooManyRequestsException]

    # Create a tenant.
    #
    # *Tenants* are logical containers that group related SES resources
    # together. Each tenant can have its own set of resources like email
    # identities, configuration sets, and templates, along with reputation
    # metrics and sending status. This helps isolate and manage email
    # sending for different customers or business units within your Amazon
    # SES API v2 account.
    #
    # You can optionally specify `SuppressionAttributes` to configure
    # tenant-level suppression at creation time. When tenant-level
    # suppression is enabled, Amazon SES maintains a separate suppression
    # list for the tenant instead of using the account-level suppression
    # list.
    rest_operation create_tenant, "CreateTenant", ::AWS::SESV2::CreateTenantRequest, ::AWS::SESV2::CreateTenantResponse, "POST", "/v2/email/tenants",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, LimitExceededException, TooManyRequestsException]

    # Associate a resource with a tenant.
    #
    # *Resources* can be email identities, configuration sets, or email
    # templates. When you associate a resource with a tenant, you can use
    # that resource when sending emails on behalf of that tenant.
    #
    # A single resource can be associated with multiple tenants, allowing
    # for resource sharing across different tenants while maintaining
    # isolation in email sending operations.
    rest_operation create_tenant_resource_association, "CreateTenantResourceAssociation", ::AWS::SESV2::CreateTenantResourceAssociationRequest, ::AWS::SESV2::CreateTenantResourceAssociationResponse, "POST", "/v2/email/tenants/resources",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, NotFoundException, TooManyRequestsException]

    # Delete an existing configuration set.
    #
    # *Configuration sets* are groups of rules that you can apply to the
    # emails you send. You apply a configuration set to an email by
    # including a reference to the configuration set in the headers of the
    # email. When you apply a configuration set to an email, all of the
    # rules in that configuration set are applied to the email.
    rest_operation delete_configuration_set, "DeleteConfigurationSet", ::AWS::SESV2::DeleteConfigurationSetRequest, ::AWS::SESV2::DeleteConfigurationSetResponse, "DELETE", "/v2/email/configuration-sets/{ConfigurationSetName}", path_shape: "DeleteConfigurationSetRequest",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Delete an event destination.
    #
    # *Events* include message sends, deliveries, opens, clicks, bounces,
    # and complaints. *Event destinations* are places that you can send
    # information about these events to. For example, you can send event
    # data to Amazon EventBridge and associate a rule to send the event to
    # the specified target.
    rest_operation delete_configuration_set_event_destination, "DeleteConfigurationSetEventDestination", ::AWS::SESV2::DeleteConfigurationSetEventDestinationRequest, ::AWS::SESV2::DeleteConfigurationSetEventDestinationResponse, "DELETE", "/v2/email/configuration-sets/{ConfigurationSetName}/event-destinations/{EventDestinationName}", path_shape: "DeleteConfigurationSetEventDestinationRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Removes a contact from a contact list.
    rest_operation delete_contact, "DeleteContact", ::AWS::SESV2::DeleteContactRequest, ::AWS::SESV2::DeleteContactResponse, "DELETE", "/v2/email/contact-lists/{ContactListName}/contacts/{EmailAddress}", path_shape: "DeleteContactRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Deletes a contact list and all of the contacts on that list.
    #
    # While a configuration set uses the contact list in its
    # `ContactListOptions`, the request fails.
    rest_operation delete_contact_list, "DeleteContactList", ::AWS::SESV2::DeleteContactListRequest, ::AWS::SESV2::DeleteContactListResponse, "DELETE", "/v2/email/contact-lists/{ContactListName}", path_shape: "DeleteContactListRequest",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Deletes an existing custom verification email template.
    #
    # For more information about custom verification email templates, see
    # [Using custom verification email
    # templates](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom)
    # in the *Amazon SES Developer Guide*.
    #
    # You can execute this operation no more than once per second.
    rest_operation delete_custom_verification_email_template, "DeleteCustomVerificationEmailTemplate", ::AWS::SESV2::DeleteCustomVerificationEmailTemplateRequest, ::AWS::SESV2::DeleteCustomVerificationEmailTemplateResponse, "DELETE", "/v2/email/custom-verification-email-templates/{TemplateName}", path_shape: "DeleteCustomVerificationEmailTemplateRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Delete a dedicated IP pool.
    rest_operation delete_dedicated_ip_pool, "DeleteDedicatedIpPool", ::AWS::SESV2::DeleteDedicatedIpPoolRequest, ::AWS::SESV2::DeleteDedicatedIpPoolResponse, "DELETE", "/v2/email/dedicated-ip-pools/{PoolName}", path_shape: "DeleteDedicatedIpPoolRequest",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Deletes an email identity. An identity can be either an email address
    # or a domain name.
    rest_operation delete_email_identity, "DeleteEmailIdentity", ::AWS::SESV2::DeleteEmailIdentityRequest, ::AWS::SESV2::DeleteEmailIdentityResponse, "DELETE", "/v2/email/identities/{EmailIdentity}", path_shape: "DeleteEmailIdentityRequest",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Deletes the specified sending authorization policy for the given
    # identity (an email address or a domain). This API returns successfully
    # even if a policy with the specified name does not exist.
    #
    # **Note:**
    #
    # This API is for the identity owner only. If you have not verified the
    # identity, this API will return an error.
    #
    # Sending authorization is a feature that enables an identity owner to
    # authorize other senders to use its identities. For information about
    # using sending authorization, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html).
    #
    # You can execute this operation no more than once per second.
    rest_operation delete_email_identity_policy, "DeleteEmailIdentityPolicy", ::AWS::SESV2::DeleteEmailIdentityPolicyRequest, ::AWS::SESV2::DeleteEmailIdentityPolicyResponse, "DELETE", "/v2/email/identities/{EmailIdentity}/policies/{PolicyName}", path_shape: "DeleteEmailIdentityPolicyRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Deletes an email template.
    #
    # You can execute this operation no more than once per second.
    rest_operation delete_email_template, "DeleteEmailTemplate", ::AWS::SESV2::DeleteEmailTemplateRequest, ::AWS::SESV2::DeleteEmailTemplateResponse, "DELETE", "/v2/email/templates/{TemplateName}", path_shape: "DeleteEmailTemplateRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Deletes a multi-region endpoint (global-endpoint).
    #
    # Only multi-region endpoints (global-endpoints) whose primary region is
    # the AWS-Region where operation is executed can be deleted.
    rest_operation delete_multi_region_endpoint, "DeleteMultiRegionEndpoint", ::AWS::SESV2::DeleteMultiRegionEndpointRequest, ::AWS::SESV2::DeleteMultiRegionEndpointResponse, "DELETE", "/v2/email/multi-region-endpoints/{EndpointName}", path_shape: "DeleteMultiRegionEndpointRequest",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Removes an email address from the suppression list for your account or
    # for a specific tenant. To target a tenant's suppression list, specify
    # the `TenantName` parameter. If you omit `TenantName`, the address is
    # removed from the account-level suppression list.
    rest_operation delete_suppressed_destination, "DeleteSuppressedDestination", ::AWS::SESV2::DeleteSuppressedDestinationRequest, ::AWS::SESV2::DeleteSuppressedDestinationResponse, "DELETE", "/v2/email/suppression/addresses/{EmailAddress}", path_shape: "DeleteSuppressedDestinationRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Delete an existing tenant.
    #
    # When you delete a tenant, its associations with resources are removed,
    # but the resources themselves are not deleted.
    rest_operation delete_tenant, "DeleteTenant", ::AWS::SESV2::DeleteTenantRequest, ::AWS::SESV2::DeleteTenantResponse, "POST", "/v2/email/tenants/delete",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Delete an association between a tenant and a resource.
    #
    # When you delete a tenant-resource association, the resource itself is
    # not deleted, only its association with the specific tenant is removed.
    # After removal, the resource will no longer be available for use with
    # that tenant's email sending operations.
    rest_operation delete_tenant_resource_association, "DeleteTenantResourceAssociation", ::AWS::SESV2::DeleteTenantResourceAssociationRequest, ::AWS::SESV2::DeleteTenantResourceAssociationResponse, "POST", "/v2/email/tenants/resources/delete",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Removes the association between an S/MIME certificate and an email
    # identity. After the association is removed, Amazon SES API v2 stops
    # adding an S/MIME signature to messages sent from that address.
    #
    # If the email identity is a domain, specify the `FromAddress` whose
    # certificate association you want to remove.
    #
    # This operation is idempotent. If the specified email identity exists
    # but there's no matching certificate association, the operation
    # succeeds without making any changes. Amazon SES API v2 returns a
    # `NotFoundException` only when the specified email identity doesn't
    # exist.
    rest_operation disassociate_email_identity_certificate, "DisassociateEmailIdentityCertificate", ::AWS::SESV2::DisassociateEmailIdentityCertificateRequest, ::AWS::SESV2::DisassociateEmailIdentityCertificateResponse, "POST", "/v2/email/identity/certificates/delete",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Obtain information about the email-sending status and capabilities of
    # your Amazon SES account in the current Amazon Web Services Region.
    rest_operation get_account, "GetAccount", ::AWS::SESV2::GetAccountRequest, ::AWS::SESV2::GetAccountResponse, "GET", "/v2/email/account",
      errors: [BadRequestException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Retrieve a list of the blacklists that your dedicated IP addresses
    # appear on.
    rest_operation get_blacklist_reports, "GetBlacklistReports", ::AWS::SESV2::GetBlacklistReportsRequest, ::AWS::SESV2::GetBlacklistReportsResponse, "GET", "/v2/email/deliverability-dashboard/blacklist-report",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Get information about an existing configuration set, including the
    # dedicated IP pool that it's associated with, whether or not it's
    # enabled for sending email, and more.
    #
    # *Configuration sets* are groups of rules that you can apply to the
    # emails you send. You apply a configuration set to an email by
    # including a reference to the configuration set in the headers of the
    # email. When you apply a configuration set to an email, all of the
    # rules in that configuration set are applied to the email.
    rest_operation get_configuration_set, "GetConfigurationSet", ::AWS::SESV2::GetConfigurationSetRequest, ::AWS::SESV2::GetConfigurationSetResponse, "GET", "/v2/email/configuration-sets/{ConfigurationSetName}", path_shape: "GetConfigurationSetRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve a list of event destinations that are associated with a
    # configuration set.
    #
    # *Events* include message sends, deliveries, opens, clicks, bounces,
    # and complaints. *Event destinations* are places that you can send
    # information about these events to. For example, you can send event
    # data to Amazon EventBridge and associate a rule to send the event to
    # the specified target.
    rest_operation get_configuration_set_event_destinations, "GetConfigurationSetEventDestinations", ::AWS::SESV2::GetConfigurationSetEventDestinationsRequest, ::AWS::SESV2::GetConfigurationSetEventDestinationsResponse, "GET", "/v2/email/configuration-sets/{ConfigurationSetName}/event-destinations", path_shape: "GetConfigurationSetEventDestinationsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Returns a contact from a contact list.
    rest_operation get_contact, "GetContact", ::AWS::SESV2::GetContactRequest, ::AWS::SESV2::GetContactResponse, "GET", "/v2/email/contact-lists/{ContactListName}/contacts/{EmailAddress}", path_shape: "GetContactRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Returns contact list metadata. It does not return any information
    # about the contacts present in the list.
    rest_operation get_contact_list, "GetContactList", ::AWS::SESV2::GetContactListRequest, ::AWS::SESV2::GetContactListResponse, "GET", "/v2/email/contact-lists/{ContactListName}", path_shape: "GetContactListRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Returns the custom email verification template for the template name
    # you specify.
    #
    # For more information about custom verification email templates, see
    # [Using custom verification email
    # templates](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom)
    # in the *Amazon SES Developer Guide*.
    #
    # You can execute this operation no more than once per second.
    rest_operation get_custom_verification_email_template, "GetCustomVerificationEmailTemplate", ::AWS::SESV2::GetCustomVerificationEmailTemplateRequest, ::AWS::SESV2::GetCustomVerificationEmailTemplateResponse, "GET", "/v2/email/custom-verification-email-templates/{TemplateName}", path_shape: "GetCustomVerificationEmailTemplateRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Get information about a dedicated IP address, including the name of
    # the dedicated IP pool that it's associated with, as well information
    # about the automatic warm-up process for the address.
    rest_operation get_dedicated_ip, "GetDedicatedIp", ::AWS::SESV2::GetDedicatedIpRequest, ::AWS::SESV2::GetDedicatedIpResponse, "GET", "/v2/email/dedicated-ips/{Ip}", path_shape: "GetDedicatedIpRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve information about the dedicated pool.
    rest_operation get_dedicated_ip_pool, "GetDedicatedIpPool", ::AWS::SESV2::GetDedicatedIpPoolRequest, ::AWS::SESV2::GetDedicatedIpPoolResponse, "GET", "/v2/email/dedicated-ip-pools/{PoolName}", path_shape: "GetDedicatedIpPoolRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # List the dedicated IP addresses that are associated with your Amazon
    # Web Services account.
    rest_operation get_dedicated_ips, "GetDedicatedIps", ::AWS::SESV2::GetDedicatedIpsRequest, ::AWS::SESV2::GetDedicatedIpsResponse, "GET", "/v2/email/dedicated-ips",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve information about the status of the Deliverability dashboard
    # for your account. When the Deliverability dashboard is enabled, you
    # gain access to reputation, deliverability, and other metrics for the
    # domains that you use to send email. You also gain the ability to
    # perform predictive inbox placement tests.
    #
    # When you use the Deliverability dashboard, you pay a monthly
    # subscription charge, in addition to any other fees that you accrue by
    # using Amazon SES and other Amazon Web Services services. For more
    # information about the features and cost of a Deliverability dashboard
    # subscription, see [Amazon SES
    # Pricing](http://aws.amazon.com/ses/pricing/).
    rest_operation get_deliverability_dashboard_options, "GetDeliverabilityDashboardOptions", ::AWS::SESV2::GetDeliverabilityDashboardOptionsRequest, ::AWS::SESV2::GetDeliverabilityDashboardOptionsResponse, "GET", "/v2/email/deliverability-dashboard",
      errors: [BadRequestException, LimitExceededException, TooManyRequestsException]

    # Retrieve the results of a predictive inbox placement test.
    rest_operation get_deliverability_test_report, "GetDeliverabilityTestReport", ::AWS::SESV2::GetDeliverabilityTestReportRequest, ::AWS::SESV2::GetDeliverabilityTestReportResponse, "GET", "/v2/email/deliverability-dashboard/test-reports/{ReportId}", path_shape: "GetDeliverabilityTestReportRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve all the deliverability data for a specific campaign. This
    # data is available for a campaign only if the campaign sent email by
    # using a domain that the Deliverability dashboard is enabled for.
    rest_operation get_domain_deliverability_campaign, "GetDomainDeliverabilityCampaign", ::AWS::SESV2::GetDomainDeliverabilityCampaignRequest, ::AWS::SESV2::GetDomainDeliverabilityCampaignResponse, "GET", "/v2/email/deliverability-dashboard/campaigns/{CampaignId}", path_shape: "GetDomainDeliverabilityCampaignRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve inbox placement and engagement rates for the domains that you
    # use to send email.
    rest_operation get_domain_statistics_report, "GetDomainStatisticsReport", ::AWS::SESV2::GetDomainStatisticsReportRequest, ::AWS::SESV2::GetDomainStatisticsReportResponse, "GET", "/v2/email/deliverability-dashboard/statistics-report/{Domain}", path_shape: "GetDomainStatisticsReportRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Provides validation insights about a specific email address, including
    # syntax validation, DNS record checks, mailbox existence, and other
    # deliverability factors.
    rest_operation get_email_address_insights, "GetEmailAddressInsights", ::AWS::SESV2::GetEmailAddressInsightsRequest, ::AWS::SESV2::GetEmailAddressInsightsResponse, "POST", "/v2/email/email-address-insights",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Provides information about a specific identity, including the
    # identity's verification status, sending authorization policies, its
    # DKIM authentication status, and its custom Mail-From settings.
    rest_operation get_email_identity, "GetEmailIdentity", ::AWS::SESV2::GetEmailIdentityRequest, ::AWS::SESV2::GetEmailIdentityResponse, "GET", "/v2/email/identities/{EmailIdentity}", path_shape: "GetEmailIdentityRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Returns the requested sending authorization policies for the given
    # identity (an email address or a domain). The policies are returned as
    # a map of policy names to policy contents. You can retrieve a maximum
    # of 20 policies at a time.
    #
    # **Note:**
    #
    # This API is for the identity owner only. If you have not verified the
    # identity, this API will return an error.
    #
    # Sending authorization is a feature that enables an identity owner to
    # authorize other senders to use its identities. For information about
    # using sending authorization, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html).
    #
    # You can execute this operation no more than once per second.
    rest_operation get_email_identity_policies, "GetEmailIdentityPolicies", ::AWS::SESV2::GetEmailIdentityPoliciesRequest, ::AWS::SESV2::GetEmailIdentityPoliciesResponse, "GET", "/v2/email/identities/{EmailIdentity}/policies", path_shape: "GetEmailIdentityPoliciesRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Displays the template object (which includes the subject line, HTML
    # part and text part) for the template you specify.
    #
    # You can execute this operation no more than 50 times per second.
    rest_operation get_email_template, "GetEmailTemplate", ::AWS::SESV2::GetEmailTemplateRequest, ::AWS::SESV2::GetEmailTemplateResponse, "GET", "/v2/email/templates/{TemplateName}", path_shape: "GetEmailTemplateRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Provides information about an export job.
    #
    # When the job status is `COMPLETED`, the response includes a pre-signed
    # URL in `ExportDestination.S3Url` that you use to download the export
    # file.
    rest_operation get_export_job, "GetExportJob", ::AWS::SESV2::GetExportJobRequest, ::AWS::SESV2::GetExportJobResponse, "GET", "/v2/email/export-jobs/{JobId}", path_shape: "GetExportJobRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Retrieves the health of your Amazon SES account in the current Amazon
    # Web Services Region: a score out of 100, its status, and the state of
    # each vital. For each vital, the response lists the issues that lower
    # its score and the recommendations that fix them.
    rest_operation get_health, "GetHealth", ::AWS::SESV2::GetHealthRequest, ::AWS::SESV2::GetHealthResponse, "GET", "/v2/email/vdm/health",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    # Provides information about an import job.
    rest_operation get_import_job, "GetImportJob", ::AWS::SESV2::GetImportJobRequest, ::AWS::SESV2::GetImportJobResponse, "GET", "/v2/email/import-jobs/{JobId}", path_shape: "GetImportJobRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Provides information about a specific message, including the from
    # address, the subject, the recipient address, email tags, as well as
    # events associated with the message.
    #
    # You can execute this operation no more than once per second.
    rest_operation get_message_insights, "GetMessageInsights", ::AWS::SESV2::GetMessageInsightsRequest, ::AWS::SESV2::GetMessageInsightsResponse, "GET", "/v2/email/insights/{MessageId}", path_shape: "GetMessageInsightsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Displays the multi-region endpoint (global-endpoint) configuration.
    #
    # Only multi-region endpoints (global-endpoints) whose primary region is
    # the AWS-Region where operation is executed can be displayed.
    rest_operation get_multi_region_endpoint, "GetMultiRegionEndpoint", ::AWS::SESV2::GetMultiRegionEndpointRequest, ::AWS::SESV2::GetMultiRegionEndpointResponse, "GET", "/v2/email/multi-region-endpoints/{EndpointName}", path_shape: "GetMultiRegionEndpointRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieves details about a recommendation for your Amazon SES account
    # in the current Amazon Web Services Region.
    rest_operation get_recommendation, "GetRecommendation", ::AWS::SESV2::GetRecommendationRequest, ::AWS::SESV2::GetRecommendationResponse, "GET", "/v2/email/vdm/recommendations/{RecommendationId}", path_shape: "GetRecommendationRequest",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    # Retrieve information about a specific reputation entity, including its
    # reputation management policy, customer-managed status, Amazon Web
    # Services Amazon SES-managed status, and aggregate sending status.
    #
    # *Reputation entities* represent resources in your Amazon SES account
    # that have reputation tracking and management capabilities. The
    # reputation impact reflects the highest impact reputation finding for
    # the entity. Reputation findings can be retrieved using the
    # `ListRecommendations` operation.
    rest_operation get_reputation_entity, "GetReputationEntity", ::AWS::SESV2::GetReputationEntityRequest, ::AWS::SESV2::GetReputationEntityResponse, "GET", "/v2/email/reputation/entities/{ReputationEntityType}/{ReputationEntityReference}", path_shape: "GetReputationEntityRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieves information about a specific email address that's on the
    # suppression list for your account or for a specific tenant. To target
    # a tenant's suppression list, specify the `TenantName` parameter. If
    # you omit `TenantName`, the operation targets the account-level
    # suppression list.
    rest_operation get_suppressed_destination, "GetSuppressedDestination", ::AWS::SESV2::GetSuppressedDestinationRequest, ::AWS::SESV2::GetSuppressedDestinationResponse, "GET", "/v2/email/suppression/addresses/{EmailAddress}", path_shape: "GetSuppressedDestinationRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Get information about a specific tenant, including the tenant's name,
    # ID, ARN, creation timestamp, tags, sending status, and suppression
    # attributes.
    rest_operation get_tenant, "GetTenant", ::AWS::SESV2::GetTenantRequest, ::AWS::SESV2::GetTenantResponse, "POST", "/v2/email/tenants/get",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # List all of the configuration sets associated with your account in the
    # current region.
    #
    # *Configuration sets* are groups of rules that you can apply to the
    # emails you send. You apply a configuration set to an email by
    # including a reference to the configuration set in the headers of the
    # email. When you apply a configuration set to an email, all of the
    # rules in that configuration set are applied to the email.
    rest_operation list_configuration_sets, "ListConfigurationSets", ::AWS::SESV2::ListConfigurationSetsRequest, ::AWS::SESV2::ListConfigurationSetsResponse, "POST", "/v2/email/list-configuration-sets",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Lists all of the contact lists available.
    #
    # If your output includes a "NextToken" field with a string value, this
    # indicates there may be additional contacts on the filtered list -
    # regardless of the number of contacts returned.
    rest_operation list_contact_lists, "ListContactLists", ::AWS::SESV2::ListContactListsRequest, ::AWS::SESV2::ListContactListsResponse, "GET", "/v2/email/contact-lists",
      errors: [BadRequestException, TooManyRequestsException]

    # Lists the contacts present in a specific contact list.
    rest_operation list_contacts, "ListContacts", ::AWS::SESV2::ListContactsRequest, ::AWS::SESV2::ListContactsResponse, "POST", "/v2/email/contact-lists/{ContactListName}/contacts/list", path_shape: "ListContactsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists the existing custom verification email templates for your
    # account in the current Amazon Web Services Region.
    #
    # For more information about custom verification email templates, see
    # [Using custom verification email
    # templates](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom)
    # in the *Amazon SES Developer Guide*.
    #
    # You can execute this operation no more than once per second.
    rest_operation list_custom_verification_email_templates, "ListCustomVerificationEmailTemplates", ::AWS::SESV2::ListCustomVerificationEmailTemplatesRequest, ::AWS::SESV2::ListCustomVerificationEmailTemplatesResponse, "GET", "/v2/email/custom-verification-email-templates",
      errors: [BadRequestException, TooManyRequestsException]

    # List all of the dedicated IP pools that exist in your Amazon Web
    # Services account in the current Region.
    rest_operation list_dedicated_ip_pools, "ListDedicatedIpPools", ::AWS::SESV2::ListDedicatedIpPoolsRequest, ::AWS::SESV2::ListDedicatedIpPoolsResponse, "GET", "/v2/email/dedicated-ip-pools",
      errors: [BadRequestException, TooManyRequestsException]

    # Show a list of the predictive inbox placement tests that you've
    # performed, regardless of their statuses. For predictive inbox
    # placement tests that are complete, you can use the
    # `GetDeliverabilityTestReport` operation to view the results.
    rest_operation list_deliverability_test_reports, "ListDeliverabilityTestReports", ::AWS::SESV2::ListDeliverabilityTestReportsRequest, ::AWS::SESV2::ListDeliverabilityTestReportsResponse, "GET", "/v2/email/deliverability-dashboard/test-reports",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieve deliverability data for all the campaigns that used a
    # specific domain to send email during a specified time range. This data
    # is available for a domain only if you enabled the Deliverability
    # dashboard for the domain.
    rest_operation list_domain_deliverability_campaigns, "ListDomainDeliverabilityCampaigns", ::AWS::SESV2::ListDomainDeliverabilityCampaignsRequest, ::AWS::SESV2::ListDomainDeliverabilityCampaignsResponse, "GET", "/v2/email/deliverability-dashboard/domains/{SubscribedDomain}/campaigns", path_shape: "ListDomainDeliverabilityCampaignsRequest",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Returns a list of all of the email identities that are associated with
    # your Amazon Web Services account. An identity can be either an email
    # address or a domain. This operation returns identities that are
    # verified as well as those that aren't. This operation returns
    # identities that are associated with Amazon SES and Amazon Pinpoint.
    rest_operation list_email_identities, "ListEmailIdentities", ::AWS::SESV2::ListEmailIdentitiesRequest, ::AWS::SESV2::ListEmailIdentitiesResponse, "POST", "/v2/email/list-identities",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Lists the S/MIME certificates that are associated with the specified
    # email identity. The results include certificates in all states, such
    # as `PROVISIONING`, `ACTIVE`, `INACTIVE`, `DEPROVISIONING`, and
    # `FAILED`.
    #
    # If a certificate has passed its expiration time, it's returned with a
    # status of `FAILED`.
    #
    # We recommend using pagination to ensure that the operation returns
    # quickly and successfully. When there are more results than fit in a
    # single response, the response includes a `NextToken` value that you
    # use in a subsequent call to retrieve the next set of results.
    rest_operation list_email_identity_certificates, "ListEmailIdentityCertificates", ::AWS::SESV2::ListEmailIdentityCertificatesRequest, ::AWS::SESV2::ListEmailIdentityCertificatesResponse, "POST", "/v2/email/identity/certificates/list",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Lists the email templates present in your Amazon SES account in the
    # current Amazon Web Services Region.
    #
    # You can execute this operation no more than once per second.
    rest_operation list_email_templates, "ListEmailTemplates", ::AWS::SESV2::ListEmailTemplatesRequest, ::AWS::SESV2::ListEmailTemplatesResponse, "GET", "/v2/email/templates",
      errors: [BadRequestException, TooManyRequestsException]

    # Lists all of the export jobs.
    rest_operation list_export_jobs, "ListExportJobs", ::AWS::SESV2::ListExportJobsRequest, ::AWS::SESV2::ListExportJobsResponse, "POST", "/v2/email/list-export-jobs",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Lists all of the import jobs.
    rest_operation list_import_jobs, "ListImportJobs", ::AWS::SESV2::ListImportJobsRequest, ::AWS::SESV2::ListImportJobsResponse, "POST", "/v2/email/import-jobs/list",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # List the multi-region endpoints (global-endpoints).
    #
    # Only multi-region endpoints (global-endpoints) whose primary region is
    # the AWS-Region where operation is executed will be listed.
    rest_operation list_multi_region_endpoints, "ListMultiRegionEndpoints", ::AWS::SESV2::ListMultiRegionEndpointsRequest, ::AWS::SESV2::ListMultiRegionEndpointsResponse, "GET", "/v2/email/multi-region-endpoints",
      errors: [BadRequestException, TooManyRequestsException]

    # Lists the history of a recommendation in your Amazon SES account in
    # the current Amazon Web Services Region: what Amazon SES observed, each
    # decision and change, and what Amazon SES observed after a change.
    rest_operation list_recommendation_events, "ListRecommendationEvents", ::AWS::SESV2::ListRecommendationEventsRequest, ::AWS::SESV2::ListRecommendationEventsResponse, "POST", "/v2/email/vdm/recommendations/{RecommendationId}/events/list", path_shape: "ListRecommendationEventsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists the recommendations present in your Amazon SES account in the
    # current Amazon Web Services Region.
    #
    # You can execute this operation no more than once per second.
    rest_operation list_recommendations, "ListRecommendations", ::AWS::SESV2::ListRecommendationsRequest, ::AWS::SESV2::ListRecommendationsResponse, "POST", "/v2/email/vdm/recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # List reputation entities in your Amazon SES account in the current
    # Amazon Web Services Region. You can filter the results by entity type,
    # reputation impact, sending status, or entity reference prefix.
    #
    # *Reputation entities* represent resources in your account that have
    # reputation tracking and management capabilities. Use this operation to
    # get an overview of all entities and their current reputation status.
    rest_operation list_reputation_entities, "ListReputationEntities", ::AWS::SESV2::ListReputationEntitiesRequest, ::AWS::SESV2::ListReputationEntitiesResponse, "POST", "/v2/email/reputation/entities",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # List all tenants associated with a specific resource.
    #
    # This operation returns a list of tenants that are associated with the
    # specified resource. This is useful for understanding which tenants are
    # currently using a particular resource such as an email identity,
    # configuration set, or email template.
    rest_operation list_resource_tenants, "ListResourceTenants", ::AWS::SESV2::ListResourceTenantsRequest, ::AWS::SESV2::ListResourceTenantsResponse, "POST", "/v2/email/resources/tenants/list",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Retrieves a list of email addresses that are on the suppression list
    # for your account or for a specific tenant. To target a tenant's
    # suppression list, specify the `TenantName` parameter. If you omit
    # `TenantName`, the operation targets the account-level suppression
    # list.
    rest_operation list_suppressed_destinations, "ListSuppressedDestinations", ::AWS::SESV2::ListSuppressedDestinationsRequest, ::AWS::SESV2::ListSuppressedDestinationsResponse, "GET", "/v2/email/suppression/addresses",
      errors: [BadRequestException, InvalidNextTokenException, NotFoundException, TooManyRequestsException]

    # Retrieve a list of the tags (keys and values) that are associated with
    # a specified resource. A *tag* is a label that you optionally define
    # and associate with a resource. Each tag consists of a required *tag
    # key* and an optional associated *tag value*. A tag key is a general
    # label that acts as a category for more specific tag values. A tag
    # value acts as a descriptor within a tag key.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SESV2::ListTagsForResourceRequest, ::AWS::SESV2::ListTagsForResourceResponse, "GET", "/v2/email/tags",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # List all resources associated with a specific tenant.
    #
    # This operation returns a list of resources (email identities,
    # configuration sets, or email templates) that are associated with the
    # specified tenant. You can optionally filter the results by resource
    # type.
    rest_operation list_tenant_resources, "ListTenantResources", ::AWS::SESV2::ListTenantResourcesRequest, ::AWS::SESV2::ListTenantResourcesResponse, "POST", "/v2/email/tenants/resources/list",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # List all tenants associated with your account in the current Amazon
    # Web Services Region.
    #
    # This operation returns basic information about each tenant, such as
    # tenant name, ID, ARN, and creation timestamp.
    rest_operation list_tenants, "ListTenants", ::AWS::SESV2::ListTenantsRequest, ::AWS::SESV2::ListTenantsResponse, "POST", "/v2/email/tenants/list",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Enable or disable the automatic warm-up feature for dedicated IP
    # addresses.
    rest_operation put_account_dedicated_ip_warmup_attributes, "PutAccountDedicatedIpWarmupAttributes", ::AWS::SESV2::PutAccountDedicatedIpWarmupAttributesRequest, ::AWS::SESV2::PutAccountDedicatedIpWarmupAttributesResponse, "PUT", "/v2/email/account/dedicated-ips/warmup",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Set the shared pool delivery mode for your Amazon SES account in the
    # current Amazon Web Services Region. The mode controls whether Amazon
    # SES can deliver your email from shared IP addresses in other Amazon
    # Web Services Regions within the same Amazon Web Services partition.
    #
    # A change may take a few minutes to take effect. Messages that are
    # already queued for delivery keep the mode that they were sent with.
    rest_operation put_account_delivery_attributes, "PutAccountDeliveryAttributes", ::AWS::SESV2::PutAccountDeliveryAttributesRequest, ::AWS::SESV2::PutAccountDeliveryAttributesResponse, "POST", "/v2/email/account/delivery",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Update your Amazon SES account details.
    rest_operation put_account_details, "PutAccountDetails", ::AWS::SESV2::PutAccountDetailsRequest, ::AWS::SESV2::PutAccountDetailsResponse, "POST", "/v2/email/account/details",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, TooManyRequestsException]

    # Set the pricing plan for your Amazon SES account.
    rest_operation put_account_pricing_attributes, "PutAccountPricingAttributes", ::AWS::SESV2::PutAccountPricingAttributesRequest, ::AWS::SESV2::PutAccountPricingAttributesResponse, "PUT", "/v2/email/account/pricing-attributes",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, TooManyRequestsException]

    # Enable or disable the ability of your account to send email.
    rest_operation put_account_sending_attributes, "PutAccountSendingAttributes", ::AWS::SESV2::PutAccountSendingAttributesRequest, ::AWS::SESV2::PutAccountSendingAttributesResponse, "PUT", "/v2/email/account/sending",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Change the settings for the account-level suppression list.
    rest_operation put_account_suppression_attributes, "PutAccountSuppressionAttributes", ::AWS::SESV2::PutAccountSuppressionAttributesRequest, ::AWS::SESV2::PutAccountSuppressionAttributesResponse, "PUT", "/v2/email/account/suppression",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Update your Amazon SES account VDM attributes.
    #
    # You can execute this operation no more than once per second.
    rest_operation put_account_vdm_attributes, "PutAccountVdmAttributes", ::AWS::SESV2::PutAccountVdmAttributesRequest, ::AWS::SESV2::PutAccountVdmAttributesResponse, "PUT", "/v2/email/account/vdm",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, TooManyRequestsException]

    # Associate the configuration set with a MailManager archive. When you
    # send email using the `SendEmail` or `SendBulkEmail` operations the
    # message as it will be given to the receiving SMTP server will be
    # archived, along with the recipient information.
    rest_operation put_configuration_set_archiving_options, "PutConfigurationSetArchivingOptions", ::AWS::SESV2::PutConfigurationSetArchivingOptionsRequest, ::AWS::SESV2::PutConfigurationSetArchivingOptionsResponse, "PUT", "/v2/email/configuration-sets/{ConfigurationSetName}/archiving-options", path_shape: "PutConfigurationSetArchivingOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Specify the delivery options for a configuration set. You can
    # associate the configuration set with a dedicated IP pool, and set its
    # TLS policy, maximum delivery time, and shared pool delivery mode.
    rest_operation put_configuration_set_delivery_options, "PutConfigurationSetDeliveryOptions", ::AWS::SESV2::PutConfigurationSetDeliveryOptionsRequest, ::AWS::SESV2::PutConfigurationSetDeliveryOptionsResponse, "PUT", "/v2/email/configuration-sets/{ConfigurationSetName}/delivery-options", path_shape: "PutConfigurationSetDeliveryOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Enable or disable collection of reputation metrics for emails that you
    # send using a particular configuration set in a specific Amazon Web
    # Services Region.
    rest_operation put_configuration_set_reputation_options, "PutConfigurationSetReputationOptions", ::AWS::SESV2::PutConfigurationSetReputationOptionsRequest, ::AWS::SESV2::PutConfigurationSetReputationOptionsResponse, "PUT", "/v2/email/configuration-sets/{ConfigurationSetName}/reputation-options", path_shape: "PutConfigurationSetReputationOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Enable or disable email sending for messages that use a particular
    # configuration set in a specific Amazon Web Services Region.
    rest_operation put_configuration_set_sending_options, "PutConfigurationSetSendingOptions", ::AWS::SESV2::PutConfigurationSetSendingOptionsRequest, ::AWS::SESV2::PutConfigurationSetSendingOptionsResponse, "PUT", "/v2/email/configuration-sets/{ConfigurationSetName}/sending", path_shape: "PutConfigurationSetSendingOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Specify the suppression list preferences for a configuration set. You
    # can also use this operation to specify a `SuppressionScope` to
    # override the suppression scope of the tenant or account for emails
    # sent using this configuration set.
    rest_operation put_configuration_set_suppression_options, "PutConfigurationSetSuppressionOptions", ::AWS::SESV2::PutConfigurationSetSuppressionOptionsRequest, ::AWS::SESV2::PutConfigurationSetSuppressionOptionsResponse, "PUT", "/v2/email/configuration-sets/{ConfigurationSetName}/suppression-options", path_shape: "PutConfigurationSetSuppressionOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Specify a custom domain to use for open and click tracking elements in
    # email that you send.
    rest_operation put_configuration_set_tracking_options, "PutConfigurationSetTrackingOptions", ::AWS::SESV2::PutConfigurationSetTrackingOptionsRequest, ::AWS::SESV2::PutConfigurationSetTrackingOptionsResponse, "PUT", "/v2/email/configuration-sets/{ConfigurationSetName}/tracking-options", path_shape: "PutConfigurationSetTrackingOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Specify VDM preferences for email that you send using the
    # configuration set.
    #
    # You can execute this operation no more than once per second.
    rest_operation put_configuration_set_vdm_options, "PutConfigurationSetVdmOptions", ::AWS::SESV2::PutConfigurationSetVdmOptionsRequest, ::AWS::SESV2::PutConfigurationSetVdmOptionsResponse, "PUT", "/v2/email/configuration-sets/{ConfigurationSetName}/vdm-options", path_shape: "PutConfigurationSetVdmOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Move a dedicated IP address to an existing dedicated IP pool.
    #
    # **Note:**
    #
    # The dedicated IP address that you specify must already exist, and must
    # be associated with your Amazon Web Services account.
    #
    # The dedicated IP pool you specify must already exist. You can create a
    # new pool by using the `CreateDedicatedIpPool` operation.
    rest_operation put_dedicated_ip_in_pool, "PutDedicatedIpInPool", ::AWS::SESV2::PutDedicatedIpInPoolRequest, ::AWS::SESV2::PutDedicatedIpInPoolResponse, "PUT", "/v2/email/dedicated-ips/{Ip}/pool", path_shape: "PutDedicatedIpInPoolRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Used to convert a dedicated IP pool to a different scaling mode.
    #
    # **Note:**
    #
    # `MANAGED` pools cannot be converted to `STANDARD` scaling mode.
    rest_operation put_dedicated_ip_pool_scaling_attributes, "PutDedicatedIpPoolScalingAttributes", ::AWS::SESV2::PutDedicatedIpPoolScalingAttributesRequest, ::AWS::SESV2::PutDedicatedIpPoolScalingAttributesResponse, "PUT", "/v2/email/dedicated-ip-pools/{PoolName}/scaling", path_shape: "PutDedicatedIpPoolScalingAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    rest_operation put_dedicated_ip_warmup_attributes, "PutDedicatedIpWarmupAttributes", ::AWS::SESV2::PutDedicatedIpWarmupAttributesRequest, ::AWS::SESV2::PutDedicatedIpWarmupAttributesResponse, "PUT", "/v2/email/dedicated-ips/{Ip}/warmup", path_shape: "PutDedicatedIpWarmupAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Enable or disable the Deliverability dashboard. When you enable the
    # Deliverability dashboard, you gain access to reputation,
    # deliverability, and other metrics for the domains that you use to send
    # email. You also gain the ability to perform predictive inbox placement
    # tests.
    #
    # When you use the Deliverability dashboard, you pay a monthly
    # subscription charge, in addition to any other fees that you accrue by
    # using Amazon SES and other Amazon Web Services services. For more
    # information about the features and cost of a Deliverability dashboard
    # subscription, see [Amazon SES
    # Pricing](http://aws.amazon.com/ses/pricing/).
    rest_operation put_deliverability_dashboard_option, "PutDeliverabilityDashboardOption", ::AWS::SESV2::PutDeliverabilityDashboardOptionRequest, ::AWS::SESV2::PutDeliverabilityDashboardOptionResponse, "PUT", "/v2/email/deliverability-dashboard",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Used to associate a configuration set with an email identity.
    rest_operation put_email_identity_configuration_set_attributes, "PutEmailIdentityConfigurationSetAttributes", ::AWS::SESV2::PutEmailIdentityConfigurationSetAttributesRequest, ::AWS::SESV2::PutEmailIdentityConfigurationSetAttributesResponse, "PUT", "/v2/email/identities/{EmailIdentity}/configuration-set", path_shape: "PutEmailIdentityConfigurationSetAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Used to enable or disable DKIM authentication for an email identity.
    rest_operation put_email_identity_dkim_attributes, "PutEmailIdentityDkimAttributes", ::AWS::SESV2::PutEmailIdentityDkimAttributesRequest, ::AWS::SESV2::PutEmailIdentityDkimAttributesResponse, "PUT", "/v2/email/identities/{EmailIdentity}/dkim", path_shape: "PutEmailIdentityDkimAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Used to configure or change the DKIM authentication settings for an
    # email domain identity. You can use this operation to do any of the
    # following:
    #
    # - Update the signing attributes for an identity that uses Bring Your
    #   Own DKIM (BYODKIM).
    # - Update the key length that should be used for Easy DKIM.
    # - Change from using no DKIM authentication to using Easy DKIM.
    # - Change from using no DKIM authentication to using BYODKIM.
    # - Change from using Easy DKIM to using BYODKIM.
    # - Change from using BYODKIM to using Easy DKIM.
    rest_operation put_email_identity_dkim_signing_attributes, "PutEmailIdentityDkimSigningAttributes", ::AWS::SESV2::PutEmailIdentityDkimSigningAttributesRequest, ::AWS::SESV2::PutEmailIdentityDkimSigningAttributesResponse, "PUT", "/v2/email/identities/{EmailIdentity}/dkim/signing", path_shape: "PutEmailIdentityDkimSigningAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Used to enable or disable feedback forwarding for an identity. This
    # setting determines what happens when an identity is used to send an
    # email that results in a bounce or complaint event.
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
    rest_operation put_email_identity_feedback_attributes, "PutEmailIdentityFeedbackAttributes", ::AWS::SESV2::PutEmailIdentityFeedbackAttributesRequest, ::AWS::SESV2::PutEmailIdentityFeedbackAttributesResponse, "PUT", "/v2/email/identities/{EmailIdentity}/feedback", path_shape: "PutEmailIdentityFeedbackAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Used to enable or disable the custom Mail-From domain configuration
    # for an email identity.
    rest_operation put_email_identity_mail_from_attributes, "PutEmailIdentityMailFromAttributes", ::AWS::SESV2::PutEmailIdentityMailFromAttributesRequest, ::AWS::SESV2::PutEmailIdentityMailFromAttributesResponse, "PUT", "/v2/email/identities/{EmailIdentity}/mail-from", path_shape: "PutEmailIdentityMailFromAttributesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Adds an email address to the suppression list for your account or for
    # a specific tenant. To target a tenant's suppression list, specify the
    # `TenantName` parameter. If you omit `TenantName`, the address is added
    # to the account-level suppression list.
    rest_operation put_suppressed_destination, "PutSuppressedDestination", ::AWS::SESV2::PutSuppressedDestinationRequest, ::AWS::SESV2::PutSuppressedDestinationResponse, "PUT", "/v2/email/suppression/addresses",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Configure the suppression list preferences for a tenant. Use this
    # operation to enable or disable tenant-level suppression, or to change
    # the suppressed reasons for a tenant.
    #
    # When you set the suppression scope to `TENANT`, Amazon SES maintains a
    # separate suppression list for the tenant. When you set the scope to
    # `ACCOUNT`, the tenant uses the account-level suppression list.
    rest_operation put_tenant_suppression_attributes, "PutTenantSuppressionAttributes", ::AWS::SESV2::PutTenantSuppressionAttributesRequest, ::AWS::SESV2::PutTenantSuppressionAttributesResponse, "POST", "/v2/email/tenant/suppression",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Composes an email message to multiple destinations.
    rest_operation send_bulk_email, "SendBulkEmail", ::AWS::SESV2::SendBulkEmailRequest, ::AWS::SESV2::SendBulkEmailResponse, "POST", "/v2/email/outbound-bulk-emails",
      body: input.to_json, content_type: "application/json",
      errors: [AccountSuspendedException, BadRequestException, LimitExceededException, MailFromDomainNotVerifiedException, MessageRejected, NotFoundException, SendingPausedException, TooManyRequestsException],
      endpoint_params: input.context_params

    # Adds an email address to the list of identities for your Amazon SES
    # account in the current Amazon Web Services Region and attempts to
    # verify it. As a result of executing this operation, a customized
    # verification email is sent to the specified address.
    #
    # To use this operation, you must first create a custom verification
    # email template. For more information about creating and using custom
    # verification email templates, see [Using custom verification email
    # templates](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom)
    # in the *Amazon SES Developer Guide*.
    #
    # You can execute this operation no more than once per second.
    rest_operation send_custom_verification_email, "SendCustomVerificationEmail", ::AWS::SESV2::SendCustomVerificationEmailRequest, ::AWS::SESV2::SendCustomVerificationEmailResponse, "POST", "/v2/email/outbound-custom-verification-emails",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, LimitExceededException, MailFromDomainNotVerifiedException, MessageRejected, NotFoundException, SendingPausedException, TooManyRequestsException]

    # Sends an email message. You can use the Amazon SES API v2 to send the
    # following types of messages:
    #
    # - **Simple** – A standard email message. When you create this type
    #   of message, you specify the sender, the recipient, and the message
    #   body, and Amazon SES assembles the message for you.
    # - **Raw** – A raw, MIME-formatted email message. When you send this
    #   type of email, you have to specify all of the message headers, as
    #   well as the message body. You can use this message type to send
    #   messages that contain attachments. The message that you specify has
    #   to be a valid MIME message.
    # - **Templated** – A message that contains personalization tags. When
    #   you send this type of email, Amazon SES API v2 automatically
    #   replaces the tags with values that you specify.
    rest_operation send_email, "SendEmail", ::AWS::SESV2::SendEmailRequest, ::AWS::SESV2::SendEmailResponse, "POST", "/v2/email/outbound-emails",
      body: input.to_json, content_type: "application/json",
      errors: [AccountSuspendedException, BadRequestException, LimitExceededException, MailFromDomainNotVerifiedException, MessageRejected, NotFoundException, SendingPausedException, TooManyRequestsException],
      endpoint_params: input.context_params

    # Add one or more tags (keys and values) to a specified resource. A
    # *tag* is a label that you optionally define and associate with a
    # resource. Tags can help you categorize and manage resources in
    # different ways, such as by purpose, owner, environment, or other
    # criteria. A resource can have as many as 50 tags.
    #
    # Each tag consists of a required *tag key* and an associated *tag
    # value*, both of which you define. A tag key is a general label that
    # acts as a category for more specific tag values. A tag value acts as a
    # descriptor within a tag key.
    rest_operation tag_resource, "TagResource", ::AWS::SESV2::TagResourceRequest, ::AWS::SESV2::TagResourceResponse, "POST", "/v2/email/tags",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Creates a preview of the MIME content of an email when provided with a
    # template and a set of replacement data.
    #
    # You can execute this operation no more than once per second.
    rest_operation test_render_email_template, "TestRenderEmailTemplate", ::AWS::SESV2::TestRenderEmailTemplateRequest, ::AWS::SESV2::TestRenderEmailTemplateResponse, "POST", "/v2/email/templates/{TemplateName}/render", path_shape: "TestRenderEmailTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Remove one or more tags (keys and values) from a specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::SESV2::UntagResourceRequest, ::AWS::SESV2::UntagResourceResponse, "DELETE", "/v2/email/tags",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Updates an existing configuration set.
    #
    # This operation performs a partial update. Only the attributes that you
    # include in the request are updated; any omitted attribute is left
    # unchanged.
    rest_operation update_configuration_set, "UpdateConfigurationSet", ::AWS::SESV2::UpdateConfigurationSetRequest, ::AWS::SESV2::UpdateConfigurationSetResponse, "POST", "/v2/email/update-configuration-sets",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Update the configuration of an event destination for a configuration
    # set.
    #
    # *Events* include message sends, deliveries, opens, clicks, bounces,
    # and complaints. *Event destinations* are places that you can send
    # information about these events to. For example, you can send event
    # data to Amazon EventBridge and associate a rule to send the event to
    # the specified target.
    rest_operation update_configuration_set_event_destination, "UpdateConfigurationSetEventDestination", ::AWS::SESV2::UpdateConfigurationSetEventDestinationRequest, ::AWS::SESV2::UpdateConfigurationSetEventDestinationResponse, "PUT", "/v2/email/configuration-sets/{ConfigurationSetName}/event-destinations/{EventDestinationName}", path_shape: "UpdateConfigurationSetEventDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Updates a contact's preferences for a list.
    #
    # **Note:**
    #
    # You must specify all existing topic preferences in the
    # `TopicPreferences` object, not just the ones that need updating;
    # otherwise, all your existing preferences will be removed.
    rest_operation update_contact, "UpdateContact", ::AWS::SESV2::UpdateContactRequest, ::AWS::SESV2::UpdateContactResponse, "PUT", "/v2/email/contact-lists/{ContactListName}/contacts/{EmailAddress}", path_shape: "UpdateContactRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Updates contact list metadata. The request replaces the description
    # and the topics of the contact list. If you don't specify `Description`
    # or `Topics`, Amazon SES API v2 removes it from the contact list. The
    # contact attributes schema changes only if you specify
    # `AttributesSchema`.
    #
    # The request fails if it removes a topic that a configuration set uses
    # in its `ContactListOptions`, or if it specifies a different
    # `SubscriptionManagement` value for an existing topic.
    rest_operation update_contact_list, "UpdateContactList", ::AWS::SESV2::UpdateContactListRequest, ::AWS::SESV2::UpdateContactListResponse, "PUT", "/v2/email/contact-lists/{ContactListName}", path_shape: "UpdateContactListRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, NotFoundException, TooManyRequestsException]

    # Updates an existing custom verification email template.
    #
    # For more information about custom verification email templates, see
    # [Using custom verification email
    # templates](https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom)
    # in the *Amazon SES Developer Guide*.
    #
    # You can execute this operation no more than once per second.
    rest_operation update_custom_verification_email_template, "UpdateCustomVerificationEmailTemplate", ::AWS::SESV2::UpdateCustomVerificationEmailTemplateRequest, ::AWS::SESV2::UpdateCustomVerificationEmailTemplateResponse, "PUT", "/v2/email/custom-verification-email-templates/{TemplateName}", path_shape: "UpdateCustomVerificationEmailTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Updates the specified sending authorization policy for the given
    # identity (an email address or a domain). This API returns successfully
    # even if a policy with the specified name does not exist.
    #
    # **Note:**
    #
    # This API is for the identity owner only. If you have not verified the
    # identity, this API will return an error.
    #
    # Sending authorization is a feature that enables an identity owner to
    # authorize other senders to use its identities. For information about
    # using sending authorization, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html).
    #
    # You can execute this operation no more than once per second.
    rest_operation update_email_identity_policy, "UpdateEmailIdentityPolicy", ::AWS::SESV2::UpdateEmailIdentityPolicyRequest, ::AWS::SESV2::UpdateEmailIdentityPolicyResponse, "PUT", "/v2/email/identities/{EmailIdentity}/policies/{PolicyName}", path_shape: "UpdateEmailIdentityPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Updates an email template. Email templates enable you to send
    # personalized email to one or more destinations in a single API
    # operation. For more information, see the [Amazon SES Developer
    # Guide](https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html).
    #
    # You can execute this operation no more than once per second.
    rest_operation update_email_template, "UpdateEmailTemplate", ::AWS::SESV2::UpdateEmailTemplateRequest, ::AWS::SESV2::UpdateEmailTemplateResponse, "PUT", "/v2/email/templates/{TemplateName}", path_shape: "UpdateEmailTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, NotFoundException, TooManyRequestsException]

    # Records your decision on a recommendation in your Amazon SES account
    # in the current Amazon Web Services Region. `ACCEPTED` lets Amazon SES
    # make the change that the recommendation's action describes. `REJECTED`
    # declines the change.
    #
    # A successful response confirms that your decision is recorded. Action
    # execution is asynchronous. Use `GetRecommendation` to check progress.
    # An action status of `SUCCESS` means the action completed. A
    # recommendation status of `FIXED` means the success condition has been
    # met.
    #
    # Retry a failed request with the same decision. Repeating a recorded
    # decision preserves it. Retrying `ACCEPTED` can resume action
    # execution.
    #
    # `ConflictException` indicates that the decision conflicts with the
    # recommendation's current state. `BadRequestException` indicates a
    # request with no decision to record, because it omits the optional
    # `Status`. `NotFoundException` indicates that the recommendation or
    # action is unavailable.
    rest_operation update_recommendation, "UpdateRecommendation", ::AWS::SESV2::UpdateRecommendationRequest, ::AWS::SESV2::UpdateRecommendationResponse, "PUT", "/v2/email/vdm/recommendations/{RecommendationId}", path_shape: "UpdateRecommendationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    # Update the customer-managed sending status for a reputation entity.
    # This allows you to enable, disable, or reinstate sending for the
    # entity.
    #
    # The customer-managed status works in conjunction with the Amazon Web
    # Services Amazon SES-managed status to determine the overall sending
    # capability. When you update the customer-managed status, the Amazon
    # Web Services Amazon SES-managed status remains unchanged. If Amazon
    # Web Services Amazon SES has disabled the entity, it will not be
    # allowed to send regardless of the customer-managed status setting.
    # When you reinstate an entity through the customer-managed status, it
    # can continue sending only if the Amazon Web Services Amazon
    # SES-managed status also permits sending, even if there are active
    # reputation findings, until the findings are resolved or new violations
    # occur.
    rest_operation update_reputation_entity_customer_managed_status, "UpdateReputationEntityCustomerManagedStatus", ::AWS::SESV2::UpdateReputationEntityCustomerManagedStatusRequest, ::AWS::SESV2::UpdateReputationEntityCustomerManagedStatusResponse, "PUT", "/v2/email/reputation/entities/{ReputationEntityType}/{ReputationEntityReference}/customer-managed-status", path_shape: "UpdateReputationEntityCustomerManagedStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, TooManyRequestsException]

    # Update the reputation management policy for a reputation entity. The
    # policy determines how the entity responds to reputation findings, such
    # as automatically pausing sending when certain thresholds are exceeded.
    #
    # Reputation management policies are Amazon Web Services Amazon
    # SES-managed (predefined policies). You can select from none, standard,
    # and strict policies.
    rest_operation update_reputation_entity_policy, "UpdateReputationEntityPolicy", ::AWS::SESV2::UpdateReputationEntityPolicyRequest, ::AWS::SESV2::UpdateReputationEntityPolicyResponse, "PUT", "/v2/email/reputation/entities/{ReputationEntityType}/{ReputationEntityReference}/policy", path_shape: "UpdateReputationEntityPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, TooManyRequestsException]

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

    def list_contact_lists_pages(input : ListContactListsRequest) : ::Iterator(ListContactListsResponse)
      Paginators::ListContactLists.new(self, input)
    end

    define_kwargs_overload(:list_contact_lists_pages, ListContactListsRequest, ::Iterator(ListContactListsResponse))

    def list_contact_lists_each_item(input : ListContactListsRequest) : ::Iterator(ContactList)
      list_contact_lists_pages(input).flat_map do |page|
        page.contact_lists || ::Array(ContactList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_lists_each_item, ListContactListsRequest, ::Iterator(ContactList))

    def list_contacts_pages(input : ListContactsRequest) : ::Iterator(ListContactsResponse)
      Paginators::ListContacts.new(self, input)
    end

    define_kwargs_overload(:list_contacts_pages, ListContactsRequest, ::Iterator(ListContactsResponse))

    def list_contacts_each_item(input : ListContactsRequest) : ::Iterator(Contact)
      list_contacts_pages(input).flat_map do |page|
        page.contacts || ::Array(Contact?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contacts_each_item, ListContactsRequest, ::Iterator(Contact))

    def list_custom_verification_email_templates_pages(input : ListCustomVerificationEmailTemplatesRequest) : ::Iterator(ListCustomVerificationEmailTemplatesResponse)
      Paginators::ListCustomVerificationEmailTemplates.new(self, input)
    end

    define_kwargs_overload(:list_custom_verification_email_templates_pages, ListCustomVerificationEmailTemplatesRequest, ::Iterator(ListCustomVerificationEmailTemplatesResponse))

    def list_custom_verification_email_templates_each_item(input : ListCustomVerificationEmailTemplatesRequest) : ::Iterator(CustomVerificationEmailTemplateMetadata)
      list_custom_verification_email_templates_pages(input).flat_map do |page|
        page.custom_verification_email_templates || ::Array(CustomVerificationEmailTemplateMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_verification_email_templates_each_item, ListCustomVerificationEmailTemplatesRequest, ::Iterator(CustomVerificationEmailTemplateMetadata))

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

    def list_email_identity_certificates_pages(input : ListEmailIdentityCertificatesRequest) : ::Iterator(ListEmailIdentityCertificatesResponse)
      Paginators::ListEmailIdentityCertificates.new(self, input)
    end

    define_kwargs_overload(:list_email_identity_certificates_pages, ListEmailIdentityCertificatesRequest, ::Iterator(ListEmailIdentityCertificatesResponse))

    def list_email_identity_certificates_each_item(input : ListEmailIdentityCertificatesRequest) : ::Iterator(IdentityCertificate)
      list_email_identity_certificates_pages(input).flat_map do |page|
        page.certificates || ::Array(IdentityCertificate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_email_identity_certificates_each_item, ListEmailIdentityCertificatesRequest, ::Iterator(IdentityCertificate))

    def list_email_templates_pages(input : ListEmailTemplatesRequest) : ::Iterator(ListEmailTemplatesResponse)
      Paginators::ListEmailTemplates.new(self, input)
    end

    define_kwargs_overload(:list_email_templates_pages, ListEmailTemplatesRequest, ::Iterator(ListEmailTemplatesResponse))

    def list_email_templates_each_item(input : ListEmailTemplatesRequest) : ::Iterator(EmailTemplateMetadata)
      list_email_templates_pages(input).flat_map do |page|
        page.templates_metadata || ::Array(EmailTemplateMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_email_templates_each_item, ListEmailTemplatesRequest, ::Iterator(EmailTemplateMetadata))

    def list_export_jobs_pages(input : ListExportJobsRequest) : ::Iterator(ListExportJobsResponse)
      Paginators::ListExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_export_jobs_pages, ListExportJobsRequest, ::Iterator(ListExportJobsResponse))

    def list_export_jobs_each_item(input : ListExportJobsRequest) : ::Iterator(ExportJobSummary)
      list_export_jobs_pages(input).flat_map do |page|
        page.export_jobs || ::Array(ExportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_export_jobs_each_item, ListExportJobsRequest, ::Iterator(ExportJobSummary))

    def list_import_jobs_pages(input : ListImportJobsRequest) : ::Iterator(ListImportJobsResponse)
      Paginators::ListImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_import_jobs_pages, ListImportJobsRequest, ::Iterator(ListImportJobsResponse))

    def list_import_jobs_each_item(input : ListImportJobsRequest) : ::Iterator(ImportJobSummary)
      list_import_jobs_pages(input).flat_map do |page|
        page.import_jobs || ::Array(ImportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_import_jobs_each_item, ListImportJobsRequest, ::Iterator(ImportJobSummary))

    def list_multi_region_endpoints_pages(input : ListMultiRegionEndpointsRequest) : ::Iterator(ListMultiRegionEndpointsResponse)
      Paginators::ListMultiRegionEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_multi_region_endpoints_pages, ListMultiRegionEndpointsRequest, ::Iterator(ListMultiRegionEndpointsResponse))

    def list_multi_region_endpoints_each_item(input : ListMultiRegionEndpointsRequest) : ::Iterator(MultiRegionEndpoint)
      list_multi_region_endpoints_pages(input).flat_map do |page|
        page.multi_region_endpoints || ::Array(MultiRegionEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_multi_region_endpoints_each_item, ListMultiRegionEndpointsRequest, ::Iterator(MultiRegionEndpoint))

    def list_recommendation_events_pages(input : ListRecommendationEventsRequest) : ::Iterator(ListRecommendationEventsResponse)
      Paginators::ListRecommendationEvents.new(self, input)
    end

    define_kwargs_overload(:list_recommendation_events_pages, ListRecommendationEventsRequest, ::Iterator(ListRecommendationEventsResponse))

    def list_recommendation_events_each_item(input : ListRecommendationEventsRequest) : ::Iterator(RecommendationEvent)
      list_recommendation_events_pages(input).flat_map do |page|
        page.events || ::Array(RecommendationEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendation_events_each_item, ListRecommendationEventsRequest, ::Iterator(RecommendationEvent))

    def list_recommendations_pages(input : ListRecommendationsRequest) : ::Iterator(ListRecommendationsResponse)
      Paginators::ListRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_recommendations_pages, ListRecommendationsRequest, ::Iterator(ListRecommendationsResponse))

    def list_recommendations_each_item(input : ListRecommendationsRequest) : ::Iterator(Recommendation)
      list_recommendations_pages(input).flat_map do |page|
        page.recommendations || ::Array(Recommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendations_each_item, ListRecommendationsRequest, ::Iterator(Recommendation))

    def list_reputation_entities_pages(input : ListReputationEntitiesRequest) : ::Iterator(ListReputationEntitiesResponse)
      Paginators::ListReputationEntities.new(self, input)
    end

    define_kwargs_overload(:list_reputation_entities_pages, ListReputationEntitiesRequest, ::Iterator(ListReputationEntitiesResponse))

    def list_reputation_entities_each_item(input : ListReputationEntitiesRequest) : ::Iterator(ReputationEntity)
      list_reputation_entities_pages(input).flat_map do |page|
        page.reputation_entities || ::Array(ReputationEntity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reputation_entities_each_item, ListReputationEntitiesRequest, ::Iterator(ReputationEntity))

    def list_resource_tenants_pages(input : ListResourceTenantsRequest) : ::Iterator(ListResourceTenantsResponse)
      Paginators::ListResourceTenants.new(self, input)
    end

    define_kwargs_overload(:list_resource_tenants_pages, ListResourceTenantsRequest, ::Iterator(ListResourceTenantsResponse))

    def list_resource_tenants_each_item(input : ListResourceTenantsRequest) : ::Iterator(ResourceTenantMetadata)
      list_resource_tenants_pages(input).flat_map do |page|
        page.resource_tenants || ::Array(ResourceTenantMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_tenants_each_item, ListResourceTenantsRequest, ::Iterator(ResourceTenantMetadata))

    def list_suppressed_destinations_pages(input : ListSuppressedDestinationsRequest) : ::Iterator(ListSuppressedDestinationsResponse)
      Paginators::ListSuppressedDestinations.new(self, input)
    end

    define_kwargs_overload(:list_suppressed_destinations_pages, ListSuppressedDestinationsRequest, ::Iterator(ListSuppressedDestinationsResponse))

    def list_suppressed_destinations_each_item(input : ListSuppressedDestinationsRequest) : ::Iterator(SuppressedDestinationSummary)
      list_suppressed_destinations_pages(input).flat_map do |page|
        page.suppressed_destination_summaries || ::Array(SuppressedDestinationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_suppressed_destinations_each_item, ListSuppressedDestinationsRequest, ::Iterator(SuppressedDestinationSummary))

    def list_tenant_resources_pages(input : ListTenantResourcesRequest) : ::Iterator(ListTenantResourcesResponse)
      Paginators::ListTenantResources.new(self, input)
    end

    define_kwargs_overload(:list_tenant_resources_pages, ListTenantResourcesRequest, ::Iterator(ListTenantResourcesResponse))

    def list_tenant_resources_each_item(input : ListTenantResourcesRequest) : ::Iterator(TenantResource)
      list_tenant_resources_pages(input).flat_map do |page|
        page.tenant_resources || ::Array(TenantResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tenant_resources_each_item, ListTenantResourcesRequest, ::Iterator(TenantResource))

    def list_tenants_pages(input : ListTenantsRequest) : ::Iterator(ListTenantsResponse)
      Paginators::ListTenants.new(self, input)
    end

    define_kwargs_overload(:list_tenants_pages, ListTenantsRequest, ::Iterator(ListTenantsResponse))

    def list_tenants_each_item(input : ListTenantsRequest) : ::Iterator(TenantInfo)
      list_tenants_pages(input).flat_map do |page|
        page.tenants || ::Array(TenantInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tenants_each_item, ListTenantsRequest, ::Iterator(TenantInfo))
    OPERATIONS = {
      {name: :associate_email_identity_certificate, input: AssociateEmailIdentityCertificateRequest, output: AssociateEmailIdentityCertificateResponse, kind: :request},
      {name: :batch_get_metric_data, input: BatchGetMetricDataRequest, output: BatchGetMetricDataResponse, kind: :request},
      {name: :cancel_export_job, input: CancelExportJobRequest, output: CancelExportJobResponse, kind: :request},
      {name: :create_configuration_set, input: CreateConfigurationSetRequest, output: CreateConfigurationSetResponse, kind: :request},
      {name: :create_configuration_set_event_destination, input: CreateConfigurationSetEventDestinationRequest, output: CreateConfigurationSetEventDestinationResponse, kind: :request},
      {name: :create_contact, input: CreateContactRequest, output: CreateContactResponse, kind: :request},
      {name: :create_contact_list, input: CreateContactListRequest, output: CreateContactListResponse, kind: :request},
      {name: :create_custom_verification_email_template, input: CreateCustomVerificationEmailTemplateRequest, output: CreateCustomVerificationEmailTemplateResponse, kind: :request},
      {name: :create_dedicated_ip_pool, input: CreateDedicatedIpPoolRequest, output: CreateDedicatedIpPoolResponse, kind: :request},
      {name: :create_deliverability_test_report, input: CreateDeliverabilityTestReportRequest, output: CreateDeliverabilityTestReportResponse, kind: :request},
      {name: :create_dns_setup_url, input: CreateDnsSetupUrlRequest, output: CreateDnsSetupUrlResponse, kind: :request},
      {name: :create_email_identity, input: CreateEmailIdentityRequest, output: CreateEmailIdentityResponse, kind: :request},
      {name: :create_email_identity_policy, input: CreateEmailIdentityPolicyRequest, output: CreateEmailIdentityPolicyResponse, kind: :request},
      {name: :create_email_template, input: CreateEmailTemplateRequest, output: CreateEmailTemplateResponse, kind: :request},
      {name: :create_export_job, input: CreateExportJobRequest, output: CreateExportJobResponse, kind: :request},
      {name: :create_import_job, input: CreateImportJobRequest, output: CreateImportJobResponse, kind: :request},
      {name: :create_multi_region_endpoint, input: CreateMultiRegionEndpointRequest, output: CreateMultiRegionEndpointResponse, kind: :request},
      {name: :create_tenant, input: CreateTenantRequest, output: CreateTenantResponse, kind: :request},
      {name: :create_tenant_resource_association, input: CreateTenantResourceAssociationRequest, output: CreateTenantResourceAssociationResponse, kind: :request},
      {name: :delete_configuration_set, input: DeleteConfigurationSetRequest, output: DeleteConfigurationSetResponse, kind: :request},
      {name: :delete_configuration_set_event_destination, input: DeleteConfigurationSetEventDestinationRequest, output: DeleteConfigurationSetEventDestinationResponse, kind: :request},
      {name: :delete_contact, input: DeleteContactRequest, output: DeleteContactResponse, kind: :request},
      {name: :delete_contact_list, input: DeleteContactListRequest, output: DeleteContactListResponse, kind: :request},
      {name: :delete_custom_verification_email_template, input: DeleteCustomVerificationEmailTemplateRequest, output: DeleteCustomVerificationEmailTemplateResponse, kind: :request},
      {name: :delete_dedicated_ip_pool, input: DeleteDedicatedIpPoolRequest, output: DeleteDedicatedIpPoolResponse, kind: :request},
      {name: :delete_email_identity, input: DeleteEmailIdentityRequest, output: DeleteEmailIdentityResponse, kind: :request},
      {name: :delete_email_identity_policy, input: DeleteEmailIdentityPolicyRequest, output: DeleteEmailIdentityPolicyResponse, kind: :request},
      {name: :delete_email_template, input: DeleteEmailTemplateRequest, output: DeleteEmailTemplateResponse, kind: :request},
      {name: :delete_multi_region_endpoint, input: DeleteMultiRegionEndpointRequest, output: DeleteMultiRegionEndpointResponse, kind: :request},
      {name: :delete_suppressed_destination, input: DeleteSuppressedDestinationRequest, output: DeleteSuppressedDestinationResponse, kind: :request},
      {name: :delete_tenant, input: DeleteTenantRequest, output: DeleteTenantResponse, kind: :request},
      {name: :delete_tenant_resource_association, input: DeleteTenantResourceAssociationRequest, output: DeleteTenantResourceAssociationResponse, kind: :request},
      {name: :disassociate_email_identity_certificate, input: DisassociateEmailIdentityCertificateRequest, output: DisassociateEmailIdentityCertificateResponse, kind: :request},
      {name: :get_account, input: GetAccountRequest, output: GetAccountResponse, kind: :request},
      {name: :get_blacklist_reports, input: GetBlacklistReportsRequest, output: GetBlacklistReportsResponse, kind: :request},
      {name: :get_configuration_set, input: GetConfigurationSetRequest, output: GetConfigurationSetResponse, kind: :request},
      {name: :get_configuration_set_event_destinations, input: GetConfigurationSetEventDestinationsRequest, output: GetConfigurationSetEventDestinationsResponse, kind: :request},
      {name: :get_contact, input: GetContactRequest, output: GetContactResponse, kind: :request},
      {name: :get_contact_list, input: GetContactListRequest, output: GetContactListResponse, kind: :request},
      {name: :get_custom_verification_email_template, input: GetCustomVerificationEmailTemplateRequest, output: GetCustomVerificationEmailTemplateResponse, kind: :request},
      {name: :get_dedicated_ip, input: GetDedicatedIpRequest, output: GetDedicatedIpResponse, kind: :request},
      {name: :get_dedicated_ip_pool, input: GetDedicatedIpPoolRequest, output: GetDedicatedIpPoolResponse, kind: :request},
      {name: :get_dedicated_ips, input: GetDedicatedIpsRequest, output: GetDedicatedIpsResponse, kind: :request},
      {name: :get_deliverability_dashboard_options, input: GetDeliverabilityDashboardOptionsRequest, output: GetDeliverabilityDashboardOptionsResponse, kind: :request},
      {name: :get_deliverability_test_report, input: GetDeliverabilityTestReportRequest, output: GetDeliverabilityTestReportResponse, kind: :request},
      {name: :get_domain_deliverability_campaign, input: GetDomainDeliverabilityCampaignRequest, output: GetDomainDeliverabilityCampaignResponse, kind: :request},
      {name: :get_domain_statistics_report, input: GetDomainStatisticsReportRequest, output: GetDomainStatisticsReportResponse, kind: :request},
      {name: :get_email_address_insights, input: GetEmailAddressInsightsRequest, output: GetEmailAddressInsightsResponse, kind: :request},
      {name: :get_email_identity, input: GetEmailIdentityRequest, output: GetEmailIdentityResponse, kind: :request},
      {name: :get_email_identity_policies, input: GetEmailIdentityPoliciesRequest, output: GetEmailIdentityPoliciesResponse, kind: :request},
      {name: :get_email_template, input: GetEmailTemplateRequest, output: GetEmailTemplateResponse, kind: :request},
      {name: :get_export_job, input: GetExportJobRequest, output: GetExportJobResponse, kind: :request},
      {name: :get_health, input: GetHealthRequest, output: GetHealthResponse, kind: :request},
      {name: :get_import_job, input: GetImportJobRequest, output: GetImportJobResponse, kind: :request},
      {name: :get_message_insights, input: GetMessageInsightsRequest, output: GetMessageInsightsResponse, kind: :request},
      {name: :get_multi_region_endpoint, input: GetMultiRegionEndpointRequest, output: GetMultiRegionEndpointResponse, kind: :request},
      {name: :get_recommendation, input: GetRecommendationRequest, output: GetRecommendationResponse, kind: :request},
      {name: :get_reputation_entity, input: GetReputationEntityRequest, output: GetReputationEntityResponse, kind: :request},
      {name: :get_suppressed_destination, input: GetSuppressedDestinationRequest, output: GetSuppressedDestinationResponse, kind: :request},
      {name: :get_tenant, input: GetTenantRequest, output: GetTenantResponse, kind: :request},
      {name: :list_configuration_sets, input: ListConfigurationSetsRequest, output: ListConfigurationSetsResponse, kind: :request},
      {name: :list_contact_lists, input: ListContactListsRequest, output: ListContactListsResponse, kind: :request},
      {name: :list_contacts, input: ListContactsRequest, output: ListContactsResponse, kind: :request},
      {name: :list_custom_verification_email_templates, input: ListCustomVerificationEmailTemplatesRequest, output: ListCustomVerificationEmailTemplatesResponse, kind: :request},
      {name: :list_dedicated_ip_pools, input: ListDedicatedIpPoolsRequest, output: ListDedicatedIpPoolsResponse, kind: :request},
      {name: :list_deliverability_test_reports, input: ListDeliverabilityTestReportsRequest, output: ListDeliverabilityTestReportsResponse, kind: :request},
      {name: :list_domain_deliverability_campaigns, input: ListDomainDeliverabilityCampaignsRequest, output: ListDomainDeliverabilityCampaignsResponse, kind: :request},
      {name: :list_email_identities, input: ListEmailIdentitiesRequest, output: ListEmailIdentitiesResponse, kind: :request},
      {name: :list_email_identity_certificates, input: ListEmailIdentityCertificatesRequest, output: ListEmailIdentityCertificatesResponse, kind: :request},
      {name: :list_email_templates, input: ListEmailTemplatesRequest, output: ListEmailTemplatesResponse, kind: :request},
      {name: :list_export_jobs, input: ListExportJobsRequest, output: ListExportJobsResponse, kind: :request},
      {name: :list_import_jobs, input: ListImportJobsRequest, output: ListImportJobsResponse, kind: :request},
      {name: :list_multi_region_endpoints, input: ListMultiRegionEndpointsRequest, output: ListMultiRegionEndpointsResponse, kind: :request},
      {name: :list_recommendation_events, input: ListRecommendationEventsRequest, output: ListRecommendationEventsResponse, kind: :request},
      {name: :list_recommendations, input: ListRecommendationsRequest, output: ListRecommendationsResponse, kind: :request},
      {name: :list_reputation_entities, input: ListReputationEntitiesRequest, output: ListReputationEntitiesResponse, kind: :request},
      {name: :list_resource_tenants, input: ListResourceTenantsRequest, output: ListResourceTenantsResponse, kind: :request},
      {name: :list_suppressed_destinations, input: ListSuppressedDestinationsRequest, output: ListSuppressedDestinationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_tenant_resources, input: ListTenantResourcesRequest, output: ListTenantResourcesResponse, kind: :request},
      {name: :list_tenants, input: ListTenantsRequest, output: ListTenantsResponse, kind: :request},
      {name: :put_account_dedicated_ip_warmup_attributes, input: PutAccountDedicatedIpWarmupAttributesRequest, output: PutAccountDedicatedIpWarmupAttributesResponse, kind: :request},
      {name: :put_account_delivery_attributes, input: PutAccountDeliveryAttributesRequest, output: PutAccountDeliveryAttributesResponse, kind: :request},
      {name: :put_account_details, input: PutAccountDetailsRequest, output: PutAccountDetailsResponse, kind: :request},
      {name: :put_account_pricing_attributes, input: PutAccountPricingAttributesRequest, output: PutAccountPricingAttributesResponse, kind: :request},
      {name: :put_account_sending_attributes, input: PutAccountSendingAttributesRequest, output: PutAccountSendingAttributesResponse, kind: :request},
      {name: :put_account_suppression_attributes, input: PutAccountSuppressionAttributesRequest, output: PutAccountSuppressionAttributesResponse, kind: :request},
      {name: :put_account_vdm_attributes, input: PutAccountVdmAttributesRequest, output: PutAccountVdmAttributesResponse, kind: :request},
      {name: :put_configuration_set_archiving_options, input: PutConfigurationSetArchivingOptionsRequest, output: PutConfigurationSetArchivingOptionsResponse, kind: :request},
      {name: :put_configuration_set_delivery_options, input: PutConfigurationSetDeliveryOptionsRequest, output: PutConfigurationSetDeliveryOptionsResponse, kind: :request},
      {name: :put_configuration_set_reputation_options, input: PutConfigurationSetReputationOptionsRequest, output: PutConfigurationSetReputationOptionsResponse, kind: :request},
      {name: :put_configuration_set_sending_options, input: PutConfigurationSetSendingOptionsRequest, output: PutConfigurationSetSendingOptionsResponse, kind: :request},
      {name: :put_configuration_set_suppression_options, input: PutConfigurationSetSuppressionOptionsRequest, output: PutConfigurationSetSuppressionOptionsResponse, kind: :request},
      {name: :put_configuration_set_tracking_options, input: PutConfigurationSetTrackingOptionsRequest, output: PutConfigurationSetTrackingOptionsResponse, kind: :request},
      {name: :put_configuration_set_vdm_options, input: PutConfigurationSetVdmOptionsRequest, output: PutConfigurationSetVdmOptionsResponse, kind: :request},
      {name: :put_dedicated_ip_in_pool, input: PutDedicatedIpInPoolRequest, output: PutDedicatedIpInPoolResponse, kind: :request},
      {name: :put_dedicated_ip_pool_scaling_attributes, input: PutDedicatedIpPoolScalingAttributesRequest, output: PutDedicatedIpPoolScalingAttributesResponse, kind: :request},
      {name: :put_dedicated_ip_warmup_attributes, input: PutDedicatedIpWarmupAttributesRequest, output: PutDedicatedIpWarmupAttributesResponse, kind: :request},
      {name: :put_deliverability_dashboard_option, input: PutDeliverabilityDashboardOptionRequest, output: PutDeliverabilityDashboardOptionResponse, kind: :request},
      {name: :put_email_identity_configuration_set_attributes, input: PutEmailIdentityConfigurationSetAttributesRequest, output: PutEmailIdentityConfigurationSetAttributesResponse, kind: :request},
      {name: :put_email_identity_dkim_attributes, input: PutEmailIdentityDkimAttributesRequest, output: PutEmailIdentityDkimAttributesResponse, kind: :request},
      {name: :put_email_identity_dkim_signing_attributes, input: PutEmailIdentityDkimSigningAttributesRequest, output: PutEmailIdentityDkimSigningAttributesResponse, kind: :request},
      {name: :put_email_identity_feedback_attributes, input: PutEmailIdentityFeedbackAttributesRequest, output: PutEmailIdentityFeedbackAttributesResponse, kind: :request},
      {name: :put_email_identity_mail_from_attributes, input: PutEmailIdentityMailFromAttributesRequest, output: PutEmailIdentityMailFromAttributesResponse, kind: :request},
      {name: :put_suppressed_destination, input: PutSuppressedDestinationRequest, output: PutSuppressedDestinationResponse, kind: :request},
      {name: :put_tenant_suppression_attributes, input: PutTenantSuppressionAttributesRequest, output: PutTenantSuppressionAttributesResponse, kind: :request},
      {name: :send_bulk_email, input: SendBulkEmailRequest, output: SendBulkEmailResponse, kind: :request},
      {name: :send_custom_verification_email, input: SendCustomVerificationEmailRequest, output: SendCustomVerificationEmailResponse, kind: :request},
      {name: :send_email, input: SendEmailRequest, output: SendEmailResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :test_render_email_template, input: TestRenderEmailTemplateRequest, output: TestRenderEmailTemplateResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_configuration_set, input: UpdateConfigurationSetRequest, output: UpdateConfigurationSetResponse, kind: :request},
      {name: :update_configuration_set_event_destination, input: UpdateConfigurationSetEventDestinationRequest, output: UpdateConfigurationSetEventDestinationResponse, kind: :request},
      {name: :update_contact, input: UpdateContactRequest, output: UpdateContactResponse, kind: :request},
      {name: :update_contact_list, input: UpdateContactListRequest, output: UpdateContactListResponse, kind: :request},
      {name: :update_custom_verification_email_template, input: UpdateCustomVerificationEmailTemplateRequest, output: UpdateCustomVerificationEmailTemplateResponse, kind: :request},
      {name: :update_email_identity_policy, input: UpdateEmailIdentityPolicyRequest, output: UpdateEmailIdentityPolicyResponse, kind: :request},
      {name: :update_email_template, input: UpdateEmailTemplateRequest, output: UpdateEmailTemplateResponse, kind: :request},
      {name: :update_recommendation, input: UpdateRecommendationRequest, output: UpdateRecommendationResponse, kind: :request},
      {name: :update_reputation_entity_customer_managed_status, input: UpdateReputationEntityCustomerManagedStatusRequest, output: UpdateReputationEntityCustomerManagedStatusResponse, kind: :request},
      {name: :update_reputation_entity_policy, input: UpdateReputationEntityPolicyRequest, output: UpdateReputationEntityPolicyResponse, kind: :request},
    }
  end
end
