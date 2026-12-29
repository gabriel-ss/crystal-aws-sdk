require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PartnerCentralSelling
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSPartnerCentralSelling", "partnercentral-selling", "1.0", config, sdk_id: "PartnerCentral Selling")
    end

    # Creates a new context within an existing engagement. This action
    # allows you to add contextual information such as customer projects or
    # documents to an engagement, providing additional details that help
    # facilitate collaboration between engagement members.
    json_operation create_engagement_context, "CreateEngagementContext", ::AWS::PartnerCentralSelling::CreateEngagementContextRequest, ::AWS::PartnerCentralSelling::CreateEngagementContextResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves the currently set system settings, which include the IAM
    # Role used for resource snapshot jobs.
    json_operation get_selling_system_settings, "GetSellingSystemSettings", ::AWS::PartnerCentralSelling::GetSellingSystemSettingsRequest, ::AWS::PartnerCentralSelling::GetSellingSystemSettingsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of tags for a resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PartnerCentralSelling::ListTagsForResourceRequest, ::AWS::PartnerCentralSelling::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the currently set system settings, which include the IAM Role
    # used for resource snapshot jobs.
    json_operation put_selling_system_settings, "PutSellingSystemSettings", ::AWS::PartnerCentralSelling::PutSellingSystemSettingsRequest, ::AWS::PartnerCentralSelling::PutSellingSystemSettingsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Assigns one or more tags (key-value pairs) to the specified resource.
    json_operation tag_resource, "TagResource", ::AWS::PartnerCentralSelling::TagResourceRequest, ::AWS::PartnerCentralSelling::TagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes a tag or tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::PartnerCentralSelling::UntagResourceRequest, ::AWS::PartnerCentralSelling::UntagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the context information for an existing engagement with new or
    # modified data.
    json_operation update_engagement_context, "UpdateEngagementContext", ::AWS::PartnerCentralSelling::UpdateEngagementContextRequest, ::AWS::PartnerCentralSelling::UpdateEngagementContextResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Use `CreateCustomerAccount` to map a customer account from your
    # records to an AWS customer. Provide details about the customer, such
    # as the company name and website. AWS then matches the account to a
    # customer and adds enrichment information about it.
    #
    # Matching runs asynchronously. The response returns the new customer
    # account with a status of `PENDING`. Use `GetCustomerAccount` to check
    # the result and read the enrichment information.
    json_operation create_customer_account, "CreateCustomerAccount", ::AWS::PartnerCentralSelling::CreateCustomerAccountRequest, ::AWS::PartnerCentralSelling::CreateCustomerAccountResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Use `GetCustomerAccount` to retrieve the details of a customer
    # account, including the customer information that you provided, the
    # enrichment status, and the enrichment information that AWS provides
    # when the status is `ENRICHED`.
    json_operation get_customer_account, "GetCustomerAccount", ::AWS::PartnerCentralSelling::GetCustomerAccountRequest, ::AWS::PartnerCentralSelling::GetCustomerAccountResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Use `UpdateCustomerAccount` to replace the customer information on an
    # existing customer account. AWS matches the account again with the
    # updated information.
    #
    # To prevent concurrent changes from overwriting each other, specify the
    # `LastModifiedDate` value that you last read for the account. If the
    # account changed since then, the request fails with a
    # `ConflictException`.
    json_operation update_customer_account, "UpdateCustomerAccount", ::AWS::PartnerCentralSelling::UpdateCustomerAccountRequest, ::AWS::PartnerCentralSelling::UpdateCustomerAccountResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Use `DeleteCustomerAccount` to delete a customer account. This
    # operation is idempotent. Deleting a customer account that was already
    # deleted succeeds.
    json_operation delete_customer_account, "DeleteCustomerAccount", ::AWS::PartnerCentralSelling::DeleteCustomerAccountRequest, ::AWS::PartnerCentralSelling::DeleteCustomerAccountResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Use `SearchCustomerAccounts` to find customer accounts in the
    # specified catalog. You can filter the results by fields such as
    # enrichment status, industry, geography, and creation date, and sort
    # them by company name, date, or score.
    #
    # Results are paginated. Use `NextToken` to retrieve additional results.
    json_operation search_customer_accounts, "SearchCustomerAccounts", ::AWS::PartnerCentralSelling::SearchCustomerAccountsRequest, ::AWS::PartnerCentralSelling::SearchCustomerAccountsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Use `GetCustomerAccountStatistics` to count your customer accounts and
    # group them by fields such as industry, geography, or enrichment
    # status. You can use the same filters as `SearchCustomerAccounts`.
    json_operation get_customer_account_statistics, "GetCustomerAccountStatistics", ::AWS::PartnerCentralSelling::GetCustomerAccountStatisticsRequest, ::AWS::PartnerCentralSelling::GetCustomerAccountStatisticsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Use `StartCustomerAccountBulkJob` to create many customer accounts
    # from a single file. The job starts processing as soon as it is
    # created.
    #
    # Use `GetCustomerAccountBulkJob` to track progress,
    # `ListCustomerAccountBulkJobResults` to review the outcome of each
    # record, and `GetCustomerAccountBulkJobReportUrl` to download a report
    # when the job finishes.
    json_operation start_customer_account_bulk_job, "StartCustomerAccountBulkJob", ::AWS::PartnerCentralSelling::StartCustomerAccountBulkJobRequest, ::AWS::PartnerCentralSelling::StartCustomerAccountBulkJobResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Use `GetCustomerAccountBulkJob` to retrieve the status and record
    # counts of a bulk job.
    json_operation get_customer_account_bulk_job, "GetCustomerAccountBulkJob", ::AWS::PartnerCentralSelling::GetCustomerAccountBulkJobRequest, ::AWS::PartnerCentralSelling::GetCustomerAccountBulkJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Use `ListCustomerAccountBulkJobs` to list the bulk jobs in the
    # specified catalog. You can filter the results by job identifier or
    # status.
    #
    # Results are paginated. Use `NextToken` to retrieve additional results.
    json_operation list_customer_account_bulk_jobs, "ListCustomerAccountBulkJobs", ::AWS::PartnerCentralSelling::ListCustomerAccountBulkJobsRequest, ::AWS::PartnerCentralSelling::ListCustomerAccountBulkJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Use `GetCustomerAccountBulkJobReportUrl` to get a temporary URL for
    # downloading the report of a bulk job, such as the list of records that
    # failed. A report is available only after the job is `COMPLETED` or
    # `FAILED`. For a job that is still running, the request fails with a
    # `ConflictException`.
    #
    # The report is generated on request. If `ReportStatus` is not
    # `AVAILABLE`, call the operation again later.
    json_operation get_customer_account_bulk_job_report_url, "GetCustomerAccountBulkJobReportUrl", ::AWS::PartnerCentralSelling::GetCustomerAccountBulkJobReportUrlRequest, ::AWS::PartnerCentralSelling::GetCustomerAccountBulkJobReportUrlResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Use `ListCustomerAccountBulkJobResults` to list the outcome of each
    # record in a bulk job. You can filter the results to records that
    # succeeded or failed. A job that failed before it processed any records
    # returns an empty list.
    #
    # Results are paginated. Use `NextToken` to retrieve additional results.
    json_operation list_customer_account_bulk_job_results, "ListCustomerAccountBulkJobResults", ::AWS::PartnerCentralSelling::ListCustomerAccountBulkJobResultsRequest, ::AWS::PartnerCentralSelling::ListCustomerAccountBulkJobResultsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # The `CreateEngagement` action allows you to create an `Engagement`,
    # which serves as a collaborative space between different parties such
    # as AWS Partners and AWS Sellers. This action automatically adds the
    # caller's AWS account as an active member of the newly created
    # `Engagement`.
    json_operation create_engagement, "CreateEngagement", ::AWS::PartnerCentralSelling::CreateEngagementRequest, ::AWS::PartnerCentralSelling::CreateEngagementResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Use this action to retrieve the engagement record for a given
    # `EngagementIdentifier`.
    json_operation get_engagement, "GetEngagement", ::AWS::PartnerCentralSelling::GetEngagementRequest, ::AWS::PartnerCentralSelling::GetEngagementResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # This action allows users to retrieve a list of Engagement records from
    # Partner Central. This action can be used to manage and track various
    # engagements across different stages of the partner selling process.
    json_operation list_engagements, "ListEngagements", ::AWS::PartnerCentralSelling::ListEngagementsRequest, ::AWS::PartnerCentralSelling::ListEngagementsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the details of member partners in an Engagement. This
    # operation can only be invoked by members of the Engagement. The
    # `ListEngagementMembers` operation allows you to fetch information
    # about the members of a specific Engagement. This action is restricted
    # to members of the Engagement being queried.
    json_operation list_engagement_members, "ListEngagementMembers", ::AWS::PartnerCentralSelling::ListEngagementMembersRequest, ::AWS::PartnerCentralSelling::ListEngagementMembersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Searches the engagements in AWS Partner Central that match your
    # criteria, such as customer industry or geography. You can combine a
    # free-text `Keyword`, a structured `Filter` tree, an engagement group
    # (`GroupId`), and `Sort` options, and each search criterion that you
    # specify narrows the results. Results are paginated, so use `NextToken`
    # to retrieve additional results.
    json_operation search_engagements, "SearchEngagements", ::AWS::PartnerCentralSelling::SearchEngagementsRequest, ::AWS::PartnerCentralSelling::SearchEngagementsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # This action starts the engagement by accepting an
    # `EngagementInvitation`. The task is asynchronous and involves the
    # following steps: accepting the invitation, creating an opportunity in
    # the partner’s account from the AWS opportunity, and copying details
    # for tracking. When completed, an `Opportunity Created` event is
    # generated, indicating that the opportunity has been successfully
    # created in the partner's account.
    json_operation start_engagement_by_accepting_invitation_task, "StartEngagementByAcceptingInvitationTask", ::AWS::PartnerCentralSelling::StartEngagementByAcceptingInvitationTaskRequest, ::AWS::PartnerCentralSelling::StartEngagementByAcceptingInvitationTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Lists all in-progress, completed, or failed
    # StartEngagementByAcceptingInvitationTask tasks that were initiated by
    # the caller's account.
    json_operation list_engagement_by_accepting_invitation_tasks, "ListEngagementByAcceptingInvitationTasks", ::AWS::PartnerCentralSelling::ListEngagementByAcceptingInvitationTasksRequest, ::AWS::PartnerCentralSelling::ListEngagementByAcceptingInvitationTasksResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Similar to `StartEngagementByAcceptingInvitationTask`, this action is
    # asynchronous and performs multiple steps before completion. This
    # action orchestrates a comprehensive workflow that combines multiple
    # API operations into a single task to create and initiate an engagement
    # from an existing opportunity. It automatically executes a sequence of
    # operations including `GetOpportunity`, `CreateEngagement` (if it
    # doesn't exist), `CreateResourceSnapshot`, `CreateResourceSnapshotJob`,
    # `CreateEngagementInvitation` (if not already invited/accepted), and
    # `SubmitOpportunity`.
    json_operation start_engagement_from_opportunity_task, "StartEngagementFromOpportunityTask", ::AWS::PartnerCentralSelling::StartEngagementFromOpportunityTaskRequest, ::AWS::PartnerCentralSelling::StartEngagementFromOpportunityTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Lists all in-progress, completed, or failed EngagementFromOpportunity
    # tasks that were initiated by the caller's account.
    json_operation list_engagement_from_opportunity_tasks, "ListEngagementFromOpportunityTasks", ::AWS::PartnerCentralSelling::ListEngagementFromOpportunityTasksRequest, ::AWS::PartnerCentralSelling::ListEngagementFromOpportunityTasksResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the active, fully curated AWS Partner Central engagement groups
    # that are available to you in the specified catalog. An engagement
    # group is a curated set of engagements that share common
    # characteristics, such as customer geography, industry, or solution
    # category. To retrieve the engagements in a group, pass the group `Id`
    # to `SearchEngagements` as `GroupId`, and use `NextToken` to retrieve
    # additional pages of groups.
    json_operation list_engagement_groups, "ListEngagementGroups", ::AWS::PartnerCentralSelling::ListEngagementGroupsRequest, ::AWS::PartnerCentralSelling::ListEngagementGroupsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # This action creates an invitation from a sender to a single receiver
    # to join an engagement.
    json_operation create_engagement_invitation, "CreateEngagementInvitation", ::AWS::PartnerCentralSelling::CreateEngagementInvitationRequest, ::AWS::PartnerCentralSelling::CreateEngagementInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves the details of an engagement invitation shared by AWS with a
    # partner. The information includes aspects such as customer, project
    # details, and lifecycle information. To connect an engagement
    # invitation with an opportunity, match the invitation’s
    # `Payload.Project.Title` with opportunity `Project.Title`.
    json_operation get_engagement_invitation, "GetEngagementInvitation", ::AWS::PartnerCentralSelling::GetEngagementInvitationRequest, ::AWS::PartnerCentralSelling::GetEngagementInvitationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a list of engagement invitations sent to the partner. This
    # allows partners to view all pending or past engagement invitations,
    # helping them track opportunities shared by AWS.
    json_operation list_engagement_invitations, "ListEngagementInvitations", ::AWS::PartnerCentralSelling::ListEngagementInvitationsRequest, ::AWS::PartnerCentralSelling::ListEngagementInvitationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Use the `AcceptEngagementInvitation` action to accept an engagement
    # invitation shared by AWS. Accepting the invitation indicates your
    # willingness to participate in the engagement, granting you access to
    # all engagement-related data.
    json_operation accept_engagement_invitation, "AcceptEngagementInvitation", ::AWS::PartnerCentralSelling::AcceptEngagementInvitationRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This action rejects an `EngagementInvitation` that AWS shared.
    # Rejecting an invitation indicates that the partner doesn't want to
    # pursue the opportunity, and all related data will become inaccessible
    # thereafter.
    json_operation reject_engagement_invitation, "RejectEngagementInvitation", ::AWS::PartnerCentralSelling::RejectEngagementInvitationRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an `Opportunity` record in Partner Central. Use this operation
    # to create a potential business opportunity for submission to Amazon
    # Web Services. Creating an opportunity sets `Lifecycle.ReviewStatus` to
    # `Pending Submission`.
    #
    # To submit an opportunity, follow these steps:
    #
    # - To create the opportunity, use `CreateOpportunity`.
    # - To associate a solution with the opportunity, use
    #   `AssociateOpportunity`.
    # - To start the engagement with AWS, use
    #   `StartEngagementFromOpportunity`.
    #
    # After submission, you can't edit the opportunity until the review is
    # complete. But opportunities in the `Pending Submission` state must
    # have complete details. You can update the opportunity while it's in
    # the `Pending Submission` state.
    #
    # There's a set of mandatory fields to create opportunities, but
    # consider providing optional fields to enrich the opportunity record.
    json_operation create_opportunity, "CreateOpportunity", ::AWS::PartnerCentralSelling::CreateOpportunityRequest, ::AWS::PartnerCentralSelling::CreateOpportunityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Fetches the `Opportunity` record from Partner Central by a given
    # `Identifier`.
    #
    # Use the `ListOpportunities` action or the event notification (from
    # Amazon EventBridge) to obtain this identifier.
    json_operation get_opportunity, "GetOpportunity", ::AWS::PartnerCentralSelling::GetOpportunityRequest, ::AWS::PartnerCentralSelling::GetOpportunityResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the `Opportunity` record identified by a given `Identifier`.
    # This operation allows you to modify the details of an existing
    # opportunity to reflect the latest information and progress. Use this
    # action to keep the opportunity record up-to-date and accurate.
    #
    # When you perform updates, include the entire payload with each
    # request. If any field is omitted, the API assumes that the field is
    # set to `null`. The best practice is to always perform a
    # `GetOpportunity` to retrieve the latest values, then send the complete
    # payload with the updated values to be changed.
    json_operation update_opportunity, "UpdateOpportunity", ::AWS::PartnerCentralSelling::UpdateOpportunityRequest, ::AWS::PartnerCentralSelling::UpdateOpportunityResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This request accepts a list of filters that retrieve opportunity
    # subsets as well as sort options. This feature is available to partners
    # from [Partner Central](https://partnercentral.awspartner.com/) using
    # the `ListOpportunities` API action.
    #
    # To synchronize your system with Amazon Web Services, list only the
    # opportunities that were newly created or updated. We recommend you
    # rely on events emitted by the service into your Amazon Web Services
    # account’s Amazon EventBridge default event bus. You can also use the
    # `ListOpportunities` action.
    #
    # We recommend the following approach:
    #
    # - Find the latest `LastModifiedDate` that you stored, and only use the
    #   values that came from Amazon Web Services. Don’t use values
    #   generated by your system.
    # - When you send a `ListOpportunities` request, submit the date in ISO
    #   8601 format in the `AfterLastModifiedDate` filter.
    # - Amazon Web Services only returns opportunities created or updated on
    #   or after that date and time. Use `NextToken` to iterate over all
    #   pages.
    json_operation list_opportunities, "ListOpportunities", ::AWS::PartnerCentralSelling::ListOpportunitiesRequest, ::AWS::PartnerCentralSelling::ListOpportunitiesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Enables you to reassign an existing `Opportunity` to another user
    # within your Partner Central account. The specified user receives the
    # opportunity, and it appears on their Partner Central dashboard,
    # allowing them to take necessary actions or proceed with the
    # opportunity.
    #
    # This is useful for distributing opportunities to the appropriate team
    # members or departments within your organization, ensuring that each
    # opportunity is handled by the right person. By default, the
    # opportunity owner is the one who creates it. Currently, there's no API
    # to enumerate the list of available users.
    json_operation assign_opportunity, "AssignOpportunity", ::AWS::PartnerCentralSelling::AssignOpportunityRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Enables you to create a formal association between an `Opportunity`
    # and various related entities, enriching the context and details of the
    # opportunity for better collaboration and decision making. You can
    # associate an opportunity with the following entity types:
    #
    # - Partner Solution: A software product or consulting practice created
    #   and delivered by Partners. Partner Solutions help customers address
    #   business challenges using Amazon Web Services services.
    # - Amazon Web Services Products: Amazon Web Services offers many
    #   products and services that provide scalable, reliable, and
    #   cost-effective infrastructure solutions. For the latest list of
    #   Amazon Web Services products, see [Amazon Web Services
    #   products](https://github.com/aws-samples/partner-crm-integration-samples/blob/main/resources/aws_products.json).
    # - Amazon Web Services Marketplace private offer: Allows Amazon Web
    #   Services Marketplace sellers to extend custom pricing and terms to
    #   individual Amazon Web Services customers. Sellers can negotiate
    #   custom prices, payment schedules, and end user license terms through
    #   private offers, enabling Amazon Web Services customers to acquire
    #   software solutions tailored to their specific needs. For more
    #   information, see [Private offers in Amazon Web Services
    #   Marketplace](https://docs.aws.amazon.com/marketplace/latest/buyerguide/buyer-private-offers.html).
    #
    # To obtain identifiers for these entities, use the following methods:
    #
    # - Solution: Use the `ListSolutions` operation.
    # - AWS Products: For the latest list of Amazon Web Services products,
    #   see [Amazon Web Services
    #   products](https://github.com/aws-samples/partner-crm-integration-samples/blob/main/resources/aws_products.json).
    # - Amazon Web Services Marketplace private offer: Use the [Using the
    #   Amazon Web Services Marketplace Catalog
    #   API](https://docs.aws.amazon.com/marketplace/latest/APIReference/catalog-apis.html)
    #   to list entities. Specifically, use the `ListEntities` operation to
    #   retrieve a list of private offers. The request returns the details
    #   of available private offers. For more information, see
    #   [ListEntities](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/API_ListEntities.html).
    json_operation associate_opportunity, "AssociateOpportunity", ::AWS::PartnerCentralSelling::AssociateOpportunityRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Allows you to remove an existing association between an `Opportunity`
    # and related entities, such as a Partner Solution, Amazon Web Services
    # product, or an Amazon Web Services Marketplace offer. This operation
    # is the counterpart to `AssociateOpportunity`, and it provides
    # flexibility to manage associations as business needs change.
    #
    # Use this operation to update the associations of an `Opportunity` due
    # to changes in the related entities, or if an association was made in
    # error. Ensuring accurate associations helps maintain clarity and
    # accuracy to track and manage business opportunities. When you replace
    # an entity, first attach the new entity and then disassociate the one
    # to be removed, especially if it's the last remaining entity that's
    # required.
    json_operation disassociate_opportunity, "DisassociateOpportunity", ::AWS::PartnerCentralSelling::DisassociateOpportunityRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a summary of an AWS Opportunity. This summary includes
    # high-level details about the opportunity sourced from AWS, such as
    # lifecycle information, customer details, and involvement type. It is
    # useful for tracking updates on the AWS opportunity corresponding to an
    # opportunity in the partner's account.
    json_operation get_aws_opportunity_summary, "GetAwsOpportunitySummary", ::AWS::PartnerCentralSelling::GetAwsOpportunitySummaryRequest, ::AWS::PartnerCentralSelling::GetAwsOpportunitySummaryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Use this action to submit an Opportunity that was previously created
    # by partner for AWS review. After you perform this action, the
    # Opportunity becomes non-editable until it is reviewed by AWS and has
    # `LifeCycle.ReviewStatus` as either `Approved` or `Action Required`.
    json_operation submit_opportunity, "SubmitOpportunity", ::AWS::PartnerCentralSelling::SubmitOpportunityRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # The `SearchOpportunities` operation in the AWS Partner Central Selling
    # API searches and filters the opportunities available to you in AWS
    # Partner Central.
    #
    # You can optionally provide a free-text `Keyword`, a structured
    # `Filter` tree, and `Sort` options. The operation returns a curated
    # summary view of each matching opportunity. If you supply both
    # `Keyword` and `Filter`, the operation combines them with a logical
    # AND, so each one narrows the result set.
    #
    # Results are paginated. Use the `NextToken` parameter to retrieve
    # additional pages of results.
    json_operation search_opportunities, "SearchOpportunities", ::AWS::PartnerCentralSelling::SearchOpportunitiesRequest, ::AWS::PartnerCentralSelling::SearchOpportunitiesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the opportunity bulk jobs in the specified catalog, newest
    # first. You can filter the results by job identifier or status.
    #
    # Results are paginated. Use `NextToken` to retrieve additional results.
    json_operation list_opportunity_bulk_jobs, "ListOpportunityBulkJobs", ::AWS::PartnerCentralSelling::ListOpportunityBulkJobsRequest, ::AWS::PartnerCentralSelling::ListOpportunityBulkJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the status of the failed-records report for a finished
    # opportunity bulk job and, when the report is ready, a temporary URL to
    # download it.
    #
    # A report is available only after the job is `COMPLETED` or `FAILED`.
    # The URL expires after 15 minutes, and the report expires after about 7
    # days.
    json_operation get_opportunity_bulk_job_report_url, "GetOpportunityBulkJobReportUrl", ::AWS::PartnerCentralSelling::GetOpportunityBulkJobReportUrlRequest, ::AWS::PartnerCentralSelling::GetOpportunityBulkJobReportUrlResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the outcome of each record in an opportunity bulk job. You can
    # filter the results by record status.
    #
    # Results are paginated. Use `NextToken` to retrieve additional results.
    json_operation list_opportunity_bulk_job_results, "ListOpportunityBulkJobResults", ::AWS::PartnerCentralSelling::ListOpportunityBulkJobResultsRequest, ::AWS::PartnerCentralSelling::ListOpportunityBulkJobResultsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # The `StartOpportunityBulkJob` operation creates or updates many
    # opportunities in AWS Partner Central (Partner Central) from a single
    # CSV file. The column headers in the file determine whether the job
    # creates or updates opportunities.
    #
    # Returns a `JobId` for the job. Use `ListOpportunityBulkJobs` to track
    # the job, `ListOpportunityBulkJobResults` to review each record, and
    # `GetOpportunityBulkJobReportUrl` to download a report of the failed
    # records.
    json_operation start_opportunity_bulk_job, "StartOpportunityBulkJob", ::AWS::PartnerCentralSelling::StartOpportunityBulkJobRequest, ::AWS::PartnerCentralSelling::StartOpportunityBulkJobResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # This action creates an opportunity from an existing engagement
    # context. The task is asynchronous and orchestrates the process of
    # converting engagement contextual information into a structured
    # opportunity record within the partner's account.
    json_operation start_opportunity_from_engagement_task, "StartOpportunityFromEngagementTask", ::AWS::PartnerCentralSelling::StartOpportunityFromEngagementTaskRequest, ::AWS::PartnerCentralSelling::StartOpportunityFromEngagementTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Lists all in-progress, completed, or failed opportunity creation tasks
    # from engagements that were initiated by the caller's account.
    json_operation list_opportunity_from_engagement_tasks, "ListOpportunityFromEngagementTasks", ::AWS::PartnerCentralSelling::ListOpportunityFromEngagementTasksRequest, ::AWS::PartnerCentralSelling::ListOpportunityFromEngagementTasksResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a task to convert one or more engagement contexts into new
    # prospecting leads. The task runs asynchronously. To poll for status,
    # use `GetProspectingFromEngagementTask`, or use
    # `ListProspectingFromEngagementTasks` to monitor multiple tasks.
    json_operation start_prospecting_from_engagement_task, "StartProspectingFromEngagementTask", ::AWS::PartnerCentralSelling::StartProspectingFromEngagementTaskRequest, ::AWS::PartnerCentralSelling::StartProspectingFromEngagementTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves the details and current status of a prospecting task
    # previously started with `StartProspectingFromEngagementTask` to enable
    # polling for completion and access to per-engagement processing
    # results.
    json_operation get_prospecting_from_engagement_task, "GetProspectingFromEngagementTask", ::AWS::PartnerCentralSelling::GetProspectingFromEngagementTaskRequest, ::AWS::PartnerCentralSelling::GetProspectingFromEngagementTaskResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all prospecting tasks initiated by the caller's account.
    # Supports optional filters by task identifier, task name, or start time
    # range. Results can be sorted using configurable options. The response
    # is paginated. Use the `NextToken` value from each response to retrieve
    # subsequent pages.
    json_operation list_prospecting_from_engagement_tasks, "ListProspectingFromEngagementTasks", ::AWS::PartnerCentralSelling::ListProspectingFromEngagementTasksRequest, ::AWS::PartnerCentralSelling::ListProspectingFromEngagementTasksResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # This action allows you to create an immutable snapshot of a specific
    # resource, such as an opportunity, within the context of an engagement.
    # The snapshot captures a subset of the resource's data based on the
    # schema defined by the provided template.
    json_operation create_resource_snapshot, "CreateResourceSnapshot", ::AWS::PartnerCentralSelling::CreateResourceSnapshotRequest, ::AWS::PartnerCentralSelling::CreateResourceSnapshotResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Use this action to retrieve a specific snapshot record.
    json_operation get_resource_snapshot, "GetResourceSnapshot", ::AWS::PartnerCentralSelling::GetResourceSnapshotRequest, ::AWS::PartnerCentralSelling::GetResourceSnapshotResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the associations between resources and engagements where the
    # caller is a member and has at least one snapshot in the engagement.
    json_operation list_engagement_resource_associations, "ListEngagementResourceAssociations", ::AWS::PartnerCentralSelling::ListEngagementResourceAssociationsRequest, ::AWS::PartnerCentralSelling::ListEngagementResourceAssociationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a list of resource view snapshots based on specified
    # criteria. This operation supports various use cases, including:
    #
    # - Fetching all snapshots associated with an engagement.
    # - Retrieving snapshots of a specific resource type within an
    #   engagement.
    # - Obtaining snapshots for a particular resource using a specified
    #   template.
    # - Accessing the latest snapshot of a resource within an engagement.
    # - Filtering snapshots by resource owner.
    json_operation list_resource_snapshots, "ListResourceSnapshots", ::AWS::PartnerCentralSelling::ListResourceSnapshotsRequest, ::AWS::PartnerCentralSelling::ListResourceSnapshotsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Use this action to create a job to generate a snapshot of the
    # specified resource within an engagement. It initiates an asynchronous
    # process to create a resource snapshot. The job creates a new snapshot
    # only if the resource state has changed, adhering to the same access
    # control and immutability rules as direct snapshot creation.
    json_operation create_resource_snapshot_job, "CreateResourceSnapshotJob", ::AWS::PartnerCentralSelling::CreateResourceSnapshotJobRequest, ::AWS::PartnerCentralSelling::CreateResourceSnapshotJobResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Use this action to retrieves information about a specific resource
    # snapshot job.
    json_operation get_resource_snapshot_job, "GetResourceSnapshotJob", ::AWS::PartnerCentralSelling::GetResourceSnapshotJobRequest, ::AWS::PartnerCentralSelling::GetResourceSnapshotJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Use this action to deletes a previously created resource snapshot job.
    # The job must be in a stopped state before it can be deleted.
    json_operation delete_resource_snapshot_job, "DeleteResourceSnapshotJob", ::AWS::PartnerCentralSelling::DeleteResourceSnapshotJobRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists resource snapshot jobs owned by the customer. This operation
    # supports various filtering scenarios, including listing all jobs owned
    # by the caller, jobs for a specific engagement, jobs with a specific
    # status, or any combination of these filters.
    json_operation list_resource_snapshot_jobs, "ListResourceSnapshotJobs", ::AWS::PartnerCentralSelling::ListResourceSnapshotJobsRequest, ::AWS::PartnerCentralSelling::ListResourceSnapshotJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a resource snapshot job that has been previously created.
    json_operation start_resource_snapshot_job, "StartResourceSnapshotJob", ::AWS::PartnerCentralSelling::StartResourceSnapshotJobRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Stops a resource snapshot job. The job must be started prior to being
    # stopped.
    json_operation stop_resource_snapshot_job, "StopResourceSnapshotJob", ::AWS::PartnerCentralSelling::StopResourceSnapshotJobRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of Partner Solutions that the partner registered on
    # Partner Central. This API is used to generate a list of solutions that
    # an end user selects from for association with an opportunity.
    json_operation list_solutions, "ListSolutions", ::AWS::PartnerCentralSelling::ListSolutionsRequest, ::AWS::PartnerCentralSelling::ListSolutionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def search_customer_accounts_pages(input : SearchCustomerAccountsRequest) : ::Iterator(SearchCustomerAccountsResponse)
      Paginators::SearchCustomerAccounts.new(self, input)
    end

    define_kwargs_overload(:search_customer_accounts_pages, SearchCustomerAccountsRequest, ::Iterator(SearchCustomerAccountsResponse))

    def search_customer_accounts_each_item(input : SearchCustomerAccountsRequest) : ::Iterator(CustomerAccountSummary)
      search_customer_accounts_pages(input).flat_map do |page|
        page.customer_account_summaries || ::Array(CustomerAccountSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_customer_accounts_each_item, SearchCustomerAccountsRequest, ::Iterator(CustomerAccountSummary))

    def list_customer_account_bulk_jobs_pages(input : ListCustomerAccountBulkJobsRequest) : ::Iterator(ListCustomerAccountBulkJobsResponse)
      Paginators::ListCustomerAccountBulkJobs.new(self, input)
    end

    define_kwargs_overload(:list_customer_account_bulk_jobs_pages, ListCustomerAccountBulkJobsRequest, ::Iterator(ListCustomerAccountBulkJobsResponse))

    def list_customer_account_bulk_jobs_each_item(input : ListCustomerAccountBulkJobsRequest) : ::Iterator(CustomerAccountBulkJobSummary)
      list_customer_account_bulk_jobs_pages(input).flat_map do |page|
        page.items || ::Array(CustomerAccountBulkJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_customer_account_bulk_jobs_each_item, ListCustomerAccountBulkJobsRequest, ::Iterator(CustomerAccountBulkJobSummary))

    def list_customer_account_bulk_job_results_pages(input : ListCustomerAccountBulkJobResultsRequest) : ::Iterator(ListCustomerAccountBulkJobResultsResponse)
      Paginators::ListCustomerAccountBulkJobResults.new(self, input)
    end

    define_kwargs_overload(:list_customer_account_bulk_job_results_pages, ListCustomerAccountBulkJobResultsRequest, ::Iterator(ListCustomerAccountBulkJobResultsResponse))

    def list_customer_account_bulk_job_results_each_item(input : ListCustomerAccountBulkJobResultsRequest) : ::Iterator(BulkJobResult)
      list_customer_account_bulk_job_results_pages(input).flat_map do |page|
        page.results || ::Array(BulkJobResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_customer_account_bulk_job_results_each_item, ListCustomerAccountBulkJobResultsRequest, ::Iterator(BulkJobResult))

    def list_engagements_pages(input : ListEngagementsRequest) : ::Iterator(ListEngagementsResponse)
      Paginators::ListEngagements.new(self, input)
    end

    define_kwargs_overload(:list_engagements_pages, ListEngagementsRequest, ::Iterator(ListEngagementsResponse))

    def list_engagements_each_item(input : ListEngagementsRequest) : ::Iterator(EngagementSummary)
      list_engagements_pages(input).flat_map do |page|
        page.engagement_summary_list || ::Array(EngagementSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_engagements_each_item, ListEngagementsRequest, ::Iterator(EngagementSummary))

    def list_engagement_members_pages(input : ListEngagementMembersRequest) : ::Iterator(ListEngagementMembersResponse)
      Paginators::ListEngagementMembers.new(self, input)
    end

    define_kwargs_overload(:list_engagement_members_pages, ListEngagementMembersRequest, ::Iterator(ListEngagementMembersResponse))

    def list_engagement_members_each_item(input : ListEngagementMembersRequest) : ::Iterator(EngagementMember)
      list_engagement_members_pages(input).flat_map do |page|
        page.engagement_member_list || ::Array(EngagementMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_engagement_members_each_item, ListEngagementMembersRequest, ::Iterator(EngagementMember))

    def search_engagements_pages(input : SearchEngagementsRequest) : ::Iterator(SearchEngagementsResponse)
      Paginators::SearchEngagements.new(self, input)
    end

    define_kwargs_overload(:search_engagements_pages, SearchEngagementsRequest, ::Iterator(SearchEngagementsResponse))

    def search_engagements_each_item(input : SearchEngagementsRequest) : ::Iterator(EngagementSearchSummary)
      search_engagements_pages(input).flat_map do |page|
        page.engagement_search_summaries || ::Array(EngagementSearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_engagements_each_item, SearchEngagementsRequest, ::Iterator(EngagementSearchSummary))

    def list_engagement_by_accepting_invitation_tasks_pages(input : ListEngagementByAcceptingInvitationTasksRequest) : ::Iterator(ListEngagementByAcceptingInvitationTasksResponse)
      Paginators::ListEngagementByAcceptingInvitationTasks.new(self, input)
    end

    define_kwargs_overload(:list_engagement_by_accepting_invitation_tasks_pages, ListEngagementByAcceptingInvitationTasksRequest, ::Iterator(ListEngagementByAcceptingInvitationTasksResponse))

    def list_engagement_by_accepting_invitation_tasks_each_item(input : ListEngagementByAcceptingInvitationTasksRequest) : ::Iterator(ListEngagementByAcceptingInvitationTaskSummary)
      list_engagement_by_accepting_invitation_tasks_pages(input).flat_map do |page|
        page.task_summaries || ::Array(ListEngagementByAcceptingInvitationTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_engagement_by_accepting_invitation_tasks_each_item, ListEngagementByAcceptingInvitationTasksRequest, ::Iterator(ListEngagementByAcceptingInvitationTaskSummary))

    def list_engagement_from_opportunity_tasks_pages(input : ListEngagementFromOpportunityTasksRequest) : ::Iterator(ListEngagementFromOpportunityTasksResponse)
      Paginators::ListEngagementFromOpportunityTasks.new(self, input)
    end

    define_kwargs_overload(:list_engagement_from_opportunity_tasks_pages, ListEngagementFromOpportunityTasksRequest, ::Iterator(ListEngagementFromOpportunityTasksResponse))

    def list_engagement_from_opportunity_tasks_each_item(input : ListEngagementFromOpportunityTasksRequest) : ::Iterator(ListEngagementFromOpportunityTaskSummary)
      list_engagement_from_opportunity_tasks_pages(input).flat_map do |page|
        page.task_summaries || ::Array(ListEngagementFromOpportunityTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_engagement_from_opportunity_tasks_each_item, ListEngagementFromOpportunityTasksRequest, ::Iterator(ListEngagementFromOpportunityTaskSummary))

    def list_engagement_groups_pages(input : ListEngagementGroupsRequest) : ::Iterator(ListEngagementGroupsResponse)
      Paginators::ListEngagementGroups.new(self, input)
    end

    define_kwargs_overload(:list_engagement_groups_pages, ListEngagementGroupsRequest, ::Iterator(ListEngagementGroupsResponse))

    def list_engagement_groups_each_item(input : ListEngagementGroupsRequest) : ::Iterator(EngagementGroupSummary)
      list_engagement_groups_pages(input).flat_map do |page|
        page.engagement_group_summaries || ::Array(EngagementGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_engagement_groups_each_item, ListEngagementGroupsRequest, ::Iterator(EngagementGroupSummary))

    def list_engagement_invitations_pages(input : ListEngagementInvitationsRequest) : ::Iterator(ListEngagementInvitationsResponse)
      Paginators::ListEngagementInvitations.new(self, input)
    end

    define_kwargs_overload(:list_engagement_invitations_pages, ListEngagementInvitationsRequest, ::Iterator(ListEngagementInvitationsResponse))

    def list_engagement_invitations_each_item(input : ListEngagementInvitationsRequest) : ::Iterator(EngagementInvitationSummary)
      list_engagement_invitations_pages(input).flat_map do |page|
        page.engagement_invitation_summaries || ::Array(EngagementInvitationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_engagement_invitations_each_item, ListEngagementInvitationsRequest, ::Iterator(EngagementInvitationSummary))

    def list_opportunities_pages(input : ListOpportunitiesRequest) : ::Iterator(ListOpportunitiesResponse)
      Paginators::ListOpportunities.new(self, input)
    end

    define_kwargs_overload(:list_opportunities_pages, ListOpportunitiesRequest, ::Iterator(ListOpportunitiesResponse))

    def list_opportunities_each_item(input : ListOpportunitiesRequest) : ::Iterator(OpportunitySummary)
      list_opportunities_pages(input).flat_map do |page|
        page.opportunity_summaries || ::Array(OpportunitySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_opportunities_each_item, ListOpportunitiesRequest, ::Iterator(OpportunitySummary))

    def search_opportunities_pages(input : SearchOpportunitiesRequest) : ::Iterator(SearchOpportunitiesResponse)
      Paginators::SearchOpportunities.new(self, input)
    end

    define_kwargs_overload(:search_opportunities_pages, SearchOpportunitiesRequest, ::Iterator(SearchOpportunitiesResponse))

    def search_opportunities_each_item(input : SearchOpportunitiesRequest) : ::Iterator(OpportunitySearchSummary)
      search_opportunities_pages(input).flat_map do |page|
        page.opportunity_search_summaries || ::Array(OpportunitySearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_opportunities_each_item, SearchOpportunitiesRequest, ::Iterator(OpportunitySearchSummary))

    def list_opportunity_bulk_jobs_pages(input : ListOpportunityBulkJobsRequest) : ::Iterator(ListOpportunityBulkJobsResponse)
      Paginators::ListOpportunityBulkJobs.new(self, input)
    end

    define_kwargs_overload(:list_opportunity_bulk_jobs_pages, ListOpportunityBulkJobsRequest, ::Iterator(ListOpportunityBulkJobsResponse))

    def list_opportunity_bulk_jobs_each_item(input : ListOpportunityBulkJobsRequest) : ::Iterator(OpportunityBulkJobSummary)
      list_opportunity_bulk_jobs_pages(input).flat_map do |page|
        page.opportunity_bulk_job_summaries || ::Array(OpportunityBulkJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_opportunity_bulk_jobs_each_item, ListOpportunityBulkJobsRequest, ::Iterator(OpportunityBulkJobSummary))

    def list_opportunity_bulk_job_results_pages(input : ListOpportunityBulkJobResultsRequest) : ::Iterator(ListOpportunityBulkJobResultsResponse)
      Paginators::ListOpportunityBulkJobResults.new(self, input)
    end

    define_kwargs_overload(:list_opportunity_bulk_job_results_pages, ListOpportunityBulkJobResultsRequest, ::Iterator(ListOpportunityBulkJobResultsResponse))

    def list_opportunity_bulk_job_results_each_item(input : ListOpportunityBulkJobResultsRequest) : ::Iterator(BulkJobResult)
      list_opportunity_bulk_job_results_pages(input).flat_map do |page|
        page.results || ::Array(BulkJobResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_opportunity_bulk_job_results_each_item, ListOpportunityBulkJobResultsRequest, ::Iterator(BulkJobResult))

    def list_opportunity_from_engagement_tasks_pages(input : ListOpportunityFromEngagementTasksRequest) : ::Iterator(ListOpportunityFromEngagementTasksResponse)
      Paginators::ListOpportunityFromEngagementTasks.new(self, input)
    end

    define_kwargs_overload(:list_opportunity_from_engagement_tasks_pages, ListOpportunityFromEngagementTasksRequest, ::Iterator(ListOpportunityFromEngagementTasksResponse))

    def list_opportunity_from_engagement_tasks_each_item(input : ListOpportunityFromEngagementTasksRequest) : ::Iterator(ListOpportunityFromEngagementTaskSummary)
      list_opportunity_from_engagement_tasks_pages(input).flat_map do |page|
        page.task_summaries || ::Array(ListOpportunityFromEngagementTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_opportunity_from_engagement_tasks_each_item, ListOpportunityFromEngagementTasksRequest, ::Iterator(ListOpportunityFromEngagementTaskSummary))

    def list_prospecting_from_engagement_tasks_pages(input : ListProspectingFromEngagementTasksRequest) : ::Iterator(ListProspectingFromEngagementTasksResponse)
      Paginators::ListProspectingFromEngagementTasks.new(self, input)
    end

    define_kwargs_overload(:list_prospecting_from_engagement_tasks_pages, ListProspectingFromEngagementTasksRequest, ::Iterator(ListProspectingFromEngagementTasksResponse))

    def list_prospecting_from_engagement_tasks_each_item(input : ListProspectingFromEngagementTasksRequest) : ::Iterator(ProspectingTaskSummary)
      list_prospecting_from_engagement_tasks_pages(input).flat_map do |page|
        page.task_summaries || ::Array(ProspectingTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_prospecting_from_engagement_tasks_each_item, ListProspectingFromEngagementTasksRequest, ::Iterator(ProspectingTaskSummary))

    def list_engagement_resource_associations_pages(input : ListEngagementResourceAssociationsRequest) : ::Iterator(ListEngagementResourceAssociationsResponse)
      Paginators::ListEngagementResourceAssociations.new(self, input)
    end

    define_kwargs_overload(:list_engagement_resource_associations_pages, ListEngagementResourceAssociationsRequest, ::Iterator(ListEngagementResourceAssociationsResponse))

    def list_engagement_resource_associations_each_item(input : ListEngagementResourceAssociationsRequest) : ::Iterator(EngagementResourceAssociationSummary)
      list_engagement_resource_associations_pages(input).flat_map do |page|
        page.engagement_resource_association_summaries || ::Array(EngagementResourceAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_engagement_resource_associations_each_item, ListEngagementResourceAssociationsRequest, ::Iterator(EngagementResourceAssociationSummary))

    def list_resource_snapshots_pages(input : ListResourceSnapshotsRequest) : ::Iterator(ListResourceSnapshotsResponse)
      Paginators::ListResourceSnapshots.new(self, input)
    end

    define_kwargs_overload(:list_resource_snapshots_pages, ListResourceSnapshotsRequest, ::Iterator(ListResourceSnapshotsResponse))

    def list_resource_snapshots_each_item(input : ListResourceSnapshotsRequest) : ::Iterator(ResourceSnapshotSummary)
      list_resource_snapshots_pages(input).flat_map do |page|
        page.resource_snapshot_summaries || ::Array(ResourceSnapshotSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_snapshots_each_item, ListResourceSnapshotsRequest, ::Iterator(ResourceSnapshotSummary))

    def list_resource_snapshot_jobs_pages(input : ListResourceSnapshotJobsRequest) : ::Iterator(ListResourceSnapshotJobsResponse)
      Paginators::ListResourceSnapshotJobs.new(self, input)
    end

    define_kwargs_overload(:list_resource_snapshot_jobs_pages, ListResourceSnapshotJobsRequest, ::Iterator(ListResourceSnapshotJobsResponse))

    def list_resource_snapshot_jobs_each_item(input : ListResourceSnapshotJobsRequest) : ::Iterator(ResourceSnapshotJobSummary)
      list_resource_snapshot_jobs_pages(input).flat_map do |page|
        page.resource_snapshot_job_summaries || ::Array(ResourceSnapshotJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_snapshot_jobs_each_item, ListResourceSnapshotJobsRequest, ::Iterator(ResourceSnapshotJobSummary))

    def list_solutions_pages(input : ListSolutionsRequest) : ::Iterator(ListSolutionsResponse)
      Paginators::ListSolutions.new(self, input)
    end

    define_kwargs_overload(:list_solutions_pages, ListSolutionsRequest, ::Iterator(ListSolutionsResponse))

    def list_solutions_each_item(input : ListSolutionsRequest) : ::Iterator(SolutionBase)
      list_solutions_pages(input).flat_map do |page|
        page.solution_summaries || ::Array(SolutionBase?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_solutions_each_item, ListSolutionsRequest, ::Iterator(SolutionBase))
    OPERATIONS = {
      {name: :create_engagement_context, input: CreateEngagementContextRequest, output: CreateEngagementContextResponse, kind: :request},
      {name: :get_selling_system_settings, input: GetSellingSystemSettingsRequest, output: GetSellingSystemSettingsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_selling_system_settings, input: PutSellingSystemSettingsRequest, output: PutSellingSystemSettingsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_engagement_context, input: UpdateEngagementContextRequest, output: UpdateEngagementContextResponse, kind: :request},
      {name: :create_customer_account, input: CreateCustomerAccountRequest, output: CreateCustomerAccountResponse, kind: :request},
      {name: :get_customer_account, input: GetCustomerAccountRequest, output: GetCustomerAccountResponse, kind: :request},
      {name: :update_customer_account, input: UpdateCustomerAccountRequest, output: UpdateCustomerAccountResponse, kind: :request},
      {name: :delete_customer_account, input: DeleteCustomerAccountRequest, output: DeleteCustomerAccountResponse, kind: :request},
      {name: :search_customer_accounts, input: SearchCustomerAccountsRequest, output: SearchCustomerAccountsResponse, kind: :request},
      {name: :get_customer_account_statistics, input: GetCustomerAccountStatisticsRequest, output: GetCustomerAccountStatisticsResponse, kind: :request},
      {name: :start_customer_account_bulk_job, input: StartCustomerAccountBulkJobRequest, output: StartCustomerAccountBulkJobResponse, kind: :request},
      {name: :get_customer_account_bulk_job, input: GetCustomerAccountBulkJobRequest, output: GetCustomerAccountBulkJobResponse, kind: :request},
      {name: :list_customer_account_bulk_jobs, input: ListCustomerAccountBulkJobsRequest, output: ListCustomerAccountBulkJobsResponse, kind: :request},
      {name: :get_customer_account_bulk_job_report_url, input: GetCustomerAccountBulkJobReportUrlRequest, output: GetCustomerAccountBulkJobReportUrlResponse, kind: :request},
      {name: :list_customer_account_bulk_job_results, input: ListCustomerAccountBulkJobResultsRequest, output: ListCustomerAccountBulkJobResultsResponse, kind: :request},
      {name: :create_engagement, input: CreateEngagementRequest, output: CreateEngagementResponse, kind: :request},
      {name: :get_engagement, input: GetEngagementRequest, output: GetEngagementResponse, kind: :request},
      {name: :list_engagements, input: ListEngagementsRequest, output: ListEngagementsResponse, kind: :request},
      {name: :list_engagement_members, input: ListEngagementMembersRequest, output: ListEngagementMembersResponse, kind: :request},
      {name: :search_engagements, input: SearchEngagementsRequest, output: SearchEngagementsResponse, kind: :request},
      {name: :start_engagement_by_accepting_invitation_task, input: StartEngagementByAcceptingInvitationTaskRequest, output: StartEngagementByAcceptingInvitationTaskResponse, kind: :request},
      {name: :list_engagement_by_accepting_invitation_tasks, input: ListEngagementByAcceptingInvitationTasksRequest, output: ListEngagementByAcceptingInvitationTasksResponse, kind: :request},
      {name: :start_engagement_from_opportunity_task, input: StartEngagementFromOpportunityTaskRequest, output: StartEngagementFromOpportunityTaskResponse, kind: :request},
      {name: :list_engagement_from_opportunity_tasks, input: ListEngagementFromOpportunityTasksRequest, output: ListEngagementFromOpportunityTasksResponse, kind: :request},
      {name: :list_engagement_groups, input: ListEngagementGroupsRequest, output: ListEngagementGroupsResponse, kind: :request},
      {name: :create_engagement_invitation, input: CreateEngagementInvitationRequest, output: CreateEngagementInvitationResponse, kind: :request},
      {name: :get_engagement_invitation, input: GetEngagementInvitationRequest, output: GetEngagementInvitationResponse, kind: :request},
      {name: :list_engagement_invitations, input: ListEngagementInvitationsRequest, output: ListEngagementInvitationsResponse, kind: :request},
      {name: :accept_engagement_invitation, input: AcceptEngagementInvitationRequest, output: Nil, kind: :request},
      {name: :reject_engagement_invitation, input: RejectEngagementInvitationRequest, output: Nil, kind: :request},
      {name: :create_opportunity, input: CreateOpportunityRequest, output: CreateOpportunityResponse, kind: :request},
      {name: :get_opportunity, input: GetOpportunityRequest, output: GetOpportunityResponse, kind: :request},
      {name: :update_opportunity, input: UpdateOpportunityRequest, output: UpdateOpportunityResponse, kind: :request},
      {name: :list_opportunities, input: ListOpportunitiesRequest, output: ListOpportunitiesResponse, kind: :request},
      {name: :assign_opportunity, input: AssignOpportunityRequest, output: Nil, kind: :request},
      {name: :associate_opportunity, input: AssociateOpportunityRequest, output: Nil, kind: :request},
      {name: :disassociate_opportunity, input: DisassociateOpportunityRequest, output: Nil, kind: :request},
      {name: :get_aws_opportunity_summary, input: GetAwsOpportunitySummaryRequest, output: GetAwsOpportunitySummaryResponse, kind: :request},
      {name: :submit_opportunity, input: SubmitOpportunityRequest, output: Nil, kind: :request},
      {name: :search_opportunities, input: SearchOpportunitiesRequest, output: SearchOpportunitiesResponse, kind: :request},
      {name: :list_opportunity_bulk_jobs, input: ListOpportunityBulkJobsRequest, output: ListOpportunityBulkJobsResponse, kind: :request},
      {name: :get_opportunity_bulk_job_report_url, input: GetOpportunityBulkJobReportUrlRequest, output: GetOpportunityBulkJobReportUrlResponse, kind: :request},
      {name: :list_opportunity_bulk_job_results, input: ListOpportunityBulkJobResultsRequest, output: ListOpportunityBulkJobResultsResponse, kind: :request},
      {name: :start_opportunity_bulk_job, input: StartOpportunityBulkJobRequest, output: StartOpportunityBulkJobResponse, kind: :request},
      {name: :start_opportunity_from_engagement_task, input: StartOpportunityFromEngagementTaskRequest, output: StartOpportunityFromEngagementTaskResponse, kind: :request},
      {name: :list_opportunity_from_engagement_tasks, input: ListOpportunityFromEngagementTasksRequest, output: ListOpportunityFromEngagementTasksResponse, kind: :request},
      {name: :start_prospecting_from_engagement_task, input: StartProspectingFromEngagementTaskRequest, output: StartProspectingFromEngagementTaskResponse, kind: :request},
      {name: :get_prospecting_from_engagement_task, input: GetProspectingFromEngagementTaskRequest, output: GetProspectingFromEngagementTaskResponse, kind: :request},
      {name: :list_prospecting_from_engagement_tasks, input: ListProspectingFromEngagementTasksRequest, output: ListProspectingFromEngagementTasksResponse, kind: :request},
      {name: :create_resource_snapshot, input: CreateResourceSnapshotRequest, output: CreateResourceSnapshotResponse, kind: :request},
      {name: :get_resource_snapshot, input: GetResourceSnapshotRequest, output: GetResourceSnapshotResponse, kind: :request},
      {name: :list_engagement_resource_associations, input: ListEngagementResourceAssociationsRequest, output: ListEngagementResourceAssociationsResponse, kind: :request},
      {name: :list_resource_snapshots, input: ListResourceSnapshotsRequest, output: ListResourceSnapshotsResponse, kind: :request},
      {name: :create_resource_snapshot_job, input: CreateResourceSnapshotJobRequest, output: CreateResourceSnapshotJobResponse, kind: :request},
      {name: :get_resource_snapshot_job, input: GetResourceSnapshotJobRequest, output: GetResourceSnapshotJobResponse, kind: :request},
      {name: :delete_resource_snapshot_job, input: DeleteResourceSnapshotJobRequest, output: Nil, kind: :request},
      {name: :list_resource_snapshot_jobs, input: ListResourceSnapshotJobsRequest, output: ListResourceSnapshotJobsResponse, kind: :request},
      {name: :start_resource_snapshot_job, input: StartResourceSnapshotJobRequest, output: Nil, kind: :request},
      {name: :stop_resource_snapshot_job, input: StopResourceSnapshotJobRequest, output: Nil, kind: :request},
      {name: :list_solutions, input: ListSolutionsRequest, output: ListSolutionsResponse, kind: :request},
    }
  end
end
