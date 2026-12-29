require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ManagedBlockchain
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # The properties of the Accessor.
  class Accessor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the accessor.
    member id : ::String, "Id"

    # The type of the accessor.
    #
    # **Note:**
    #
    # Currently, accessor type is restricted to `BILLING_TOKEN`.
    member type_ : (AWS::ManagedBlockchain::AccessorType | ::String), "Type", converter: AWS::ManagedBlockchain::Converters::AccessorType

    # The billing token is a property of the Accessor. Use this token to
    # when making calls to the blockchain network. The billing token is used
    # to track your accessor token for billing requests.
    member billing_token : ::String, "BillingToken"

    # The current status of the accessor.
    member status : (AWS::ManagedBlockchain::AccessorStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::AccessorStatus

    # The creation date and time of the accessor.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the accessor. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    # The tags assigned to the Accessor.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # The blockchain network that the Accessor token is created for.
    member network_type : (AWS::ManagedBlockchain::AccessorNetworkType | ::String), "NetworkType", converter: AWS::ManagedBlockchain::Converters::AccessorNetworkType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::AccessorNetworkType, AccessorNetworkType,
    {EthereumGoerli, "ETHEREUM_GOERLI", ""},
    {EthereumMainnet, "ETHEREUM_MAINNET", ""},
    {EthereumMainnetAndGoerli, "ETHEREUM_MAINNET_AND_GOERLI", ""},
    {PolygonMainnet, "POLYGON_MAINNET", ""},
    {PolygonMumbai, "POLYGON_MUMBAI", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::AccessorStatus, AccessorStatus,
    {Available, "AVAILABLE", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {Deleted, "DELETED", ""},
  )

  # A summary of accessor properties.
  class AccessorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the accessor.
    member id : ::String, "Id"

    # The type of the accessor.
    #
    # **Note:**
    #
    # Currently accessor type is restricted to `BILLING_TOKEN`.
    member type_ : (AWS::ManagedBlockchain::AccessorType | ::String), "Type", converter: AWS::ManagedBlockchain::Converters::AccessorType

    # The current status of the accessor.
    member status : (AWS::ManagedBlockchain::AccessorStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::AccessorStatus

    # The creation date and time of the accessor.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the accessor. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    # The blockchain network that the Accessor token is created for.
    member network_type : (AWS::ManagedBlockchain::AccessorNetworkType | ::String), "NetworkType", converter: AWS::ManagedBlockchain::Converters::AccessorNetworkType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::AccessorType, AccessorType,
    {BillingToken, "BILLING_TOKEN", ""},
  )

  # A policy type that defines the voting rules for the network. The rules
  # decide if a proposal is approved. Approval may be based on criteria such
  # as the percentage of `YES` votes and the duration of the proposal. The
  # policy applies to all proposals and is specified when the network is
  # created.
  #
  # Applies only to Hyperledger Fabric.
  class ApprovalThresholdPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The percentage of votes among all members that must be `YES` for a
    # proposal to be approved. For example, a `ThresholdPercentage` value of
    # `50` indicates 50%. The `ThresholdComparator` determines the precise
    # comparison. If a `ThresholdPercentage` value of `50` is specified on a
    # network with 10 members, along with a `ThresholdComparator` value of
    # `GREATER_THAN`, this indicates that 6 `YES` votes are required for the
    # proposal to be approved.
    member threshold_percentage : ::Int32, "ThresholdPercentage"

    # The duration from the time that a proposal is created until it
    # expires. If members cast neither the required number of `YES` votes to
    # approve the proposal nor the number of `NO` votes required to reject
    # it before the duration expires, the proposal is `EXPIRED` and
    # `ProposalActions` aren't carried out.
    member proposal_duration_in_hours : ::Int32, "ProposalDurationInHours"

    # Determines whether the vote percentage must be greater than the
    # `ThresholdPercentage` or must be greater than or equal to the
    # `ThresholdPercentage` to be approved.
    member threshold_comparator : (AWS::ManagedBlockchain::ThresholdComparator | ::String), "ThresholdComparator", converter: AWS::ManagedBlockchain::Converters::ThresholdComparator

    define_shape_methods
  end

  class CreateAccessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This is a unique, case-sensitive identifier that you provide to ensure
    # the idempotency of the operation. An idempotent operation completes no
    # more than once. This identifier is required only if you make a service
    # request directly using an HTTP client. It is generated automatically
    # if you use an Amazon Web Services SDK or the Amazon Web Services CLI.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # **Required.**
    # The type of accessor.
    #
    # **Note:**
    #
    # Currently, accessor type is restricted to `BILLING_TOKEN`.
    member accessor_type : (AWS::ManagedBlockchain::AccessorType | ::String), "AccessorType", converter: AWS::ManagedBlockchain::Converters::AccessorType, required: true

    # Tags to assign to the Accessor.
    #
    # Each tag consists of a key and an optional value. You can specify
    # multiple key-value pairs in a single request with an overall maximum
    # of 50 tags allowed per resource.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # The blockchain network that the `Accessor` token is created for.
    #
    # **Note:**
    #
    # - Use the actual `networkType` value for the blockchain network that
    #   you are creating the `Accessor` token for.
    # - With the shut down of the *Ethereum Goerli* and *Polygon Mumbai
    #   Testnet* networks the following `networkType` values are no longer
    #   available for selection and use. `ETHEREUM_MAINNET_AND_GOERLI`
    # - `ETHEREUM_GOERLI`
    # - `POLYGON_MUMBAI`
    #
    # However, your existing `Accessor` tokens with these `networkType`
    # values will remain unchanged.
    member network_type : (AWS::ManagedBlockchain::AccessorNetworkType | ::String), "NetworkType", converter: AWS::ManagedBlockchain::Converters::AccessorNetworkType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the accessor.
    member accessor_id : ::String, "AccessorId"

    # The billing token is a property of the Accessor. Use this token to
    # when making calls to the blockchain network. The billing token is used
    # to track your accessor token for billing requests.
    member billing_token : ::String, "BillingToken"

    # The blockchain network that the accessor token is created for.
    member network_type : (AWS::ManagedBlockchain::AccessorNetworkType | ::String), "NetworkType", converter: AWS::ManagedBlockchain::Converters::AccessorNetworkType

    define_shape_methods
  end

  class CreateMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the operation. An idempotent operation completes no
    # more than one time. This identifier is required only if you make a
    # service request directly using an HTTP client. It is generated
    # automatically if you use an Amazon Web Services SDK or the CLI.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # **Required.**
    # The unique identifier of the invitation that is sent to the member to
    # join the network.
    member invitation_id : ::String, "InvitationId", required: true

    # **Required.**
    # The unique identifier of the network in which the member is created.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # **Required.**
    # Member configuration parameters.
    member member_configuration : AWS::ManagedBlockchain::MemberConfiguration, "MemberConfiguration", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_request_token="
      @client_request_token.inspect(io)
      io << ", invitation_id="
      @invitation_id.inspect(io)
      io << ", network_id="
      @network_id.inspect(io)
      io << ", member_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the member.
    member member_id : ::String, "MemberId"

    define_shape_methods
  end

  class CreateNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This is a unique, case-sensitive identifier that you provide to ensure
    # the idempotency of the operation. An idempotent operation completes no
    # more than once. This identifier is required only if you make a service
    # request directly using an HTTP client. It is generated automatically
    # if you use an Amazon Web Services SDK or the Amazon Web Services CLI.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # **Required.**
    # The name of the network.
    member name : ::String, "Name", required: true

    # An optional description for the network.
    member description : ::String, "Description"

    # **Required.**
    # The blockchain framework that the network uses.
    member framework : (AWS::ManagedBlockchain::Framework | ::String), "Framework", converter: AWS::ManagedBlockchain::Converters::Framework, required: true

    # **Required.**
    # The version of the blockchain framework that the network uses.
    member framework_version : ::String, "FrameworkVersion", required: true

    # Configuration properties of the blockchain framework relevant to the
    # network configuration.
    member framework_configuration : AWS::ManagedBlockchain::NetworkFrameworkConfiguration, "FrameworkConfiguration"

    # **Required.**
    # The voting rules used by the network to determine if a proposal is
    # approved.
    member voting_policy : AWS::ManagedBlockchain::VotingPolicy, "VotingPolicy", required: true

    # **Required.**
    # Configuration properties for the first member within the network.
    member member_configuration : AWS::ManagedBlockchain::MemberConfiguration, "MemberConfiguration", required: true

    # Tags to assign to the network.
    #
    # Each tag consists of a key and an optional value. You can specify
    # multiple key-value pairs in a single request with an overall maximum
    # of 50 tags allowed per resource.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_request_token="
      @client_request_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", framework_version="
      @framework_version.inspect(io)
      io << ", framework_configuration="
      @framework_configuration.inspect(io)
      io << ", voting_policy="
      @voting_policy.inspect(io)
      io << ", member_configuration="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the network.
    member network_id : ::String, "NetworkId"

    # The unique identifier for the first member within the network.
    member member_id : ::String, "MemberId"

    define_shape_methods
  end

  class CreateNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the operation. An idempotent operation completes no
    # more than one time. This identifier is required only if you make a
    # service request directly using an HTTP client. It is generated
    # automatically if you use an Amazon Web Services SDK or the CLI.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # **Required.**
    # The unique identifier of the network for the node.
    #
    # Ethereum public networks have the following `NetworkId`s:
    #
    # - `n-ethereum-mainnet`
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # The unique identifier of the member that owns this node.
    #
    # Applies only to Hyperledger Fabric.
    member member_id : ::String, "MemberId"

    # **Required.**
    # The properties of a node configuration.
    member node_configuration : AWS::ManagedBlockchain::NodeConfiguration, "NodeConfiguration", required: true

    # Tags to assign to the node.
    #
    # Each tag consists of a key and an optional value. You can specify
    # multiple key-value pairs in a single request with an overall maximum
    # of 50 tags allowed per resource.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the node.
    member node_id : ::String, "NodeId"

    define_shape_methods
  end

  class CreateProposalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the operation. An idempotent operation completes no
    # more than one time. This identifier is required only if you make a
    # service request directly using an HTTP client. It is generated
    # automatically if you use an Amazon Web Services SDK or the CLI.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # **Required.**
    # The unique identifier of the network for which the proposal is made.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # **Required.**
    # The unique identifier of the member that is creating the proposal.
    # This identifier is especially useful for identifying the member making
    # the proposal when multiple members exist in a single Amazon Web
    # Services account.
    member member_id : ::String, "MemberId", required: true

    # **Required.**
    # The type of actions proposed, such as inviting a member or removing a
    # member. The types of `Actions` in a proposal are mutually exclusive.
    # For example, a proposal with `Invitations` actions cannot also contain
    # `Removals` actions.
    member actions : AWS::ManagedBlockchain::ProposalActions, "Actions", required: true

    # A description for the proposal that is visible to voting members, for
    # example, "Proposal to add Example Corp. as member."
    member description : ::String, "Description"

    # Tags to assign to the proposal.
    #
    # Each tag consists of a key and an optional value. You can specify
    # multiple key-value pairs in a single request with an overall maximum
    # of 50 tags allowed per resource.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProposalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the proposal.
    member proposal_id : ::String, "ProposalId"

    define_shape_methods
  end

  class DeleteAccessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the accessor.
    member accessor_id : ::String, "AccessorId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccessorId"}

    define_shape_methods
  end

  class DeleteAccessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network from which the member is removed.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # **Required.**
    # The unique identifier of the member to remove.
    member member_id : ::String, "MemberId", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberId"}

    define_shape_methods
  end

  class DeleteMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network that the node is on.
    #
    # Ethereum public networks have the following `NetworkId`s:
    #
    # - `n-ethereum-mainnet`
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # The unique identifier of the member that owns this node.
    #
    # Applies only to Hyperledger Fabric and is required for Hyperledger
    # Fabric.
    member member_id : ::String, "MemberId", ignore_serialize: true, http: {location: :query, wire: "memberId"}

    # **Required.**
    # The unique identifier of the node.
    member node_id : ::String, "NodeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeId"}

    define_shape_methods
  end

  class DeleteNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::Edition, Edition,
    {Starter, "STARTER", ""},
    {Standard, "STANDARD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::Framework, Framework,
    {HyperledgerFabric, "HYPERLEDGER_FABRIC", ""},
    {Ethereum, "ETHEREUM", ""},
  )

  class GetAccessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the accessor.
    member accessor_id : ::String, "AccessorId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccessorId"}

    define_shape_methods
  end

  class GetAccessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The properties of the accessor.
    member accessor : AWS::ManagedBlockchain::Accessor, "Accessor"

    define_shape_methods
  end

  class GetMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network to which the member belongs.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # **Required.**
    # The unique identifier of the member.
    member member_id : ::String, "MemberId", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberId"}

    define_shape_methods
  end

  class GetMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The properties of a member.
    member member : AWS::ManagedBlockchain::Member, "Member"

    define_shape_methods
  end

  class GetNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network to get information about.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    define_shape_methods
  end

  class GetNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object containing network configuration parameters.
    member network : AWS::ManagedBlockchain::Network, "Network"

    define_shape_methods
  end

  class GetNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network that the node is on.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # The unique identifier of the member that owns the node.
    #
    # Applies only to Hyperledger Fabric and is required for Hyperledger
    # Fabric.
    member member_id : ::String, "MemberId", ignore_serialize: true, http: {location: :query, wire: "memberId"}

    # **Required.**
    # The unique identifier of the node.
    member node_id : ::String, "NodeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeId"}

    define_shape_methods
  end

  class GetNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Properties of the node configuration.
    member node : AWS::ManagedBlockchain::Node, "Node"

    define_shape_methods
  end

  class GetProposalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network for which the proposal is made.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # **Required.**
    # The unique identifier of the proposal.
    member proposal_id : ::String, "ProposalId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProposalId"}

    define_shape_methods
  end

  class GetProposalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a proposal.
    member proposal : AWS::ManagedBlockchain::Proposal, "Proposal"

    define_shape_methods
  end

  struct IllegalActionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  class IllegalActionException < ServiceError
    json_error IllegalActionExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalServiceErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure.
  class InternalServiceErrorException < ServiceError
    json_error InternalServiceErrorExceptionPayload
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The action or operation requested is invalid. Verify that the action is
  # typed correctly.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  # An invitation to an Amazon Web Services account to create a member and
  # join the network.
  #
  # Applies only to Hyperledger Fabric.
  class Invitation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the invitation.
    member invitation_id : ::String, "InvitationId"

    # The date and time that the invitation was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the invitation expires. This is the
    # `CreationDate` plus the `ProposalDurationInHours` that is specified in
    # the `ProposalThresholdPolicy`. After this date and time, the invitee
    # can no longer create a member and join the network using this
    # `InvitationId`.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::DateTimeStringConverter

    # The status of the invitation:
    #
    # - `PENDING` - The invitee hasn't created a member to join the network,
    #   and the invitation hasn't yet expired.
    # - `ACCEPTING` - The invitee has begun creating a member, and creation
    #   hasn't yet completed.
    # - `ACCEPTED` - The invitee created a member and joined the network
    #   using the `InvitationID`.
    # - `REJECTED` - The invitee rejected the invitation.
    # - `EXPIRED` - The invitee neither created a member nor rejected the
    #   invitation before the `ExpirationDate`.
    member status : (AWS::ManagedBlockchain::InvitationStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::InvitationStatus

    member network_summary : AWS::ManagedBlockchain::NetworkSummary, "NetworkSummary"

    # The Amazon Resource Name (ARN) of the invitation. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::InvitationStatus, InvitationStatus,
    {Pending, "PENDING", ""},
    {Accepted, "ACCEPTED", ""},
    {Accepting, "ACCEPTING", ""},
    {Rejected, "REJECTED", ""},
    {Expired, "EXPIRED", ""},
  )

  # An action to invite a specific Amazon Web Services account to create a
  # member and join the network. The `InviteAction` is carried out when a
  # `Proposal` is `APPROVED`.
  #
  # Applies only to Hyperledger Fabric.
  class InviteAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services account ID to invite.
    member principal : ::String, "Principal", required: true

    define_shape_methods
  end

  class ListAccessorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of accessors to list.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The blockchain network that the `Accessor` token is created for.
    #
    # **Note:**
    #
    # Use the value `ETHEREUM_MAINNET_AND_GOERLI` for all existing
    # `Accessors` tokens that were created before the `networkType` property
    # was introduced.
    member network_type : (AWS::ManagedBlockchain::AccessorNetworkType | ::String), "NetworkType", converter: AWS::ManagedBlockchain::Converters::AccessorNetworkType, ignore_serialize: true, http: {location: :query, wire: "networkType"}

    define_shape_methods
  end

  class ListAccessorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of AccessorSummary objects that contain configuration
    # properties for each accessor.
    member accessors : ::Array(AWS::ManagedBlockchain::AccessorSummary), "Accessors"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of invitations to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The invitations for the network.
    member invitations : ::Array(AWS::ManagedBlockchain::Invitation), "Invitations"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network for which to list members.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # The optional name of the member to list.
    member name : ::String, "Name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # An optional status specifier. If provided, only members currently in
    # this status are listed.
    member status : (AWS::ManagedBlockchain::MemberStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::MemberStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # An optional Boolean value. If provided, the request is limited either
    # to members that the current Amazon Web Services account owns (`true`)
    # or that other Amazon Web Services accountsn own (`false`). If omitted,
    # all members are listed.
    member is_owned : ::Bool, "IsOwned", ignore_serialize: true, http: {location: :query, wire: "isOwned"}

    # The maximum number of members to return in the request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `MemberSummary` objects. Each object contains details
    # about a network member.
    member members : ::Array(AWS::ManagedBlockchain::MemberSummary), "Members"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNetworksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the network.
    member name : ::String, "Name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # An optional framework specifier. If provided, only networks of this
    # framework type are listed.
    member framework : (AWS::ManagedBlockchain::Framework | ::String), "Framework", converter: AWS::ManagedBlockchain::Converters::Framework, ignore_serialize: true, http: {location: :query, wire: "framework"}

    # An optional status specifier. If provided, only networks currently in
    # this status are listed.
    #
    # Applies only to Hyperledger Fabric.
    member status : (AWS::ManagedBlockchain::NetworkStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::NetworkStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of networks to list.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNetworksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `NetworkSummary` objects that contain configuration
    # properties for each network.
    member networks : ::Array(AWS::ManagedBlockchain::NetworkSummary), "Networks"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNodesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network for which to list nodes.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # The unique identifier of the member who owns the nodes to list.
    #
    # Applies only to Hyperledger Fabric and is required for Hyperledger
    # Fabric.
    member member_id : ::String, "MemberId", ignore_serialize: true, http: {location: :query, wire: "memberId"}

    # An optional status specifier. If provided, only nodes currently in
    # this status are listed.
    member status : (AWS::ManagedBlockchain::NodeStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::NodeStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of nodes to list.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNodesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `NodeSummary` objects that contain configuration
    # properties for each node.
    member nodes : ::Array(AWS::ManagedBlockchain::NodeSummary), "Nodes"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProposalVotesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # **Required.**
    # The unique identifier of the proposal.
    member proposal_id : ::String, "ProposalId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProposalId"}

    # The maximum number of votes to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListProposalVotesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of votes.
    member proposal_votes : ::Array(AWS::ManagedBlockchain::VoteSummary), "ProposalVotes"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProposalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # The maximum number of proposals to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListProposalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary of each proposal made on the network.
    member proposals : ::Array(AWS::ManagedBlockchain::ProposalSummary), "Proposals"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags assigned to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # A configuration for logging events.
  class LogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether logging is enabled.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # A collection of log configurations.
  class LogConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Parameters for publishing logs to Amazon CloudWatch Logs.
    member cloudwatch : AWS::ManagedBlockchain::LogConfiguration, "Cloudwatch"

    define_shape_methods
  end

  # Member configuration properties.
  #
  # Applies only to Hyperledger Fabric.
  class Member
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the network to which the member belongs.
    member network_id : ::String, "NetworkId"

    # The unique identifier of the member.
    member id : ::String, "Id"

    # The name of the member.
    member name : ::String, "Name"

    # An optional description for the member.
    member description : ::String, "Description"

    # Attributes relevant to a member for the blockchain framework that the
    # Managed Blockchain network uses.
    member framework_attributes : AWS::ManagedBlockchain::MemberFrameworkAttributes, "FrameworkAttributes"

    # Configuration properties for logging events associated with a member.
    member log_publishing_configuration : AWS::ManagedBlockchain::MemberLogPublishingConfiguration, "LogPublishingConfiguration"

    # The status of a member.
    #
    # - `CREATING` - The Amazon Web Services account is in the process of
    #   creating a member.
    # - `AVAILABLE` - The member has been created and can participate in the
    #   network.
    # - `CREATE_FAILED` - The Amazon Web Services account attempted to
    #   create a member and creation failed.
    # - `UPDATING` - The member is in the process of being updated.
    # - `DELETING` - The member and all associated resources are in the
    #   process of being deleted. Either the Amazon Web Services account
    #   that owns the member deleted it, or the member is being deleted as
    #   the result of an `APPROVED` `PROPOSAL` to remove the member.
    # - `DELETED` - The member can no longer participate on the network and
    #   all associated resources are deleted. Either the Amazon Web Services
    #   account that owns the member deleted it, or the member is being
    #   deleted as the result of an `APPROVED` `PROPOSAL` to remove the
    #   member.
    # - `INACCESSIBLE_ENCRYPTION_KEY` - The member is impaired and might not
    #   function as expected because it cannot access the specified customer
    #   managed key in KMS for encryption at rest. Either the KMS key was
    #   disabled or deleted, or the grants on the key were revoked. The
    #   effect of disabling or deleting a key or of revoking a grant isn't
    #   immediate. It might take some time for the member resource to
    #   discover that the key is inaccessible. When a resource is in this
    #   state, we recommend deleting and recreating the resource.
    member status : (AWS::ManagedBlockchain::MemberStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::MemberStatus

    # The date and time that the member was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # Tags assigned to the member. Tags consist of a key and optional value.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Resource Name (ARN) of the member. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the customer managed key in Key
    # Management Service (KMS) that the member uses for encryption at rest.
    # If the value of this parameter is `"AWS Owned KMS Key"`, the member
    # uses an Amazon Web Services owned KMS key for encryption. This
    # parameter is inherited by the nodes that this member owns.
    #
    # For more information, see [Encryption at
    # Rest](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/managed-blockchain-encryption-at-rest.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # Configuration properties of the member.
  #
  # Applies only to Hyperledger Fabric.
  class MemberConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the member.
    member name : ::String, "Name", required: true

    # **Required.**
    # Configuration properties of the blockchain framework relevant to the
    # member.
    member framework_configuration : AWS::ManagedBlockchain::MemberFrameworkConfiguration, "FrameworkConfiguration", required: true

    # An optional description of the member.
    member description : ::String, "Description"

    # Configuration properties for logging events associated with a member
    # of a Managed Blockchain network.
    member log_publishing_configuration : AWS::ManagedBlockchain::MemberLogPublishingConfiguration, "LogPublishingConfiguration"

    # Tags assigned to the member. Tags consist of a key and optional value.
    #
    # When specifying tags during creation, you can specify multiple
    # key-value pairs in a single request, with an overall maximum of 50
    # tags added to each resource.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Resource Name (ARN) of the customer managed key in Key
    # Management Service (KMS) to use for encryption at rest in the member.
    # This parameter is inherited by any nodes that this member creates. For
    # more information, see [Encryption at
    # Rest](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/managed-blockchain-encryption-at-rest.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    #
    # Use one of the following options to specify this parameter:
    #
    # - **Undefined or empty string** - By default, use an KMS key that is
    #   owned and managed by Amazon Web Services on your behalf.
    # - **A valid symmetric customer managed KMS key** - Use the specified
    #   KMS key in your account that you create, own, and manage. Amazon
    #   Managed Blockchain doesn't support asymmetric keys. For more
    #   information, see [Using symmetric and asymmetric
    #   keys](https://docs.aws.amazon.com/kms/latest/developerguide/symmetric-asymmetric.html)
    #   in the *Key Management Service Developer Guide*. The following is an
    #   example of a KMS key ARN:
    #   `arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", framework_configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", log_publishing_configuration="
      @log_publishing_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ">"
    end
  end

  # Attributes of Hyperledger Fabric for a member in a Managed Blockchain
  # network using the Hyperledger Fabric framework.
  class MemberFabricAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user name for the initial administrator user for the member.
    member admin_username : ::String, "AdminUsername"

    # The endpoint used to access the member's certificate authority.
    member ca_endpoint : ::String, "CaEndpoint"

    define_shape_methods
  end

  # Configuration properties for Hyperledger Fabric for a member in a
  # Managed Blockchain network that is using the Hyperledger Fabric
  # framework.
  class MemberFabricConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user name for the member's initial administrative user.
    member admin_username : ::String, "AdminUsername", required: true

    # **Required.**
    # The password for the member's initial administrative user. The
    # `AdminPassword` must be at least 8 characters long and no more than 32
    # characters. It must contain at least one uppercase letter, one
    # lowercase letter, and one digit. It cannot have a single quotation
    # mark (‘), a double quotation marks (“), a forward slash(/), a
    # backward slash(\), @, or a space.
    member admin_password : ::String, "AdminPassword", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " admin_username="
      @admin_username.inspect(io)
      io << ", admin_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration properties for logging events associated with a member of
  # a Managed Blockchain network using the Hyperledger Fabric framework.
  class MemberFabricLogPublishingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration properties for logging events associated with a member's
    # Certificate Authority (CA). CA logs help you determine when a member
    # in your account joins the network, or when new peers register with a
    # member CA.
    member ca_logs : AWS::ManagedBlockchain::LogConfigurations, "CaLogs"

    define_shape_methods
  end

  # Attributes relevant to a member for the blockchain framework that the
  # Managed Blockchain network uses.
  class MemberFrameworkAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Attributes of Hyperledger Fabric relevant to a member on a Managed
    # Blockchain network that uses Hyperledger Fabric.
    member fabric : AWS::ManagedBlockchain::MemberFabricAttributes, "Fabric"

    define_shape_methods
  end

  # Configuration properties relevant to a member for the blockchain
  # framework that the Managed Blockchain network uses.
  class MemberFrameworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Attributes of Hyperledger Fabric for a member on a Managed Blockchain
    # network that uses Hyperledger Fabric.
    member fabric : AWS::ManagedBlockchain::MemberFabricConfiguration, "Fabric"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " fabric="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration properties for logging events associated with a member of
  # a Managed Blockchain network.
  class MemberLogPublishingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration properties for logging events associated with a member
    # of a Managed Blockchain network using the Hyperledger Fabric
    # framework.
    member fabric : AWS::ManagedBlockchain::MemberFabricLogPublishingConfiguration, "Fabric"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::MemberStatus, MemberStatus,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {InaccessibleEncryptionKey, "INACCESSIBLE_ENCRYPTION_KEY", ""},
  )

  # A summary of configuration properties for a member.
  #
  # Applies only to Hyperledger Fabric.
  class MemberSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the member.
    member id : ::String, "Id"

    # The name of the member.
    member name : ::String, "Name"

    # An optional description of the member.
    member description : ::String, "Description"

    # The status of the member.
    #
    # - `CREATING` - The Amazon Web Services account is in the process of
    #   creating a member.
    # - `AVAILABLE` - The member has been created and can participate in the
    #   network.
    # - `CREATE_FAILED` - The Amazon Web Services account attempted to
    #   create a member and creation failed.
    # - `UPDATING` - The member is in the process of being updated.
    # - `DELETING` - The member and all associated resources are in the
    #   process of being deleted. Either the Amazon Web Services account
    #   that owns the member deleted it, or the member is being deleted as
    #   the result of an `APPROVED` `PROPOSAL` to remove the member.
    # - `DELETED` - The member can no longer participate on the network and
    #   all associated resources are deleted. Either the Amazon Web Services
    #   account that owns the member deleted it, or the member is being
    #   deleted as the result of an `APPROVED` `PROPOSAL` to remove the
    #   member.
    # - `INACCESSIBLE_ENCRYPTION_KEY` - The member is impaired and might not
    #   function as expected because it cannot access the specified customer
    #   managed key in Key Management Service (KMS) for encryption at rest.
    #   Either the KMS key was disabled or deleted, or the grants on the key
    #   were revoked. The effect of disabling or deleting a key or of
    #   revoking a grant isn't immediate. It might take some time for the
    #   member resource to discover that the key is inaccessible. When a
    #   resource is in this state, we recommend deleting and recreating the
    #   resource.
    member status : (AWS::ManagedBlockchain::MemberStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::MemberStatus

    # The date and time that the member was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # An indicator of whether the member is owned by your Amazon Web
    # Services account or a different Amazon Web Services account.
    member is_owned : ::Bool, "IsOwned"

    # The Amazon Resource Name (ARN) of the member. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Network configuration properties.
  class Network
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the network.
    member id : ::String, "Id"

    # The name of the network.
    member name : ::String, "Name"

    # Attributes of the blockchain framework for the network.
    member description : ::String, "Description"

    # The blockchain framework that the network uses.
    member framework : (AWS::ManagedBlockchain::Framework | ::String), "Framework", converter: AWS::ManagedBlockchain::Converters::Framework

    # The version of the blockchain framework that the network uses.
    member framework_version : ::String, "FrameworkVersion"

    # Attributes of the blockchain framework that the network uses.
    member framework_attributes : AWS::ManagedBlockchain::NetworkFrameworkAttributes, "FrameworkAttributes"

    # The VPC endpoint service name of the VPC endpoint service of the
    # network. Members use the VPC endpoint service name to create a VPC
    # endpoint to access network resources.
    member vpc_endpoint_service_name : ::String, "VpcEndpointServiceName"

    # The voting rules that the network uses to decide if a proposal is
    # accepted.
    member voting_policy : AWS::ManagedBlockchain::VotingPolicy, "VotingPolicy"

    # The current status of the network.
    member status : (AWS::ManagedBlockchain::NetworkStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::NetworkStatus

    # The date and time that the network was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # Tags assigned to the network. Each tag consists of a key and optional
    # value.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Resource Name (ARN) of the network. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Attributes of Ethereum for a network.
  class NetworkEthereumAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Ethereum `CHAIN_ID` associated with the Ethereum network. Chain
    # IDs are as follows:
    #
    # - mainnet = `1`
    member chain_id : ::String, "ChainId"

    define_shape_methods
  end

  # Attributes of Hyperledger Fabric for a network.
  class NetworkFabricAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint of the ordering service for the network.
    member ordering_service_endpoint : ::String, "OrderingServiceEndpoint"

    # The edition of Amazon Managed Blockchain that Hyperledger Fabric uses.
    # For more information, see [Amazon Managed Blockchain
    # Pricing](http://aws.amazon.com/managed-blockchain/pricing/).
    member edition : (AWS::ManagedBlockchain::Edition | ::String), "Edition", converter: AWS::ManagedBlockchain::Converters::Edition

    define_shape_methods
  end

  # Hyperledger Fabric configuration properties for the network.
  class NetworkFabricConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The edition of Amazon Managed Blockchain that the network uses. For
    # more information, see [Amazon Managed Blockchain
    # Pricing](http://aws.amazon.com/managed-blockchain/pricing/).
    member edition : (AWS::ManagedBlockchain::Edition | ::String), "Edition", converter: AWS::ManagedBlockchain::Converters::Edition, required: true

    define_shape_methods
  end

  # Attributes relevant to the network for the blockchain framework that the
  # network uses.
  class NetworkFrameworkAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Attributes of Hyperledger Fabric for a Managed Blockchain network that
    # uses Hyperledger Fabric.
    member fabric : AWS::ManagedBlockchain::NetworkFabricAttributes, "Fabric"

    # Attributes of an Ethereum network for Managed Blockchain resources
    # participating in an Ethereum network.
    member ethereum : AWS::ManagedBlockchain::NetworkEthereumAttributes, "Ethereum"

    define_shape_methods
  end

  # Configuration properties relevant to the network for the blockchain
  # framework that the network uses.
  class NetworkFrameworkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Hyperledger Fabric configuration properties for a Managed Blockchain
    # network that uses Hyperledger Fabric.
    member fabric : AWS::ManagedBlockchain::NetworkFabricConfiguration, "Fabric"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::NetworkStatus, NetworkStatus,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # A summary of network configuration properties.
  class NetworkSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the network.
    member id : ::String, "Id"

    # The name of the network.
    member name : ::String, "Name"

    # An optional description of the network.
    member description : ::String, "Description"

    # The blockchain framework that the network uses.
    member framework : (AWS::ManagedBlockchain::Framework | ::String), "Framework", converter: AWS::ManagedBlockchain::Converters::Framework

    # The version of the blockchain framework that the network uses.
    member framework_version : ::String, "FrameworkVersion"

    # The current status of the network.
    member status : (AWS::ManagedBlockchain::NetworkStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::NetworkStatus

    # The date and time that the network was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the network. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Configuration properties of a node.
  class Node
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the network that the node is on.
    member network_id : ::String, "NetworkId"

    # The unique identifier of the member to which the node belongs.
    #
    # Applies only to Hyperledger Fabric.
    member member_id : ::String, "MemberId"

    # The unique identifier of the node.
    member id : ::String, "Id"

    # The instance type of the node.
    member instance_type : ::String, "InstanceType"

    # The Availability Zone in which the node exists. Required for Ethereum
    # nodes.
    member availability_zone : ::String, "AvailabilityZone"

    # Attributes of the blockchain framework being used.
    member framework_attributes : AWS::ManagedBlockchain::NodeFrameworkAttributes, "FrameworkAttributes"

    # Configuration properties for logging events associated with a peer
    # node on a Hyperledger Fabric network on Managed Blockchain.
    member log_publishing_configuration : AWS::ManagedBlockchain::NodeLogPublishingConfiguration, "LogPublishingConfiguration"

    # The state database that the node uses. Values are `LevelDB` or
    # `CouchDB`.
    #
    # Applies only to Hyperledger Fabric.
    member state_db : (AWS::ManagedBlockchain::StateDBType | ::String), "StateDB", converter: AWS::ManagedBlockchain::Converters::StateDBType

    # The status of the node.
    #
    # - `CREATING` - The Amazon Web Services account is in the process of
    #   creating a node.
    # - `AVAILABLE` - The node has been created and can participate in the
    #   network.
    # - `UNHEALTHY` - The node is impaired and might not function as
    #   expected. Amazon Managed Blockchain automatically finds nodes in
    #   this state and tries to recover them. If a node is recoverable, it
    #   returns to `AVAILABLE`. Otherwise, it moves to `FAILED` status.
    # - `CREATE_FAILED` - The Amazon Web Services account attempted to
    #   create a node and creation failed.
    # - `UPDATING` - The node is in the process of being updated.
    # - `DELETING` - The node is in the process of being deleted.
    # - `DELETED` - The node can no longer participate on the network.
    # - `FAILED` - The node is no longer functional, cannot be recovered,
    #   and must be deleted.
    # - `INACCESSIBLE_ENCRYPTION_KEY` - The node is impaired and might not
    #   function as expected because it cannot access the specified customer
    #   managed key in KMS for encryption at rest. Either the KMS key was
    #   disabled or deleted, or the grants on the key were revoked. The
    #   effect of disabling or deleting a key or of revoking a grant isn't
    #   immediate. It might take some time for the node resource to discover
    #   that the key is inaccessible. When a resource is in this state, we
    #   recommend deleting and recreating the resource.
    member status : (AWS::ManagedBlockchain::NodeStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::NodeStatus

    # The date and time that the node was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # Tags assigned to the node. Each tag consists of a key and optional
    # value.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Resource Name (ARN) of the node. For more information about
    # ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the customer managed key in Key
    # Management Service (KMS) that the node uses for encryption at rest. If
    # the value of this parameter is `"AWS Owned KMS Key"`, the node uses an
    # Amazon Web Services owned KMS key for encryption. The node inherits
    # this parameter from the member that it belongs to.
    #
    # For more information, see [Encryption at
    # Rest](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/managed-blockchain-encryption-at-rest.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    #
    # Applies only to Hyperledger Fabric.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # Configuration properties of a node.
  class NodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Managed Blockchain instance type for the node.
    member instance_type : ::String, "InstanceType", required: true

    # The Availability Zone in which the node exists. Required for Ethereum
    # nodes.
    member availability_zone : ::String, "AvailabilityZone"

    # Configuration properties for logging events associated with a peer
    # node on a Hyperledger Fabric network on Managed Blockchain.
    member log_publishing_configuration : AWS::ManagedBlockchain::NodeLogPublishingConfiguration, "LogPublishingConfiguration"

    # The state database that the node uses. Values are `LevelDB` or
    # `CouchDB`. When using an Amazon Managed Blockchain network with
    # Hyperledger Fabric version 1.4 or later, the default is `CouchDB`.
    #
    # Applies only to Hyperledger Fabric.
    member state_db : (AWS::ManagedBlockchain::StateDBType | ::String), "StateDB", converter: AWS::ManagedBlockchain::Converters::StateDBType

    define_shape_methods
  end

  # Attributes of an Ethereum node.
  class NodeEthereumAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint on which the Ethereum node listens to run Ethereum API
    # methods over HTTP connections from a client. Use this endpoint in
    # client code for smart contracts when using an HTTP connection.
    # Connections to this endpoint are authenticated using [Signature
    # Version
    # 4](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    member http_endpoint : ::String, "HttpEndpoint"

    # The endpoint on which the Ethereum node listens to run Ethereum
    # JSON-RPC methods over WebSocket connections from a client. Use this
    # endpoint in client code for smart contracts when using a WebSocket
    # connection. Connections to this endpoint are authenticated using
    # [Signature Version
    # 4](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    member web_socket_endpoint : ::String, "WebSocketEndpoint"

    define_shape_methods
  end

  # Attributes of Hyperledger Fabric for a peer node on a Hyperledger Fabric
  # network on Managed Blockchain.
  class NodeFabricAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint that identifies the peer node for all services except
    # peer channel-based event services.
    member peer_endpoint : ::String, "PeerEndpoint"

    # The endpoint that identifies the peer node for peer channel-based
    # event services.
    member peer_event_endpoint : ::String, "PeerEventEndpoint"

    define_shape_methods
  end

  # Configuration properties for logging events associated with a peer node
  # owned by a member in a Managed Blockchain network.
  class NodeFabricLogPublishingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration properties for logging events associated with chaincode
    # execution on a peer node. Chaincode logs contain the results of
    # instantiating, invoking, and querying the chaincode. A peer can run
    # multiple instances of chaincode. When enabled, a log stream is created
    # for all chaincodes, with an individual log stream for each chaincode.
    member chaincode_logs : AWS::ManagedBlockchain::LogConfigurations, "ChaincodeLogs"

    # Configuration properties for a peer node log. Peer node logs contain
    # messages generated when your client submits transaction proposals to
    # peer nodes, requests to join channels, enrolls an admin peer, and
    # lists the chaincode instances on a peer node.
    member peer_logs : AWS::ManagedBlockchain::LogConfigurations, "PeerLogs"

    define_shape_methods
  end

  # Attributes relevant to a node on a Managed Blockchain network for the
  # blockchain framework that the network uses.
  class NodeFrameworkAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Attributes of Hyperledger Fabric for a peer node on a Managed
    # Blockchain network that uses Hyperledger Fabric.
    member fabric : AWS::ManagedBlockchain::NodeFabricAttributes, "Fabric"

    # Attributes of Ethereum for a node on a Managed Blockchain network that
    # uses Ethereum.
    member ethereum : AWS::ManagedBlockchain::NodeEthereumAttributes, "Ethereum"

    define_shape_methods
  end

  # Configuration properties for logging events associated with a peer node
  # on a Hyperledger Fabric network on Managed Blockchain.
  class NodeLogPublishingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration properties for logging events associated with a node
    # that is owned by a member of a Managed Blockchain network using the
    # Hyperledger Fabric framework.
    member fabric : AWS::ManagedBlockchain::NodeFabricLogPublishingConfiguration, "Fabric"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::NodeStatus, NodeStatus,
    {Creating, "CREATING", ""},
    {Available, "AVAILABLE", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {Failed, "FAILED", ""},
    {InaccessibleEncryptionKey, "INACCESSIBLE_ENCRYPTION_KEY", ""},
  )

  # A summary of configuration properties for a node.
  class NodeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the node.
    member id : ::String, "Id"

    # The status of the node.
    member status : (AWS::ManagedBlockchain::NodeStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::NodeStatus

    # The date and time that the node was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # The Availability Zone in which the node exists.
    member availability_zone : ::String, "AvailabilityZone"

    # The EC2 instance type for the node.
    member instance_type : ::String, "InstanceType"

    # The Amazon Resource Name (ARN) of the node. For more information about
    # ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Properties of a proposal on a Managed Blockchain network.
  #
  # Applies only to Hyperledger Fabric.
  class Proposal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the proposal.
    member proposal_id : ::String, "ProposalId"

    # The unique identifier of the network for which the proposal is made.
    member network_id : ::String, "NetworkId"

    # The description of the proposal.
    member description : ::String, "Description"

    # The actions to perform on the network if the proposal is `APPROVED`.
    member actions : AWS::ManagedBlockchain::ProposalActions, "Actions"

    # The unique identifier of the member that created the proposal.
    member proposed_by_member_id : ::String, "ProposedByMemberId"

    # The name of the member that created the proposal.
    member proposed_by_member_name : ::String, "ProposedByMemberName"

    # The status of the proposal. Values are as follows:
    #
    # - `IN_PROGRESS` - The proposal is active and open for member voting.
    # - `APPROVED` - The proposal was approved with sufficient `YES` votes
    #   among members according to the `VotingPolicy` specified for the
    #   `Network`. The specified proposal actions are carried out.
    # - `REJECTED` - The proposal was rejected with insufficient `YES` votes
    #   among members according to the `VotingPolicy` specified for the
    #   `Network`. The specified `ProposalActions` aren't carried out.
    # - `EXPIRED` - Members didn't cast the number of votes required to
    #   determine the proposal outcome before the proposal expired. The
    #   specified `ProposalActions` aren't carried out.
    # - `ACTION_FAILED` - One or more of the specified `ProposalActions` in
    #   a proposal that was approved couldn't be completed because of an
    #   error. The `ACTION_FAILED` status occurs even if only one
    #   ProposalAction fails and other actions are successful.
    member status : (AWS::ManagedBlockchain::ProposalStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::ProposalStatus

    # The date and time that the proposal was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the proposal expires. This is the
    # `CreationDate` plus the `ProposalDurationInHours` that is specified in
    # the `ProposalThresholdPolicy`. After this date and time, if members
    # haven't cast enough votes to determine the outcome according to the
    # voting policy, the proposal is `EXPIRED` and `Actions` aren't carried
    # out.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::DateTimeStringConverter

    # The current total of `YES` votes cast on the proposal by members.
    member yes_vote_count : ::Int32, "YesVoteCount"

    # The current total of `NO` votes cast on the proposal by members.
    member no_vote_count : ::Int32, "NoVoteCount"

    # The number of votes remaining to be cast on the proposal by members.
    # In other words, the number of members minus the sum of `YES` votes and
    # `NO` votes.
    member outstanding_vote_count : ::Int32, "OutstandingVoteCount"

    # Tags assigned to the proposal. Each tag consists of a key and optional
    # value.
    #
    # For more information about tags, see [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/ethereum-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Ethereum Developer Guide*, or
    # [Tagging
    # Resources](https://docs.aws.amazon.com/managed-blockchain/latest/hyperledger-fabric-dev/tagging-resources.html)
    # in the *Amazon Managed Blockchain Hyperledger Fabric Developer Guide*.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Resource Name (ARN) of the proposal. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # The actions to carry out if a proposal is `APPROVED`.
  #
  # Applies only to Hyperledger Fabric.
  class ProposalActions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The actions to perform for an `APPROVED` proposal to invite an Amazon
    # Web Services account to create a member and join the network.
    member invitations : ::Array(AWS::ManagedBlockchain::InviteAction), "Invitations"

    # The actions to perform for an `APPROVED` proposal to remove a member
    # from the network, which deletes the member and all associated member
    # resources from the network.
    member removals : ::Array(AWS::ManagedBlockchain::RemoveAction), "Removals"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::ProposalStatus, ProposalStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {Expired, "EXPIRED", ""},
    {ActionFailed, "ACTION_FAILED", ""},
  )

  # Properties of a proposal.
  #
  # Applies only to Hyperledger Fabric.
  class ProposalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the proposal.
    member proposal_id : ::String, "ProposalId"

    # The description of the proposal.
    member description : ::String, "Description"

    # The unique identifier of the member that created the proposal.
    member proposed_by_member_id : ::String, "ProposedByMemberId"

    # The name of the member that created the proposal.
    member proposed_by_member_name : ::String, "ProposedByMemberName"

    # The status of the proposal. Values are as follows:
    #
    # - `IN_PROGRESS` - The proposal is active and open for member voting.
    # - `APPROVED` - The proposal was approved with sufficient `YES` votes
    #   among members according to the `VotingPolicy` specified for the
    #   `Network`. The specified proposal actions are carried out.
    # - `REJECTED` - The proposal was rejected with insufficient `YES` votes
    #   among members according to the `VotingPolicy` specified for the
    #   `Network`. The specified `ProposalActions` aren't carried out.
    # - `EXPIRED` - Members didn't cast the number of votes required to
    #   determine the proposal outcome before the proposal expired. The
    #   specified `ProposalActions` aren't carried out.
    # - `ACTION_FAILED` - One or more of the specified `ProposalActions` in
    #   a proposal that was approved couldn't be completed because of an
    #   error.
    member status : (AWS::ManagedBlockchain::ProposalStatus | ::String), "Status", converter: AWS::ManagedBlockchain::Converters::ProposalStatus

    # The date and time that the proposal was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::DateTimeStringConverter

    # The date and time that the proposal expires. This is the
    # `CreationDate` plus the `ProposalDurationInHours` that is specified in
    # the `ProposalThresholdPolicy`. After this date and time, if members
    # haven't cast enough votes to determine the outcome according to the
    # voting policy, the proposal is `EXPIRED` and `Actions` aren't carried
    # out.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the proposal. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class RejectInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the invitation to reject.
    member invitation_id : ::String, "InvitationId", ignore_serialize: true, required: true, http: {location: :label, wire: "InvitationId"}

    define_shape_methods
  end

  class RejectInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An action to remove a member from a Managed Blockchain network as the
  # result of a removal proposal that is `APPROVED`. The member and all
  # associated resources are deleted from the network.
  #
  # Applies only to Hyperledger Fabric.
  class RemoveAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the member to remove.
    member member_id : ::String, "MemberId", required: true

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource request is issued for a resource that already exists.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The maximum number of resources of that type already exist. Ensure the
  # resources requested are within the boundaries of the service edition and
  # your account limits.
  class ResourceLimitExceededException < ServiceError
    json_error ResourceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # A requested resource doesn't exist. It may have been deleted or
    # referenced inaccurately.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # A requested resource doesn't exist. It may have been deleted or
  # referenced incorrectly.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested resource exists but isn't in a status that can complete
  # the operation.
  class ResourceNotReadyException < ServiceError
    json_error ResourceNotReadyExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::StateDBType, StateDBType,
    {Leveldb, "LevelDB", ""},
    {Couchdb, "CouchDB", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags to assign to the specified resource. Tag values can be empty,
    # for example, `"MyTagKey" : ""`. You can specify multiple key-value
    # pairs in a single request, with an overall maximum of 50 tags added to
    # each resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::ThresholdComparator, ThresholdComparator,
    {GreaterThan, "GREATER_THAN", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request or operation couldn't be performed because a service is
  # throttling requests. The most common source of throttling errors is
  # creating resources that exceed your service limit for this resource
  # type. Request a limit increase or delete unused resources if possible.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. For more information
    # about ARNs and their format, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # in the *Amazon Web Services General Reference*.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Managed Blockchain network to which the
    # member belongs.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # **Required.**
    # The unique identifier of the member.
    member member_id : ::String, "MemberId", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberId"}

    # Configuration properties for publishing to Amazon CloudWatch Logs.
    member log_publishing_configuration : AWS::ManagedBlockchain::MemberLogPublishingConfiguration, "LogPublishingConfiguration"

    define_shape_methods
  end

  class UpdateMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateNodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network that the node is on.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # The unique identifier of the member that owns the node.
    #
    # Applies only to Hyperledger Fabric.
    member member_id : ::String, "MemberId"

    # **Required.**
    # The unique identifier of the node.
    member node_id : ::String, "NodeId", ignore_serialize: true, required: true, http: {location: :label, wire: "NodeId"}

    # Configuration properties for publishing to Amazon CloudWatch Logs.
    member log_publishing_configuration : AWS::ManagedBlockchain::NodeLogPublishingConfiguration, "LogPublishingConfiguration"

    define_shape_methods
  end

  class UpdateNodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class VoteOnProposalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the network.
    member network_id : ::String, "NetworkId", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkId"}

    # **Required.**
    # The unique identifier of the proposal.
    member proposal_id : ::String, "ProposalId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProposalId"}

    # **Required.**
    # The unique identifier of the member casting the vote.
    member voter_member_id : ::String, "VoterMemberId", required: true

    # **Required.**
    # The value of the vote.
    member vote : (AWS::ManagedBlockchain::VoteValue | ::String), "Vote", converter: AWS::ManagedBlockchain::Converters::VoteValue, required: true

    define_shape_methods
  end

  class VoteOnProposalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Properties of an individual vote that a member cast for a proposal.
  #
  # Applies only to Hyperledger Fabric.
  class VoteSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The vote value, either `YES` or `NO`.
    member vote : (AWS::ManagedBlockchain::VoteValue | ::String), "Vote", converter: AWS::ManagedBlockchain::Converters::VoteValue

    # The name of the member that cast the vote.
    member member_name : ::String, "MemberName"

    # The unique identifier of the member that cast the vote.
    member member_id : ::String, "MemberId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchain::VoteValue, VoteValue,
    {Yes, "YES", ""},
    {No, "NO", ""},
  )

  # The voting rules for the network to decide if a proposal is accepted
  #
  # Applies only to Hyperledger Fabric.
  class VotingPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Defines the rules for the network for voting on proposals, such as the
    # percentage of `YES` votes required for the proposal to be approved and
    # the duration of the proposal. The policy applies to all proposals and
    # is specified when the network is created.
    member approval_threshold_policy : AWS::ManagedBlockchain::ApprovalThresholdPolicy, "ApprovalThresholdPolicy"

    define_shape_methods
  end
end
