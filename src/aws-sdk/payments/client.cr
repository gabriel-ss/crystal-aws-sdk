require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Payments
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSPayments", "payments", "1.0", config, sdk_id: "Payments")
    end

    private RETRYABLE_ERRORS_BATCHGETFINANCIALRECORD  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETFINANCIALRECORD = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCOUNTBALANCE        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCOUNTBALANCE       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFINANCIALRECORD       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFINANCIALRECORD      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPAYMENTINSTRUMENT     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPAYMENTINSTRUMENT    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFINANCIALRECORDS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFINANCIALRECORDS    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPAYMENTINSTRUMENTS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPAYMENTINSTRUMENTS  = ::Set(::String){"ThrottlingException"}
    # Retrieves up to 100 financial records in one request, including the
    # details that are specific to each record's type. Identify each record
    # by its ID or by its invoice ID. Results can be partial: each key that
    # you request appears once in the response, either as a record in
    # `financialRecords` or as an error in `errors`. A key that matches no
    # record on your account is returned in `errors` and doesn't fail the
    # request. This operation provides strongly consistent reads.
    #
    # To use this operation, you must have Amazon Web Services Identity and
    # Access Management (IAM) permission for both
    # `payments:BatchGetFinancialRecord` and `payments:GetPaymentStatus`.
    json_operation batch_get_financial_record, "BatchGetFinancialRecord", ::AWS::Payments::BatchGetFinancialRecordRequest, ::AWS::Payments::BatchGetFinancialRecordResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETFINANCIALRECORD, throttling_error_codes: THROTTLING_ERRORS_BATCHGETFINANCIALRECORD}

    # Retrieves one balance of your account, selected by balance type, as
    # one amount for each merchant of record and currency. Each amount is
    # the sum of the outstanding balances of your invoices or credit memos
    # that have the status `OUTSTANDING`. Amounts are never added together
    # across merchants of record or currencies. This operation is eventually
    # consistent. Results are paginated. Use `nextToken` to retrieve more
    # results.
    #
    # To use this operation, you must have Amazon Web Services Identity and
    # Access Management (IAM) permission for both
    # `payments:GetAccountBalance` and `payments:GetPaymentStatus`.
    json_operation get_account_balance, "GetAccountBalance", ::AWS::Payments::GetAccountBalanceRequest, ::AWS::Payments::GetAccountBalanceResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCOUNTBALANCE, throttling_error_codes: THROTTLING_ERRORS_GETACCOUNTBALANCE}

    # Retrieves a single financial record, including the details that are
    # specific to its type. Specify exactly one of the following:
    #
    # - The ID that Amazon Web Services Payments issued for the record, in
    #   `identifier`.
    # - The invoice ID that Amazon Web Services Invoicing issued for an
    #   invoice or a credit memo, in `invoiceIdentifier`.
    #
    # If you specify both or neither, the request fails with
    # `ValidationException`. If no record on your account matches, the
    # request fails with `ResourceNotFoundException`.
    #
    # This operation provides strongly consistent reads.
    #
    # To use this operation, you must have Amazon Web Services Identity and
    # Access Management (IAM) permission for both
    # `payments:GetFinancialRecord` and `payments:GetPaymentStatus`.
    json_operation get_financial_record, "GetFinancialRecord", ::AWS::Payments::GetFinancialRecordRequest, ::AWS::Payments::GetFinancialRecordResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFINANCIALRECORD, throttling_error_codes: THROTTLING_ERRORS_GETFINANCIALRECORD}

    # Retrieves a payment instrument on your account, including the details
    # that are specific to its payment method, such as a card's last four
    # digits. Identify the instrument by its Amazon Resource Name (ARN) or
    # by its ID. `ListPaymentInstruments` returns both.
    #
    # To use this operation, you must have Amazon Web Services Identity and
    # Access Management (IAM) permission for
    # `payments:GetPaymentInstrument`. You can scope this permission to the
    # instrument's ARN.
    json_operation get_payment_instrument, "GetPaymentInstrument", ::AWS::Payments::GetPaymentInstrumentRequest, ::AWS::Payments::GetPaymentInstrumentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPAYMENTINSTRUMENT, throttling_error_codes: THROTTLING_ERRORS_GETPAYMENTINSTRUMENT}

    # Lists the financial records on your account, with the newest first by
    # default. A financial record is an invoice or a credit memo. You must
    # specify at least one record type in `types`. You can narrow the
    # results further by settlement status and issue date. This operation
    # returns summaries. To get the details that are specific to a record's
    # type, use `GetFinancialRecord` or `BatchGetFinancialRecord`. Results
    # are paginated. Use `nextToken` to retrieve more results.
    #
    # To use this operation, you must have Amazon Web Services Identity and
    # Access Management (IAM) permission for both
    # `payments:ListFinancialRecords` and `payments:GetPaymentStatus`.
    json_operation list_financial_records, "ListFinancialRecords", ::AWS::Payments::ListFinancialRecordsRequest, ::AWS::Payments::ListFinancialRecordsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFINANCIALRECORDS, throttling_error_codes: THROTTLING_ERRORS_LISTFINANCIALRECORDS}

    # Lists the payment instruments on your account. This operation returns
    # summaries. To get the details that are specific to an instrument's
    # payment method, use `GetPaymentInstrument`. Results are paginated. Use
    # `nextToken` to retrieve more results.
    #
    # To use this operation, you must have Amazon Web Services Identity and
    # Access Management (IAM) permission for
    # `payments:ListPaymentInstruments`.
    json_operation list_payment_instruments, "ListPaymentInstruments", ::AWS::Payments::ListPaymentInstrumentsRequest, ::AWS::Payments::ListPaymentInstrumentsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPAYMENTINSTRUMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTPAYMENTINSTRUMENTS}

    def get_account_balance_pages(input : GetAccountBalanceRequest) : ::Iterator(GetAccountBalanceResponse)
      Paginators::GetAccountBalance.new(self, input)
    end

    define_kwargs_overload(:get_account_balance_pages, GetAccountBalanceRequest, ::Iterator(GetAccountBalanceResponse))

    def get_account_balance_each_item(input : GetAccountBalanceRequest) : ::Iterator(AccountBalance)
      get_account_balance_pages(input).flat_map do |page|
        page.account_balances || ::Array(AccountBalance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_account_balance_each_item, GetAccountBalanceRequest, ::Iterator(AccountBalance))

    def list_financial_records_pages(input : ListFinancialRecordsRequest) : ::Iterator(ListFinancialRecordsResponse)
      Paginators::ListFinancialRecords.new(self, input)
    end

    define_kwargs_overload(:list_financial_records_pages, ListFinancialRecordsRequest, ::Iterator(ListFinancialRecordsResponse))

    def list_financial_records_each_item(input : ListFinancialRecordsRequest) : ::Iterator(FinancialRecordSummary)
      list_financial_records_pages(input).flat_map do |page|
        page.financial_record_summaries || ::Array(FinancialRecordSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_financial_records_each_item, ListFinancialRecordsRequest, ::Iterator(FinancialRecordSummary))

    def list_payment_instruments_pages(input : ListPaymentInstrumentsRequest) : ::Iterator(ListPaymentInstrumentsResponse)
      Paginators::ListPaymentInstruments.new(self, input)
    end

    define_kwargs_overload(:list_payment_instruments_pages, ListPaymentInstrumentsRequest, ::Iterator(ListPaymentInstrumentsResponse))

    def list_payment_instruments_each_item(input : ListPaymentInstrumentsRequest) : ::Iterator(PaymentInstrumentSummary)
      list_payment_instruments_pages(input).flat_map do |page|
        page.payment_instrument_summaries || ::Array(PaymentInstrumentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_payment_instruments_each_item, ListPaymentInstrumentsRequest, ::Iterator(PaymentInstrumentSummary))
    OPERATIONS = {
      {name: :batch_get_financial_record, input: BatchGetFinancialRecordRequest, output: BatchGetFinancialRecordResponse, kind: :request},
      {name: :get_account_balance, input: GetAccountBalanceRequest, output: GetAccountBalanceResponse, kind: :request},
      {name: :get_financial_record, input: GetFinancialRecordRequest, output: GetFinancialRecordResponse, kind: :request},
      {name: :get_payment_instrument, input: GetPaymentInstrumentRequest, output: GetPaymentInstrumentResponse, kind: :request},
      {name: :list_financial_records, input: ListFinancialRecordsRequest, output: ListFinancialRecordsResponse, kind: :request},
      {name: :list_payment_instruments, input: ListPaymentInstrumentsRequest, output: ListPaymentInstrumentsResponse, kind: :request},
    }
  end
end
