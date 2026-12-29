require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ManagedBlockchainQuery
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "managedblockchain-query", sdk_id: "ManagedBlockchain Query")
    end

    private RETRYABLE_ERRORS_BATCHGETTOKENBALANCE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETTOKENBALANCE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETASSETCONTRACT               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETASSETCONTRACT              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTOKENBALANCE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTOKENBALANCE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTRANSACTION                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTRANSACTION                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSETCONTRACTS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTASSETCONTRACTS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFILTEREDTRANSACTIONEVENTS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFILTEREDTRANSACTIONEVENTS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTOKENBALANCES              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTOKENBALANCES             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTRANSACTIONEVENTS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTRANSACTIONEVENTS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTRANSACTIONS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTRANSACTIONS              = ::Set(::String){"ThrottlingException"}
    # Gets the token balance for a batch of tokens by using the
    # `BatchGetTokenBalance` action for every token in the request.
    #
    # **Note:**
    #
    # Only the native tokens BTC and ETH, and the ERC-20, ERC-721, and ERC
    # 1155 token standards are supported.
    rest_operation batch_get_token_balance, "BatchGetTokenBalance", ::AWS::ManagedBlockchainQuery::BatchGetTokenBalanceRequest, ::AWS::ManagedBlockchainQuery::BatchGetTokenBalanceResponse, "POST", "/batch-get-token-balance",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETTOKENBALANCE, throttling_error_codes: THROTTLING_ERRORS_BATCHGETTOKENBALANCE}

    # Gets the information about a specific contract deployed on the
    # blockchain.
    #
    # **Note:**
    #
    # - The Bitcoin blockchain networks do not support this operation.
    # - Metadata is currently only available for some `ERC-20` contracts.
    #   Metadata will be available for additional contracts in the future.
    rest_operation get_asset_contract, "GetAssetContract", ::AWS::ManagedBlockchainQuery::GetAssetContractRequest, ::AWS::ManagedBlockchainQuery::GetAssetContractResponse, "POST", "/get-asset-contract",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETASSETCONTRACT, throttling_error_codes: THROTTLING_ERRORS_GETASSETCONTRACT}

    # Gets the balance of a specific token, including native tokens, for a
    # given address (wallet or contract) on the blockchain.
    #
    # **Note:**
    #
    # Only the native tokens BTC and ETH, and the ERC-20, ERC-721, and ERC
    # 1155 token standards are supported.
    rest_operation get_token_balance, "GetTokenBalance", ::AWS::ManagedBlockchainQuery::GetTokenBalanceRequest, ::AWS::ManagedBlockchainQuery::GetTokenBalanceResponse, "POST", "/get-token-balance",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTOKENBALANCE, throttling_error_codes: THROTTLING_ERRORS_GETTOKENBALANCE}

    # Gets the details of a transaction.
    #
    # **Note:**
    #
    # This action will return transaction details for all transactions that
    # are *confirmed* on the blockchain, even if they have not reached
    # [finality](https://docs.aws.amazon.com/managed-blockchain/latest/ambq-dg/key-concepts.html#finality).
    rest_operation get_transaction, "GetTransaction", ::AWS::ManagedBlockchainQuery::GetTransactionRequest, ::AWS::ManagedBlockchainQuery::GetTransactionResponse, "POST", "/get-transaction",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTRANSACTION, throttling_error_codes: THROTTLING_ERRORS_GETTRANSACTION}

    # Lists all the contracts for a given contract type deployed by an
    # address (either a contract address or a wallet address).
    #
    # The Bitcoin blockchain networks do not support this operation.
    rest_operation list_asset_contracts, "ListAssetContracts", ::AWS::ManagedBlockchainQuery::ListAssetContractsRequest, ::AWS::ManagedBlockchainQuery::ListAssetContractsResponse, "POST", "/list-asset-contracts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTASSETCONTRACTS, throttling_error_codes: THROTTLING_ERRORS_LISTASSETCONTRACTS}

    # Lists all the transaction events for an address on the blockchain.
    #
    # **Note:**
    #
    # This operation is only supported on the Bitcoin networks.
    rest_operation list_filtered_transaction_events, "ListFilteredTransactionEvents", ::AWS::ManagedBlockchainQuery::ListFilteredTransactionEventsRequest, ::AWS::ManagedBlockchainQuery::ListFilteredTransactionEventsResponse, "POST", "/list-filtered-transaction-events",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFILTEREDTRANSACTIONEVENTS, throttling_error_codes: THROTTLING_ERRORS_LISTFILTEREDTRANSACTIONEVENTS}

    # This action returns the following for a given blockchain network:
    #
    # - Lists all token balances owned by an address (either a contract
    #   address or a wallet address).
    # - Lists all token balances for all tokens created by a contract.
    # - Lists all token balances for a given token.
    #
    # **Note:**
    #
    # You must always specify the network property of the `tokenFilter` when
    # using this operation.
    rest_operation list_token_balances, "ListTokenBalances", ::AWS::ManagedBlockchainQuery::ListTokenBalancesRequest, ::AWS::ManagedBlockchainQuery::ListTokenBalancesResponse, "POST", "/list-token-balances",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTOKENBALANCES, throttling_error_codes: THROTTLING_ERRORS_LISTTOKENBALANCES}

    # Lists all the transaction events for a transaction
    #
    # **Note:**
    #
    # This action will return transaction details for all transactions that
    # are *confirmed* on the blockchain, even if they have not reached
    # [finality](https://docs.aws.amazon.com/managed-blockchain/latest/ambq-dg/key-concepts.html#finality).
    rest_operation list_transaction_events, "ListTransactionEvents", ::AWS::ManagedBlockchainQuery::ListTransactionEventsRequest, ::AWS::ManagedBlockchainQuery::ListTransactionEventsResponse, "POST", "/list-transaction-events",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTRANSACTIONEVENTS, throttling_error_codes: THROTTLING_ERRORS_LISTTRANSACTIONEVENTS}

    # Lists all the transaction events for a transaction.
    rest_operation list_transactions, "ListTransactions", ::AWS::ManagedBlockchainQuery::ListTransactionsRequest, ::AWS::ManagedBlockchainQuery::ListTransactionsResponse, "POST", "/list-transactions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTRANSACTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTTRANSACTIONS}

    def list_asset_contracts_pages(input : ListAssetContractsRequest) : ::Iterator(ListAssetContractsResponse)
      Paginators::ListAssetContracts.new(self, input)
    end

    define_kwargs_overload(:list_asset_contracts_pages, ListAssetContractsRequest, ::Iterator(ListAssetContractsResponse))

    def list_asset_contracts_each_item(input : ListAssetContractsRequest) : ::Iterator(AssetContract)
      list_asset_contracts_pages(input).flat_map do |page|
        page.contracts || ::Array(AssetContract?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_contracts_each_item, ListAssetContractsRequest, ::Iterator(AssetContract))

    def list_filtered_transaction_events_pages(input : ListFilteredTransactionEventsRequest) : ::Iterator(ListFilteredTransactionEventsResponse)
      Paginators::ListFilteredTransactionEvents.new(self, input)
    end

    define_kwargs_overload(:list_filtered_transaction_events_pages, ListFilteredTransactionEventsRequest, ::Iterator(ListFilteredTransactionEventsResponse))

    def list_filtered_transaction_events_each_item(input : ListFilteredTransactionEventsRequest) : ::Iterator(TransactionEvent)
      list_filtered_transaction_events_pages(input).flat_map do |page|
        page.events || ::Array(TransactionEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_filtered_transaction_events_each_item, ListFilteredTransactionEventsRequest, ::Iterator(TransactionEvent))

    def list_token_balances_pages(input : ListTokenBalancesRequest) : ::Iterator(ListTokenBalancesResponse)
      Paginators::ListTokenBalances.new(self, input)
    end

    define_kwargs_overload(:list_token_balances_pages, ListTokenBalancesRequest, ::Iterator(ListTokenBalancesResponse))

    def list_token_balances_each_item(input : ListTokenBalancesRequest) : ::Iterator(TokenBalance)
      list_token_balances_pages(input).flat_map do |page|
        page.token_balances || ::Array(TokenBalance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_token_balances_each_item, ListTokenBalancesRequest, ::Iterator(TokenBalance))

    def list_transaction_events_pages(input : ListTransactionEventsRequest) : ::Iterator(ListTransactionEventsResponse)
      Paginators::ListTransactionEvents.new(self, input)
    end

    define_kwargs_overload(:list_transaction_events_pages, ListTransactionEventsRequest, ::Iterator(ListTransactionEventsResponse))

    def list_transaction_events_each_item(input : ListTransactionEventsRequest) : ::Iterator(TransactionEvent)
      list_transaction_events_pages(input).flat_map do |page|
        page.events || ::Array(TransactionEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_transaction_events_each_item, ListTransactionEventsRequest, ::Iterator(TransactionEvent))

    def list_transactions_pages(input : ListTransactionsRequest) : ::Iterator(ListTransactionsResponse)
      Paginators::ListTransactions.new(self, input)
    end

    define_kwargs_overload(:list_transactions_pages, ListTransactionsRequest, ::Iterator(ListTransactionsResponse))

    def list_transactions_each_item(input : ListTransactionsRequest) : ::Iterator(TransactionOutputItem)
      list_transactions_pages(input).flat_map do |page|
        page.transactions || ::Array(TransactionOutputItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_transactions_each_item, ListTransactionsRequest, ::Iterator(TransactionOutputItem))
    OPERATIONS = {
      {name: :batch_get_token_balance, input: BatchGetTokenBalanceRequest, output: BatchGetTokenBalanceResponse, kind: :request},
      {name: :get_asset_contract, input: GetAssetContractRequest, output: GetAssetContractResponse, kind: :request},
      {name: :get_token_balance, input: GetTokenBalanceRequest, output: GetTokenBalanceResponse, kind: :request},
      {name: :get_transaction, input: GetTransactionRequest, output: GetTransactionResponse, kind: :request},
      {name: :list_asset_contracts, input: ListAssetContractsRequest, output: ListAssetContractsResponse, kind: :request},
      {name: :list_filtered_transaction_events, input: ListFilteredTransactionEventsRequest, output: ListFilteredTransactionEventsResponse, kind: :request},
      {name: :list_token_balances, input: ListTokenBalancesRequest, output: ListTokenBalancesResponse, kind: :request},
      {name: :list_transaction_events, input: ListTransactionEventsRequest, output: ListTransactionEventsResponse, kind: :request},
      {name: :list_transactions, input: ListTransactionsRequest, output: ListTransactionsResponse, kind: :request},
    }
  end
end
