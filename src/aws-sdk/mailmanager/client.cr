require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::MailManager
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("MailManagerSvc", "mail-manager", config, signing_name: "ses", sdk_id: "MailManager")
    end

    # Creates an import job for an address list.
    cbor_operation create_address_list_import_job, "CreateAddressListImportJob", ::AWS::MailManager::CreateAddressListImportJobRequest, ::AWS::MailManager::CreateAddressListImportJobResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Removes a member from an address list.
    cbor_operation deregister_member_from_address_list, "DeregisterMemberFromAddressList", ::AWS::MailManager::DeregisterMemberFromAddressListRequest, ::AWS::MailManager::DeregisterMemberFromAddressListResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Fetch attributes of an import job.
    cbor_operation get_address_list_import_job, "GetAddressListImportJob", ::AWS::MailManager::GetAddressListImportJobRequest, ::AWS::MailManager::GetAddressListImportJobResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the details and current status of a specific email archive
    # export job.
    cbor_operation get_archive_export, "GetArchiveExport", ::AWS::MailManager::GetArchiveExportRequest, ::AWS::MailManager::GetArchiveExportResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns a pre-signed URL that provides temporary download access to
    # the specific email message stored in the archive.
    cbor_operation get_archive_message, "GetArchiveMessage", ::AWS::MailManager::GetArchiveMessageRequest, ::AWS::MailManager::GetArchiveMessageResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns the textual content of a specific email message stored in the
    # archive. Attachments are not included.
    cbor_operation get_archive_message_content, "GetArchiveMessageContent", ::AWS::MailManager::GetArchiveMessageContentRequest, ::AWS::MailManager::GetArchiveMessageContentResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Retrieves the details and current status of a specific email archive
    # search job.
    cbor_operation get_archive_search, "GetArchiveSearch", ::AWS::MailManager::GetArchiveSearchRequest, ::AWS::MailManager::GetArchiveSearchResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Returns the results of a completed email archive search job.
    cbor_operation get_archive_search_results, "GetArchiveSearchResults", ::AWS::MailManager::GetArchiveSearchResultsRequest, ::AWS::MailManager::GetArchiveSearchResultsResponse,
      errors: [AccessDeniedException, ConflictException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Fetch attributes of a member in an address list.
    cbor_operation get_member_of_address_list, "GetMemberOfAddressList", ::AWS::MailManager::GetMemberOfAddressListRequest, ::AWS::MailManager::GetMemberOfAddressListResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists jobs for an address list.
    cbor_operation list_address_list_import_jobs, "ListAddressListImportJobs", ::AWS::MailManager::ListAddressListImportJobsRequest, ::AWS::MailManager::ListAddressListImportJobsResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of email archive export jobs.
    cbor_operation list_archive_exports, "ListArchiveExports", ::AWS::MailManager::ListArchiveExportsRequest, ::AWS::MailManager::ListArchiveExportsResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of email archive search jobs.
    cbor_operation list_archive_searches, "ListArchiveSearches", ::AWS::MailManager::ListArchiveSearchesRequest, ::AWS::MailManager::ListArchiveSearchesResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists members of an address list.
    cbor_operation list_members_of_address_list, "ListMembersOfAddressList", ::AWS::MailManager::ListMembersOfAddressListRequest, ::AWS::MailManager::ListMembersOfAddressListResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves the list of tags (keys and values) assigned to the resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MailManager::ListTagsForResourceRequest, ::AWS::MailManager::ListTagsForResourceResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Adds a member to an address list.
    cbor_operation register_member_to_address_list, "RegisterMemberToAddressList", ::AWS::MailManager::RegisterMemberToAddressListRequest, ::AWS::MailManager::RegisterMemberToAddressListResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts an import job for an address list.
    cbor_operation start_address_list_import_job, "StartAddressListImportJob", ::AWS::MailManager::StartAddressListImportJobRequest, ::AWS::MailManager::StartAddressListImportJobResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Initiates an export of emails from the specified archive.
    cbor_operation start_archive_export, "StartArchiveExport", ::AWS::MailManager::StartArchiveExportRequest, ::AWS::MailManager::StartArchiveExportResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Initiates a search across emails in the specified archive.
    cbor_operation start_archive_search, "StartArchiveSearch", ::AWS::MailManager::StartArchiveSearchRequest, ::AWS::MailManager::StartArchiveSearchResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Stops an ongoing import job for an address list.
    cbor_operation stop_address_list_import_job, "StopAddressListImportJob", ::AWS::MailManager::StopAddressListImportJobRequest, ::AWS::MailManager::StopAddressListImportJobResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Stops an in-progress export of emails from an archive.
    cbor_operation stop_archive_export, "StopArchiveExport", ::AWS::MailManager::StopArchiveExportRequest, ::AWS::MailManager::StopArchiveExportResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Stops an in-progress archive search job.
    cbor_operation stop_archive_search, "StopArchiveSearch", ::AWS::MailManager::StopArchiveSearchRequest, ::AWS::MailManager::StopArchiveSearchResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Adds one or more tags (keys and values) to a specified resource.
    cbor_operation tag_resource, "TagResource", ::AWS::MailManager::TagResourceRequest, ::AWS::MailManager::TagResourceResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Remove one or more tags (keys and values) from a specified resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::MailManager::UntagResourceRequest, ::AWS::MailManager::UntagResourceResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Creates an Add On instance for the subscription indicated in the
    # request. The resulting Amazon Resource Name (ARN) can be used in a
    # conditional statement for a rule set or traffic policy.
    cbor_operation create_addon_instance, "CreateAddonInstance", ::AWS::MailManager::CreateAddonInstanceRequest, ::AWS::MailManager::CreateAddonInstanceResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Gets detailed information about an Add On instance.
    cbor_operation get_addon_instance, "GetAddonInstance", ::AWS::MailManager::GetAddonInstanceRequest, ::AWS::MailManager::GetAddonInstanceResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Deletes an Add On instance.
    cbor_operation delete_addon_instance, "DeleteAddonInstance", ::AWS::MailManager::DeleteAddonInstanceRequest, ::AWS::MailManager::DeleteAddonInstanceResponse,
      errors: [ConflictException, ValidationException]

    # Lists all Add On instances in your account.
    cbor_operation list_addon_instances, "ListAddonInstances", ::AWS::MailManager::ListAddonInstancesRequest, ::AWS::MailManager::ListAddonInstancesResponse,
      errors: [ValidationException]

    # Creates a subscription for an Add On representing the acceptance of
    # its terms of use and additional pricing. The subscription can then be
    # used to create an instance for use in rule sets or traffic policies.
    cbor_operation create_addon_subscription, "CreateAddonSubscription", ::AWS::MailManager::CreateAddonSubscriptionRequest, ::AWS::MailManager::CreateAddonSubscriptionResponse,
      errors: [ConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets detailed information about an Add On subscription.
    cbor_operation get_addon_subscription, "GetAddonSubscription", ::AWS::MailManager::GetAddonSubscriptionRequest, ::AWS::MailManager::GetAddonSubscriptionResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Deletes an Add On subscription.
    cbor_operation delete_addon_subscription, "DeleteAddonSubscription", ::AWS::MailManager::DeleteAddonSubscriptionRequest, ::AWS::MailManager::DeleteAddonSubscriptionResponse,
      errors: [ConflictException, ValidationException]

    # Lists all Add On subscriptions in your account.
    cbor_operation list_addon_subscriptions, "ListAddonSubscriptions", ::AWS::MailManager::ListAddonSubscriptionsRequest, ::AWS::MailManager::ListAddonSubscriptionsResponse,
      errors: [ValidationException]

    # Creates a new address list.
    cbor_operation create_address_list, "CreateAddressList", ::AWS::MailManager::CreateAddressListRequest, ::AWS::MailManager::CreateAddressListResponse,
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Fetch attributes of an address list.
    cbor_operation get_address_list, "GetAddressList", ::AWS::MailManager::GetAddressListRequest, ::AWS::MailManager::GetAddressListResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an address list.
    cbor_operation delete_address_list, "DeleteAddressList", ::AWS::MailManager::DeleteAddressListRequest, ::AWS::MailManager::DeleteAddressListResponse,
      errors: [AccessDeniedException, ConflictException, ThrottlingException, ValidationException]

    # Lists address lists for this account.
    cbor_operation list_address_lists, "ListAddressLists", ::AWS::MailManager::ListAddressListsRequest, ::AWS::MailManager::ListAddressListsResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Creates a new email archive resource for storing and retaining emails.
    cbor_operation create_archive, "CreateArchive", ::AWS::MailManager::CreateArchiveRequest, ::AWS::MailManager::CreateArchiveResponse,
      errors: [AccessDeniedException, ConflictException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves the full details and current state of a specified email
    # archive.
    cbor_operation get_archive, "GetArchive", ::AWS::MailManager::GetArchiveRequest, ::AWS::MailManager::GetArchiveResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the attributes of an existing email archive.
    cbor_operation update_archive, "UpdateArchive", ::AWS::MailManager::UpdateArchiveRequest, ::AWS::MailManager::UpdateArchiveResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Initiates deletion of an email archive. This changes the archive state
    # to pending deletion. In this state, no new emails can be added, and
    # existing archived emails become inaccessible (search, export,
    # download). The archive and all of its contents will be permanently
    # deleted 30 days after entering the pending deletion state, regardless
    # of the configured retention period.
    cbor_operation delete_archive, "DeleteArchive", ::AWS::MailManager::DeleteArchiveRequest, ::AWS::MailManager::DeleteArchiveResponse,
      errors: [AccessDeniedException, ConflictException, ThrottlingException, ValidationException]

    # Returns a list of all email archives in your account.
    cbor_operation list_archives, "ListArchives", ::AWS::MailManager::ListArchivesRequest, ::AWS::MailManager::ListArchivesResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException]

    # Provision a new ingress endpoint resource.
    cbor_operation create_ingress_point, "CreateIngressPoint", ::AWS::MailManager::CreateIngressPointRequest, ::AWS::MailManager::CreateIngressPointResponse,
      errors: [ConflictException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Fetch ingress endpoint resource attributes.
    cbor_operation get_ingress_point, "GetIngressPoint", ::AWS::MailManager::GetIngressPointRequest, ::AWS::MailManager::GetIngressPointResponse,
      errors: [ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Update attributes of a provisioned ingress endpoint resource.
    cbor_operation update_ingress_point, "UpdateIngressPoint", ::AWS::MailManager::UpdateIngressPointRequest, ::AWS::MailManager::UpdateIngressPointResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Delete an ingress endpoint resource.
    cbor_operation delete_ingress_point, "DeleteIngressPoint", ::AWS::MailManager::DeleteIngressPointRequest, ::AWS::MailManager::DeleteIngressPointResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # List all ingress endpoint resources.
    cbor_operation list_ingress_points, "ListIngressPoints", ::AWS::MailManager::ListIngressPointsRequest, ::AWS::MailManager::ListIngressPointsResponse,
      errors: [ValidationException]

    # Creates a relay resource which can be used in rules to relay incoming
    # emails to defined relay destinations.
    cbor_operation create_relay, "CreateRelay", ::AWS::MailManager::CreateRelayRequest, ::AWS::MailManager::CreateRelayResponse,
      errors: [ConflictException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Fetch the relay resource and it's attributes.
    cbor_operation get_relay, "GetRelay", ::AWS::MailManager::GetRelayRequest, ::AWS::MailManager::GetRelayResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Updates the attributes of an existing relay resource.
    cbor_operation update_relay, "UpdateRelay", ::AWS::MailManager::UpdateRelayRequest, ::AWS::MailManager::UpdateRelayResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Deletes an existing relay resource.
    cbor_operation delete_relay, "DeleteRelay", ::AWS::MailManager::DeleteRelayRequest, ::AWS::MailManager::DeleteRelayResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Lists all the existing relay resources.
    cbor_operation list_relays, "ListRelays", ::AWS::MailManager::ListRelaysRequest, ::AWS::MailManager::ListRelaysResponse,
      errors: [ValidationException]

    # Provision a new rule set.
    cbor_operation create_rule_set, "CreateRuleSet", ::AWS::MailManager::CreateRuleSetRequest, ::AWS::MailManager::CreateRuleSetResponse,
      errors: [ConflictException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Fetch attributes of a rule set.
    cbor_operation get_rule_set, "GetRuleSet", ::AWS::MailManager::GetRuleSetRequest, ::AWS::MailManager::GetRuleSetResponse,
      errors: [ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Update attributes of an already provisioned rule set.
    cbor_operation update_rule_set, "UpdateRuleSet", ::AWS::MailManager::UpdateRuleSetRequest, ::AWS::MailManager::UpdateRuleSetResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Delete a rule set.
    cbor_operation delete_rule_set, "DeleteRuleSet", ::AWS::MailManager::DeleteRuleSetRequest, ::AWS::MailManager::DeleteRuleSetResponse,
      errors: [ConflictException, ValidationException]

    # List rule sets for this account.
    cbor_operation list_rule_sets, "ListRuleSets", ::AWS::MailManager::ListRuleSetsRequest, ::AWS::MailManager::ListRuleSetsResponse,
      errors: [ValidationException]

    # Provision a new traffic policy resource.
    cbor_operation create_traffic_policy, "CreateTrafficPolicy", ::AWS::MailManager::CreateTrafficPolicyRequest, ::AWS::MailManager::CreateTrafficPolicyResponse,
      errors: [ConflictException, ServiceQuotaExceededException, ValidationException],
      idempotency_token: true

    # Fetch attributes of a traffic policy resource.
    cbor_operation get_traffic_policy, "GetTrafficPolicy", ::AWS::MailManager::GetTrafficPolicyRequest, ::AWS::MailManager::GetTrafficPolicyResponse,
      errors: [ResourceNotFoundException, ValidationException]

    # Update attributes of an already provisioned traffic policy resource.
    cbor_operation update_traffic_policy, "UpdateTrafficPolicy", ::AWS::MailManager::UpdateTrafficPolicyRequest, ::AWS::MailManager::UpdateTrafficPolicyResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # Delete a traffic policy resource.
    cbor_operation delete_traffic_policy, "DeleteTrafficPolicy", ::AWS::MailManager::DeleteTrafficPolicyRequest, ::AWS::MailManager::DeleteTrafficPolicyResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException]

    # List traffic policy resources.
    cbor_operation list_traffic_policies, "ListTrafficPolicies", ::AWS::MailManager::ListTrafficPoliciesRequest, ::AWS::MailManager::ListTrafficPoliciesResponse,
      errors: [ValidationException]

    def list_address_list_import_jobs_pages(input : ListAddressListImportJobsRequest) : ::Iterator(ListAddressListImportJobsResponse)
      Paginators::ListAddressListImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_address_list_import_jobs_pages, ListAddressListImportJobsRequest, ::Iterator(ListAddressListImportJobsResponse))

    def list_address_list_import_jobs_each_item(input : ListAddressListImportJobsRequest) : ::Iterator(ImportJob)
      list_address_list_import_jobs_pages(input).flat_map do |page|
        page.import_jobs || ::Array(ImportJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_address_list_import_jobs_each_item, ListAddressListImportJobsRequest, ::Iterator(ImportJob))

    def list_archive_exports_pages(input : ListArchiveExportsRequest) : ::Iterator(ListArchiveExportsResponse)
      Paginators::ListArchiveExports.new(self, input)
    end

    define_kwargs_overload(:list_archive_exports_pages, ListArchiveExportsRequest, ::Iterator(ListArchiveExportsResponse))

    def list_archive_exports_each_item(input : ListArchiveExportsRequest) : ::Iterator(ExportSummary)
      list_archive_exports_pages(input).flat_map do |page|
        page.exports || ::Array(ExportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_archive_exports_each_item, ListArchiveExportsRequest, ::Iterator(ExportSummary))

    def list_archive_searches_pages(input : ListArchiveSearchesRequest) : ::Iterator(ListArchiveSearchesResponse)
      Paginators::ListArchiveSearches.new(self, input)
    end

    define_kwargs_overload(:list_archive_searches_pages, ListArchiveSearchesRequest, ::Iterator(ListArchiveSearchesResponse))

    def list_archive_searches_each_item(input : ListArchiveSearchesRequest) : ::Iterator(SearchSummary)
      list_archive_searches_pages(input).flat_map do |page|
        page.searches || ::Array(SearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_archive_searches_each_item, ListArchiveSearchesRequest, ::Iterator(SearchSummary))

    def list_members_of_address_list_pages(input : ListMembersOfAddressListRequest) : ::Iterator(ListMembersOfAddressListResponse)
      Paginators::ListMembersOfAddressList.new(self, input)
    end

    define_kwargs_overload(:list_members_of_address_list_pages, ListMembersOfAddressListRequest, ::Iterator(ListMembersOfAddressListResponse))

    def list_members_of_address_list_each_item(input : ListMembersOfAddressListRequest) : ::Iterator(SavedAddress)
      list_members_of_address_list_pages(input).flat_map do |page|
        page.addresses || ::Array(SavedAddress?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_members_of_address_list_each_item, ListMembersOfAddressListRequest, ::Iterator(SavedAddress))

    def list_addon_instances_pages(input : ListAddonInstancesRequest) : ::Iterator(ListAddonInstancesResponse)
      Paginators::ListAddonInstances.new(self, input)
    end

    define_kwargs_overload(:list_addon_instances_pages, ListAddonInstancesRequest, ::Iterator(ListAddonInstancesResponse))

    def list_addon_instances_each_item(input : ListAddonInstancesRequest) : ::Iterator(AddonInstance)
      list_addon_instances_pages(input).flat_map do |page|
        page.addon_instances || ::Array(AddonInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_addon_instances_each_item, ListAddonInstancesRequest, ::Iterator(AddonInstance))

    def list_addon_subscriptions_pages(input : ListAddonSubscriptionsRequest) : ::Iterator(ListAddonSubscriptionsResponse)
      Paginators::ListAddonSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_addon_subscriptions_pages, ListAddonSubscriptionsRequest, ::Iterator(ListAddonSubscriptionsResponse))

    def list_addon_subscriptions_each_item(input : ListAddonSubscriptionsRequest) : ::Iterator(AddonSubscription)
      list_addon_subscriptions_pages(input).flat_map do |page|
        page.addon_subscriptions || ::Array(AddonSubscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_addon_subscriptions_each_item, ListAddonSubscriptionsRequest, ::Iterator(AddonSubscription))

    def list_address_lists_pages(input : ListAddressListsRequest) : ::Iterator(ListAddressListsResponse)
      Paginators::ListAddressLists.new(self, input)
    end

    define_kwargs_overload(:list_address_lists_pages, ListAddressListsRequest, ::Iterator(ListAddressListsResponse))

    def list_address_lists_each_item(input : ListAddressListsRequest) : ::Iterator(AddressList)
      list_address_lists_pages(input).flat_map do |page|
        page.address_lists || ::Array(AddressList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_address_lists_each_item, ListAddressListsRequest, ::Iterator(AddressList))

    def list_archives_pages(input : ListArchivesRequest) : ::Iterator(ListArchivesResponse)
      Paginators::ListArchives.new(self, input)
    end

    define_kwargs_overload(:list_archives_pages, ListArchivesRequest, ::Iterator(ListArchivesResponse))

    def list_archives_each_item(input : ListArchivesRequest) : ::Iterator(Archive)
      list_archives_pages(input).flat_map do |page|
        page.archives || ::Array(Archive?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_archives_each_item, ListArchivesRequest, ::Iterator(Archive))

    def list_ingress_points_pages(input : ListIngressPointsRequest) : ::Iterator(ListIngressPointsResponse)
      Paginators::ListIngressPoints.new(self, input)
    end

    define_kwargs_overload(:list_ingress_points_pages, ListIngressPointsRequest, ::Iterator(ListIngressPointsResponse))

    def list_ingress_points_each_item(input : ListIngressPointsRequest) : ::Iterator(IngressPoint)
      list_ingress_points_pages(input).flat_map do |page|
        page.ingress_points || ::Array(IngressPoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ingress_points_each_item, ListIngressPointsRequest, ::Iterator(IngressPoint))

    def list_relays_pages(input : ListRelaysRequest) : ::Iterator(ListRelaysResponse)
      Paginators::ListRelays.new(self, input)
    end

    define_kwargs_overload(:list_relays_pages, ListRelaysRequest, ::Iterator(ListRelaysResponse))

    def list_relays_each_item(input : ListRelaysRequest) : ::Iterator(Relay)
      list_relays_pages(input).flat_map do |page|
        page.relays || ::Array(Relay?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_relays_each_item, ListRelaysRequest, ::Iterator(Relay))

    def list_rule_sets_pages(input : ListRuleSetsRequest) : ::Iterator(ListRuleSetsResponse)
      Paginators::ListRuleSets.new(self, input)
    end

    define_kwargs_overload(:list_rule_sets_pages, ListRuleSetsRequest, ::Iterator(ListRuleSetsResponse))

    def list_rule_sets_each_item(input : ListRuleSetsRequest) : ::Iterator(RuleSet)
      list_rule_sets_pages(input).flat_map do |page|
        page.rule_sets || ::Array(RuleSet?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rule_sets_each_item, ListRuleSetsRequest, ::Iterator(RuleSet))

    def list_traffic_policies_pages(input : ListTrafficPoliciesRequest) : ::Iterator(ListTrafficPoliciesResponse)
      Paginators::ListTrafficPolicies.new(self, input)
    end

    define_kwargs_overload(:list_traffic_policies_pages, ListTrafficPoliciesRequest, ::Iterator(ListTrafficPoliciesResponse))

    def list_traffic_policies_each_item(input : ListTrafficPoliciesRequest) : ::Iterator(TrafficPolicy)
      list_traffic_policies_pages(input).flat_map do |page|
        page.traffic_policies || ::Array(TrafficPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_traffic_policies_each_item, ListTrafficPoliciesRequest, ::Iterator(TrafficPolicy))
    OPERATIONS = {
      {name: :create_address_list_import_job, input: CreateAddressListImportJobRequest, output: CreateAddressListImportJobResponse, kind: :request},
      {name: :deregister_member_from_address_list, input: DeregisterMemberFromAddressListRequest, output: DeregisterMemberFromAddressListResponse, kind: :request},
      {name: :get_address_list_import_job, input: GetAddressListImportJobRequest, output: GetAddressListImportJobResponse, kind: :request},
      {name: :get_archive_export, input: GetArchiveExportRequest, output: GetArchiveExportResponse, kind: :request},
      {name: :get_archive_message, input: GetArchiveMessageRequest, output: GetArchiveMessageResponse, kind: :request},
      {name: :get_archive_message_content, input: GetArchiveMessageContentRequest, output: GetArchiveMessageContentResponse, kind: :request},
      {name: :get_archive_search, input: GetArchiveSearchRequest, output: GetArchiveSearchResponse, kind: :request},
      {name: :get_archive_search_results, input: GetArchiveSearchResultsRequest, output: GetArchiveSearchResultsResponse, kind: :request},
      {name: :get_member_of_address_list, input: GetMemberOfAddressListRequest, output: GetMemberOfAddressListResponse, kind: :request},
      {name: :list_address_list_import_jobs, input: ListAddressListImportJobsRequest, output: ListAddressListImportJobsResponse, kind: :request},
      {name: :list_archive_exports, input: ListArchiveExportsRequest, output: ListArchiveExportsResponse, kind: :request},
      {name: :list_archive_searches, input: ListArchiveSearchesRequest, output: ListArchiveSearchesResponse, kind: :request},
      {name: :list_members_of_address_list, input: ListMembersOfAddressListRequest, output: ListMembersOfAddressListResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :register_member_to_address_list, input: RegisterMemberToAddressListRequest, output: RegisterMemberToAddressListResponse, kind: :request},
      {name: :start_address_list_import_job, input: StartAddressListImportJobRequest, output: StartAddressListImportJobResponse, kind: :request},
      {name: :start_archive_export, input: StartArchiveExportRequest, output: StartArchiveExportResponse, kind: :request},
      {name: :start_archive_search, input: StartArchiveSearchRequest, output: StartArchiveSearchResponse, kind: :request},
      {name: :stop_address_list_import_job, input: StopAddressListImportJobRequest, output: StopAddressListImportJobResponse, kind: :request},
      {name: :stop_archive_export, input: StopArchiveExportRequest, output: StopArchiveExportResponse, kind: :request},
      {name: :stop_archive_search, input: StopArchiveSearchRequest, output: StopArchiveSearchResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_addon_instance, input: CreateAddonInstanceRequest, output: CreateAddonInstanceResponse, kind: :request},
      {name: :get_addon_instance, input: GetAddonInstanceRequest, output: GetAddonInstanceResponse, kind: :request},
      {name: :delete_addon_instance, input: DeleteAddonInstanceRequest, output: DeleteAddonInstanceResponse, kind: :request},
      {name: :list_addon_instances, input: ListAddonInstancesRequest, output: ListAddonInstancesResponse, kind: :request},
      {name: :create_addon_subscription, input: CreateAddonSubscriptionRequest, output: CreateAddonSubscriptionResponse, kind: :request},
      {name: :get_addon_subscription, input: GetAddonSubscriptionRequest, output: GetAddonSubscriptionResponse, kind: :request},
      {name: :delete_addon_subscription, input: DeleteAddonSubscriptionRequest, output: DeleteAddonSubscriptionResponse, kind: :request},
      {name: :list_addon_subscriptions, input: ListAddonSubscriptionsRequest, output: ListAddonSubscriptionsResponse, kind: :request},
      {name: :create_address_list, input: CreateAddressListRequest, output: CreateAddressListResponse, kind: :request},
      {name: :get_address_list, input: GetAddressListRequest, output: GetAddressListResponse, kind: :request},
      {name: :delete_address_list, input: DeleteAddressListRequest, output: DeleteAddressListResponse, kind: :request},
      {name: :list_address_lists, input: ListAddressListsRequest, output: ListAddressListsResponse, kind: :request},
      {name: :create_archive, input: CreateArchiveRequest, output: CreateArchiveResponse, kind: :request},
      {name: :get_archive, input: GetArchiveRequest, output: GetArchiveResponse, kind: :request},
      {name: :update_archive, input: UpdateArchiveRequest, output: UpdateArchiveResponse, kind: :request},
      {name: :delete_archive, input: DeleteArchiveRequest, output: DeleteArchiveResponse, kind: :request},
      {name: :list_archives, input: ListArchivesRequest, output: ListArchivesResponse, kind: :request},
      {name: :create_ingress_point, input: CreateIngressPointRequest, output: CreateIngressPointResponse, kind: :request},
      {name: :get_ingress_point, input: GetIngressPointRequest, output: GetIngressPointResponse, kind: :request},
      {name: :update_ingress_point, input: UpdateIngressPointRequest, output: UpdateIngressPointResponse, kind: :request},
      {name: :delete_ingress_point, input: DeleteIngressPointRequest, output: DeleteIngressPointResponse, kind: :request},
      {name: :list_ingress_points, input: ListIngressPointsRequest, output: ListIngressPointsResponse, kind: :request},
      {name: :create_relay, input: CreateRelayRequest, output: CreateRelayResponse, kind: :request},
      {name: :get_relay, input: GetRelayRequest, output: GetRelayResponse, kind: :request},
      {name: :update_relay, input: UpdateRelayRequest, output: UpdateRelayResponse, kind: :request},
      {name: :delete_relay, input: DeleteRelayRequest, output: DeleteRelayResponse, kind: :request},
      {name: :list_relays, input: ListRelaysRequest, output: ListRelaysResponse, kind: :request},
      {name: :create_rule_set, input: CreateRuleSetRequest, output: CreateRuleSetResponse, kind: :request},
      {name: :get_rule_set, input: GetRuleSetRequest, output: GetRuleSetResponse, kind: :request},
      {name: :update_rule_set, input: UpdateRuleSetRequest, output: UpdateRuleSetResponse, kind: :request},
      {name: :delete_rule_set, input: DeleteRuleSetRequest, output: DeleteRuleSetResponse, kind: :request},
      {name: :list_rule_sets, input: ListRuleSetsRequest, output: ListRuleSetsResponse, kind: :request},
      {name: :create_traffic_policy, input: CreateTrafficPolicyRequest, output: CreateTrafficPolicyResponse, kind: :request},
      {name: :get_traffic_policy, input: GetTrafficPolicyRequest, output: GetTrafficPolicyResponse, kind: :request},
      {name: :update_traffic_policy, input: UpdateTrafficPolicyRequest, output: UpdateTrafficPolicyResponse, kind: :request},
      {name: :delete_traffic_policy, input: DeleteTrafficPolicyRequest, output: DeleteTrafficPolicyResponse, kind: :request},
      {name: :list_traffic_policies, input: ListTrafficPoliciesRequest, output: ListTrafficPoliciesResponse, kind: :request},
    }
  end
end
