require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Macie2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("macie2", config, sdk_id: "Macie2")
    end

    # Accepts an Amazon Macie membership invitation that was received from a
    # specific account.
    rest_operation accept_invitation, "AcceptInvitation", ::AWS::Macie2::AcceptInvitationRequest, ::AWS::Macie2::AcceptInvitationResponse, "POST", "/invitations/accept",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves information about one or more custom data identifiers.
    rest_operation batch_get_custom_data_identifiers, "BatchGetCustomDataIdentifiers", ::AWS::Macie2::BatchGetCustomDataIdentifiersRequest, ::AWS::Macie2::BatchGetCustomDataIdentifiersResponse, "POST", "/custom-data-identifiers/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Changes the status of automated sensitive data discovery for one or
    # more accounts.
    rest_operation batch_update_automated_discovery_accounts, "BatchUpdateAutomatedDiscoveryAccounts", ::AWS::Macie2::BatchUpdateAutomatedDiscoveryAccountsRequest, ::AWS::Macie2::BatchUpdateAutomatedDiscoveryAccountsResponse, "PATCH", "/automated-discovery/accounts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates and defines the settings for an allow list.
    rest_operation create_allow_list, "CreateAllowList", ::AWS::Macie2::CreateAllowListRequest, ::AWS::Macie2::CreateAllowListResponse, "POST", "/allow-lists",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates and defines the settings for a classification job.
    rest_operation create_classification_job, "CreateClassificationJob", ::AWS::Macie2::CreateClassificationJobRequest, ::AWS::Macie2::CreateClassificationJobResponse, "POST", "/jobs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates and defines the criteria and other settings for a custom data
    # identifier.
    rest_operation create_custom_data_identifier, "CreateCustomDataIdentifier", ::AWS::Macie2::CreateCustomDataIdentifierRequest, ::AWS::Macie2::CreateCustomDataIdentifierResponse, "POST", "/custom-data-identifiers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates and defines the criteria and other settings for a findings
    # filter.
    rest_operation create_findings_filter, "CreateFindingsFilter", ::AWS::Macie2::CreateFindingsFilterRequest, ::AWS::Macie2::CreateFindingsFilterResponse, "POST", "/findingsfilters",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Sends an Amazon Macie membership invitation to one or more accounts.
    rest_operation create_invitations, "CreateInvitations", ::AWS::Macie2::CreateInvitationsRequest, ::AWS::Macie2::CreateInvitationsResponse, "POST", "/invitations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Associates an account with an Amazon Macie administrator account.
    rest_operation create_member, "CreateMember", ::AWS::Macie2::CreateMemberRequest, ::AWS::Macie2::CreateMemberResponse, "POST", "/members",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates sample findings.
    rest_operation create_sample_findings, "CreateSampleFindings", ::AWS::Macie2::CreateSampleFindingsRequest, ::AWS::Macie2::CreateSampleFindingsResponse, "POST", "/findings/sample",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Declines Amazon Macie membership invitations that were received from
    # specific accounts.
    rest_operation decline_invitations, "DeclineInvitations", ::AWS::Macie2::DeclineInvitationsRequest, ::AWS::Macie2::DeclineInvitationsResponse, "POST", "/invitations/decline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes an allow list.
    rest_operation delete_allow_list, "DeleteAllowList", ::AWS::Macie2::DeleteAllowListRequest, ::AWS::Macie2::DeleteAllowListResponse, "DELETE", "/allow-lists/{id}", path_shape: "DeleteAllowListRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Soft deletes a custom data identifier.
    rest_operation delete_custom_data_identifier, "DeleteCustomDataIdentifier", ::AWS::Macie2::DeleteCustomDataIdentifierRequest, ::AWS::Macie2::DeleteCustomDataIdentifierResponse, "DELETE", "/custom-data-identifiers/{id}", path_shape: "DeleteCustomDataIdentifierRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes a findings filter.
    rest_operation delete_findings_filter, "DeleteFindingsFilter", ::AWS::Macie2::DeleteFindingsFilterRequest, ::AWS::Macie2::DeleteFindingsFilterResponse, "DELETE", "/findingsfilters/{id}", path_shape: "DeleteFindingsFilterRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes Amazon Macie membership invitations that were received from
    # specific accounts.
    rest_operation delete_invitations, "DeleteInvitations", ::AWS::Macie2::DeleteInvitationsRequest, ::AWS::Macie2::DeleteInvitationsResponse, "POST", "/invitations/delete",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes the association between an Amazon Macie administrator account
    # and an account.
    rest_operation delete_member, "DeleteMember", ::AWS::Macie2::DeleteMemberRequest, ::AWS::Macie2::DeleteMemberResponse, "DELETE", "/members/{id}", path_shape: "DeleteMemberRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves (queries) statistical data and other information about one
    # or more S3 buckets that Amazon Macie monitors and analyzes for an
    # account.
    rest_operation describe_buckets, "DescribeBuckets", ::AWS::Macie2::DescribeBucketsRequest, ::AWS::Macie2::DescribeBucketsResponse, "POST", "/datasources/s3",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the status and settings for a classification job.
    rest_operation describe_classification_job, "DescribeClassificationJob", ::AWS::Macie2::DescribeClassificationJobRequest, ::AWS::Macie2::DescribeClassificationJobResponse, "GET", "/jobs/{jobId}", path_shape: "DescribeClassificationJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the Amazon Macie configuration settings for an organization
    # in Organizations.
    rest_operation describe_organization_configuration, "DescribeOrganizationConfiguration", ::AWS::Macie2::DescribeOrganizationConfigurationRequest, ::AWS::Macie2::DescribeOrganizationConfigurationResponse, "GET", "/admin/configuration",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Disables Amazon Macie and deletes all settings and resources for a
    # Macie account.
    rest_operation disable_macie, "DisableMacie", ::AWS::Macie2::DisableMacieRequest, ::AWS::Macie2::DisableMacieResponse, "DELETE", "/macie",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Disables an account as the delegated Amazon Macie administrator
    # account for an organization in Organizations.
    rest_operation disable_organization_admin_account, "DisableOrganizationAdminAccount", ::AWS::Macie2::DisableOrganizationAdminAccountRequest, ::AWS::Macie2::DisableOrganizationAdminAccountResponse, "DELETE", "/admin",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Disassociates a member account from its Amazon Macie administrator
    # account.
    rest_operation disassociate_from_administrator_account, "DisassociateFromAdministratorAccount", ::AWS::Macie2::DisassociateFromAdministratorAccountRequest, ::AWS::Macie2::DisassociateFromAdministratorAccountResponse, "POST", "/administrator/disassociate",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # (Deprecated) Disassociates a member account from its Amazon Macie
    # administrator account. This operation has been replaced by the
    # DisassociateFromAdministratorAccount operation.
    rest_operation disassociate_from_master_account, "DisassociateFromMasterAccount", ::AWS::Macie2::DisassociateFromMasterAccountRequest, ::AWS::Macie2::DisassociateFromMasterAccountResponse, "POST", "/master/disassociate",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Disassociates an Amazon Macie administrator account from a member
    # account.
    rest_operation disassociate_member, "DisassociateMember", ::AWS::Macie2::DisassociateMemberRequest, ::AWS::Macie2::DisassociateMemberResponse, "POST", "/members/disassociate/{id}", path_shape: "DisassociateMemberRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Enables Amazon Macie and specifies the configuration settings for a
    # Macie account.
    rest_operation enable_macie, "EnableMacie", ::AWS::Macie2::EnableMacieRequest, ::AWS::Macie2::EnableMacieResponse, "POST", "/macie",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Designates an account as the delegated Amazon Macie administrator
    # account for an organization in Organizations.
    rest_operation enable_organization_admin_account, "EnableOrganizationAdminAccount", ::AWS::Macie2::EnableOrganizationAdminAccountRequest, ::AWS::Macie2::EnableOrganizationAdminAccountResponse, "POST", "/admin",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves information about the Amazon Macie administrator account for
    # an account.
    rest_operation get_administrator_account, "GetAdministratorAccount", ::AWS::Macie2::GetAdministratorAccountRequest, ::AWS::Macie2::GetAdministratorAccountResponse, "GET", "/administrator",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the settings and status of an allow list.
    rest_operation get_allow_list, "GetAllowList", ::AWS::Macie2::GetAllowListRequest, ::AWS::Macie2::GetAllowListResponse, "GET", "/allow-lists/{id}", path_shape: "GetAllowListRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the configuration settings and status of automated sensitive
    # data discovery for an organization or standalone account.
    rest_operation get_automated_discovery_configuration, "GetAutomatedDiscoveryConfiguration", ::AWS::Macie2::GetAutomatedDiscoveryConfigurationRequest, ::AWS::Macie2::GetAutomatedDiscoveryConfigurationResponse, "GET", "/automated-discovery/configuration",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves (queries) aggregated statistical data about all the S3
    # buckets that Amazon Macie monitors and analyzes for an account.
    rest_operation get_bucket_statistics, "GetBucketStatistics", ::AWS::Macie2::GetBucketStatisticsRequest, ::AWS::Macie2::GetBucketStatisticsResponse, "POST", "/datasources/s3/statistics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the configuration settings for storing data classification
    # results.
    rest_operation get_classification_export_configuration, "GetClassificationExportConfiguration", ::AWS::Macie2::GetClassificationExportConfigurationRequest, ::AWS::Macie2::GetClassificationExportConfigurationResponse, "GET", "/classification-export-configuration",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the classification scope settings for an account.
    rest_operation get_classification_scope, "GetClassificationScope", ::AWS::Macie2::GetClassificationScopeRequest, ::AWS::Macie2::GetClassificationScopeResponse, "GET", "/classification-scopes/{id}", path_shape: "GetClassificationScopeRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the criteria and other settings for a custom data
    # identifier.
    rest_operation get_custom_data_identifier, "GetCustomDataIdentifier", ::AWS::Macie2::GetCustomDataIdentifierRequest, ::AWS::Macie2::GetCustomDataIdentifierResponse, "GET", "/custom-data-identifiers/{id}", path_shape: "GetCustomDataIdentifierRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the details of one or more findings.
    rest_operation get_findings, "GetFindings", ::AWS::Macie2::GetFindingsRequest, ::AWS::Macie2::GetFindingsResponse, "POST", "/findings/describe",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the criteria and other settings for a findings filter.
    rest_operation get_findings_filter, "GetFindingsFilter", ::AWS::Macie2::GetFindingsFilterRequest, ::AWS::Macie2::GetFindingsFilterResponse, "GET", "/findingsfilters/{id}", path_shape: "GetFindingsFilterRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the configuration settings for publishing findings to
    # Security Hub.
    rest_operation get_findings_publication_configuration, "GetFindingsPublicationConfiguration", ::AWS::Macie2::GetFindingsPublicationConfigurationRequest, ::AWS::Macie2::GetFindingsPublicationConfigurationResponse, "GET", "/findings-publication-configuration",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves (queries) aggregated statistical data about findings.
    rest_operation get_finding_statistics, "GetFindingStatistics", ::AWS::Macie2::GetFindingStatisticsRequest, ::AWS::Macie2::GetFindingStatisticsResponse, "POST", "/findings/statistics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the count of Amazon Macie membership invitations that were
    # received by an account.
    rest_operation get_invitations_count, "GetInvitationsCount", ::AWS::Macie2::GetInvitationsCountRequest, ::AWS::Macie2::GetInvitationsCountResponse, "GET", "/invitations/count",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the status and configuration settings for an Amazon Macie
    # account.
    rest_operation get_macie_session, "GetMacieSession", ::AWS::Macie2::GetMacieSessionRequest, ::AWS::Macie2::GetMacieSessionResponse, "GET", "/macie",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # (Deprecated) Retrieves information about the Amazon Macie
    # administrator account for an account. This operation has been replaced
    # by the GetAdministratorAccount operation.
    rest_operation get_master_account, "GetMasterAccount", ::AWS::Macie2::GetMasterAccountRequest, ::AWS::Macie2::GetMasterAccountResponse, "GET", "/master",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves information about an account that's associated with an
    # Amazon Macie administrator account.
    rest_operation get_member, "GetMember", ::AWS::Macie2::GetMemberRequest, ::AWS::Macie2::GetMemberResponse, "GET", "/members/{id}", path_shape: "GetMemberRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves (queries) sensitive data discovery statistics and the
    # sensitivity score for an S3 bucket.
    rest_operation get_resource_profile, "GetResourceProfile", ::AWS::Macie2::GetResourceProfileRequest, ::AWS::Macie2::GetResourceProfileResponse, "GET", "/resource-profiles",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the status and configuration settings for retrieving
    # occurrences of sensitive data reported by findings.
    rest_operation get_reveal_configuration, "GetRevealConfiguration", ::AWS::Macie2::GetRevealConfigurationRequest, ::AWS::Macie2::GetRevealConfigurationResponse, "GET", "/reveal-configuration",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves occurrences of sensitive data reported by a finding.
    rest_operation get_sensitive_data_occurrences, "GetSensitiveDataOccurrences", ::AWS::Macie2::GetSensitiveDataOccurrencesRequest, ::AWS::Macie2::GetSensitiveDataOccurrencesResponse, "GET", "/findings/{findingId}/reveal", path_shape: "GetSensitiveDataOccurrencesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, UnprocessableEntityException]

    # Checks whether occurrences of sensitive data can be retrieved for a
    # finding.
    rest_operation get_sensitive_data_occurrences_availability, "GetSensitiveDataOccurrencesAvailability", ::AWS::Macie2::GetSensitiveDataOccurrencesAvailabilityRequest, ::AWS::Macie2::GetSensitiveDataOccurrencesAvailabilityResponse, "GET", "/findings/{findingId}/reveal/availability", path_shape: "GetSensitiveDataOccurrencesAvailabilityRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Retrieves the settings for the sensitivity inspection template for an
    # account.
    rest_operation get_sensitivity_inspection_template, "GetSensitivityInspectionTemplate", ::AWS::Macie2::GetSensitivityInspectionTemplateRequest, ::AWS::Macie2::GetSensitivityInspectionTemplateResponse, "GET", "/templates/sensitivity-inspections/{id}", path_shape: "GetSensitivityInspectionTemplateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves (queries) quotas and aggregated usage data for one or more
    # accounts.
    rest_operation get_usage_statistics, "GetUsageStatistics", ::AWS::Macie2::GetUsageStatisticsRequest, ::AWS::Macie2::GetUsageStatisticsResponse, "POST", "/usage/statistics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves (queries) aggregated usage data for an account.
    rest_operation get_usage_totals, "GetUsageTotals", ::AWS::Macie2::GetUsageTotalsRequest, ::AWS::Macie2::GetUsageTotalsResponse, "GET", "/usage",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a subset of information about all the allow lists for an
    # account.
    rest_operation list_allow_lists, "ListAllowLists", ::AWS::Macie2::ListAllowListsRequest, ::AWS::Macie2::ListAllowListsResponse, "GET", "/allow-lists",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the status of automated sensitive data discovery for one or
    # more accounts.
    rest_operation list_automated_discovery_accounts, "ListAutomatedDiscoveryAccounts", ::AWS::Macie2::ListAutomatedDiscoveryAccountsRequest, ::AWS::Macie2::ListAutomatedDiscoveryAccountsResponse, "GET", "/automated-discovery/accounts",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a subset of information about one or more classification
    # jobs.
    rest_operation list_classification_jobs, "ListClassificationJobs", ::AWS::Macie2::ListClassificationJobsRequest, ::AWS::Macie2::ListClassificationJobsResponse, "POST", "/jobs/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a subset of information about the classification scope for
    # an account.
    rest_operation list_classification_scopes, "ListClassificationScopes", ::AWS::Macie2::ListClassificationScopesRequest, ::AWS::Macie2::ListClassificationScopesResponse, "GET", "/classification-scopes",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a subset of information about the custom data identifiers
    # for an account.
    rest_operation list_custom_data_identifiers, "ListCustomDataIdentifiers", ::AWS::Macie2::ListCustomDataIdentifiersRequest, ::AWS::Macie2::ListCustomDataIdentifiersResponse, "POST", "/custom-data-identifiers/list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a subset of information about one or more findings.
    rest_operation list_findings, "ListFindings", ::AWS::Macie2::ListFindingsRequest, ::AWS::Macie2::ListFindingsResponse, "POST", "/findings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a subset of information about all the findings filters for
    # an account.
    rest_operation list_findings_filters, "ListFindingsFilters", ::AWS::Macie2::ListFindingsFiltersRequest, ::AWS::Macie2::ListFindingsFiltersResponse, "GET", "/findingsfilters",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves information about Amazon Macie membership invitations that
    # were received by an account.
    rest_operation list_invitations, "ListInvitations", ::AWS::Macie2::ListInvitationsRequest, ::AWS::Macie2::ListInvitationsResponse, "GET", "/invitations",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves information about all the managed data identifiers that
    # Amazon Macie currently provides.
    rest_operation list_managed_data_identifiers, "ListManagedDataIdentifiers", ::AWS::Macie2::ListManagedDataIdentifiersRequest, ::AWS::Macie2::ListManagedDataIdentifiersResponse, "POST", "/managed-data-identifiers/list",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about the accounts that are associated with an
    # Amazon Macie administrator account.
    rest_operation list_members, "ListMembers", ::AWS::Macie2::ListMembersRequest, ::AWS::Macie2::ListMembersResponse, "GET", "/members",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves information about the delegated Amazon Macie administrator
    # account for an organization in Organizations.
    rest_operation list_organization_admin_accounts, "ListOrganizationAdminAccounts", ::AWS::Macie2::ListOrganizationAdminAccountsRequest, ::AWS::Macie2::ListOrganizationAdminAccountsResponse, "GET", "/admin",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves information about objects that Amazon Macie selected from an
    # S3 bucket for automated sensitive data discovery.
    rest_operation list_resource_profile_artifacts, "ListResourceProfileArtifacts", ::AWS::Macie2::ListResourceProfileArtifactsRequest, ::AWS::Macie2::ListResourceProfileArtifactsResponse, "GET", "/resource-profiles/artifacts",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about the types and amount of sensitive data
    # that Amazon Macie found in an S3 bucket.
    rest_operation list_resource_profile_detections, "ListResourceProfileDetections", ::AWS::Macie2::ListResourceProfileDetectionsRequest, ::AWS::Macie2::ListResourceProfileDetectionsResponse, "GET", "/resource-profiles/detections",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves a subset of information about the sensitivity inspection
    # template for an account.
    rest_operation list_sensitivity_inspection_templates, "ListSensitivityInspectionTemplates", ::AWS::Macie2::ListSensitivityInspectionTemplatesRequest, ::AWS::Macie2::ListSensitivityInspectionTemplatesResponse, "GET", "/templates/sensitivity-inspections",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves the tags (keys and values) that are associated with an
    # Amazon Macie resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Macie2::ListTagsForResourceRequest, ::AWS::Macie2::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest"

    # Adds or updates the configuration settings for storing data
    # classification results.
    rest_operation put_classification_export_configuration, "PutClassificationExportConfiguration", ::AWS::Macie2::PutClassificationExportConfigurationRequest, ::AWS::Macie2::PutClassificationExportConfigurationResponse, "PUT", "/classification-export-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the configuration settings for publishing findings to Security
    # Hub.
    rest_operation put_findings_publication_configuration, "PutFindingsPublicationConfiguration", ::AWS::Macie2::PutFindingsPublicationConfigurationRequest, ::AWS::Macie2::PutFindingsPublicationConfigurationResponse, "PUT", "/findings-publication-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves (queries) statistical data and other information about
    # Amazon Web Services resources that Amazon Macie monitors and analyzes
    # for an account.
    rest_operation search_resources, "SearchResources", ::AWS::Macie2::SearchResourcesRequest, ::AWS::Macie2::SearchResourcesResponse, "POST", "/datasources/search-resources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Adds or updates one or more tags (keys and values) that are associated
    # with an Amazon Macie resource.
    rest_operation tag_resource, "TagResource", ::AWS::Macie2::TagResourceRequest, ::AWS::Macie2::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json"

    # Tests criteria for a custom data identifier.
    rest_operation test_custom_data_identifier, "TestCustomDataIdentifier", ::AWS::Macie2::TestCustomDataIdentifierRequest, ::AWS::Macie2::TestCustomDataIdentifierResponse, "POST", "/custom-data-identifiers/test",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes one or more tags (keys and values) from an Amazon Macie
    # resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Macie2::UntagResourceRequest, ::AWS::Macie2::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest"

    # Updates the settings for an allow list.
    rest_operation update_allow_list, "UpdateAllowList", ::AWS::Macie2::UpdateAllowListRequest, ::AWS::Macie2::UpdateAllowListResponse, "PUT", "/allow-lists/{id}", path_shape: "UpdateAllowListRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Changes the configuration settings and status of automated sensitive
    # data discovery for an organization or standalone account.
    rest_operation update_automated_discovery_configuration, "UpdateAutomatedDiscoveryConfiguration", ::AWS::Macie2::UpdateAutomatedDiscoveryConfigurationRequest, ::AWS::Macie2::UpdateAutomatedDiscoveryConfigurationResponse, "PUT", "/automated-discovery/configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Changes the status of a classification job.
    rest_operation update_classification_job, "UpdateClassificationJob", ::AWS::Macie2::UpdateClassificationJobRequest, ::AWS::Macie2::UpdateClassificationJobResponse, "PATCH", "/jobs/{jobId}", path_shape: "UpdateClassificationJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the classification scope settings for an account.
    rest_operation update_classification_scope, "UpdateClassificationScope", ::AWS::Macie2::UpdateClassificationScopeRequest, ::AWS::Macie2::UpdateClassificationScopeResponse, "PATCH", "/classification-scopes/{id}", path_shape: "UpdateClassificationScopeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the criteria and other settings for a findings filter.
    rest_operation update_findings_filter, "UpdateFindingsFilter", ::AWS::Macie2::UpdateFindingsFilterRequest, ::AWS::Macie2::UpdateFindingsFilterResponse, "PATCH", "/findingsfilters/{id}", path_shape: "UpdateFindingsFilterRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Suspends or re-enables Amazon Macie, or updates the configuration
    # settings for a Macie account.
    rest_operation update_macie_session, "UpdateMacieSession", ::AWS::Macie2::UpdateMacieSessionRequest, ::AWS::Macie2::UpdateMacieSessionResponse, "PATCH", "/macie",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Enables an Amazon Macie administrator to suspend or re-enable Macie
    # for a member account.
    rest_operation update_member_session, "UpdateMemberSession", ::AWS::Macie2::UpdateMemberSessionRequest, ::AWS::Macie2::UpdateMemberSessionResponse, "PATCH", "/macie/members/{id}", path_shape: "UpdateMemberSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the Amazon Macie configuration settings for an organization in
    # Organizations.
    rest_operation update_organization_configuration, "UpdateOrganizationConfiguration", ::AWS::Macie2::UpdateOrganizationConfigurationRequest, ::AWS::Macie2::UpdateOrganizationConfigurationResponse, "PATCH", "/admin/configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the sensitivity score for an S3 bucket.
    rest_operation update_resource_profile, "UpdateResourceProfile", ::AWS::Macie2::UpdateResourceProfileRequest, ::AWS::Macie2::UpdateResourceProfileResponse, "PATCH", "/resource-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the sensitivity scoring settings for an S3 bucket.
    rest_operation update_resource_profile_detections, "UpdateResourceProfileDetections", ::AWS::Macie2::UpdateResourceProfileDetectionsRequest, ::AWS::Macie2::UpdateResourceProfileDetectionsResponse, "PATCH", "/resource-profiles/detections",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the status and configuration settings for retrieving
    # occurrences of sensitive data reported by findings.
    rest_operation update_reveal_configuration, "UpdateRevealConfiguration", ::AWS::Macie2::UpdateRevealConfigurationRequest, ::AWS::Macie2::UpdateRevealConfigurationResponse, "PUT", "/reveal-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates the settings for the sensitivity inspection template for an
    # account.
    rest_operation update_sensitivity_inspection_template, "UpdateSensitivityInspectionTemplate", ::AWS::Macie2::UpdateSensitivityInspectionTemplateRequest, ::AWS::Macie2::UpdateSensitivityInspectionTemplateResponse, "PUT", "/templates/sensitivity-inspections/{id}", path_shape: "UpdateSensitivityInspectionTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def describe_buckets_pages(input : DescribeBucketsRequest) : ::Iterator(DescribeBucketsResponse)
      Paginators::DescribeBuckets.new(self, input)
    end

    define_kwargs_overload(:describe_buckets_pages, DescribeBucketsRequest, ::Iterator(DescribeBucketsResponse))

    def describe_buckets_each_item(input : DescribeBucketsRequest) : ::Iterator(BucketMetadata)
      describe_buckets_pages(input).flat_map do |page|
        page.buckets || ::Array(BucketMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_buckets_each_item, DescribeBucketsRequest, ::Iterator(BucketMetadata))

    def get_usage_statistics_pages(input : GetUsageStatisticsRequest) : ::Iterator(GetUsageStatisticsResponse)
      Paginators::GetUsageStatistics.new(self, input)
    end

    define_kwargs_overload(:get_usage_statistics_pages, GetUsageStatisticsRequest, ::Iterator(GetUsageStatisticsResponse))

    def get_usage_statistics_each_item(input : GetUsageStatisticsRequest) : ::Iterator(UsageRecord)
      get_usage_statistics_pages(input).flat_map do |page|
        page.records || ::Array(UsageRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_usage_statistics_each_item, GetUsageStatisticsRequest, ::Iterator(UsageRecord))

    def list_allow_lists_pages(input : ListAllowListsRequest) : ::Iterator(ListAllowListsResponse)
      Paginators::ListAllowLists.new(self, input)
    end

    define_kwargs_overload(:list_allow_lists_pages, ListAllowListsRequest, ::Iterator(ListAllowListsResponse))

    def list_allow_lists_each_item(input : ListAllowListsRequest) : ::Iterator(AllowListSummary)
      list_allow_lists_pages(input).flat_map do |page|
        page.allow_lists || ::Array(AllowListSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_allow_lists_each_item, ListAllowListsRequest, ::Iterator(AllowListSummary))

    def list_automated_discovery_accounts_pages(input : ListAutomatedDiscoveryAccountsRequest) : ::Iterator(ListAutomatedDiscoveryAccountsResponse)
      Paginators::ListAutomatedDiscoveryAccounts.new(self, input)
    end

    define_kwargs_overload(:list_automated_discovery_accounts_pages, ListAutomatedDiscoveryAccountsRequest, ::Iterator(ListAutomatedDiscoveryAccountsResponse))

    def list_automated_discovery_accounts_each_item(input : ListAutomatedDiscoveryAccountsRequest) : ::Iterator(AutomatedDiscoveryAccount)
      list_automated_discovery_accounts_pages(input).flat_map do |page|
        page.items || ::Array(AutomatedDiscoveryAccount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_automated_discovery_accounts_each_item, ListAutomatedDiscoveryAccountsRequest, ::Iterator(AutomatedDiscoveryAccount))

    def list_classification_jobs_pages(input : ListClassificationJobsRequest) : ::Iterator(ListClassificationJobsResponse)
      Paginators::ListClassificationJobs.new(self, input)
    end

    define_kwargs_overload(:list_classification_jobs_pages, ListClassificationJobsRequest, ::Iterator(ListClassificationJobsResponse))

    def list_classification_jobs_each_item(input : ListClassificationJobsRequest) : ::Iterator(JobSummary)
      list_classification_jobs_pages(input).flat_map do |page|
        page.items || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_classification_jobs_each_item, ListClassificationJobsRequest, ::Iterator(JobSummary))

    def list_classification_scopes_pages(input : ListClassificationScopesRequest) : ::Iterator(ListClassificationScopesResponse)
      Paginators::ListClassificationScopes.new(self, input)
    end

    define_kwargs_overload(:list_classification_scopes_pages, ListClassificationScopesRequest, ::Iterator(ListClassificationScopesResponse))

    def list_classification_scopes_each_item(input : ListClassificationScopesRequest) : ::Iterator(ClassificationScopeSummary)
      list_classification_scopes_pages(input).flat_map do |page|
        page.classification_scopes || ::Array(ClassificationScopeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_classification_scopes_each_item, ListClassificationScopesRequest, ::Iterator(ClassificationScopeSummary))

    def list_custom_data_identifiers_pages(input : ListCustomDataIdentifiersRequest) : ::Iterator(ListCustomDataIdentifiersResponse)
      Paginators::ListCustomDataIdentifiers.new(self, input)
    end

    define_kwargs_overload(:list_custom_data_identifiers_pages, ListCustomDataIdentifiersRequest, ::Iterator(ListCustomDataIdentifiersResponse))

    def list_custom_data_identifiers_each_item(input : ListCustomDataIdentifiersRequest) : ::Iterator(CustomDataIdentifierSummary)
      list_custom_data_identifiers_pages(input).flat_map do |page|
        page.items || ::Array(CustomDataIdentifierSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_data_identifiers_each_item, ListCustomDataIdentifiersRequest, ::Iterator(CustomDataIdentifierSummary))

    def list_findings_pages(input : ListFindingsRequest) : ::Iterator(ListFindingsResponse)
      Paginators::ListFindings.new(self, input)
    end

    define_kwargs_overload(:list_findings_pages, ListFindingsRequest, ::Iterator(ListFindingsResponse))

    def list_findings_each_item(input : ListFindingsRequest) : ::Iterator(::String)
      list_findings_pages(input).flat_map do |page|
        page.finding_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_findings_each_item, ListFindingsRequest, ::Iterator(::String))

    def list_findings_filters_pages(input : ListFindingsFiltersRequest) : ::Iterator(ListFindingsFiltersResponse)
      Paginators::ListFindingsFilters.new(self, input)
    end

    define_kwargs_overload(:list_findings_filters_pages, ListFindingsFiltersRequest, ::Iterator(ListFindingsFiltersResponse))

    def list_findings_filters_each_item(input : ListFindingsFiltersRequest) : ::Iterator(FindingsFilterListItem)
      list_findings_filters_pages(input).flat_map do |page|
        page.findings_filter_list_items || ::Array(FindingsFilterListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_findings_filters_each_item, ListFindingsFiltersRequest, ::Iterator(FindingsFilterListItem))

    def list_invitations_pages(input : ListInvitationsRequest) : ::Iterator(ListInvitationsResponse)
      Paginators::ListInvitations.new(self, input)
    end

    define_kwargs_overload(:list_invitations_pages, ListInvitationsRequest, ::Iterator(ListInvitationsResponse))

    def list_invitations_each_item(input : ListInvitationsRequest) : ::Iterator(Invitation)
      list_invitations_pages(input).flat_map do |page|
        page.invitations || ::Array(Invitation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_invitations_each_item, ListInvitationsRequest, ::Iterator(Invitation))

    def list_managed_data_identifiers_pages(input : ListManagedDataIdentifiersRequest) : ::Iterator(ListManagedDataIdentifiersResponse)
      Paginators::ListManagedDataIdentifiers.new(self, input)
    end

    define_kwargs_overload(:list_managed_data_identifiers_pages, ListManagedDataIdentifiersRequest, ::Iterator(ListManagedDataIdentifiersResponse))

    def list_managed_data_identifiers_each_item(input : ListManagedDataIdentifiersRequest) : ::Iterator(ManagedDataIdentifierSummary)
      list_managed_data_identifiers_pages(input).flat_map do |page|
        page.items || ::Array(ManagedDataIdentifierSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_data_identifiers_each_item, ListManagedDataIdentifiersRequest, ::Iterator(ManagedDataIdentifierSummary))

    def list_members_pages(input : ListMembersRequest) : ::Iterator(ListMembersResponse)
      Paginators::ListMembers.new(self, input)
    end

    define_kwargs_overload(:list_members_pages, ListMembersRequest, ::Iterator(ListMembersResponse))

    def list_members_each_item(input : ListMembersRequest) : ::Iterator(Member)
      list_members_pages(input).flat_map do |page|
        page.members || ::Array(Member?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_members_each_item, ListMembersRequest, ::Iterator(Member))

    def list_organization_admin_accounts_pages(input : ListOrganizationAdminAccountsRequest) : ::Iterator(ListOrganizationAdminAccountsResponse)
      Paginators::ListOrganizationAdminAccounts.new(self, input)
    end

    define_kwargs_overload(:list_organization_admin_accounts_pages, ListOrganizationAdminAccountsRequest, ::Iterator(ListOrganizationAdminAccountsResponse))

    def list_organization_admin_accounts_each_item(input : ListOrganizationAdminAccountsRequest) : ::Iterator(AdminAccount)
      list_organization_admin_accounts_pages(input).flat_map do |page|
        page.admin_accounts || ::Array(AdminAccount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organization_admin_accounts_each_item, ListOrganizationAdminAccountsRequest, ::Iterator(AdminAccount))

    def list_resource_profile_artifacts_pages(input : ListResourceProfileArtifactsRequest) : ::Iterator(ListResourceProfileArtifactsResponse)
      Paginators::ListResourceProfileArtifacts.new(self, input)
    end

    define_kwargs_overload(:list_resource_profile_artifacts_pages, ListResourceProfileArtifactsRequest, ::Iterator(ListResourceProfileArtifactsResponse))

    def list_resource_profile_artifacts_each_item(input : ListResourceProfileArtifactsRequest) : ::Iterator(ResourceProfileArtifact)
      list_resource_profile_artifacts_pages(input).flat_map do |page|
        page.artifacts || ::Array(ResourceProfileArtifact?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_profile_artifacts_each_item, ListResourceProfileArtifactsRequest, ::Iterator(ResourceProfileArtifact))

    def list_resource_profile_detections_pages(input : ListResourceProfileDetectionsRequest) : ::Iterator(ListResourceProfileDetectionsResponse)
      Paginators::ListResourceProfileDetections.new(self, input)
    end

    define_kwargs_overload(:list_resource_profile_detections_pages, ListResourceProfileDetectionsRequest, ::Iterator(ListResourceProfileDetectionsResponse))

    def list_resource_profile_detections_each_item(input : ListResourceProfileDetectionsRequest) : ::Iterator(Detection)
      list_resource_profile_detections_pages(input).flat_map do |page|
        page.detections || ::Array(Detection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_profile_detections_each_item, ListResourceProfileDetectionsRequest, ::Iterator(Detection))

    def list_sensitivity_inspection_templates_pages(input : ListSensitivityInspectionTemplatesRequest) : ::Iterator(ListSensitivityInspectionTemplatesResponse)
      Paginators::ListSensitivityInspectionTemplates.new(self, input)
    end

    define_kwargs_overload(:list_sensitivity_inspection_templates_pages, ListSensitivityInspectionTemplatesRequest, ::Iterator(ListSensitivityInspectionTemplatesResponse))

    def list_sensitivity_inspection_templates_each_item(input : ListSensitivityInspectionTemplatesRequest) : ::Iterator(SensitivityInspectionTemplatesEntry)
      list_sensitivity_inspection_templates_pages(input).flat_map do |page|
        page.sensitivity_inspection_templates || ::Array(SensitivityInspectionTemplatesEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sensitivity_inspection_templates_each_item, ListSensitivityInspectionTemplatesRequest, ::Iterator(SensitivityInspectionTemplatesEntry))

    def search_resources_pages(input : SearchResourcesRequest) : ::Iterator(SearchResourcesResponse)
      Paginators::SearchResources.new(self, input)
    end

    define_kwargs_overload(:search_resources_pages, SearchResourcesRequest, ::Iterator(SearchResourcesResponse))

    def search_resources_each_item(input : SearchResourcesRequest) : ::Iterator(MatchingResource)
      search_resources_pages(input).flat_map do |page|
        page.matching_resources || ::Array(MatchingResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_resources_each_item, SearchResourcesRequest, ::Iterator(MatchingResource))

    # Wait until the sensitive data occurrences are ready.
    def wait_until_finding_revealed(input : GetSensitiveDataOccurrencesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSensitiveDataOccurrencesResponse
      AWS::Waiters.poll(
        waiter_name: "FindingRevealed",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetSensitiveDataOccurrencesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_sensitive_data_occurrences(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ERROR" }))))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetSensitiveDataOccurrencesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_finding_revealed, GetSensitiveDataOccurrencesRequest, GetSensitiveDataOccurrencesResponse)
    OPERATIONS = {
      {name: :accept_invitation, input: AcceptInvitationRequest, output: AcceptInvitationResponse, kind: :request},
      {name: :batch_get_custom_data_identifiers, input: BatchGetCustomDataIdentifiersRequest, output: BatchGetCustomDataIdentifiersResponse, kind: :request},
      {name: :batch_update_automated_discovery_accounts, input: BatchUpdateAutomatedDiscoveryAccountsRequest, output: BatchUpdateAutomatedDiscoveryAccountsResponse, kind: :request},
      {name: :create_allow_list, input: CreateAllowListRequest, output: CreateAllowListResponse, kind: :request},
      {name: :create_classification_job, input: CreateClassificationJobRequest, output: CreateClassificationJobResponse, kind: :request},
      {name: :create_custom_data_identifier, input: CreateCustomDataIdentifierRequest, output: CreateCustomDataIdentifierResponse, kind: :request},
      {name: :create_findings_filter, input: CreateFindingsFilterRequest, output: CreateFindingsFilterResponse, kind: :request},
      {name: :create_invitations, input: CreateInvitationsRequest, output: CreateInvitationsResponse, kind: :request},
      {name: :create_member, input: CreateMemberRequest, output: CreateMemberResponse, kind: :request},
      {name: :create_sample_findings, input: CreateSampleFindingsRequest, output: CreateSampleFindingsResponse, kind: :request},
      {name: :decline_invitations, input: DeclineInvitationsRequest, output: DeclineInvitationsResponse, kind: :request},
      {name: :delete_allow_list, input: DeleteAllowListRequest, output: DeleteAllowListResponse, kind: :request},
      {name: :delete_custom_data_identifier, input: DeleteCustomDataIdentifierRequest, output: DeleteCustomDataIdentifierResponse, kind: :request},
      {name: :delete_findings_filter, input: DeleteFindingsFilterRequest, output: DeleteFindingsFilterResponse, kind: :request},
      {name: :delete_invitations, input: DeleteInvitationsRequest, output: DeleteInvitationsResponse, kind: :request},
      {name: :delete_member, input: DeleteMemberRequest, output: DeleteMemberResponse, kind: :request},
      {name: :describe_buckets, input: DescribeBucketsRequest, output: DescribeBucketsResponse, kind: :request},
      {name: :describe_classification_job, input: DescribeClassificationJobRequest, output: DescribeClassificationJobResponse, kind: :request},
      {name: :describe_organization_configuration, input: DescribeOrganizationConfigurationRequest, output: DescribeOrganizationConfigurationResponse, kind: :request},
      {name: :disable_macie, input: DisableMacieRequest, output: DisableMacieResponse, kind: :request},
      {name: :disable_organization_admin_account, input: DisableOrganizationAdminAccountRequest, output: DisableOrganizationAdminAccountResponse, kind: :request},
      {name: :disassociate_from_administrator_account, input: DisassociateFromAdministratorAccountRequest, output: DisassociateFromAdministratorAccountResponse, kind: :request},
      {name: :disassociate_from_master_account, input: DisassociateFromMasterAccountRequest, output: DisassociateFromMasterAccountResponse, kind: :request},
      {name: :disassociate_member, input: DisassociateMemberRequest, output: DisassociateMemberResponse, kind: :request},
      {name: :enable_macie, input: EnableMacieRequest, output: EnableMacieResponse, kind: :request},
      {name: :enable_organization_admin_account, input: EnableOrganizationAdminAccountRequest, output: EnableOrganizationAdminAccountResponse, kind: :request},
      {name: :get_administrator_account, input: GetAdministratorAccountRequest, output: GetAdministratorAccountResponse, kind: :request},
      {name: :get_allow_list, input: GetAllowListRequest, output: GetAllowListResponse, kind: :request},
      {name: :get_automated_discovery_configuration, input: GetAutomatedDiscoveryConfigurationRequest, output: GetAutomatedDiscoveryConfigurationResponse, kind: :request},
      {name: :get_bucket_statistics, input: GetBucketStatisticsRequest, output: GetBucketStatisticsResponse, kind: :request},
      {name: :get_classification_export_configuration, input: GetClassificationExportConfigurationRequest, output: GetClassificationExportConfigurationResponse, kind: :request},
      {name: :get_classification_scope, input: GetClassificationScopeRequest, output: GetClassificationScopeResponse, kind: :request},
      {name: :get_custom_data_identifier, input: GetCustomDataIdentifierRequest, output: GetCustomDataIdentifierResponse, kind: :request},
      {name: :get_findings, input: GetFindingsRequest, output: GetFindingsResponse, kind: :request},
      {name: :get_findings_filter, input: GetFindingsFilterRequest, output: GetFindingsFilterResponse, kind: :request},
      {name: :get_findings_publication_configuration, input: GetFindingsPublicationConfigurationRequest, output: GetFindingsPublicationConfigurationResponse, kind: :request},
      {name: :get_finding_statistics, input: GetFindingStatisticsRequest, output: GetFindingStatisticsResponse, kind: :request},
      {name: :get_invitations_count, input: GetInvitationsCountRequest, output: GetInvitationsCountResponse, kind: :request},
      {name: :get_macie_session, input: GetMacieSessionRequest, output: GetMacieSessionResponse, kind: :request},
      {name: :get_master_account, input: GetMasterAccountRequest, output: GetMasterAccountResponse, kind: :request},
      {name: :get_member, input: GetMemberRequest, output: GetMemberResponse, kind: :request},
      {name: :get_resource_profile, input: GetResourceProfileRequest, output: GetResourceProfileResponse, kind: :request},
      {name: :get_reveal_configuration, input: GetRevealConfigurationRequest, output: GetRevealConfigurationResponse, kind: :request},
      {name: :get_sensitive_data_occurrences, input: GetSensitiveDataOccurrencesRequest, output: GetSensitiveDataOccurrencesResponse, kind: :request},
      {name: :get_sensitive_data_occurrences_availability, input: GetSensitiveDataOccurrencesAvailabilityRequest, output: GetSensitiveDataOccurrencesAvailabilityResponse, kind: :request},
      {name: :get_sensitivity_inspection_template, input: GetSensitivityInspectionTemplateRequest, output: GetSensitivityInspectionTemplateResponse, kind: :request},
      {name: :get_usage_statistics, input: GetUsageStatisticsRequest, output: GetUsageStatisticsResponse, kind: :request},
      {name: :get_usage_totals, input: GetUsageTotalsRequest, output: GetUsageTotalsResponse, kind: :request},
      {name: :list_allow_lists, input: ListAllowListsRequest, output: ListAllowListsResponse, kind: :request},
      {name: :list_automated_discovery_accounts, input: ListAutomatedDiscoveryAccountsRequest, output: ListAutomatedDiscoveryAccountsResponse, kind: :request},
      {name: :list_classification_jobs, input: ListClassificationJobsRequest, output: ListClassificationJobsResponse, kind: :request},
      {name: :list_classification_scopes, input: ListClassificationScopesRequest, output: ListClassificationScopesResponse, kind: :request},
      {name: :list_custom_data_identifiers, input: ListCustomDataIdentifiersRequest, output: ListCustomDataIdentifiersResponse, kind: :request},
      {name: :list_findings, input: ListFindingsRequest, output: ListFindingsResponse, kind: :request},
      {name: :list_findings_filters, input: ListFindingsFiltersRequest, output: ListFindingsFiltersResponse, kind: :request},
      {name: :list_invitations, input: ListInvitationsRequest, output: ListInvitationsResponse, kind: :request},
      {name: :list_managed_data_identifiers, input: ListManagedDataIdentifiersRequest, output: ListManagedDataIdentifiersResponse, kind: :request},
      {name: :list_members, input: ListMembersRequest, output: ListMembersResponse, kind: :request},
      {name: :list_organization_admin_accounts, input: ListOrganizationAdminAccountsRequest, output: ListOrganizationAdminAccountsResponse, kind: :request},
      {name: :list_resource_profile_artifacts, input: ListResourceProfileArtifactsRequest, output: ListResourceProfileArtifactsResponse, kind: :request},
      {name: :list_resource_profile_detections, input: ListResourceProfileDetectionsRequest, output: ListResourceProfileDetectionsResponse, kind: :request},
      {name: :list_sensitivity_inspection_templates, input: ListSensitivityInspectionTemplatesRequest, output: ListSensitivityInspectionTemplatesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_classification_export_configuration, input: PutClassificationExportConfigurationRequest, output: PutClassificationExportConfigurationResponse, kind: :request},
      {name: :put_findings_publication_configuration, input: PutFindingsPublicationConfigurationRequest, output: PutFindingsPublicationConfigurationResponse, kind: :request},
      {name: :search_resources, input: SearchResourcesRequest, output: SearchResourcesResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :test_custom_data_identifier, input: TestCustomDataIdentifierRequest, output: TestCustomDataIdentifierResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_allow_list, input: UpdateAllowListRequest, output: UpdateAllowListResponse, kind: :request},
      {name: :update_automated_discovery_configuration, input: UpdateAutomatedDiscoveryConfigurationRequest, output: UpdateAutomatedDiscoveryConfigurationResponse, kind: :request},
      {name: :update_classification_job, input: UpdateClassificationJobRequest, output: UpdateClassificationJobResponse, kind: :request},
      {name: :update_classification_scope, input: UpdateClassificationScopeRequest, output: UpdateClassificationScopeResponse, kind: :request},
      {name: :update_findings_filter, input: UpdateFindingsFilterRequest, output: UpdateFindingsFilterResponse, kind: :request},
      {name: :update_macie_session, input: UpdateMacieSessionRequest, output: UpdateMacieSessionResponse, kind: :request},
      {name: :update_member_session, input: UpdateMemberSessionRequest, output: UpdateMemberSessionResponse, kind: :request},
      {name: :update_organization_configuration, input: UpdateOrganizationConfigurationRequest, output: UpdateOrganizationConfigurationResponse, kind: :request},
      {name: :update_resource_profile, input: UpdateResourceProfileRequest, output: UpdateResourceProfileResponse, kind: :request},
      {name: :update_resource_profile_detections, input: UpdateResourceProfileDetectionsRequest, output: UpdateResourceProfileDetectionsResponse, kind: :request},
      {name: :update_reveal_configuration, input: UpdateRevealConfigurationRequest, output: UpdateRevealConfigurationResponse, kind: :request},
      {name: :update_sensitivity_inspection_template, input: UpdateSensitivityInspectionTemplateRequest, output: UpdateSensitivityInspectionTemplateResponse, kind: :request},
    }
  end
end
