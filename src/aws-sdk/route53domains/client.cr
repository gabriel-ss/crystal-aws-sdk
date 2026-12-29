require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Route53Domains
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("Route53Domains_v20140515", "route53domains", config, sdk_id: "Route 53 Domains")
    end

    # Accepts the transfer of a domain from another Amazon Web Services
    # account to the 				currentAmazon Web Services account. You initiate a
    # transfer between Amazon Web Services accounts using
    # [TransferDomainToAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_TransferDomainToAnotherAwsAccount.html).
    #
    # If you use the CLI command at
    # [accept-domain-transfer-from-another-aws-account](https://docs.aws.amazon.com/cli/latest/reference/route53domains/accept-domain-transfer-from-another-aws-account.html),
    # use JSON format as input 			instead of text because otherwise CLI will
    # throw an error from domain 			transfer input that includes single
    # quotes.
    #
    # Use either
    # [ListOperations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ListOperations.html)
    # or
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
    # to determine whether the operation succeeded.
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
    # provides additional information, for example, 				`Domain Transfer
    # from Aws Account 111122223333 has been cancelled`.
    cbor_operation accept_domain_transfer_from_another_aws_account, "AcceptDomainTransferFromAnotherAwsAccount", ::AWS::Route53Domains::AcceptDomainTransferFromAnotherAwsAccountRequest, ::AWS::Route53Domains::AcceptDomainTransferFromAnotherAwsAccountResponse,
      errors: [DomainLimitExceeded, InvalidInput, OperationLimitExceeded, UnsupportedTLD]

    # Creates a delegation signer (DS) record in the registry zone for this
    # domain 			name.
    #
    # Note that creating DS record at the registry impacts DNSSEC validation
    # of your DNS 			records. This action may render your domain name
    # unavailable on the internet if the 			steps are completed in the wrong
    # order, or with incorrect timing. For more information 			about DNSSEC
    # signing, see [Configuring DNSSEC
    # 				signing](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/dns-configuring-dnssec.html)
    # in the *Route 53 developer 			guide*.
    cbor_operation associate_delegation_signer_to_domain, "AssociateDelegationSignerToDomain", ::AWS::Route53Domains::AssociateDelegationSignerToDomainRequest, ::AWS::Route53Domains::AssociateDelegationSignerToDomainResponse,
      errors: [DnssecLimitExceeded, DuplicateRequest, InvalidInput, OperationLimitExceeded, TLDRulesViolation, UnsupportedTLD]

    # Cancels the transfer of a domain from the current Amazon Web Services
    # account to 			another Amazon Web Services account. You initiate a
    # transfer betweenAmazon Web Services accounts using
    # [TransferDomainToAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_TransferDomainToAnotherAwsAccount.html).
    #
    # **Important:**
    #
    # You must cancel the transfer before the other Amazon Web Services
    # account accepts 				the transfer using
    # [AcceptDomainTransferFromAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_AcceptDomainTransferFromAnotherAwsAccount.html).
    #
    # Use either
    # [ListOperations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ListOperations.html)
    # or
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
    # to determine whether the operation succeeded.
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
    # provides additional information, for example, 				`Domain Transfer
    # from Aws Account 111122223333 has been cancelled`.
    cbor_operation cancel_domain_transfer_to_another_aws_account, "CancelDomainTransferToAnotherAwsAccount", ::AWS::Route53Domains::CancelDomainTransferToAnotherAwsAccountRequest, ::AWS::Route53Domains::CancelDomainTransferToAnotherAwsAccountResponse,
      errors: [InvalidInput, OperationLimitExceeded, UnsupportedTLD]

    # This operation checks the availability of one domain name. Note that
    # if the 			availability status of a domain is pending, you must submit
    # another request to determine 			the availability of the domain name.
    cbor_operation check_domain_availability, "CheckDomainAvailability", ::AWS::Route53Domains::CheckDomainAvailabilityRequest, ::AWS::Route53Domains::CheckDomainAvailabilityResponse,
      errors: [InvalidInput, TLDInMaintenance, UnsupportedTLD]

    # Checks whether a domain name can be transferred to Amazon Route 53.
    cbor_operation check_domain_transferability, "CheckDomainTransferability", ::AWS::Route53Domains::CheckDomainTransferabilityRequest, ::AWS::Route53Domains::CheckDomainTransferabilityResponse,
      errors: [InvalidInput, TLDInMaintenance, UnsupportedTLD]

    # This operation deletes the specified domain. This action is permanent.
    # For more 			information, see [Deleting a domain name
    # 				registration](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/domain-delete.html).
    #
    # To transfer the domain registration to another registrar, use the
    # transfer process 			that’s provided by the registrar to which you
    # want to transfer the registration. 			Otherwise, the following apply:
    #
    # - You can’t get a refund for the cost of a deleted domain
    #   registration.
    # - The registry for the top-level domain might hold the domain name for
    #   a brief time before releasing it for other users to register (varies
    #   by registry).
    # - When the registration has been deleted, we'll send you a
    #   confirmation to the registrant contact. The email will come from
    #   `noreply@domainnameverification.net` or
    #   `noreply@emailverification.info` or `noreply@registrar.amazon`.
    cbor_operation delete_domain, "DeleteDomain", ::AWS::Route53Domains::DeleteDomainRequest, ::AWS::Route53Domains::DeleteDomainResponse,
      errors: [DuplicateRequest, InvalidInput, TLDRulesViolation, UnsupportedTLD]

    # This operation deletes the specified tags for a domain.
    #
    # All tag operations are eventually consistent; subsequent operations
    # might not 			immediately represent all issued operations.
    cbor_operation delete_tags_for_domain, "DeleteTagsForDomain", ::AWS::Route53Domains::DeleteTagsForDomainRequest, ::AWS::Route53Domains::DeleteTagsForDomainResponse,
      errors: [InvalidInput, OperationLimitExceeded, UnsupportedTLD]

    # This operation disables automatic renewal of domain registration for
    # the specified 			domain.
    cbor_operation disable_domain_auto_renew, "DisableDomainAutoRenew", ::AWS::Route53Domains::DisableDomainAutoRenewRequest, ::AWS::Route53Domains::DisableDomainAutoRenewResponse,
      errors: [InvalidInput, UnsupportedTLD]

    # This operation removes the transfer lock on the domain (specifically
    # the 				`clientTransferProhibited` status) to allow domain transfers.
    # We 			recommend you refrain from performing this action unless you
    # intend to transfer the 			domain to a different registrar. Successful
    # submission returns an operation ID that you 			can use to track the
    # progress and completion of the action. If the request is not
    # 			completed successfully, the domain registrant will be notified by
    # email.
    cbor_operation disable_domain_transfer_lock, "DisableDomainTransferLock", ::AWS::Route53Domains::DisableDomainTransferLockRequest, ::AWS::Route53Domains::DisableDomainTransferLockResponse,
      errors: [DuplicateRequest, InvalidInput, OperationLimitExceeded, TLDRulesViolation, UnsupportedTLD]

    # Deletes a delegation signer (DS) record in the registry zone for this
    # domain 			name.
    cbor_operation disassociate_delegation_signer_from_domain, "DisassociateDelegationSignerFromDomain", ::AWS::Route53Domains::DisassociateDelegationSignerFromDomainRequest, ::AWS::Route53Domains::DisassociateDelegationSignerFromDomainResponse,
      errors: [DuplicateRequest, InvalidInput, OperationLimitExceeded, TLDRulesViolation, UnsupportedTLD]

    # This operation configures Amazon Route 53 to automatically renew the
    # specified domain 			before the domain registration expires. The cost
    # of renewing your domain registration is 			billed to your Amazon Web
    # Services account.
    #
    # The period during which you can renew a domain name varies by TLD. For
    # a list of TLDs 			and their renewal policies, see [Domains That You
    # Can 				Register with Amazon Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html)
    # in the *Amazon Route 53 Developer 				Guide*. Route 53 requires that
    # you renew before the end of the renewal 			period so we can complete
    # processing before the deadline.
    cbor_operation enable_domain_auto_renew, "EnableDomainAutoRenew", ::AWS::Route53Domains::EnableDomainAutoRenewRequest, ::AWS::Route53Domains::EnableDomainAutoRenewResponse,
      errors: [InvalidInput, TLDRulesViolation, UnsupportedTLD]

    # This operation sets the transfer lock on the domain (specifically the
    # 				`clientTransferProhibited` status) to prevent domain transfers.
    # 			Successful submission returns an operation ID that you can use to
    # track the progress and 			completion of the action. If the request is
    # not completed successfully, the domain 			registrant will be notified
    # by email.
    cbor_operation enable_domain_transfer_lock, "EnableDomainTransferLock", ::AWS::Route53Domains::EnableDomainTransferLockRequest, ::AWS::Route53Domains::EnableDomainTransferLockResponse,
      errors: [DuplicateRequest, InvalidInput, OperationLimitExceeded, TLDRulesViolation, UnsupportedTLD]

    # For operations that require confirmation that the email address for
    # the registrant 			contact is valid, such as registering a new domain,
    # this operation returns information 			about whether the registrant
    # contact has responded.
    #
    # If you want us to resend the email, use the
    # 				`ResendContactReachabilityEmail` operation.
    cbor_operation get_contact_reachability_status, "GetContactReachabilityStatus", ::AWS::Route53Domains::GetContactReachabilityStatusRequest, ::AWS::Route53Domains::GetContactReachabilityStatusResponse,
      errors: [InvalidInput, OperationLimitExceeded, UnsupportedTLD]

    # This operation returns detailed information about a specified domain
    # that is 			associated with the current Amazon Web Services account.
    # Contact information for the 			domain is also returned as part of the
    # output.
    cbor_operation get_domain_detail, "GetDomainDetail", ::AWS::Route53Domains::GetDomainDetailRequest, ::AWS::Route53Domains::GetDomainDetailResponse,
      errors: [InvalidInput, UnsupportedTLD],
      traits: {response_contains_sensitive: true}

    # Returns the following prices for the specified domain:
    #
    # - Registration
    # - Transfer
    # - Owner change
    # - Renewal
    # - Restoration
    #
    # For most domains, the prices match the standard prices for the TLD
    # that the
    # [ListPrices](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ListPrices.html)
    # operation returns. For a premium domain, the registry sets the
    # 			price individually. Premium prices might differ from the standard
    # prices and can change 			over time.
    cbor_operation get_domain_prices, "GetDomainPrices", ::AWS::Route53Domains::GetDomainPricesRequest, ::AWS::Route53Domains::GetDomainPricesResponse,
      errors: [InvalidInput, TLDInMaintenance, UnsupportedTLD]

    # The GetDomainSuggestions operation returns a list of suggested domain
    # names.
    cbor_operation get_domain_suggestions, "GetDomainSuggestions", ::AWS::Route53Domains::GetDomainSuggestionsRequest, ::AWS::Route53Domains::GetDomainSuggestionsResponse,
      errors: [InvalidInput, TLDInMaintenance, UnsupportedTLD]

    # This operation returns the current status of an operation that is not
    # 			completed.
    cbor_operation get_operation_detail, "GetOperationDetail", ::AWS::Route53Domains::GetOperationDetailRequest, ::AWS::Route53Domains::GetOperationDetailResponse,
      errors: [InvalidInput]

    # This operation returns all the domain names registered with Amazon
    # Route 53 for the 			current Amazon Web Services account if no
    # filtering conditions are used.
    cbor_operation list_domains, "ListDomains", ::AWS::Route53Domains::ListDomainsRequest, ::AWS::Route53Domains::ListDomainsResponse,
      errors: [InvalidInput]

    # Returns information about all of the operations that return an
    # operation ID and that 			have ever been performed on domains that were
    # registered by the current account.
    #
    # This command runs only in the us-east-1 Region.
    cbor_operation list_operations, "ListOperations", ::AWS::Route53Domains::ListOperationsRequest, ::AWS::Route53Domains::ListOperationsResponse,
      errors: [InvalidInput]

    # Lists the following prices for either all the TLDs supported by
    # Route 53, or 			the specified TLD:
    #
    # - Registration
    # - Transfer
    # - Owner change
    # - Renewal
    # - Restoration
    #
    # **Note:**
    #
    # The prices that `ListPrices` returns are the standard rates for a TLD.
    # 					`ListPrices` doesn't return registry premium prices, which apply
    # to 				individual domain names rather than to a TLD. To get accurate
    # pricing for a specific 				domain name, including premium prices, call
    # `GetDomainPrices`.
    cbor_operation list_prices, "ListPrices", ::AWS::Route53Domains::ListPricesRequest, ::AWS::Route53Domains::ListPricesResponse,
      errors: [InvalidInput, UnsupportedTLD]

    # This operation returns all of the tags that are associated with the
    # specified 			domain.
    #
    # All tag operations are eventually consistent; subsequent operations
    # might not 			immediately represent all issued operations.
    cbor_operation list_tags_for_domain, "ListTagsForDomain", ::AWS::Route53Domains::ListTagsForDomainRequest, ::AWS::Route53Domains::ListTagsForDomainResponse,
      errors: [InvalidInput, OperationLimitExceeded, UnsupportedTLD]

    # Moves a domain from Amazon Web Services to another registrar.
    #
    # Supported actions:
    #
    # - Changes the IPS tags of a .uk domain, and pushes it to transit.
    #   Transit means that the domain is ready to be transferred to another
    #   registrar.
    cbor_operation push_domain, "PushDomain", ::AWS::Route53Domains::PushDomainRequest, nil, return_type: Nil,
      errors: [InvalidInput, OperationLimitExceeded, TLDInMaintenance, UnsupportedTLD]

    # This operation registers a domain. For some top-level domains (TLDs),
    # this operation 			requires extra parameters.
    #
    # When you register a domain, Amazon Route 53 does the following:
    #
    # - Creates a Route 53 hosted zone that has the same name as the domain.
    #   Route 53 assigns four name servers to your hosted zone and
    #   automatically updates your domain registration with the names of
    #   these name servers.
    # - Enables auto renew, so your domain registration will renew
    #   automatically each year. We'll notify you in advance of the renewal
    #   date so you can choose whether to renew the registration.
    # - Optionally enables privacy protection, so WHOIS queries return
    #   contact for the registrar or the phrase "REDACTED FOR PRIVACY", or
    #   "On behalf of owner." If you don't enable privacy protection, WHOIS
    #   queries return the information that you entered for the
    #   administrative, registrant, and technical contacts. While some
    #   domains may allow different privacy settings per contact, we
    #   recommend specifying the same privacy setting for all contacts.
    # - If registration is successful, returns an operation ID that you can
    #   use to track the progress and completion of the action. If the
    #   request is not completed successfully, the domain registrant is
    #   notified by email.
    # - Charges your Amazon Web Services account an amount based on the
    #   top-level domain. For more information, see [Amazon Route 53
    #   Pricing](http://aws.amazon.com/route53/pricing/).
    cbor_operation register_domain, "RegisterDomain", ::AWS::Route53Domains::RegisterDomainRequest, ::AWS::Route53Domains::RegisterDomainResponse,
      errors: [DomainLimitExceeded, DuplicateRequest, InvalidInput, OperationLimitExceeded, TLDRulesViolation, UnsupportedTLD]

    # Rejects the transfer of a domain from another Amazon Web Services
    # account to the 			current Amazon Web Services account. You initiate a
    # transfer betweenAmazon Web Services accounts using
    # [TransferDomainToAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_TransferDomainToAnotherAwsAccount.html).
    #
    # Use either
    # [ListOperations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ListOperations.html)
    # or
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
    # to determine whether the operation succeeded.
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
    # provides additional information, for example, 				`Domain Transfer
    # from Aws Account 111122223333 has been cancelled`.
    cbor_operation reject_domain_transfer_from_another_aws_account, "RejectDomainTransferFromAnotherAwsAccount", ::AWS::Route53Domains::RejectDomainTransferFromAnotherAwsAccountRequest, ::AWS::Route53Domains::RejectDomainTransferFromAnotherAwsAccountResponse,
      errors: [InvalidInput, OperationLimitExceeded, UnsupportedTLD]

    # This operation renews a domain for the specified number of years. The
    # cost of renewing 			your domain is billed to your Amazon Web Services
    # account.
    #
    # We recommend that you renew your domain several weeks before the
    # expiration date. Some 			TLD registries delete domains before the
    # expiration date if you haven't renewed far 			enough in advance. For
    # more information about renewing domain registration, see [Renewing
    # 				Registration for a
    # Domain](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/domain-renew.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    cbor_operation renew_domain, "RenewDomain", ::AWS::Route53Domains::RenewDomainRequest, ::AWS::Route53Domains::RenewDomainResponse,
      errors: [DuplicateRequest, InvalidInput, OperationLimitExceeded, TLDRulesViolation, UnsupportedTLD]

    # For operations that require confirmation that the email address for
    # the registrant 			contact is valid, such as registering a new domain,
    # this operation resends the 			confirmation email to the current email
    # address for the registrant contact.
    cbor_operation resend_contact_reachability_email, "ResendContactReachabilityEmail", ::AWS::Route53Domains::ResendContactReachabilityEmailRequest, ::AWS::Route53Domains::ResendContactReachabilityEmailResponse,
      errors: [InvalidInput, OperationLimitExceeded, TLDInMaintenance, UnsupportedTLD],
      traits: {response_contains_sensitive: true}

    # Resend the form of authorization email for this operation.
    cbor_operation resend_operation_authorization, "ResendOperationAuthorization", ::AWS::Route53Domains::ResendOperationAuthorizationRequest, nil, return_type: Nil,
      errors: [InvalidInput, TLDInMaintenance]

    # Restores a domain that has expired, or was deleted, before it becomes
    # available 			for others to register. The cost of restoring your domain
    # is billed to your Amazon Web Services account.
    #
    # Not every TLD registry supports restoring domains, and the period
    # during which a 			domain can be restored varies by TLD. To find out
    # whether your domain can be restored 			and the period during which you
    # can restore it, see [Domains that you can 				register with Amazon
    # Route
    # 53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/registrar-tld-list.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    #
    # **Important:**
    #
    # Restoring a domain typically costs more, and sometimes much more, than
    # registering 				or renewing a domain. To get the restoration price for
    # a domain before you restore 				it, use
    # [GetDomainPrices](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetDomainPrices.html).
    #
    # Restoration is asynchronous. The response includes an operation ID
    # that you can use 			with
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
    # to track the progress of the request. When the restoration
    # 			succeeds, the domain reappears in the response to
    # [ListDomains](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ListDomains.html).
    #
    # For more information, see [Restoring an 				expired or deleted
    # domain](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/domain-restore-expired.html)
    # in the *Amazon Route 53 Developer 				Guide*.
    cbor_operation restore_domain, "RestoreDomain", ::AWS::Route53Domains::RestoreDomainRequest, ::AWS::Route53Domains::RestoreDomainResponse,
      errors: [DuplicateRequest, InvalidInput, OperationLimitExceeded, UnsupportedTLD]

    # This operation returns the authorization code for the domain. To
    # transfer a domain to 			another registrar, you provide this value to
    # the new registrar.
    cbor_operation retrieve_domain_auth_code, "RetrieveDomainAuthCode", ::AWS::Route53Domains::RetrieveDomainAuthCodeRequest, ::AWS::Route53Domains::RetrieveDomainAuthCodeResponse,
      errors: [InvalidInput, TLDInMaintenance, UnsupportedTLD],
      traits: {response_contains_sensitive: true}

    # Transfers a domain from another registrar to Amazon Route 53.
    #
    # For more information about transferring domains, see the following
    # topics:
    #
    # - For transfer requirements, a detailed procedure, and information
    #   about viewing the status of a domain that you're transferring to
    #   Route 53, see [Transferring Registration for a Domain to Amazon
    #   Route
    #   53](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/domain-transfer-to-route-53.html)
    #   in the *Amazon Route 53 Developer Guide*.
    # - For information about how to transfer a domain from one Amazon Web
    #   Services account to another, see
    #   [TransferDomainToAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_TransferDomainToAnotherAwsAccount.html).
    # - For information about how to transfer a domain to another domain
    #   registrar, see [Transferring a Domain from Amazon Route 53 to
    #   Another
    #   Registrar](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/domain-transfer-from-route-53.html)
    #   in the *Amazon Route 53 Developer Guide*.
    #
    # **Important:**
    #
    # During the transfer of any country code top-level domains (ccTLDs) to
    # Route 53, except for .cc and .tv, 			updates to the owner contact are
    # ignored and the owner contact data from the registry is used. 			You
    # can 			update the owner contact after the transfer is complete. For
    # more information, see
    # 			[UpdateDomainContact](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_UpdateDomainContact.html).
    #
    # If the registrar for your domain is also the DNS service provider for
    # the domain, we 			highly recommend that you transfer your DNS service
    # to Route 53 or to another DNS 			service provider before you transfer
    # your registration. Some registrars provide free DNS 			service when
    # you purchase a domain registration. When you transfer the
    # registration, the 			previous registrar will not renew your domain
    # registration and could end your DNS 			service at any time.
    #
    # **Important:**
    #
    # If the registrar for your domain is also the DNS service provider for
    # the domain 				and you don't transfer DNS service to another provider,
    # your website, email, and the 				web applications associated with the
    # domain might become unavailable.
    #
    # If the transfer is successful, this method returns an operation ID
    # that you can use to 			track the progress and completion of the
    # action. If the transfer doesn't complete 			successfully, the domain
    # registrant will be notified by email.
    cbor_operation transfer_domain, "TransferDomain", ::AWS::Route53Domains::TransferDomainRequest, ::AWS::Route53Domains::TransferDomainResponse,
      errors: [DomainLimitExceeded, DuplicateRequest, InvalidInput, OperationLimitExceeded, TLDRulesViolation, UnsupportedTLD]

    # Transfers a domain from the current Amazon Web Services account to
    # another Amazon Web Services account. Note the following:
    #
    # - The Amazon Web Services account that you're transferring the domain
    #   to must accept the transfer. If the other account doesn't accept the
    #   transfer within 3 days, we cancel the transfer. See
    #   [AcceptDomainTransferFromAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_AcceptDomainTransferFromAnotherAwsAccount.html).
    # - You can cancel the transfer before the other account accepts it. See
    #   [CancelDomainTransferToAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_CancelDomainTransferToAnotherAwsAccount.html).
    # - The other account can reject the transfer. See
    #   [RejectDomainTransferFromAnotherAwsAccount](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_RejectDomainTransferFromAnotherAwsAccount.html).
    #
    # **Important:**
    #
    # When you transfer a domain from one Amazon Web Services account to
    # another, Route 				53 doesn't transfer the hosted zone that is
    # associated with the domain. DNS 				resolution isn't affected if the
    # domain and the hosted zone are owned by separate 				accounts, so
    # transferring the hosted zone is optional. For information about
    # 				transferring the hosted zone to another Amazon Web Services
    # account, see [Migrating a 					Hosted Zone to a Different Amazon Web
    # Services
    # Account](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/hosted-zones-migrating.html)
    # in the 					*Amazon Route 53 Developer Guide*.
    #
    # Use either
    # [ListOperations](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_ListOperations.html)
    # or
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
    # to determine whether the operation succeeded.
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
    # provides additional information, for example, 				`Domain Transfer
    # from Aws Account 111122223333 has been cancelled`.
    cbor_operation transfer_domain_to_another_aws_account, "TransferDomainToAnotherAwsAccount", ::AWS::Route53Domains::TransferDomainToAnotherAwsAccountRequest, ::AWS::Route53Domains::TransferDomainToAnotherAwsAccountResponse,
      errors: [DuplicateRequest, InvalidInput, OperationLimitExceeded, UnsupportedTLD],
      traits: {response_contains_sensitive: true}

    # This operation updates the contact information for a particular
    # domain. You must 			specify information for at least one contact:
    # registrant, administrator, or 			technical.
    #
    # If the update is successful, this method returns an operation ID that
    # you can use to 			track the progress and completion of the operation.
    # If the request is not completed 			successfully, the domain registrant
    # will be notified by email.
    cbor_operation update_domain_contact, "UpdateDomainContact", ::AWS::Route53Domains::UpdateDomainContactRequest, ::AWS::Route53Domains::UpdateDomainContactResponse,
      errors: [DuplicateRequest, InvalidInput, OperationLimitExceeded, TLDRulesViolation, UnsupportedTLD]

    # This operation updates the specified domain contact's privacy setting.
    # When privacy 			protection is enabled, your contact information is
    # replaced with contact information for 			the registrar or with the
    # phrase "REDACTED FOR PRIVACY", or "On behalf of owner."
    #
    # **Note:**
    #
    # While some domains may allow different privacy settings per contact,
    # we recommend 				specifying the same privacy setting for all contacts.
    #
    # This operation affects only the contact information for the specified
    # contact type 			(administrative, registrant, or technical). If the
    # request succeeds, Amazon Route 53 			returns an operation ID that you
    # can use with
    # [GetOperationDetail](https://docs.aws.amazon.com/Route53/latest/APIReference/API_domains_GetOperationDetail.html)
    # to track the progress and completion of the action. If 			the request
    # doesn't complete successfully, the domain registrant will be notified
    # by 			email.
    #
    # **Important:**
    #
    # By disabling the privacy service via API, you consent to the
    # publication of the 				contact information provided for this domain
    # via the public WHOIS database. You 				certify that you are the
    # registrant of this domain name and have the authority to 				make this
    # decision. You may withdraw your consent at any time by enabling
    # privacy 				protection using either `UpdateDomainContactPrivacy` or
    # the Route 53 				console. Enabling privacy protection removes the
    # contact information provided for 				this domain from the WHOIS
    # database. For more information on our privacy practices, 				see
    # [https://aws.amazon.com/privacy/](https://aws.amazon.com/privacy/).
    cbor_operation update_domain_contact_privacy, "UpdateDomainContactPrivacy", ::AWS::Route53Domains::UpdateDomainContactPrivacyRequest, ::AWS::Route53Domains::UpdateDomainContactPrivacyResponse,
      errors: [DuplicateRequest, InvalidInput, OperationLimitExceeded, TLDRulesViolation, UnsupportedTLD]

    # This operation replaces the current set of name servers for the domain
    # with the 			specified set of name servers. If you use Amazon Route 53
    # as your DNS service, specify 			the four name servers in the
    # delegation set for the hosted zone for the domain.
    #
    # If successful, this operation returns an operation ID that you can use
    # to track the 			progress and completion of the action. If the request
    # is not completed successfully, the 			domain registrant will be
    # notified by email.
    cbor_operation update_domain_nameservers, "UpdateDomainNameservers", ::AWS::Route53Domains::UpdateDomainNameserversRequest, ::AWS::Route53Domains::UpdateDomainNameserversResponse,
      errors: [DuplicateRequest, InvalidInput, OperationLimitExceeded, TLDRulesViolation, UnsupportedTLD]

    # This operation adds or updates tags for a specified domain.
    #
    # All tag operations are eventually consistent; subsequent operations
    # might not 			immediately represent all issued operations.
    cbor_operation update_tags_for_domain, "UpdateTagsForDomain", ::AWS::Route53Domains::UpdateTagsForDomainRequest, ::AWS::Route53Domains::UpdateTagsForDomainResponse,
      errors: [InvalidInput, OperationLimitExceeded, UnsupportedTLD]

    # Returns all the domain-related billing records for the current Amazon
    # Web Services account for a specified period
    cbor_operation view_billing, "ViewBilling", ::AWS::Route53Domains::ViewBillingRequest, ::AWS::Route53Domains::ViewBillingResponse,
      errors: [InvalidInput]

    def list_domains_pages(input : ListDomainsRequest) : ::Iterator(ListDomainsResponse)
      Paginators::ListDomains.new(self, input)
    end

    define_kwargs_overload(:list_domains_pages, ListDomainsRequest, ::Iterator(ListDomainsResponse))

    def list_domains_each_item(input : ListDomainsRequest) : ::Iterator(DomainSummary)
      list_domains_pages(input).flat_map do |page|
        page.domains || ::Array(DomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domains_each_item, ListDomainsRequest, ::Iterator(DomainSummary))

    def list_operations_pages(input : ListOperationsRequest) : ::Iterator(ListOperationsResponse)
      Paginators::ListOperations.new(self, input)
    end

    define_kwargs_overload(:list_operations_pages, ListOperationsRequest, ::Iterator(ListOperationsResponse))

    def list_operations_each_item(input : ListOperationsRequest) : ::Iterator(OperationSummary)
      list_operations_pages(input).flat_map do |page|
        page.operations || ::Array(OperationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_operations_each_item, ListOperationsRequest, ::Iterator(OperationSummary))

    def list_prices_pages(input : ListPricesRequest) : ::Iterator(ListPricesResponse)
      Paginators::ListPrices.new(self, input)
    end

    define_kwargs_overload(:list_prices_pages, ListPricesRequest, ::Iterator(ListPricesResponse))

    def list_prices_each_item(input : ListPricesRequest) : ::Iterator(DomainPrice)
      list_prices_pages(input).flat_map do |page|
        page.prices || ::Array(DomainPrice?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_prices_each_item, ListPricesRequest, ::Iterator(DomainPrice))

    def view_billing_pages(input : ViewBillingRequest) : ::Iterator(ViewBillingResponse)
      Paginators::ViewBilling.new(self, input)
    end

    define_kwargs_overload(:view_billing_pages, ViewBillingRequest, ::Iterator(ViewBillingResponse))

    def view_billing_each_item(input : ViewBillingRequest) : ::Iterator(BillingRecord)
      view_billing_pages(input).flat_map do |page|
        page.billing_records || ::Array(BillingRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:view_billing_each_item, ViewBillingRequest, ::Iterator(BillingRecord))
    OPERATIONS = {
      {name: :accept_domain_transfer_from_another_aws_account, input: AcceptDomainTransferFromAnotherAwsAccountRequest, output: AcceptDomainTransferFromAnotherAwsAccountResponse, kind: :request},
      {name: :associate_delegation_signer_to_domain, input: AssociateDelegationSignerToDomainRequest, output: AssociateDelegationSignerToDomainResponse, kind: :request},
      {name: :cancel_domain_transfer_to_another_aws_account, input: CancelDomainTransferToAnotherAwsAccountRequest, output: CancelDomainTransferToAnotherAwsAccountResponse, kind: :request},
      {name: :check_domain_availability, input: CheckDomainAvailabilityRequest, output: CheckDomainAvailabilityResponse, kind: :request},
      {name: :check_domain_transferability, input: CheckDomainTransferabilityRequest, output: CheckDomainTransferabilityResponse, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: DeleteDomainResponse, kind: :request},
      {name: :delete_tags_for_domain, input: DeleteTagsForDomainRequest, output: DeleteTagsForDomainResponse, kind: :request},
      {name: :disable_domain_auto_renew, input: DisableDomainAutoRenewRequest, output: DisableDomainAutoRenewResponse, kind: :request},
      {name: :disable_domain_transfer_lock, input: DisableDomainTransferLockRequest, output: DisableDomainTransferLockResponse, kind: :request},
      {name: :disassociate_delegation_signer_from_domain, input: DisassociateDelegationSignerFromDomainRequest, output: DisassociateDelegationSignerFromDomainResponse, kind: :request},
      {name: :enable_domain_auto_renew, input: EnableDomainAutoRenewRequest, output: EnableDomainAutoRenewResponse, kind: :request},
      {name: :enable_domain_transfer_lock, input: EnableDomainTransferLockRequest, output: EnableDomainTransferLockResponse, kind: :request},
      {name: :get_contact_reachability_status, input: GetContactReachabilityStatusRequest, output: GetContactReachabilityStatusResponse, kind: :request},
      {name: :get_domain_detail, input: GetDomainDetailRequest, output: GetDomainDetailResponse, kind: :request},
      {name: :get_domain_prices, input: GetDomainPricesRequest, output: GetDomainPricesResponse, kind: :request},
      {name: :get_domain_suggestions, input: GetDomainSuggestionsRequest, output: GetDomainSuggestionsResponse, kind: :request},
      {name: :get_operation_detail, input: GetOperationDetailRequest, output: GetOperationDetailResponse, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: ListDomainsResponse, kind: :request},
      {name: :list_operations, input: ListOperationsRequest, output: ListOperationsResponse, kind: :request},
      {name: :list_prices, input: ListPricesRequest, output: ListPricesResponse, kind: :request},
      {name: :list_tags_for_domain, input: ListTagsForDomainRequest, output: ListTagsForDomainResponse, kind: :request},
      {name: :push_domain, input: PushDomainRequest, output: Nil, kind: :request},
      {name: :register_domain, input: RegisterDomainRequest, output: RegisterDomainResponse, kind: :request},
      {name: :reject_domain_transfer_from_another_aws_account, input: RejectDomainTransferFromAnotherAwsAccountRequest, output: RejectDomainTransferFromAnotherAwsAccountResponse, kind: :request},
      {name: :renew_domain, input: RenewDomainRequest, output: RenewDomainResponse, kind: :request},
      {name: :resend_contact_reachability_email, input: ResendContactReachabilityEmailRequest, output: ResendContactReachabilityEmailResponse, kind: :request},
      {name: :resend_operation_authorization, input: ResendOperationAuthorizationRequest, output: Nil, kind: :request},
      {name: :restore_domain, input: RestoreDomainRequest, output: RestoreDomainResponse, kind: :request},
      {name: :retrieve_domain_auth_code, input: RetrieveDomainAuthCodeRequest, output: RetrieveDomainAuthCodeResponse, kind: :request},
      {name: :transfer_domain, input: TransferDomainRequest, output: TransferDomainResponse, kind: :request},
      {name: :transfer_domain_to_another_aws_account, input: TransferDomainToAnotherAwsAccountRequest, output: TransferDomainToAnotherAwsAccountResponse, kind: :request},
      {name: :update_domain_contact, input: UpdateDomainContactRequest, output: UpdateDomainContactResponse, kind: :request},
      {name: :update_domain_contact_privacy, input: UpdateDomainContactPrivacyRequest, output: UpdateDomainContactPrivacyResponse, kind: :request},
      {name: :update_domain_nameservers, input: UpdateDomainNameserversRequest, output: UpdateDomainNameserversResponse, kind: :request},
      {name: :update_tags_for_domain, input: UpdateTagsForDomainRequest, output: UpdateTagsForDomainResponse, kind: :request},
      {name: :view_billing, input: ViewBillingRequest, output: ViewBillingResponse, kind: :request},
    }
  end
end
