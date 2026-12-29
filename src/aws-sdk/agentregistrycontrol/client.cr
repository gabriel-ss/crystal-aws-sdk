require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AgentRegistryControl
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("agent-registry-control", config, signing_name: "agent-registry", sdk_id: "Agent Registry Control")
    end

    private RETRYABLE_ERRORS_ASSOCIATEPUBLISHER = ::Set(::String){"DependencyException"}
    # Lists the tags associated with the specified Amazon Web Services Agent
    # Registry resource. Returns the current tag key-value pairs on the
    # resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AgentRegistryControl::ListTagsForResourceRequest, ::AWS::AgentRegistryControl::ListTagsForResourceResponse, "GET", "/tags/{resourceArn+}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds or overwrites one or more tags for the specified Amazon Web
    # Services Agent Registry resource. Tags are key-value pairs that you
    # can use to categorize and manage Amazon Web Services resources. If a
    # tag with the same key already exists on the resource, the service
    # replaces its value with the value you specify.
    rest_operation tag_resource, "TagResource", ::AWS::AgentRegistryControl::TagResourceRequest, ::AWS::AgentRegistryControl::TagResourceResponse, "POST", "/tags/{resourceArn+}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes one or more tags from the specified Amazon Web Services Agent
    # Registry resource. The operation removes only the tags whose keys you
    # supply; other tags on the resource remain unchanged.
    rest_operation untag_resource, "UntagResource", ::AWS::AgentRegistryControl::UntagResourceRequest, ::AWS::AgentRegistryControl::UntagResourceResponse, "DELETE", "/tags/{resourceArn+}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Records a curator's decision, `APPROVED` or `REJECTED`, on the
    # publisher association of a registry record. Repeating the decision
    # that the association already has changes nothing. The same
    # `approvalStatus` with a different `approvalStatusReason` updates the
    # reason. If you have no access to a publisher association for the
    # registry record, the request fails with `AccessDeniedException`. The
    # request fails with `ConflictException` if the association isn't in a
    # status that accepts the decision, such as `SUSPENDED`, or if it
    # changed while the request was being applied. Get the association again
    # before you decide whether to resubmit.
    rest_operation update_publisher_association_approval_status, "UpdatePublisherAssociationApprovalStatus", ::AWS::AgentRegistryControl::UpdatePublisherAssociationApprovalStatusRequest, ::AWS::AgentRegistryControl::UpdatePublisherAssociationApprovalStatusResponse, "PATCH", "/associations/{recordArn+}", path_shape: "UpdatePublisherAssociationApprovalStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Removes the publisher association from a registry record and releases
    # the record's public identifier. Disassociating a registry record that
    # has no association succeeds. If another account created the
    # association, the request fails with `AccessDeniedException`.
    rest_operation disassociate_publisher, "DisassociatePublisher", ::AWS::AgentRegistryControl::DisassociatePublisherRequest, nil, "DELETE", "/associations/{recordArn+}", return_type: Nil, path_shape: "DisassociatePublisherRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the registry record associations that your account created.
    # Specify `publisherArn` to list only the associations for that
    # publisher, or omit it to list associations across all of your
    # publishers. Results are eventually consistent, so an association that
    # you just created or removed can take a few seconds to appear in or
    # disappear from the list.
    rest_operation list_publisher_associations, "ListPublisherAssociations", ::AWS::AgentRegistryControl::ListPublisherAssociationsRequest, ::AWS::AgentRegistryControl::ListPublisherAssociationsResponse, "GET", "/associations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Associates a registry record in Amazon Web Services Agent Registry
    # with a publisher and assigns the record a public identifier under the
    # publisher's verified domain. The registry record must be `APPROVED`,
    # and the publisher must be `ACTIVE`. A registry record supports only
    # one publisher association. The new association starts in
    # `PENDING_APPROVAL`. A curator approves or rejects it by calling
    # `UpdatePublisherAssociationApprovalStatus`.
    #
    # The request fails with `ConflictException` in these cases:
    #
    # - The publisher isn't `ACTIVE`. Call `GetPublisher` to check its
    #   status.
    # - The registry record already has an association. To change it, call
    #   `DisassociatePublisher` first.
    # - Another registry record already uses the same public identifier.
    #   Specify a different `subdomain` or different `categories`.
    #
    # To retry safely, repeat the request with the same `clientToken`. A
    # retry returns the original association instead of failing.
    #
    # If the publisher has reached its association quota, the request fails
    # with `ServiceQuotaExceededException`. You can remove an unused
    # association or request a quota increase.
    #
    # If your account doesn't own the registry record, the request fails
    # with `AccessDeniedException`. Call the operation from the account that
    # owns the registry record.
    #
    # If a service that the request depends on is temporarily unavailable,
    # the request fails with `DependencyException`. Retry the request.
    rest_operation associate_publisher, "AssociatePublisher", ::AWS::AgentRegistryControl::AssociatePublisherRequest, ::AWS::AgentRegistryControl::AssociatePublisherResponse, "POST", "/associations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DependencyException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEPUBLISHER},
      idempotency_token: true

    # Creates a publisher for a domain that you control. With a publisher,
    # you can assign public identifiers under your domain to registry
    # records. The publisher starts in `ACTION_REQUIRED` and becomes
    # `ACTIVE` after you complete the `domainChallenge` in the response.
    #
    # Your account can have one publisher for each domain. Creating a second
    # publisher for the same domain fails with `ConflictException`, unless
    # the request repeats the original `clientToken`, which returns the
    # existing publisher. The request also fails with `ConflictException` if
    # another account has already verified the domain. If your account has
    # reached its publisher quota, the request fails with
    # `ServiceQuotaExceededException`. You can delete an unused publisher or
    # request a quota increase.
    rest_operation create_publisher, "CreatePublisher", ::AWS::AgentRegistryControl::CreatePublisherRequest, ::AWS::AgentRegistryControl::CreatePublisherResponse, "POST", "/publishers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Gets a publisher, including its domain verification status and the
    # Domain Name System (DNS) challenge for its domain. If the publisher
    # ARN is in your account and the publisher doesn't exist, the request
    # fails with `ResourceNotFoundException`.
    rest_operation get_publisher, "GetPublisher", ::AWS::AgentRegistryControl::GetPublisherRequest, ::AWS::AgentRegistryControl::Publisher, "GET", "/publishers/{publisherArn}", path_shape: "GetPublisherRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a publisher. You can't delete a publisher that has registry
    # record associations. Call `DisassociatePublisher` for each associated
    # registry record first. The request fails with `ConflictException`
    # while the publisher has associations or while another delete of the
    # publisher is in progress. Association removals can take a few seconds
    # to take effect, so a delete that follows a disassociation can briefly
    # fail with `ConflictException`. Retry after a short wait. If the
    # publisher ARN is in your account and the publisher doesn't exist, the
    # request fails with `ResourceNotFoundException`.
    rest_operation delete_publisher, "DeletePublisher", ::AWS::AgentRegistryControl::DeletePublisherRequest, nil, "DELETE", "/publishers/{publisherArn}", return_type: Nil, path_shape: "DeletePublisherRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the publishers that your account owns, followed by the `ACTIVE`
    # publishers that are shared with your account.
    rest_operation list_publishers, "ListPublishers", ::AWS::AgentRegistryControl::ListPublishersRequest, ::AWS::AgentRegistryControl::ListPublishersResponse, "GET", "/publishers",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Restarts domain verification for a publisher that is `FAILED` or
    # `SUSPENDED`. The publisher returns to `ACTION_REQUIRED` with a new
    # `domainChallenge`, which the response includes. Update the Domain Name
    # System (DNS) TXT record with the new `recordValue`. The previous value
    # no longer verifies the domain. The request fails with
    # `ConflictException` if the publisher is `ACTIVE`, verification is
    # already in progress (`ACTION_REQUIRED`), or the publisher is being
    # deleted.
    rest_operation validate_publisher, "ValidatePublisher", ::AWS::AgentRegistryControl::ValidatePublisherRequest, ::AWS::AgentRegistryControl::ValidatePublisherResponse, "POST", "/publishers/{publisherArn}/verification", path_shape: "ValidatePublisherRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a registry record within a registry. A registry record
    # describes a discoverable resource, such as an MCP server, an agent, an
    # agent skill, or a custom resource. For an agent skill, you can upload
    # a skill package in `artifact`, or synchronize the skill from an Amazon
    # S3 or GitHub source. Creation is asynchronous: the operation returns
    # the record with the `CREATING` status while the registry processes it.
    # If a GitHub user must first authorize access to the source, the
    # operation returns the record with the `CREATE_PENDING_AUTH` status
    # instead.
    rest_operation create_registry_record, "CreateRegistryRecord", ::AWS::AgentRegistryControl::CreateRegistryRecordRequest, ::AWS::AgentRegistryControl::CreateRegistryRecordResponse, "POST", "/registries/{registryId}/records", path_shape: "CreateRegistryRecordRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Retrieves the details of a registry record. The response describes the
    # record's latest revision, including a revision that isn't approved
    # yet. For a skill record, the operation also returns the skill package
    # in `artifact` and the source that the registry last synchronized the
    # skill from in `synchronizedSource`.
    rest_operation get_registry_record, "GetRegistryRecord", ::AWS::AgentRegistryControl::GetRegistryRecordRequest, ::AWS::AgentRegistryControl::GetRegistryRecordResponse, "GET", "/registries/{registryId}/records/{recordId}", path_shape: "GetRegistryRecordRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a registry record. The update is asynchronous: the operation
    # returns the record with the `UPDATING` status while the registry
    # processes it. If a GitHub user must first authorize access to the
    # record's skill source, the operation returns the record with the
    # `UPDATE_PENDING_AUTH` status instead. Fields that use update wrappers
    # follow PATCH semantics: omit the field to leave it unchanged.
    rest_operation update_registry_record, "UpdateRegistryRecord", ::AWS::AgentRegistryControl::UpdateRegistryRecordRequest, ::AWS::AgentRegistryControl::UpdateRegistryRecordResponse, "PATCH", "/registries/{registryId}/records/{recordId}", path_shape: "UpdateRegistryRecordRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a registry record
    rest_operation delete_registry_record, "DeleteRegistryRecord", ::AWS::AgentRegistryControl::DeleteRegistryRecordRequest, ::AWS::AgentRegistryControl::DeleteRegistryRecordResponse, "DELETE", "/registries/{registryId}/records/{recordId}", path_shape: "DeleteRegistryRecordRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the registry records within a registry, with optional filtering
    # by name, status, and record type
    rest_operation list_registry_records, "ListRegistryRecords", ::AWS::AgentRegistryControl::ListRegistryRecordsRequest, ::AWS::AgentRegistryControl::ListRegistryRecordsResponse, "POST", "/registries/{registryId}/records-list", path_shape: "ListRegistryRecordsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Quarantines the workload that a registry record describes. The service
    # denies invocations of the workload and stops its active sessions. The
    # operation is asynchronous, so call `GetRegistryRecord` to check the
    # quarantine status.
    rest_operation quarantine_registered_workload, "QuarantineRegisteredWorkload", ::AWS::AgentRegistryControl::QuarantineRegisteredWorkloadRequest, ::AWS::AgentRegistryControl::QuarantineRegisteredWorkloadResponse, "POST", "/registries/{registryId}/records/{recordId}/quarantine", path_shape: "QuarantineRegisteredWorkloadRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Submits a DRAFT registry record for approval, moving it into the
    # registry's approval workflow. Depending on the registry's approval
    # configuration, the record is either auto-approved or set to
    # PENDING_APPROVAL for a curator to approve or reject.
    rest_operation submit_registry_record_for_approval, "SubmitRegistryRecordForApproval", ::AWS::AgentRegistryControl::SubmitRegistryRecordForApprovalRequest, ::AWS::AgentRegistryControl::SubmitRegistryRecordForApprovalResponse, "POST", "/registries/{registryId}/records/{recordId}/submit-for-approval", path_shape: "SubmitRegistryRecordForApprovalRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lifts the quarantine on the workload that a registry record describes.
    # You can call this operation from any registry that has auto-detection
    # enabled and whose auto-detected record comes from the quarantined
    # workload. This operation is asynchronous. Call `GetRegistryRecord` to
    # confirm that the record no longer has a quarantine status.
    rest_operation unquarantine_registered_workload, "UnquarantineRegisteredWorkload", ::AWS::AgentRegistryControl::UnquarantineRegisteredWorkloadRequest, ::AWS::AgentRegistryControl::UnquarantineRegisteredWorkloadResponse, "POST", "/registries/{registryId}/records/{recordId}/unquarantine", path_shape: "UnquarantineRegisteredWorkloadRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the status of a registry record as part of the registry's
    # curation workflow, for example to approve or reject a record that is
    # pending approval, or to deprecate an approved record so that it is no
    # longer discoverable
    rest_operation update_registry_record_status, "UpdateRegistryRecordStatus", ::AWS::AgentRegistryControl::UpdateRegistryRecordStatusRequest, ::AWS::AgentRegistryControl::UpdateRegistryRecordStatusResponse, "PATCH", "/registries/{registryId}/records/{recordId}/status", path_shape: "UpdateRegistryRecordStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new registry, a catalog that organizes registry records and
    # defines their discovery authorization and record approval behavior.
    # Creation is asynchronous: the registry begins in the CREATING status
    # and becomes usable once it reaches READY.
    rest_operation create_registry, "CreateRegistry", ::AWS::AgentRegistryControl::CreateRegistryRequest, ::AWS::AgentRegistryControl::CreateRegistryResponse, "POST", "/registries",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Gets a registry by identifier (ARN or ID)
    rest_operation get_registry, "GetRegistry", ::AWS::AgentRegistryControl::GetRegistryRequest, ::AWS::AgentRegistryControl::GetRegistryResponse, "GET", "/registries/{registryId}", path_shape: "GetRegistryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates an existing registry. This operation uses PATCH semantics:
    # specify only the fields you want to change, and omit the rest to leave
    # them unchanged. Updates are applied asynchronously and the registry
    # transitions to the UPDATING status while they are processed.
    rest_operation update_registry, "UpdateRegistry", ::AWS::AgentRegistryControl::UpdateRegistryRequest, ::AWS::AgentRegistryControl::UpdateRegistryResponse, "PATCH", "/registries/{registryId}", path_shape: "UpdateRegistryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes a registry. Deletion is asynchronous: the registry transitions
    # to the DELETING status and is removed along with its registry records.
    rest_operation delete_registry, "DeleteRegistry", ::AWS::AgentRegistryControl::DeleteRegistryRequest, ::AWS::AgentRegistryControl::DeleteRegistryResponse, "DELETE", "/registries/{registryId}", path_shape: "DeleteRegistryRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the registries in the caller's account and Region, with optional
    # filtering by status and discovery authorizer type
    rest_operation list_registries, "ListRegistries", ::AWS::AgentRegistryControl::ListRegistriesRequest, ::AWS::AgentRegistryControl::ListRegistriesResponse, "POST", "/registries-list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_publisher_associations_pages(input : ListPublisherAssociationsRequest) : ::Iterator(ListPublisherAssociationsResponse)
      Paginators::ListPublisherAssociations.new(self, input)
    end

    define_kwargs_overload(:list_publisher_associations_pages, ListPublisherAssociationsRequest, ::Iterator(ListPublisherAssociationsResponse))

    def list_publisher_associations_each_item(input : ListPublisherAssociationsRequest) : ::Iterator(PublisherAssociation)
      list_publisher_associations_pages(input).flat_map do |page|
        page.items || ::Array(PublisherAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_publisher_associations_each_item, ListPublisherAssociationsRequest, ::Iterator(PublisherAssociation))

    def list_publishers_pages(input : ListPublishersRequest) : ::Iterator(ListPublishersResponse)
      Paginators::ListPublishers.new(self, input)
    end

    define_kwargs_overload(:list_publishers_pages, ListPublishersRequest, ::Iterator(ListPublishersResponse))

    def list_publishers_each_item(input : ListPublishersRequest) : ::Iterator(PublisherSummary)
      list_publishers_pages(input).flat_map do |page|
        page.items || ::Array(PublisherSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_publishers_each_item, ListPublishersRequest, ::Iterator(PublisherSummary))

    def list_registry_records_pages(input : ListRegistryRecordsRequest) : ::Iterator(ListRegistryRecordsResponse)
      Paginators::ListRegistryRecords.new(self, input)
    end

    define_kwargs_overload(:list_registry_records_pages, ListRegistryRecordsRequest, ::Iterator(ListRegistryRecordsResponse))

    def list_registry_records_each_item(input : ListRegistryRecordsRequest) : ::Iterator(RegistryRecordSummary)
      list_registry_records_pages(input).flat_map do |page|
        page.registry_records || ::Array(RegistryRecordSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_registry_records_each_item, ListRegistryRecordsRequest, ::Iterator(RegistryRecordSummary))

    def list_registries_pages(input : ListRegistriesRequest) : ::Iterator(ListRegistriesResponse)
      Paginators::ListRegistries.new(self, input)
    end

    define_kwargs_overload(:list_registries_pages, ListRegistriesRequest, ::Iterator(ListRegistriesResponse))

    def list_registries_each_item(input : ListRegistriesRequest) : ::Iterator(RegistrySummary)
      list_registries_pages(input).flat_map do |page|
        page.registries || ::Array(RegistrySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_registries_each_item, ListRegistriesRequest, ::Iterator(RegistrySummary))

    def wait_until_registry_record_approved(input : GetRegistryRecordRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRegistryRecordResponse
      AWS::Waiters.poll(
        waiter_name: "RegistryRecordApproved",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRegistryRecordResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_registry_record(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "APPROVED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "REJECTED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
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
      end.as(GetRegistryRecordResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_registry_record_approved, GetRegistryRecordRequest, GetRegistryRecordResponse)

    def wait_until_registry_ready(input : GetRegistryRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetRegistryResponse
      AWS::Waiters.poll(
        waiter_name: "RegistryReady",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetRegistryResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_registry(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "READY" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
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
      end.as(GetRegistryResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_registry_ready, GetRegistryRequest, GetRegistryResponse)
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_publisher_association_approval_status, input: UpdatePublisherAssociationApprovalStatusRequest, output: UpdatePublisherAssociationApprovalStatusResponse, kind: :request},
      {name: :disassociate_publisher, input: DisassociatePublisherRequest, output: Nil, kind: :request},
      {name: :list_publisher_associations, input: ListPublisherAssociationsRequest, output: ListPublisherAssociationsResponse, kind: :request},
      {name: :associate_publisher, input: AssociatePublisherRequest, output: AssociatePublisherResponse, kind: :request},
      {name: :create_publisher, input: CreatePublisherRequest, output: CreatePublisherResponse, kind: :request},
      {name: :get_publisher, input: GetPublisherRequest, output: Publisher, kind: :request},
      {name: :delete_publisher, input: DeletePublisherRequest, output: Nil, kind: :request},
      {name: :list_publishers, input: ListPublishersRequest, output: ListPublishersResponse, kind: :request},
      {name: :validate_publisher, input: ValidatePublisherRequest, output: ValidatePublisherResponse, kind: :request},
      {name: :create_registry_record, input: CreateRegistryRecordRequest, output: CreateRegistryRecordResponse, kind: :request},
      {name: :get_registry_record, input: GetRegistryRecordRequest, output: GetRegistryRecordResponse, kind: :request},
      {name: :update_registry_record, input: UpdateRegistryRecordRequest, output: UpdateRegistryRecordResponse, kind: :request},
      {name: :delete_registry_record, input: DeleteRegistryRecordRequest, output: DeleteRegistryRecordResponse, kind: :request},
      {name: :list_registry_records, input: ListRegistryRecordsRequest, output: ListRegistryRecordsResponse, kind: :request},
      {name: :quarantine_registered_workload, input: QuarantineRegisteredWorkloadRequest, output: QuarantineRegisteredWorkloadResponse, kind: :request},
      {name: :submit_registry_record_for_approval, input: SubmitRegistryRecordForApprovalRequest, output: SubmitRegistryRecordForApprovalResponse, kind: :request},
      {name: :unquarantine_registered_workload, input: UnquarantineRegisteredWorkloadRequest, output: UnquarantineRegisteredWorkloadResponse, kind: :request},
      {name: :update_registry_record_status, input: UpdateRegistryRecordStatusRequest, output: UpdateRegistryRecordStatusResponse, kind: :request},
      {name: :create_registry, input: CreateRegistryRequest, output: CreateRegistryResponse, kind: :request},
      {name: :get_registry, input: GetRegistryRequest, output: GetRegistryResponse, kind: :request},
      {name: :update_registry, input: UpdateRegistryRequest, output: UpdateRegistryResponse, kind: :request},
      {name: :delete_registry, input: DeleteRegistryRequest, output: DeleteRegistryResponse, kind: :request},
      {name: :list_registries, input: ListRegistriesRequest, output: ListRegistriesResponse, kind: :request},
    }
  end
end
