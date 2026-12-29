require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ManagedBlockchainQuery
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The container for the exception message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon Web Services account doesn’t have access to this resource.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # This is the container for the unique public address on the blockchain.
  class AddressIdentifierFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The container for the recipient address of the transaction.
    member transaction_event_to_address : ::Array(::String), "transactionEventToAddress", required: true

    define_shape_methods
  end

  # This container contains information about an contract.
  class AssetContract
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The container for the contract identifier containing its blockchain
    # network and address.
    member contract_identifier : AWS::ManagedBlockchainQuery::ContractIdentifier, "contractIdentifier", required: true

    # **Required.**
    # The token standard of the contract.
    member token_standard : (AWS::ManagedBlockchainQuery::QueryTokenStandard | ::String), "tokenStandard", converter: AWS::ManagedBlockchainQuery::Converters::QueryTokenStandard, required: true

    # **Required.**
    # The address of the contract deployer.
    member deployer_address : ::String, "deployerAddress", required: true

    define_shape_methods
  end

  # Error generated from a failed `BatchGetTokenBalance` request.
  class BatchGetTokenBalanceErrorItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code associated with the error.
    member error_code : ::String, "errorCode", required: true

    # **Required.**
    # The message associated with the error.
    member error_message : ::String, "errorMessage", required: true

    # **Required.**
    # The type of error.
    member error_type : (AWS::ManagedBlockchainQuery::ErrorType | ::String), "errorType", converter: AWS::ManagedBlockchainQuery::Converters::ErrorType, required: true

    member token_identifier : AWS::ManagedBlockchainQuery::TokenIdentifier, "tokenIdentifier"

    member owner_identifier : AWS::ManagedBlockchainQuery::OwnerIdentifier, "ownerIdentifier"

    member at_blockchain_instant : AWS::ManagedBlockchainQuery::BlockchainInstant, "atBlockchainInstant"

    define_shape_methods
  end

  class BatchGetTokenBalanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of `BatchGetTokenBalanceInputItem` objects whose balance is
    # being requested.
    member get_token_balance_inputs : ::Array(AWS::ManagedBlockchainQuery::BatchGetTokenBalanceInputItem), "getTokenBalanceInputs"

    define_shape_methods
  end

  # The container for the input for getting a token balance.
  class BatchGetTokenBalanceInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member token_identifier : AWS::ManagedBlockchainQuery::TokenIdentifier, "tokenIdentifier", required: true

    # **Required.**
    member owner_identifier : AWS::ManagedBlockchainQuery::OwnerIdentifier, "ownerIdentifier", required: true

    member at_blockchain_instant : AWS::ManagedBlockchainQuery::BlockchainInstant, "atBlockchainInstant"

    define_shape_methods
  end

  class BatchGetTokenBalanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `BatchGetTokenBalanceOutputItem` objects returned by the
    # response.
    member token_balances : ::Array(AWS::ManagedBlockchainQuery::BatchGetTokenBalanceOutputItem), "tokenBalances", required: true

    # **Required.**
    # An array of `BatchGetTokenBalanceErrorItem` objects returned from the
    # request.
    member errors : ::Array(AWS::ManagedBlockchainQuery::BatchGetTokenBalanceErrorItem), "errors", required: true

    define_shape_methods
  end

  # The container for the properties of a token balance output.
  class BatchGetTokenBalanceOutputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The container for the token balance.
    member balance : ::String, "balance", required: true

    # **Required.**
    member at_blockchain_instant : AWS::ManagedBlockchainQuery::BlockchainInstant, "atBlockchainInstant", required: true

    member owner_identifier : AWS::ManagedBlockchainQuery::OwnerIdentifier, "ownerIdentifier"

    member token_identifier : AWS::ManagedBlockchainQuery::TokenIdentifier, "tokenIdentifier"

    member last_updated_time : AWS::ManagedBlockchainQuery::BlockchainInstant, "lastUpdatedTime"

    define_shape_methods
  end

  # The container for time.
  class BlockchainInstant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The container of the `Timestamp` of the blockchain instant.
    #
    # **Note:**
    #
    # This `timestamp` will only be recorded up to the second.
    member time : ::Time, "time", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::ConfirmationStatus, ConfirmationStatus,
    {Final, "FINAL", ""},
    {Nonfinal, "NONFINAL", ""},
  )

  # The container for the `ConfirmationStatusFilter` that filters for the
  # [finality](https://docs.aws.amazon.com/managed-blockchain/latest/ambq-dg/key-concepts.html#finality)
  # of the results.
  class ConfirmationStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The container to determine whether to list results that have only
    # reached
    # [finality](https://docs.aws.amazon.com/managed-blockchain/latest/ambq-dg/key-concepts.html#finality).
    # Transactions that have reached finality are always part of the
    # response.
    member include_ : ::Array((AWS::ManagedBlockchainQuery::ConfirmationStatus | ::String)), "include", converter: ::JSON::ArrayConverter(AWS::ManagedBlockchainQuery::Converters::ConfirmationStatus), required: true

    define_shape_methods
  end

  # The contract or wallet address by which to filter the request.
  class ContractFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The blockchain network of the contract.
    member network : (AWS::ManagedBlockchainQuery::QueryNetwork | ::String), "network", converter: AWS::ManagedBlockchainQuery::Converters::QueryNetwork, required: true

    # **Required.**
    # The container for the token standard.
    member token_standard : (AWS::ManagedBlockchainQuery::QueryTokenStandard | ::String), "tokenStandard", converter: AWS::ManagedBlockchainQuery::Converters::QueryTokenStandard, required: true

    # **Required.**
    # The network address of the deployer.
    member deployer_address : ::String, "deployerAddress", required: true

    define_shape_methods
  end

  # Container for the blockchain address and network information about a
  # contract.
  class ContractIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The blockchain network of the contract.
    member network : (AWS::ManagedBlockchainQuery::QueryNetwork | ::String), "network", converter: AWS::ManagedBlockchainQuery::Converters::QueryNetwork, required: true

    # **Required.**
    # Container for the blockchain address about a contract.
    member contract_address : ::String, "contractAddress", required: true

    define_shape_methods
  end

  # The metadata of the contract.
  class ContractMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the token contract.
    member name : ::String, "name"

    # The symbol of the token contract.
    member symbol : ::String, "symbol"

    # The decimals used by the token contract.
    member decimals : ::Int32, "decimals"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::ErrorType, ErrorType,
    {ValidationException, "VALIDATION_EXCEPTION", "An API request validation exception"},
    {ResourceNotFoundException, "RESOURCE_NOT_FOUND_EXCEPTION", "An API request retrieving an item that can't be found"},
  )

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::ExecutionStatus, ExecutionStatus,
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  class GetAssetContractRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains the blockchain address and network information about the
    # contract.
    member contract_identifier : AWS::ManagedBlockchainQuery::ContractIdentifier, "contractIdentifier", required: true

    define_shape_methods
  end

  class GetAssetContractResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains the blockchain address and network information about the
    # contract.
    member contract_identifier : AWS::ManagedBlockchainQuery::ContractIdentifier, "contractIdentifier", required: true

    # **Required.**
    # The token standard of the contract requested.
    member token_standard : (AWS::ManagedBlockchainQuery::QueryTokenStandard | ::String), "tokenStandard", converter: AWS::ManagedBlockchainQuery::Converters::QueryTokenStandard, required: true

    # **Required.**
    # The address of the deployer of contract.
    member deployer_address : ::String, "deployerAddress", required: true

    member metadata : AWS::ManagedBlockchainQuery::ContractMetadata, "metadata"

    define_shape_methods
  end

  class GetTokenBalanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The container for the identifier for the token, including the unique
    # token ID and its blockchain network.
    member token_identifier : AWS::ManagedBlockchainQuery::TokenIdentifier, "tokenIdentifier", required: true

    # **Required.**
    # The container for the identifier for the owner.
    member owner_identifier : AWS::ManagedBlockchainQuery::OwnerIdentifier, "ownerIdentifier", required: true

    # The time for when the TokenBalance is requested or the current time if
    # a time is not provided in the request.
    #
    # **Note:**
    #
    # This time will only be recorded up to the second.
    member at_blockchain_instant : AWS::ManagedBlockchainQuery::BlockchainInstant, "atBlockchainInstant"

    define_shape_methods
  end

  class GetTokenBalanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The container for the token balance.
    member balance : ::String, "balance", required: true

    # **Required.**
    member at_blockchain_instant : AWS::ManagedBlockchainQuery::BlockchainInstant, "atBlockchainInstant", required: true

    member owner_identifier : AWS::ManagedBlockchainQuery::OwnerIdentifier, "ownerIdentifier"

    member token_identifier : AWS::ManagedBlockchainQuery::TokenIdentifier, "tokenIdentifier"

    member last_updated_time : AWS::ManagedBlockchainQuery::BlockchainInstant, "lastUpdatedTime"

    define_shape_methods
  end

  class GetTransactionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The hash of a transaction. It is generated when a transaction is
    # created.
    member transaction_hash : ::String, "transactionHash"

    # The identifier of a Bitcoin transaction. It is generated when a
    # transaction is created.
    #
    # **Note:**
    #
    # `transactionId` is only supported on the Bitcoin networks.
    member transaction_id : ::String, "transactionId"

    # **Required.**
    # The blockchain network where the transaction occurred.
    member network : (AWS::ManagedBlockchainQuery::QueryNetwork | ::String), "network", converter: AWS::ManagedBlockchainQuery::Converters::QueryNetwork, required: true

    define_shape_methods
  end

  class GetTransactionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains the details of the transaction.
    member transaction : AWS::ManagedBlockchainQuery::Transaction, "transaction", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The container for the exception message.
    member message : ::String, "message"

    # Specifies the `retryAfterSeconds` value.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request processing has failed because of an internal error in the
  # service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  class ListAssetContractsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains the filter parameter for the request.
    member contract_filter : AWS::ManagedBlockchainQuery::ContractFilter, "contractFilter", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    # The maximum number of contracts to list.
    #
    # Default: `100`
    #
    # **Note:**
    #
    # Even if additional results can be retrieved, the request can return
    # less results than `maxResults` or an empty array of results.
    #
    # To retrieve the next set of results, make another request with the
    # returned `nextToken` value. The value of `nextToken` is `null` when
    # there are no more results to return
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAssetContractsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of contract objects that contain the properties for each
    # contract.
    member contracts : ::Array(AWS::ManagedBlockchainQuery::AssetContract), "contracts", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFilteredTransactionEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The blockchain network where the transaction occurred.
    #
    # Valid Values: `BITCOIN_MAINNET` | `BITCOIN_TESTNET`
    member network : ::String, "network", required: true

    # **Required.**
    # This is the unique public address on the blockchain for which the
    # transaction events are being requested.
    member address_identifier_filter : AWS::ManagedBlockchainQuery::AddressIdentifierFilter, "addressIdentifierFilter", required: true

    # This container specifies the time frame for the transaction events
    # returned in the response.
    member time_filter : AWS::ManagedBlockchainQuery::TimeFilter, "timeFilter"

    # This container specifies filtering attributes related to BITCOIN_VOUT
    # event types
    member vout_filter : AWS::ManagedBlockchainQuery::VoutFilter, "voutFilter"

    member confirmation_status_filter : AWS::ManagedBlockchainQuery::ConfirmationStatusFilter, "confirmationStatusFilter"

    # The order by which the results will be sorted.
    member sort : AWS::ManagedBlockchainQuery::ListFilteredTransactionEventsSort, "sort"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    # The maximum number of transaction events to list.
    #
    # Default: `100`
    #
    # **Note:**
    #
    # Even if additional results can be retrieved, the request can return
    # less results than `maxResults` or an empty array of results.
    #
    # To retrieve the next set of results, make another request with the
    # returned `nextToken` value. The value of `nextToken` is `null` when
    # there are no more results to return
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListFilteredTransactionEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The transaction events returned by the request.
    member events : ::Array(AWS::ManagedBlockchainQuery::TransactionEvent), "events", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Lists all the transaction events for an address on the blockchain.
  #
  # **Note:**
  #
  # This operation is only supported on the Bitcoin blockchain networks.
  class ListFilteredTransactionEventsSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Container on how the results will be sorted by?
    member sort_by : (AWS::ManagedBlockchainQuery::ListFilteredTransactionEventsSortBy | ::String), "sortBy", converter: AWS::ManagedBlockchainQuery::Converters::ListFilteredTransactionEventsSortBy

    # The container for the *sort order* for
    # `ListFilteredTransactionEvents`. The `SortOrder` field only accepts
    # the values `ASCENDING` and `DESCENDING`. Not providing `SortOrder`
    # will default to `ASCENDING`.
    member sort_order : (AWS::ManagedBlockchainQuery::SortOrder | ::String), "sortOrder", converter: AWS::ManagedBlockchainQuery::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::ListFilteredTransactionEventsSortBy, ListFilteredTransactionEventsSortBy,
    {BlockchainInstant, "blockchainInstant", "Timestamp of a transaction"},
  )

  class ListTokenBalancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The contract or wallet address on the blockchain network by which to
    # filter the request. You must specify the `address` property of the
    # `ownerFilter` when listing balances of tokens owned by the address.
    member owner_filter : AWS::ManagedBlockchainQuery::OwnerFilter, "ownerFilter"

    # **Required.**
    # The contract address or a token identifier on the blockchain network
    # by which to filter the request. You must specify the `contractAddress`
    # property of this container when listing tokens minted by a contract.
    #
    # **Note:**
    #
    # You must always specify the network property of this container when
    # using this operation.
    member token_filter : AWS::ManagedBlockchainQuery::TokenFilter, "tokenFilter", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    # The maximum number of token balances to return.
    #
    # Default: `100`
    #
    # **Note:**
    #
    # Even if additional results can be retrieved, the request can return
    # less results than `maxResults` or an empty array of results.
    #
    # To retrieve the next set of results, make another request with the
    # returned `nextToken` value. The value of `nextToken` is `null` when
    # there are no more results to return
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTokenBalancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `TokenBalance` objects. Each object contains details about
    # the token balance.
    member token_balances : ::Array(AWS::ManagedBlockchainQuery::TokenBalance), "tokenBalances", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTransactionEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The hash of a transaction. It is generated when a transaction is
    # created.
    member transaction_hash : ::String, "transactionHash"

    # The identifier of a Bitcoin transaction. It is generated when a
    # transaction is created.
    #
    # **Note:**
    #
    # `transactionId` is only supported on the Bitcoin networks.
    member transaction_id : ::String, "transactionId"

    # **Required.**
    # The blockchain network where the transaction events occurred.
    member network : (AWS::ManagedBlockchainQuery::QueryNetwork | ::String), "network", converter: AWS::ManagedBlockchainQuery::Converters::QueryNetwork, required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    # The maximum number of transaction events to list.
    #
    # Default: `100`
    #
    # **Note:**
    #
    # Even if additional results can be retrieved, the request can return
    # less results than `maxResults` or an empty array of results.
    #
    # To retrieve the next set of results, make another request with the
    # returned `nextToken` value. The value of `nextToken` is `null` when
    # there are no more results to return
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTransactionEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of `TransactionEvent` objects. Each object contains details
    # about the transaction events.
    member events : ::Array(AWS::ManagedBlockchainQuery::TransactionEvent), "events", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTransactionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The address (either a contract or wallet), whose transactions are
    # being requested.
    member address : ::String, "address", required: true

    # **Required.**
    # The blockchain network where the transactions occurred.
    member network : (AWS::ManagedBlockchainQuery::QueryNetwork | ::String), "network", converter: AWS::ManagedBlockchainQuery::Converters::QueryNetwork, required: true

    member from_blockchain_instant : AWS::ManagedBlockchainQuery::BlockchainInstant, "fromBlockchainInstant"

    member to_blockchain_instant : AWS::ManagedBlockchainQuery::BlockchainInstant, "toBlockchainInstant"

    # The order by which the results will be sorted.
    member sort : AWS::ManagedBlockchainQuery::ListTransactionsSort, "sort"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    # The maximum number of transactions to list.
    #
    # Default: `100`
    #
    # **Note:**
    #
    # Even if additional results can be retrieved, the request can return
    # less results than `maxResults` or an empty array of results.
    #
    # To retrieve the next set of results, make another request with the
    # returned `nextToken` value. The value of `nextToken` is `null` when
    # there are no more results to return
    member max_results : ::Int32, "maxResults"

    # This filter is used to include transactions in the response that
    # haven't reached
    # [finality](https://docs.aws.amazon.com/managed-blockchain/latest/ambq-dg/key-concepts.html#finality).
    # Transactions that have reached finality are always part of the
    # response.
    member confirmation_status_filter : AWS::ManagedBlockchainQuery::ConfirmationStatusFilter, "confirmationStatusFilter"

    define_shape_methods
  end

  class ListTransactionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The array of transactions returned by the request.
    member transactions : ::Array(AWS::ManagedBlockchainQuery::TransactionOutputItem), "transactions", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The container for determining how the list transaction result will be
  # sorted.
  class ListTransactionsSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Defaults to the value `TRANSACTION_TIMESTAMP`.
    member sort_by : (AWS::ManagedBlockchainQuery::ListTransactionsSortBy | ::String), "sortBy", converter: AWS::ManagedBlockchainQuery::Converters::ListTransactionsSortBy

    # The container for the *sort order* for `ListTransactions`. The
    # `SortOrder` field only accepts the values `ASCENDING` and
    # `DESCENDING`. Not providing `SortOrder` will default to `ASCENDING`.
    member sort_order : (AWS::ManagedBlockchainQuery::SortOrder | ::String), "sortOrder", converter: AWS::ManagedBlockchainQuery::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::ListTransactionsSortBy, ListTransactionsSortBy,
    {TransactionTimestamp, "TRANSACTION_TIMESTAMP", "Timestamp of a transaction"},
  )

  # The container for the owner information to filter by.
  class OwnerFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The contract or wallet address.
    member address : ::String, "address", required: true

    define_shape_methods
  end

  # The container for the owner identifier.
  class OwnerIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The contract or wallet address for the owner.
    member address : ::String, "address", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::QueryNetwork, QueryNetwork,
    {EthereumMainnet, "ETHEREUM_MAINNET", "Ethereum main network"},
    {EthereumSepoliaTestnet, "ETHEREUM_SEPOLIA_TESTNET", "SEPOLIA network (ethereum testnet)"},
    {BitcoinMainnet, "BITCOIN_MAINNET", "Bitcoin main network"},
    {BitcoinTestnet, "BITCOIN_TESTNET", "Bitcoin test network"},
  )

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::QueryTokenStandard, QueryTokenStandard,
    {Erc20, "ERC20", ""},
    {Erc721, "ERC721", ""},
    {Erc1155, "ERC1155", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::QueryTransactionEventType, QueryTransactionEventType,
    {Erc20Transfer, "ERC20_TRANSFER", "An ERC20 transfer type"},
    {Erc20Mint, "ERC20_MINT", "An ERC20_MINT transfer type"},
    {Erc20Burn, "ERC20_BURN", "An ERC20_BURN transfer type"},
    {Erc20Deposit, "ERC20_DEPOSIT", "An ERC20_DEPOSIT transfer type"},
    {Erc20Withdrawal, "ERC20_WITHDRAWAL", "An ERC20_WITHDRAWAL transfer type"},
    {Erc721Transfer, "ERC721_TRANSFER", "An ERC721 transfer type"},
    {Erc1155Transfer, "ERC1155_TRANSFER", "An ERC1155 transfer type"},
    {BitcoinVin, "BITCOIN_VIN", "A Bitcoin Vin transfer type"},
    {BitcoinVout, "BITCOIN_VOUT", "A Bitcoin Vout transfer type"},
    {InternalEthTransfer, "INTERNAL_ETH_TRANSFER", "An internal ETH transfer type"},
    {EthTransfer, "ETH_TRANSFER", "An ETH transfer type"},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The container for the exception message.
    member message : ::String, "message"

    # **Required.**
    # The `resourceId` of the resource that caused the exception.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The `resourceType` of the resource that caused the exception.
    member resource_type : (AWS::ManagedBlockchainQuery::ResourceType | ::String), "resourceType", converter: AWS::ManagedBlockchainQuery::Converters::ResourceType

    define_shape_methods
  end

  # The resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::ResourceType, ResourceType,
    {Collection, "collection", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The container for the exception message.
    member message : ::String, "message"

    # **Required.**
    # The `resourceId` of the resource that caused the exception.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The `resourceType` of the resource that caused the exception.
    member resource_type : (AWS::ManagedBlockchainQuery::ResourceType | ::String), "resourceType", converter: AWS::ManagedBlockchainQuery::Converters::ResourceType

    # **Required.**
    # The container for the `serviceCode`.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The container for the `quotaCode`.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The service quota has been exceeded for this resource.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::SortOrder, SortOrder,
    {Ascending, "ASCENDING", "Result sorted in ascending order"},
    {Descending, "DESCENDING", "Result sorted in descending order"},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The container for the exception message.
    member message : ::String, "message"

    # **Required.**
    # The container for the `serviceCode`.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The container for the `quotaCode`.
    member quota_code : ::String, "quotaCode"

    # The container of the `retryAfterSeconds` value.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request or operation couldn't be performed because a service is
  # throttling requests. The most common source of throttling errors is when
  # you create resources that exceed your service limit for this resource
  # type. Request a limit increase or delete unused resources, if possible.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # This container is used to specify a time frame.
  class TimeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member from : AWS::ManagedBlockchainQuery::BlockchainInstant, "from"

    member to : AWS::ManagedBlockchainQuery::BlockchainInstant, "to"

    define_shape_methods
  end

  # The balance of the token.
  class TokenBalance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The container of the token balance.
    member balance : ::String, "balance", required: true

    # **Required.**
    # The time for when the TokenBalance is requested or the current time if
    # a time is not provided in the request.
    #
    # **Note:**
    #
    # This time will only be recorded up to the second.
    member at_blockchain_instant : AWS::ManagedBlockchainQuery::BlockchainInstant, "atBlockchainInstant", required: true

    # The container for the identifier of the owner.
    member owner_identifier : AWS::ManagedBlockchainQuery::OwnerIdentifier, "ownerIdentifier"

    # The identifier for the token, including the unique token ID and its
    # blockchain network.
    member token_identifier : AWS::ManagedBlockchainQuery::TokenIdentifier, "tokenIdentifier"

    # The `Timestamp` of the last transaction at which the balance for the
    # token in the wallet was updated.
    member last_updated_time : AWS::ManagedBlockchainQuery::BlockchainInstant, "lastUpdatedTime"

    define_shape_methods
  end

  # The container of the token filter like the contract address on a given
  # blockchain network or a unique token identifier on a given blockchain
  # network.
  #
  # **Note:**
  #
  # You must always specify the network property of this container when
  # using this operation.
  class TokenFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The blockchain network of the token.
    member network : (AWS::ManagedBlockchainQuery::QueryNetwork | ::String), "network", converter: AWS::ManagedBlockchainQuery::Converters::QueryNetwork, required: true

    # This is the address of the contract.
    member contract_address : ::String, "contractAddress"

    # The unique identifier of the token.
    member token_id : ::String, "tokenId"

    define_shape_methods
  end

  # The container for the identifier for the token including the unique
  # token ID and its blockchain network.
  #
  # **Note:**
  #
  # Only the native tokens BTC and ETH, and the ERC-20, ERC-721, and ERC
  # 1155 token standards are supported.
  class TokenIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The blockchain network of the token.
    member network : (AWS::ManagedBlockchainQuery::QueryNetwork | ::String), "network", converter: AWS::ManagedBlockchainQuery::Converters::QueryNetwork, required: true

    # This is the token's contract address.
    member contract_address : ::String, "contractAddress"

    # The unique identifier of the token.
    #
    # **Note:**
    #
    # For native tokens, use the 3 character abbreviation that best matches
    # your token. For example, btc for Bitcoin, eth for Ether, etc. For all
    # other token types you must specify the `tokenId` in the 64 character
    # hexadecimal `tokenid` format.
    member token_id : ::String, "tokenId"

    define_shape_methods
  end

  # There are two possible types of transactions used for this data type:
  #
  # - A Bitcoin transaction is a movement of BTC from one address to
  #   another.
  # - An Ethereum transaction refers to an action initiated by an externally
  #   owned account, which is an account managed by a human, not a contract.
  #   For example, if Bob sends Alice 1 ETH, Bob's account must be debited
  #   and Alice's must be credited. This state-changing action occurs within
  #   a transaction.
  class Transaction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The blockchain network where the transaction occurred.
    member network : (AWS::ManagedBlockchainQuery::QueryNetwork | ::String), "network", converter: AWS::ManagedBlockchainQuery::Converters::QueryNetwork, required: true

    # **Required.**
    # The hash of a transaction. It is generated when a transaction is
    # created.
    member transaction_hash : ::String, "transactionHash", required: true

    # **Required.**
    # The `Timestamp` of the transaction.
    member transaction_timestamp : ::Time, "transactionTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The index of the transaction within a blockchain.
    member transaction_index : ::Int64, "transactionIndex", required: true

    # **Required.**
    # The number of transactions in the block.
    member number_of_transactions : ::Int64, "numberOfTransactions", required: true

    # **Required.**
    # The identifier of the transaction. It is generated whenever a
    # transaction is verified and added to the blockchain.
    member to : ::String, "to", required: true

    # The block hash is a unique identifier for a block. It is a fixed-size
    # string that is calculated by using the information in the block. The
    # block hash is used to verify the integrity of the data in the block.
    member block_hash : ::String, "blockHash"

    # The block number in which the transaction is recorded.
    member block_number : ::String, "blockNumber"

    # The initiator of the transaction. It is either in the form a public
    # key or a contract address.
    member from : ::String, "from"

    # The blockchain address for the contract.
    member contract_address : ::String, "contractAddress"

    # The amount of gas used for the transaction.
    member gas_used : ::String, "gasUsed"

    # The amount of gas used up to the specified point in the block.
    member cumulative_gas_used : ::String, "cumulativeGasUsed"

    # The effective gas price.
    member effective_gas_price : ::String, "effectiveGasPrice"

    # The signature of the transaction. The Z coordinate of a point V.
    member signature_v : ::Int32, "signatureV"

    # The signature of the transaction. The X coordinate of a point R.
    member signature_r : ::String, "signatureR"

    # The signature of the transaction. The Y coordinate of a point S.
    member signature_s : ::String, "signatureS"

    # The transaction fee.
    member transaction_fee : ::String, "transactionFee"

    # The identifier of a Bitcoin transaction. It is generated when a
    # transaction is created.
    member transaction_id : ::String, "transactionId"

    # Specifies whether the transaction has reached Finality.
    member confirmation_status : (AWS::ManagedBlockchainQuery::ConfirmationStatus | ::String), "confirmationStatus", converter: AWS::ManagedBlockchainQuery::Converters::ConfirmationStatus

    # Identifies whether the transaction has succeeded or failed.
    member execution_status : (AWS::ManagedBlockchainQuery::ExecutionStatus | ::String), "executionStatus", converter: AWS::ManagedBlockchainQuery::Converters::ExecutionStatus

    define_shape_methods
  end

  # The container for the properties of a transaction event.
  class TransactionEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The blockchain network where the transaction occurred.
    member network : (AWS::ManagedBlockchainQuery::QueryNetwork | ::String), "network", converter: AWS::ManagedBlockchainQuery::Converters::QueryNetwork, required: true

    # **Required.**
    # The hash of a transaction. It is generated when a transaction is
    # created.
    member transaction_hash : ::String, "transactionHash", required: true

    # **Required.**
    # The type of transaction event.
    member event_type : (AWS::ManagedBlockchainQuery::QueryTransactionEventType | ::String), "eventType", converter: AWS::ManagedBlockchainQuery::Converters::QueryTransactionEventType, required: true

    # The wallet address initiating the transaction. It can either be a
    # public key or a contract.
    member from : ::String, "from"

    # The wallet address receiving the transaction. It can either be a
    # public key or a contract.
    member to : ::String, "to"

    # The value that was transacted.
    member value : ::String, "value"

    # The blockchain address for the contract
    member contract_address : ::String, "contractAddress"

    # The unique identifier for the token involved in the transaction.
    member token_id : ::String, "tokenId"

    # The identifier of a Bitcoin transaction. It is generated when a
    # transaction is created.
    member transaction_id : ::String, "transactionId"

    # The position of the transaction output in the transaction output list.
    member vout_index : ::Int32, "voutIndex"

    # Specifies if the transaction output is spent or unspent. This is only
    # returned for BITCOIN_VOUT event types.
    #
    # **Note:**
    #
    # This is only returned for `BITCOIN_VOUT` event types.
    member vout_spent : ::Bool, "voutSpent"

    # The transactionId that *created* the spent transaction output.
    #
    # **Note:**
    #
    # This is only returned for `BITCOIN_VIN` event types.
    member spent_vout_transaction_id : ::String, "spentVoutTransactionId"

    # The transactionHash that *created* the spent transaction output.
    #
    # **Note:**
    #
    # This is only returned for `BITCOIN_VIN` event types.
    member spent_vout_transaction_hash : ::String, "spentVoutTransactionHash"

    # The position of the spent transaction output in the output list of the
    # *creating transaction*.
    #
    # **Note:**
    #
    # This is only returned for `BITCOIN_VIN` event types.
    member spent_vout_index : ::Int32, "spentVoutIndex"

    member blockchain_instant : AWS::ManagedBlockchainQuery::BlockchainInstant, "blockchainInstant"

    # This container specifies whether the transaction has reached Finality.
    member confirmation_status : (AWS::ManagedBlockchainQuery::ConfirmationStatus | ::String), "confirmationStatus", converter: AWS::ManagedBlockchainQuery::Converters::ConfirmationStatus

    define_shape_methods
  end

  # The container of the transaction output.
  class TransactionOutputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The hash of a transaction. It is generated when a transaction is
    # created.
    member transaction_hash : ::String, "transactionHash", required: true

    # **Required.**
    # The blockchain network where the transaction occurred.
    member network : (AWS::ManagedBlockchainQuery::QueryNetwork | ::String), "network", converter: AWS::ManagedBlockchainQuery::Converters::QueryNetwork, required: true

    # **Required.**
    # The time when the transaction occurred.
    member transaction_timestamp : ::Time, "transactionTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The identifier of a Bitcoin transaction. It is generated when a
    # transaction is created.
    member transaction_id : ::String, "transactionId"

    # Specifies whether to list transactions that have not reached Finality.
    member confirmation_status : (AWS::ManagedBlockchainQuery::ConfirmationStatus | ::String), "confirmationStatus", converter: AWS::ManagedBlockchainQuery::Converters::ConfirmationStatus

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The container for the exception message.
    member message : ::String, "message"

    # **Required.**
    # The container for the reason for the exception
    member reason : (AWS::ManagedBlockchainQuery::ValidationExceptionReason | ::String), "reason", converter: AWS::ManagedBlockchainQuery::Converters::ValidationExceptionReason

    # The container for the `fieldList` of the exception.
    member field_list : ::Array(AWS::ManagedBlockchainQuery::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The resource passed is invalid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The resource passed is invalid.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that triggered the `ValidationException`.
    member name : ::String, "name", required: true

    # **Required.**
    # The `ValidationException` message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ManagedBlockchainQuery::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  # This container specifies filtering attributes related to `BITCOIN_VOUT`
  # event types
  class VoutFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies if the transaction output is spent or unspent.
    member vout_spent : ::Bool, "voutSpent", required: true

    define_shape_methods
  end
end
