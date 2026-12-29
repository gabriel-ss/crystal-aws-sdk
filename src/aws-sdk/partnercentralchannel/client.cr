require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PartnerCentralChannel
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("PartnerCentralChannel", "partnercentral-channel", "1.0", config, sdk_id: "PartnerCentral Channel")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECHANNELCONTRACT           = ::Set(::String){"InternalServerException", "ServiceQuotaExceededException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECHANNELCONTRACT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCHANNELCONTRACT              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCHANNELCONTRACT             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCHANNELCONTRACTS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCHANNELCONTRACTS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELCHANNELCONTRACT           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELCHANNELCONTRACT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECHANNELHANDSHAKE          = ::Set(::String){"InternalServerException", "ServiceQuotaExceededException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECHANNELHANDSHAKE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCHANNELHANDSHAKES           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCHANNELHANDSHAKES          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ACCEPTCHANNELHANDSHAKE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ACCEPTCHANNELHANDSHAKE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELCHANNELHANDSHAKE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELCHANNELHANDSHAKE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTCHANNELHANDSHAKE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REJECTCHANNELHANDSHAKE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROGRAMMANAGEMENTACCOUNT  = ::Set(::String){"InternalServerException", "ServiceQuotaExceededException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPROGRAMMANAGEMENTACCOUNT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROGRAMMANAGEMENTACCOUNT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROGRAMMANAGEMENTACCOUNT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROGRAMMANAGEMENTACCOUNT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPROGRAMMANAGEMENTACCOUNT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROGRAMMANAGEMENTACCOUNTS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROGRAMMANAGEMENTACCOUNTS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERELATIONSHIP              = ::Set(::String){"InternalServerException", "ServiceQuotaExceededException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATERELATIONSHIP             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRELATIONSHIP                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRELATIONSHIP                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERELATIONSHIP              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERELATIONSHIP             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERELATIONSHIP              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERELATIONSHIP             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTRELATIONSHIPS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTRELATIONSHIPS              = ::Set(::String){"ThrottlingException"}
    # Lists tags associated with a specific resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PartnerCentralChannel::ListTagsForResourceRequest, ::AWS::PartnerCentralChannel::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds or updates tags for a specified resource.
    json_operation tag_resource, "TagResource", ::AWS::PartnerCentralChannel::TagResourceRequest, ::AWS::PartnerCentralChannel::TagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from a specified resource.
    json_operation untag_resource, "UntagResource", ::AWS::PartnerCentralChannel::UntagResourceRequest, ::AWS::PartnerCentralChannel::UntagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a new channel contract and sends it to the signatory for
    # signature. In the Sandbox catalog, the channel contract is accepted
    # automatically.
    json_operation create_channel_contract, "CreateChannelContract", ::AWS::PartnerCentralChannel::CreateChannelContractRequest, ::AWS::PartnerCentralChannel::CreateChannelContractResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECHANNELCONTRACT, throttling_error_codes: THROTTLING_ERRORS_CREATECHANNELCONTRACT},
      idempotency_token: true

    # Retrieves details of a specific channel contract.
    json_operation get_channel_contract, "GetChannelContract", ::AWS::PartnerCentralChannel::GetChannelContractRequest, ::AWS::PartnerCentralChannel::GetChannelContractResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCHANNELCONTRACT, throttling_error_codes: THROTTLING_ERRORS_GETCHANNELCONTRACT}

    # Lists channel contracts based on specified criteria.
    json_operation list_channel_contracts, "ListChannelContracts", ::AWS::PartnerCentralChannel::ListChannelContractsRequest, ::AWS::PartnerCentralChannel::ListChannelContractsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCHANNELCONTRACTS, throttling_error_codes: THROTTLING_ERRORS_LISTCHANNELCONTRACTS}

    # Cancels a pending channel contract created within the last 30 days. A
    # request for a channel contract that isn't PENDING, including one that
    # is already CANCELED, fails with a ValidationException.
    json_operation cancel_channel_contract, "CancelChannelContract", ::AWS::PartnerCentralChannel::CancelChannelContractRequest, ::AWS::PartnerCentralChannel::CancelChannelContractResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELCHANNELCONTRACT, throttling_error_codes: THROTTLING_ERRORS_CANCELCHANNELCONTRACT},
      idempotency_token: true

    # Creates a new channel handshake request to establish a partnership
    # with another AWS account.
    json_operation create_channel_handshake, "CreateChannelHandshake", ::AWS::PartnerCentralChannel::CreateChannelHandshakeRequest, ::AWS::PartnerCentralChannel::CreateChannelHandshakeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECHANNELHANDSHAKE, throttling_error_codes: THROTTLING_ERRORS_CREATECHANNELHANDSHAKE},
      idempotency_token: true

    # Lists channel handshakes based on specified criteria.
    json_operation list_channel_handshakes, "ListChannelHandshakes", ::AWS::PartnerCentralChannel::ListChannelHandshakesRequest, ::AWS::PartnerCentralChannel::ListChannelHandshakesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCHANNELHANDSHAKES, throttling_error_codes: THROTTLING_ERRORS_LISTCHANNELHANDSHAKES}

    # Accepts a pending channel handshake request from another AWS account.
    json_operation accept_channel_handshake, "AcceptChannelHandshake", ::AWS::PartnerCentralChannel::AcceptChannelHandshakeRequest, ::AWS::PartnerCentralChannel::AcceptChannelHandshakeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACCEPTCHANNELHANDSHAKE, throttling_error_codes: THROTTLING_ERRORS_ACCEPTCHANNELHANDSHAKE}

    # Cancels a pending channel handshake request.
    json_operation cancel_channel_handshake, "CancelChannelHandshake", ::AWS::PartnerCentralChannel::CancelChannelHandshakeRequest, ::AWS::PartnerCentralChannel::CancelChannelHandshakeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELCHANNELHANDSHAKE, throttling_error_codes: THROTTLING_ERRORS_CANCELCHANNELHANDSHAKE}

    # Rejects a pending channel handshake request.
    json_operation reject_channel_handshake, "RejectChannelHandshake", ::AWS::PartnerCentralChannel::RejectChannelHandshakeRequest, ::AWS::PartnerCentralChannel::RejectChannelHandshakeResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REJECTCHANNELHANDSHAKE, throttling_error_codes: THROTTLING_ERRORS_REJECTCHANNELHANDSHAKE}

    # Creates a new program management account for managing partner
    # relationships.
    json_operation create_program_management_account, "CreateProgramManagementAccount", ::AWS::PartnerCentralChannel::CreateProgramManagementAccountRequest, ::AWS::PartnerCentralChannel::CreateProgramManagementAccountResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROGRAMMANAGEMENTACCOUNT, throttling_error_codes: THROTTLING_ERRORS_CREATEPROGRAMMANAGEMENTACCOUNT},
      idempotency_token: true

    # Updates the properties of a program management account.
    json_operation update_program_management_account, "UpdateProgramManagementAccount", ::AWS::PartnerCentralChannel::UpdateProgramManagementAccountRequest, ::AWS::PartnerCentralChannel::UpdateProgramManagementAccountResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROGRAMMANAGEMENTACCOUNT, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROGRAMMANAGEMENTACCOUNT}

    # Deletes a program management account.
    json_operation delete_program_management_account, "DeleteProgramManagementAccount", ::AWS::PartnerCentralChannel::DeleteProgramManagementAccountRequest, ::AWS::PartnerCentralChannel::DeleteProgramManagementAccountResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROGRAMMANAGEMENTACCOUNT, throttling_error_codes: THROTTLING_ERRORS_DELETEPROGRAMMANAGEMENTACCOUNT},
      idempotency_token: true

    # Lists program management accounts based on specified criteria.
    json_operation list_program_management_accounts, "ListProgramManagementAccounts", ::AWS::PartnerCentralChannel::ListProgramManagementAccountsRequest, ::AWS::PartnerCentralChannel::ListProgramManagementAccountsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROGRAMMANAGEMENTACCOUNTS, throttling_error_codes: THROTTLING_ERRORS_LISTPROGRAMMANAGEMENTACCOUNTS}

    # Creates a new partner relationship between accounts.
    json_operation create_relationship, "CreateRelationship", ::AWS::PartnerCentralChannel::CreateRelationshipRequest, ::AWS::PartnerCentralChannel::CreateRelationshipResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERELATIONSHIP, throttling_error_codes: THROTTLING_ERRORS_CREATERELATIONSHIP},
      idempotency_token: true

    # Retrieves details of a specific partner relationship.
    json_operation get_relationship, "GetRelationship", ::AWS::PartnerCentralChannel::GetRelationshipRequest, ::AWS::PartnerCentralChannel::GetRelationshipResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRELATIONSHIP, throttling_error_codes: THROTTLING_ERRORS_GETRELATIONSHIP}

    # Updates the properties of a partner relationship.
    json_operation update_relationship, "UpdateRelationship", ::AWS::PartnerCentralChannel::UpdateRelationshipRequest, ::AWS::PartnerCentralChannel::UpdateRelationshipResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERELATIONSHIP, throttling_error_codes: THROTTLING_ERRORS_UPDATERELATIONSHIP}

    # Deletes a partner relationship.
    json_operation delete_relationship, "DeleteRelationship", ::AWS::PartnerCentralChannel::DeleteRelationshipRequest, ::AWS::PartnerCentralChannel::DeleteRelationshipResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERELATIONSHIP, throttling_error_codes: THROTTLING_ERRORS_DELETERELATIONSHIP},
      idempotency_token: true

    # Lists partner relationships based on specified criteria.
    json_operation list_relationships, "ListRelationships", ::AWS::PartnerCentralChannel::ListRelationshipsRequest, ::AWS::PartnerCentralChannel::ListRelationshipsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTRELATIONSHIPS, throttling_error_codes: THROTTLING_ERRORS_LISTRELATIONSHIPS}

    def list_channel_contracts_pages(input : ListChannelContractsRequest) : ::Iterator(ListChannelContractsResponse)
      Paginators::ListChannelContracts.new(self, input)
    end

    define_kwargs_overload(:list_channel_contracts_pages, ListChannelContractsRequest, ::Iterator(ListChannelContractsResponse))

    def list_channel_contracts_each_item(input : ListChannelContractsRequest) : ::Iterator(ChannelContractSummary)
      list_channel_contracts_pages(input).flat_map do |page|
        page.items || ::Array(ChannelContractSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_contracts_each_item, ListChannelContractsRequest, ::Iterator(ChannelContractSummary))

    def list_channel_handshakes_pages(input : ListChannelHandshakesRequest) : ::Iterator(ListChannelHandshakesResponse)
      Paginators::ListChannelHandshakes.new(self, input)
    end

    define_kwargs_overload(:list_channel_handshakes_pages, ListChannelHandshakesRequest, ::Iterator(ListChannelHandshakesResponse))

    def list_channel_handshakes_each_item(input : ListChannelHandshakesRequest) : ::Iterator(ChannelHandshakeSummary)
      list_channel_handshakes_pages(input).flat_map do |page|
        page.items || ::Array(ChannelHandshakeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_handshakes_each_item, ListChannelHandshakesRequest, ::Iterator(ChannelHandshakeSummary))

    def list_program_management_accounts_pages(input : ListProgramManagementAccountsRequest) : ::Iterator(ListProgramManagementAccountsResponse)
      Paginators::ListProgramManagementAccounts.new(self, input)
    end

    define_kwargs_overload(:list_program_management_accounts_pages, ListProgramManagementAccountsRequest, ::Iterator(ListProgramManagementAccountsResponse))

    def list_program_management_accounts_each_item(input : ListProgramManagementAccountsRequest) : ::Iterator(ProgramManagementAccountSummary)
      list_program_management_accounts_pages(input).flat_map do |page|
        page.items || ::Array(ProgramManagementAccountSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_program_management_accounts_each_item, ListProgramManagementAccountsRequest, ::Iterator(ProgramManagementAccountSummary))

    def list_relationships_pages(input : ListRelationshipsRequest) : ::Iterator(ListRelationshipsResponse)
      Paginators::ListRelationships.new(self, input)
    end

    define_kwargs_overload(:list_relationships_pages, ListRelationshipsRequest, ::Iterator(ListRelationshipsResponse))

    def list_relationships_each_item(input : ListRelationshipsRequest) : ::Iterator(RelationshipSummary)
      list_relationships_pages(input).flat_map do |page|
        page.items || ::Array(RelationshipSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_relationships_each_item, ListRelationshipsRequest, ::Iterator(RelationshipSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_channel_contract, input: CreateChannelContractRequest, output: CreateChannelContractResponse, kind: :request},
      {name: :get_channel_contract, input: GetChannelContractRequest, output: GetChannelContractResponse, kind: :request},
      {name: :list_channel_contracts, input: ListChannelContractsRequest, output: ListChannelContractsResponse, kind: :request},
      {name: :cancel_channel_contract, input: CancelChannelContractRequest, output: CancelChannelContractResponse, kind: :request},
      {name: :create_channel_handshake, input: CreateChannelHandshakeRequest, output: CreateChannelHandshakeResponse, kind: :request},
      {name: :list_channel_handshakes, input: ListChannelHandshakesRequest, output: ListChannelHandshakesResponse, kind: :request},
      {name: :accept_channel_handshake, input: AcceptChannelHandshakeRequest, output: AcceptChannelHandshakeResponse, kind: :request},
      {name: :cancel_channel_handshake, input: CancelChannelHandshakeRequest, output: CancelChannelHandshakeResponse, kind: :request},
      {name: :reject_channel_handshake, input: RejectChannelHandshakeRequest, output: RejectChannelHandshakeResponse, kind: :request},
      {name: :create_program_management_account, input: CreateProgramManagementAccountRequest, output: CreateProgramManagementAccountResponse, kind: :request},
      {name: :update_program_management_account, input: UpdateProgramManagementAccountRequest, output: UpdateProgramManagementAccountResponse, kind: :request},
      {name: :delete_program_management_account, input: DeleteProgramManagementAccountRequest, output: DeleteProgramManagementAccountResponse, kind: :request},
      {name: :list_program_management_accounts, input: ListProgramManagementAccountsRequest, output: ListProgramManagementAccountsResponse, kind: :request},
      {name: :create_relationship, input: CreateRelationshipRequest, output: CreateRelationshipResponse, kind: :request},
      {name: :get_relationship, input: GetRelationshipRequest, output: GetRelationshipResponse, kind: :request},
      {name: :update_relationship, input: UpdateRelationshipRequest, output: UpdateRelationshipResponse, kind: :request},
      {name: :delete_relationship, input: DeleteRelationshipRequest, output: DeleteRelationshipResponse, kind: :request},
      {name: :list_relationships, input: ListRelationshipsRequest, output: ListRelationshipsResponse, kind: :request},
    }
  end
end
