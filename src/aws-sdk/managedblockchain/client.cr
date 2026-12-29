require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ManagedBlockchain
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("managedblockchain", config, sdk_id: "ManagedBlockchain")
    end

    # Creates a new accessor for use with Amazon Managed Blockchain service
    # that supports token based access. The accessor contains information
    # required for token based access.
    rest_operation create_accessor, "CreateAccessor", ::AWS::ManagedBlockchain::CreateAccessorRequest, ::AWS::ManagedBlockchain::CreateAccessorResponse, "POST", "/accessors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceAlreadyExistsException, ResourceLimitExceededException, ThrottlingException, TooManyTagsException],
      idempotency_token: true

    # Creates a member within a Managed Blockchain network.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation create_member, "CreateMember", ::AWS::ManagedBlockchain::CreateMemberRequest, ::AWS::ManagedBlockchain::CreateMemberResponse, "POST", "/networks/{NetworkId}/members", path_shape: "CreateMemberInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceAlreadyExistsException, ResourceLimitExceededException, ResourceNotFoundException, ResourceNotReadyException, ThrottlingException, TooManyTagsException],
      idempotency_token: true

    # Creates a new blockchain network using Amazon Managed Blockchain.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation create_network, "CreateNetwork", ::AWS::ManagedBlockchain::CreateNetworkRequest, ::AWS::ManagedBlockchain::CreateNetworkResponse, "POST", "/networks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceAlreadyExistsException, ResourceLimitExceededException, ThrottlingException, TooManyTagsException],
      idempotency_token: true

    # Creates a node on the specified blockchain network.
    #
    # Applies to Hyperledger Fabric and Ethereum.
    rest_operation create_node, "CreateNode", ::AWS::ManagedBlockchain::CreateNodeRequest, ::AWS::ManagedBlockchain::CreateNodeResponse, "POST", "/networks/{NetworkId}/nodes", path_shape: "CreateNodeInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceAlreadyExistsException, ResourceLimitExceededException, ResourceNotFoundException, ResourceNotReadyException, ThrottlingException, TooManyTagsException],
      idempotency_token: true

    # Creates a proposal for a change to the network that other members of
    # the network can vote on, for example, a proposal to add a new member
    # to the network. Any member can create a proposal.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation create_proposal, "CreateProposal", ::AWS::ManagedBlockchain::CreateProposalRequest, ::AWS::ManagedBlockchain::CreateProposalResponse, "POST", "/networks/{NetworkId}/proposals", path_shape: "CreateProposalInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ResourceNotReadyException, ThrottlingException, TooManyTagsException],
      idempotency_token: true

    # Deletes an accessor that your Amazon Web Services account owns. An
    # accessor object is a container that has the information required for
    # token based access to your Ethereum nodes including, the
    # `BILLING_TOKEN`. After an accessor is deleted, the status of the
    # accessor changes from `AVAILABLE` to `PENDING_DELETION`. An accessor
    # in the `PENDING_DELETION` state can’t be used for new WebSocket
    # requests or HTTP requests. However, WebSocket connections that were
    # initiated while the accessor was in the `AVAILABLE` state remain open
    # until they expire (up to 2 hours).
    rest_operation delete_accessor, "DeleteAccessor", ::AWS::ManagedBlockchain::DeleteAccessorRequest, ::AWS::ManagedBlockchain::DeleteAccessorResponse, "DELETE", "/accessors/{AccessorId}", path_shape: "DeleteAccessorInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Deletes a member. Deleting a member removes the member and all
    # associated resources from the network. `DeleteMember` can only be
    # called for a specified `MemberId` if the principal performing the
    # action is associated with the Amazon Web Services account that owns
    # the member. In all other cases, the `DeleteMember` action is carried
    # out as the result of an approved proposal to remove a member. If
    # `MemberId` is the last member in a network specified by the last
    # Amazon Web Services account, the network is deleted also.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation delete_member, "DeleteMember", ::AWS::ManagedBlockchain::DeleteMemberRequest, ::AWS::ManagedBlockchain::DeleteMemberResponse, "DELETE", "/networks/{NetworkId}/members/{MemberId}", path_shape: "DeleteMemberInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ResourceNotReadyException, ThrottlingException]

    # Deletes a node that your Amazon Web Services account owns. All data on
    # the node is lost and cannot be recovered.
    #
    # Applies to Hyperledger Fabric and Ethereum.
    rest_operation delete_node, "DeleteNode", ::AWS::ManagedBlockchain::DeleteNodeRequest, ::AWS::ManagedBlockchain::DeleteNodeResponse, "DELETE", "/networks/{NetworkId}/nodes/{NodeId}", path_shape: "DeleteNodeInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ResourceNotReadyException, ThrottlingException]

    # Returns detailed information about an accessor. An accessor object is
    # a container that has the information required for token based access
    # to your Ethereum nodes.
    rest_operation get_accessor, "GetAccessor", ::AWS::ManagedBlockchain::GetAccessorRequest, ::AWS::ManagedBlockchain::GetAccessorResponse, "GET", "/accessors/{AccessorId}", path_shape: "GetAccessorInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns detailed information about a member.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation get_member, "GetMember", ::AWS::ManagedBlockchain::GetMemberRequest, ::AWS::ManagedBlockchain::GetMemberResponse, "GET", "/networks/{NetworkId}/members/{MemberId}", path_shape: "GetMemberInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns detailed information about a network.
    #
    # Applies to Hyperledger Fabric and Ethereum.
    rest_operation get_network, "GetNetwork", ::AWS::ManagedBlockchain::GetNetworkRequest, ::AWS::ManagedBlockchain::GetNetworkResponse, "GET", "/networks/{NetworkId}", path_shape: "GetNetworkInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns detailed information about a node.
    #
    # Applies to Hyperledger Fabric and Ethereum.
    rest_operation get_node, "GetNode", ::AWS::ManagedBlockchain::GetNodeRequest, ::AWS::ManagedBlockchain::GetNodeResponse, "GET", "/networks/{NetworkId}/nodes/{NodeId}", path_shape: "GetNodeInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns detailed information about a proposal.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation get_proposal, "GetProposal", ::AWS::ManagedBlockchain::GetProposalRequest, ::AWS::ManagedBlockchain::GetProposalResponse, "GET", "/networks/{NetworkId}/proposals/{ProposalId}", path_shape: "GetProposalInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of the accessors and their properties. Accessor objects
    # are containers that have the information required for token based
    # access to your Ethereum nodes.
    rest_operation list_accessors, "ListAccessors", ::AWS::ManagedBlockchain::ListAccessorsRequest, ::AWS::ManagedBlockchain::ListAccessorsResponse, "GET", "/accessors",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ThrottlingException]

    # Returns a list of all invitations for the current Amazon Web Services
    # account.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation list_invitations, "ListInvitations", ::AWS::ManagedBlockchain::ListInvitationsRequest, ::AWS::ManagedBlockchain::ListInvitationsResponse, "GET", "/invitations",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceLimitExceededException, ResourceNotFoundException, ThrottlingException]

    # Returns a list of the members in a network and properties of their
    # configurations.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation list_members, "ListMembers", ::AWS::ManagedBlockchain::ListMembersRequest, ::AWS::ManagedBlockchain::ListMembersResponse, "GET", "/networks/{NetworkId}/members", path_shape: "ListMembersInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ThrottlingException]

    # Returns information about the networks in which the current Amazon Web
    # Services account participates.
    #
    # Applies to Hyperledger Fabric and Ethereum.
    rest_operation list_networks, "ListNetworks", ::AWS::ManagedBlockchain::ListNetworksRequest, ::AWS::ManagedBlockchain::ListNetworksResponse, "GET", "/networks",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ThrottlingException]

    # Returns information about the nodes within a network.
    #
    # Applies to Hyperledger Fabric and Ethereum.
    rest_operation list_nodes, "ListNodes", ::AWS::ManagedBlockchain::ListNodesRequest, ::AWS::ManagedBlockchain::ListNodesResponse, "GET", "/networks/{NetworkId}/nodes", path_shape: "ListNodesInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ThrottlingException]

    # Returns a list of proposals for the network.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation list_proposals, "ListProposals", ::AWS::ManagedBlockchain::ListProposalsRequest, ::AWS::ManagedBlockchain::ListProposalsResponse, "GET", "/networks/{NetworkId}/proposals", path_shape: "ListProposalsInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Returns the list of votes for a specified proposal, including the
    # value of each vote and the unique identifier of the member that cast
    # the vote.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation list_proposal_votes, "ListProposalVotes", ::AWS::ManagedBlockchain::ListProposalVotesRequest, ::AWS::ManagedBlockchain::ListProposalVotesResponse, "GET", "/networks/{NetworkId}/proposals/{ProposalId}/votes", path_shape: "ListProposalVotesInput",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ThrottlingException]

    # Returns a list of tags for the specified resource. Each tag consists
    # of a key and optional value.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ManagedBlockchain::ListTagsForResourceRequest, ::AWS::ManagedBlockchain::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ResourceNotReadyException]

    # Rejects an invitation to join a network. This action can be called by
    # a principal in an Amazon Web Services account that has received an
    # invitation to create a member and join a network.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation reject_invitation, "RejectInvitation", ::AWS::ManagedBlockchain::RejectInvitationRequest, ::AWS::ManagedBlockchain::RejectInvitationResponse, "DELETE", "/invitations/{InvitationId}", path_shape: "RejectInvitationInput",
      errors: [AccessDeniedException, IllegalActionException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Adds or overwrites the specified tags for the specified Amazon Managed
    # Blockchain resource. Each tag consists of a key and optional value.
    #
    # When you specify a tag key that already exists, the tag value is
    # overwritten with the new value. Use `UntagResource` to remove tag
    # keys.
    #
    # A resource can have up to 50 tags. If you try to create more than 50
    # tags for a resource, your request fails and returns an error.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    rest_operation tag_resource, "TagResource", ::AWS::ManagedBlockchain::TagResourceRequest, ::AWS::ManagedBlockchain::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ResourceNotReadyException, TooManyTagsException]

    # Removes the specified tags from the Amazon Managed Blockchain
    # resource.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    rest_operation untag_resource, "UntagResource", ::AWS::ManagedBlockchain::UntagResourceRequest, ::AWS::ManagedBlockchain::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ResourceNotReadyException]

    # Updates a member configuration with new parameters.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation update_member, "UpdateMember", ::AWS::ManagedBlockchain::UpdateMemberRequest, ::AWS::ManagedBlockchain::UpdateMemberResponse, "PATCH", "/networks/{NetworkId}/members/{MemberId}", path_shape: "UpdateMemberInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Updates a node configuration with new parameters.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation update_node, "UpdateNode", ::AWS::ManagedBlockchain::UpdateNodeRequest, ::AWS::ManagedBlockchain::UpdateNodeResponse, "PATCH", "/networks/{NetworkId}/nodes/{NodeId}", path_shape: "UpdateNodeInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    # Casts a vote for a specified `ProposalId` on behalf of a member. The
    # member to vote as, specified by `VoterMemberId`, must be in the same
    # Amazon Web Services account as the principal that calls the action.
    #
    # Applies only to Hyperledger Fabric.
    rest_operation vote_on_proposal, "VoteOnProposal", ::AWS::ManagedBlockchain::VoteOnProposalRequest, ::AWS::ManagedBlockchain::VoteOnProposalResponse, "POST", "/networks/{NetworkId}/proposals/{ProposalId}/votes", path_shape: "VoteOnProposalInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, IllegalActionException, InternalServiceErrorException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    def list_accessors_pages(input : ListAccessorsRequest) : ::Iterator(ListAccessorsResponse)
      Paginators::ListAccessors.new(self, input)
    end

    define_kwargs_overload(:list_accessors_pages, ListAccessorsRequest, ::Iterator(ListAccessorsResponse))

    def list_accessors_each_item(input : ListAccessorsRequest) : ::Iterator(AccessorSummary)
      list_accessors_pages(input).flat_map do |page|
        page.accessors || ::Array(AccessorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accessors_each_item, ListAccessorsRequest, ::Iterator(AccessorSummary))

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

    def list_members_pages(input : ListMembersRequest) : ::Iterator(ListMembersResponse)
      Paginators::ListMembers.new(self, input)
    end

    define_kwargs_overload(:list_members_pages, ListMembersRequest, ::Iterator(ListMembersResponse))

    def list_members_each_item(input : ListMembersRequest) : ::Iterator(MemberSummary)
      list_members_pages(input).flat_map do |page|
        page.members || ::Array(MemberSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_members_each_item, ListMembersRequest, ::Iterator(MemberSummary))

    def list_networks_pages(input : ListNetworksRequest) : ::Iterator(ListNetworksResponse)
      Paginators::ListNetworks.new(self, input)
    end

    define_kwargs_overload(:list_networks_pages, ListNetworksRequest, ::Iterator(ListNetworksResponse))

    def list_networks_each_item(input : ListNetworksRequest) : ::Iterator(NetworkSummary)
      list_networks_pages(input).flat_map do |page|
        page.networks || ::Array(NetworkSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_networks_each_item, ListNetworksRequest, ::Iterator(NetworkSummary))

    def list_nodes_pages(input : ListNodesRequest) : ::Iterator(ListNodesResponse)
      Paginators::ListNodes.new(self, input)
    end

    define_kwargs_overload(:list_nodes_pages, ListNodesRequest, ::Iterator(ListNodesResponse))

    def list_nodes_each_item(input : ListNodesRequest) : ::Iterator(NodeSummary)
      list_nodes_pages(input).flat_map do |page|
        page.nodes || ::Array(NodeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_nodes_each_item, ListNodesRequest, ::Iterator(NodeSummary))

    def list_proposals_pages(input : ListProposalsRequest) : ::Iterator(ListProposalsResponse)
      Paginators::ListProposals.new(self, input)
    end

    define_kwargs_overload(:list_proposals_pages, ListProposalsRequest, ::Iterator(ListProposalsResponse))

    def list_proposals_each_item(input : ListProposalsRequest) : ::Iterator(ProposalSummary)
      list_proposals_pages(input).flat_map do |page|
        page.proposals || ::Array(ProposalSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_proposals_each_item, ListProposalsRequest, ::Iterator(ProposalSummary))

    def list_proposal_votes_pages(input : ListProposalVotesRequest) : ::Iterator(ListProposalVotesResponse)
      Paginators::ListProposalVotes.new(self, input)
    end

    define_kwargs_overload(:list_proposal_votes_pages, ListProposalVotesRequest, ::Iterator(ListProposalVotesResponse))

    def list_proposal_votes_each_item(input : ListProposalVotesRequest) : ::Iterator(VoteSummary)
      list_proposal_votes_pages(input).flat_map do |page|
        page.proposal_votes || ::Array(VoteSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_proposal_votes_each_item, ListProposalVotesRequest, ::Iterator(VoteSummary))
    OPERATIONS = {
      {name: :create_accessor, input: CreateAccessorRequest, output: CreateAccessorResponse, kind: :request},
      {name: :create_member, input: CreateMemberRequest, output: CreateMemberResponse, kind: :request},
      {name: :create_network, input: CreateNetworkRequest, output: CreateNetworkResponse, kind: :request},
      {name: :create_node, input: CreateNodeRequest, output: CreateNodeResponse, kind: :request},
      {name: :create_proposal, input: CreateProposalRequest, output: CreateProposalResponse, kind: :request},
      {name: :delete_accessor, input: DeleteAccessorRequest, output: DeleteAccessorResponse, kind: :request},
      {name: :delete_member, input: DeleteMemberRequest, output: DeleteMemberResponse, kind: :request},
      {name: :delete_node, input: DeleteNodeRequest, output: DeleteNodeResponse, kind: :request},
      {name: :get_accessor, input: GetAccessorRequest, output: GetAccessorResponse, kind: :request},
      {name: :get_member, input: GetMemberRequest, output: GetMemberResponse, kind: :request},
      {name: :get_network, input: GetNetworkRequest, output: GetNetworkResponse, kind: :request},
      {name: :get_node, input: GetNodeRequest, output: GetNodeResponse, kind: :request},
      {name: :get_proposal, input: GetProposalRequest, output: GetProposalResponse, kind: :request},
      {name: :list_accessors, input: ListAccessorsRequest, output: ListAccessorsResponse, kind: :request},
      {name: :list_invitations, input: ListInvitationsRequest, output: ListInvitationsResponse, kind: :request},
      {name: :list_members, input: ListMembersRequest, output: ListMembersResponse, kind: :request},
      {name: :list_networks, input: ListNetworksRequest, output: ListNetworksResponse, kind: :request},
      {name: :list_nodes, input: ListNodesRequest, output: ListNodesResponse, kind: :request},
      {name: :list_proposals, input: ListProposalsRequest, output: ListProposalsResponse, kind: :request},
      {name: :list_proposal_votes, input: ListProposalVotesRequest, output: ListProposalVotesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :reject_invitation, input: RejectInvitationRequest, output: RejectInvitationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_member, input: UpdateMemberRequest, output: UpdateMemberResponse, kind: :request},
      {name: :update_node, input: UpdateNodeRequest, output: UpdateNodeResponse, kind: :request},
      {name: :vote_on_proposal, input: VoteOnProposalRequest, output: VoteOnProposalResponse, kind: :request},
    }
  end
end
