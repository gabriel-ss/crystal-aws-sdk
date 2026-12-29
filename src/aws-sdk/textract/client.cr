require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Textract
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("Textract", "textract", config, sdk_id: "Textract")
    end

    # Analyzes an input document for relationships between detected items.
    #
    # The types of information returned are as follows:
    #
    # - Form data (key-value pairs). The related information is returned in
    #   two Block objects, each of type `KEY_VALUE_SET`: a KEY `Block`
    #   object and a VALUE `Block` object. For example, *Name: Ana Silva
    #   Carolina* contains a key and value. *Name:* is the key. *Ana Silva
    #   Carolina* is the value.
    # - Table and table cell data. A TABLE `Block` object contains
    #   information about a detected table. A CELL `Block` object is
    #   returned for each cell in a table.
    # - Lines and words of text. A LINE `Block` object contains one or more
    #   WORD `Block` objects. All lines and words that are detected in the
    #   document are returned (including text that doesn't have a
    #   relationship with the value of `FeatureTypes`).
    # - Signatures. A SIGNATURE `Block` object contains the location
    #   information of a signature in a document. If used in conjunction
    #   with forms or tables, a signature can be given a Key-Value pairing
    #   or be detected in the cell of a table.
    # - Query. A QUERY Block object contains the query text, alias and link
    #   to the associated Query results block object.
    # - Query Result. A QUERY_RESULT Block object contains the answer to the
    #   query and an ID that connects it to the query asked. This Block also
    #   contains a confidence score.
    #
    # Selection elements such as check boxes and option buttons (radio
    # buttons) can be detected in form data and in tables. A
    # SELECTION_ELEMENT `Block` object contains information about a
    # selection element, including the selection status.
    #
    # You can choose which type of analysis to perform by specifying the
    # `FeatureTypes` list.
    #
    # The output is returned in a list of `Block` objects.
    #
    # `AnalyzeDocument` is a synchronous operation. To analyze documents
    # asynchronously, use StartDocumentAnalysis.
    #
    # For more information, see [Document Text
    # Analysis](https://docs.aws.amazon.com/textract/latest/dg/how-it-works-analyzing.html).
    cbor_operation analyze_document, "AnalyzeDocument", ::AWS::Textract::AnalyzeDocumentRequest, ::AWS::Textract::AnalyzeDocumentResponse,
      errors: [AccessDeniedException, BadDocumentException, DocumentTooLargeException, HumanLoopQuotaExceededException, InternalServerError, InvalidParameterException, InvalidS3ObjectException, ProvisionedThroughputExceededException, ThrottlingException, UnsupportedDocumentException]

    # `AnalyzeExpense` synchronously analyzes an input document for
    # financially related relationships between text.
    #
    # Information is returned as `ExpenseDocuments` and seperated as
    # follows:
    #
    # - `LineItemGroups`- A data set containing `LineItems` which store
    #   information about the lines of text, such as an item purchased and
    #   its price on a receipt.
    # - `SummaryFields`- Contains all other information a receipt, such as
    #   header information or the vendors name.
    cbor_operation analyze_expense, "AnalyzeExpense", ::AWS::Textract::AnalyzeExpenseRequest, ::AWS::Textract::AnalyzeExpenseResponse,
      errors: [AccessDeniedException, BadDocumentException, DocumentTooLargeException, InternalServerError, InvalidParameterException, InvalidS3ObjectException, ProvisionedThroughputExceededException, ThrottlingException, UnsupportedDocumentException]

    # Analyzes identity documents for relevant information. This information
    # is extracted and returned as `IdentityDocumentFields`, which records
    # both the normalized field and value of the extracted text. Unlike
    # other Amazon Textract operations, `AnalyzeID` doesn't return any
    # Geometry data.
    cbor_operation analyze_id, "AnalyzeID", ::AWS::Textract::AnalyzeIDRequest, ::AWS::Textract::AnalyzeIDResponse,
      errors: [AccessDeniedException, BadDocumentException, DocumentTooLargeException, InternalServerError, InvalidParameterException, InvalidS3ObjectException, ProvisionedThroughputExceededException, ThrottlingException, UnsupportedDocumentException]

    # Creates an adapter, which can be fine-tuned for enhanced performance
    # on user provided documents. Takes an AdapterName and FeatureType.
    # Currently the only supported feature type is `QUERIES`. You can also
    # provide a Description, Tags, and a ClientRequestToken. You can choose
    # whether or not the adapter should be AutoUpdated with the AutoUpdate
    # argument. By default, AutoUpdate is set to DISABLED.
    cbor_operation create_adapter, "CreateAdapter", ::AWS::Textract::CreateAdapterRequest, ::AWS::Textract::CreateAdapterResponse,
      errors: [AccessDeniedException, ConflictException, IdempotentParameterMismatchException, InternalServerError, InvalidParameterException, LimitExceededException, ProvisionedThroughputExceededException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new version of an adapter. Operates on a provided AdapterId
    # and a specified dataset provided via the DatasetConfig argument.
    # Requires that you specify an Amazon S3 bucket with the OutputConfig
    # argument. You can provide an optional KMSKeyId, an optional
    # ClientRequestToken, and optional tags.
    cbor_operation create_adapter_version, "CreateAdapterVersion", ::AWS::Textract::CreateAdapterVersionRequest, ::AWS::Textract::CreateAdapterVersionResponse,
      errors: [AccessDeniedException, ConflictException, IdempotentParameterMismatchException, InternalServerError, InvalidKMSKeyException, InvalidParameterException, InvalidS3ObjectException, LimitExceededException, ProvisionedThroughputExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a blueprint that defines the schema Amazon Textract uses to
    # extract structured data from a document during a document insights
    # job. A blueprint describes the fields to extract and how to normalize
    # them.
    cbor_operation create_blueprint, "CreateBlueprint", ::AWS::Textract::CreateBlueprintRequest, ::AWS::Textract::CreateBlueprintResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerError, InvalidParameterException, LimitExceededException, ProvisionedThroughputExceededException, ValidationException],
      idempotency_token: true

    # Creates a new, immutable version of an existing blueprint so that
    # projects can pin to a specific version.
    cbor_operation create_blueprint_version, "CreateBlueprintVersion", ::AWS::Textract::CreateBlueprintVersionRequest, ::AWS::Textract::CreateBlueprintVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerError, InvalidParameterException, LimitExceededException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Creates a project that groups the configuration used to run document
    # insights jobs.
    cbor_operation create_project, "CreateProject", ::AWS::Textract::CreateProjectRequest, ::AWS::Textract::CreateProjectResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerError, InvalidParameterException, LimitExceededException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Deletes an Amazon Textract adapter. Takes an AdapterId and deletes the
    # adapter specified by the ID.
    cbor_operation delete_adapter, "DeleteAdapter", ::AWS::Textract::DeleteAdapterRequest, ::AWS::Textract::DeleteAdapterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Textract adapter version. Requires that you specify
    # both an AdapterId and a AdapterVersion. Deletes the adapter version
    # specified by the AdapterId and the AdapterVersion.
    cbor_operation delete_adapter_version, "DeleteAdapterVersion", ::AWS::Textract::DeleteAdapterVersionRequest, ::AWS::Textract::DeleteAdapterVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a blueprint, or a specific version of a blueprint.
    cbor_operation delete_blueprint, "DeleteBlueprint", ::AWS::Textract::DeleteBlueprintRequest, ::AWS::Textract::DeleteBlueprintResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException]

    # Deletes a project.
    cbor_operation delete_project, "DeleteProject", ::AWS::Textract::DeleteProjectRequest, ::AWS::Textract::DeleteProjectResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException]

    # Detects text in the input document. Amazon Textract can detect lines
    # of text and the words that make up a line of text. The input document
    # must be in one of the following image formats: JPEG, PNG, PDF, or
    # TIFF. `DetectDocumentText` returns the detected text in an array of
    # Block objects.
    #
    # Each document page has as an associated `Block` of type PAGE. Each
    # PAGE `Block` object is the parent of LINE `Block` objects that
    # represent the lines of detected text on a page. A LINE `Block` object
    # is a parent for each word that makes up the line. Words are
    # represented by `Block` objects of type WORD.
    #
    # `DetectDocumentText` is a synchronous operation. To analyze documents
    # asynchronously, use StartDocumentTextDetection.
    #
    # For more information, see [Document Text
    # Detection](https://docs.aws.amazon.com/textract/latest/dg/how-it-works-detecting.html).
    cbor_operation detect_document_text, "DetectDocumentText", ::AWS::Textract::DetectDocumentTextRequest, ::AWS::Textract::DetectDocumentTextResponse,
      errors: [AccessDeniedException, BadDocumentException, DocumentTooLargeException, InternalServerError, InvalidParameterException, InvalidS3ObjectException, ProvisionedThroughputExceededException, ThrottlingException, UnsupportedDocumentException]

    # Gets configuration information for an adapter specified by an
    # AdapterId, returning information on AdapterName, Description,
    # CreationTime, AutoUpdate status, and FeatureTypes.
    cbor_operation get_adapter, "GetAdapter", ::AWS::Textract::GetAdapterRequest, ::AWS::Textract::GetAdapterResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets configuration information for the specified adapter version,
    # including: AdapterId, AdapterVersion, FeatureTypes, Status,
    # StatusMessage, DatasetConfig, KMSKeyId, OutputConfig, Tags and
    # EvaluationMetrics.
    cbor_operation get_adapter_version, "GetAdapterVersion", ::AWS::Textract::GetAdapterVersionRequest, ::AWS::Textract::GetAdapterVersionResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the details of a blueprint, including its schema, encryption
    # settings, and timestamps.
    cbor_operation get_blueprint, "GetBlueprint", ::AWS::Textract::GetBlueprintRequest, ::AWS::Textract::GetBlueprintResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException]

    # Gets the results for an Amazon Textract asynchronous operation that
    # analyzes text in a document.
    #
    # You start asynchronous text analysis by calling StartDocumentAnalysis,
    # which returns a job identifier (`JobId`). When the text analysis
    # operation finishes, Amazon Textract publishes a completion status to
    # the Amazon Simple Notification Service (Amazon SNS) topic that's
    # registered in the initial call to `StartDocumentAnalysis`. To get the
    # results of the text-detection operation, first check that the status
    # value published to the Amazon SNS topic is `SUCCEEDED`. If so, call
    # `GetDocumentAnalysis`, and pass the job identifier (`JobId`) from the
    # initial call to `StartDocumentAnalysis`.
    #
    # `GetDocumentAnalysis` returns an array of Block objects. The following
    # types of information are returned:
    #
    # - Form data (key-value pairs). The related information is returned in
    #   two Block objects, each of type `KEY_VALUE_SET`: a KEY `Block`
    #   object and a VALUE `Block` object. For example, *Name: Ana Silva
    #   Carolina* contains a key and value. *Name:* is the key. *Ana Silva
    #   Carolina* is the value.
    # - Table and table cell data. A TABLE `Block` object contains
    #   information about a detected table. A CELL `Block` object is
    #   returned for each cell in a table.
    # - Lines and words of text. A LINE `Block` object contains one or more
    #   WORD `Block` objects. All lines and words that are detected in the
    #   document are returned (including text that doesn't have a
    #   relationship with the value of the `StartDocumentAnalysis`
    #   `FeatureTypes` input parameter).
    # - Query. A QUERY Block object contains the query text, alias and link
    #   to the associated Query results block object.
    # - Query Results. A QUERY_RESULT Block object contains the answer to
    #   the query and an ID that connects it to the query asked. This Block
    #   also contains a confidence score.
    #
    # **Note:**
    #
    # While processing a document with queries, look out for
    # `INVALID_REQUEST_PARAMETERS` output. This indicates that either the
    # per page query limit has been exceeded or that the operation is trying
    # to query a page in the document which doesn’t exist.
    #
    # Selection elements such as check boxes and option buttons (radio
    # buttons) can be detected in form data and in tables. A
    # SELECTION_ELEMENT `Block` object contains information about a
    # selection element, including the selection status.
    #
    # Use the `MaxResults` parameter to limit the number of blocks that are
    # returned. If there are more results than specified in `MaxResults`,
    # the value of `NextToken` in the operation response contains a
    # pagination token for getting the next set of results. To get the next
    # page of results, call `GetDocumentAnalysis`, and populate the
    # `NextToken` request parameter with the token value that's returned
    # from the previous call to `GetDocumentAnalysis`.
    #
    # For more information, see [Document Text
    # Analysis](https://docs.aws.amazon.com/textract/latest/dg/how-it-works-analyzing.html).
    cbor_operation get_document_analysis, "GetDocumentAnalysis", ::AWS::Textract::GetDocumentAnalysisRequest, ::AWS::Textract::GetDocumentAnalysisResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidJobIdException, InvalidKMSKeyException, InvalidParameterException, InvalidS3ObjectException, ProvisionedThroughputExceededException, ThrottlingException]

    # Gets the status and results of a document insights job that was
    # started by StartDocumentInsights.
    cbor_operation get_document_insights, "GetDocumentInsights", ::AWS::Textract::GetDocumentInsightsRequest, ::AWS::Textract::GetDocumentInsightsResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidJobIdException, InvalidParameterException, ProvisionedThroughputExceededException, ValidationException]

    # Gets the results for an Amazon Textract asynchronous operation that
    # detects text in a document. Amazon Textract can detect lines of text
    # and the words that make up a line of text.
    #
    # You start asynchronous text detection by calling
    # StartDocumentTextDetection, which returns a job identifier (`JobId`).
    # When the text detection operation finishes, Amazon Textract publishes
    # a completion status to the Amazon Simple Notification Service (Amazon
    # SNS) topic that's registered in the initial call to
    # `StartDocumentTextDetection`. To get the results of the text-detection
    # operation, first check that the status value published to the Amazon
    # SNS topic is `SUCCEEDED`. If so, call `GetDocumentTextDetection`, and
    # pass the job identifier (`JobId`) from the initial call to
    # `StartDocumentTextDetection`.
    #
    # `GetDocumentTextDetection` returns an array of Block objects.
    #
    # Each document page has as an associated `Block` of type PAGE. Each
    # PAGE `Block` object is the parent of LINE `Block` objects that
    # represent the lines of detected text on a page. A LINE `Block` object
    # is a parent for each word that makes up the line. Words are
    # represented by `Block` objects of type WORD.
    #
    # Use the MaxResults parameter to limit the number of blocks that are
    # returned. If there are more results than specified in `MaxResults`,
    # the value of `NextToken` in the operation response contains a
    # pagination token for getting the next set of results. To get the next
    # page of results, call `GetDocumentTextDetection`, and populate the
    # `NextToken` request parameter with the token value that's returned
    # from the previous call to `GetDocumentTextDetection`.
    #
    # For more information, see [Document Text
    # Detection](https://docs.aws.amazon.com/textract/latest/dg/how-it-works-detecting.html).
    cbor_operation get_document_text_detection, "GetDocumentTextDetection", ::AWS::Textract::GetDocumentTextDetectionRequest, ::AWS::Textract::GetDocumentTextDetectionResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidJobIdException, InvalidKMSKeyException, InvalidParameterException, InvalidS3ObjectException, ProvisionedThroughputExceededException, ThrottlingException]

    # Gets the results for an Amazon Textract asynchronous operation that
    # analyzes invoices and receipts. Amazon Textract finds contact
    # information, items purchased, and vendor name, from input invoices and
    # receipts.
    #
    # You start asynchronous invoice/receipt analysis by calling
    # StartExpenseAnalysis, which returns a job identifier (`JobId`). Upon
    # completion of the invoice/receipt analysis, Amazon Textract publishes
    # the completion status to the Amazon Simple Notification Service
    # (Amazon SNS) topic. This topic must be registered in the initial call
    # to `StartExpenseAnalysis`. To get the results of the invoice/receipt
    # analysis operation, first ensure that the status value published to
    # the Amazon SNS topic is `SUCCEEDED`. If so, call `GetExpenseAnalysis`,
    # and pass the job identifier (`JobId`) from the initial call to
    # `StartExpenseAnalysis`.
    #
    # Use the MaxResults parameter to limit the number of blocks that are
    # returned. If there are more results than specified in `MaxResults`,
    # the value of `NextToken` in the operation response contains a
    # pagination token for getting the next set of results. To get the next
    # page of results, call `GetExpenseAnalysis`, and populate the
    # `NextToken` request parameter with the token value that's returned
    # from the previous call to `GetExpenseAnalysis`.
    #
    # For more information, see [Analyzing Invoices and
    # Receipts](https://docs.aws.amazon.com/textract/latest/dg/invoices-receipts.html).
    cbor_operation get_expense_analysis, "GetExpenseAnalysis", ::AWS::Textract::GetExpenseAnalysisRequest, ::AWS::Textract::GetExpenseAnalysisResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidJobIdException, InvalidKMSKeyException, InvalidParameterException, InvalidS3ObjectException, ProvisionedThroughputExceededException, ThrottlingException]

    # Gets the results for an Amazon Textract asynchronous operation that
    # analyzes text in a lending document.
    #
    # You start asynchronous text analysis by calling
    # `StartLendingAnalysis`, which returns a job identifier (`JobId`). When
    # the text analysis operation finishes, Amazon Textract publishes a
    # completion status to the Amazon Simple Notification Service (Amazon
    # SNS) topic that's registered in the initial call to
    # `StartLendingAnalysis`.
    #
    # To get the results of the text analysis operation, first check that
    # the status value published to the Amazon SNS topic is SUCCEEDED. If
    # so, call GetLendingAnalysis, and pass the job identifier (`JobId`)
    # from the initial call to `StartLendingAnalysis`.
    cbor_operation get_lending_analysis, "GetLendingAnalysis", ::AWS::Textract::GetLendingAnalysisRequest, ::AWS::Textract::GetLendingAnalysisResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidJobIdException, InvalidKMSKeyException, InvalidParameterException, InvalidS3ObjectException, ProvisionedThroughputExceededException, ThrottlingException]

    # Gets summarized results for the `StartLendingAnalysis` operation,
    # which analyzes text in a lending document. The returned summary
    # consists of information about documents grouped together by a common
    # document type. Information like detected signatures, page numbers, and
    # split documents is returned with respect to the type of grouped
    # document.
    #
    # You start asynchronous text analysis by calling
    # `StartLendingAnalysis`, which returns a job identifier (`JobId`). When
    # the text analysis operation finishes, Amazon Textract publishes a
    # completion status to the Amazon Simple Notification Service (Amazon
    # SNS) topic that's registered in the initial call to
    # `StartLendingAnalysis`.
    #
    # To get the results of the text analysis operation, first check that
    # the status value published to the Amazon SNS topic is SUCCEEDED. If
    # so, call `GetLendingAnalysisSummary`, and pass the job identifier
    # (`JobId`) from the initial call to `StartLendingAnalysis`.
    cbor_operation get_lending_analysis_summary, "GetLendingAnalysisSummary", ::AWS::Textract::GetLendingAnalysisSummaryRequest, ::AWS::Textract::GetLendingAnalysisSummaryResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidJobIdException, InvalidKMSKeyException, InvalidParameterException, InvalidS3ObjectException, ProvisionedThroughputExceededException, ThrottlingException]

    # Gets the details of a project, including its configuration, status,
    # and timestamps.
    cbor_operation get_project, "GetProject", ::AWS::Textract::GetProjectRequest, ::AWS::Textract::GetProjectResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException]

    # Lists all adapters that match the specified filtration criteria.
    cbor_operation list_adapters, "ListAdapters", ::AWS::Textract::ListAdaptersRequest, ::AWS::Textract::ListAdaptersResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ThrottlingException, ValidationException]

    # List all version of an adapter that meet the specified filtration
    # criteria.
    cbor_operation list_adapter_versions, "ListAdapterVersions", ::AWS::Textract::ListAdapterVersionsRequest, ::AWS::Textract::ListAdapterVersionsResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the blueprints that are available to the caller, with optional
    # filtering by project and resource owner. The results are paginated. If
    # the response includes a `NextToken` value, pass it in a subsequent
    # call to retrieve the next page of results.
    cbor_operation list_blueprints, "ListBlueprints", ::AWS::Textract::ListBlueprintsRequest, ::AWS::Textract::ListBlueprintsResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException]

    # Lists the projects that are available to the caller, with optional
    # filtering by blueprint. The results are paginated. If the response
    # includes a `NextToken` value, pass it in a subsequent call to retrieve
    # the next page of results.
    cbor_operation list_projects, "ListProjects", ::AWS::Textract::ListProjectsRequest, ::AWS::Textract::ListProjectsResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException]

    # Lists all tags for an Amazon Textract resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Textract::ListTagsForResourceRequest, ::AWS::Textract::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts the asynchronous analysis of an input document for
    # relationships between detected items such as key-value pairs, tables,
    # and selection elements.
    #
    # `StartDocumentAnalysis` can analyze text in documents that are in
    # JPEG, PNG, TIFF, and PDF format. The documents are stored in an Amazon
    # S3 bucket. Use DocumentLocation to specify the bucket name and file
    # name of the document.
    #
    # `StartDocumentAnalysis` returns a job identifier (`JobId`) that you
    # use to get the results of the operation. When text analysis is
    # finished, Amazon Textract publishes a completion status to the Amazon
    # Simple Notification Service (Amazon SNS) topic that you specify in
    # `NotificationChannel`. To get the results of the text analysis
    # operation, first check that the status value published to the Amazon
    # SNS topic is `SUCCEEDED`. If so, call GetDocumentAnalysis, and pass
    # the job identifier (`JobId`) from the initial call to
    # `StartDocumentAnalysis`.
    #
    # For more information, see [Document Text
    # Analysis](https://docs.aws.amazon.com/textract/latest/dg/how-it-works-analyzing.html).
    cbor_operation start_document_analysis, "StartDocumentAnalysis", ::AWS::Textract::StartDocumentAnalysisRequest, ::AWS::Textract::StartDocumentAnalysisResponse,
      errors: [AccessDeniedException, BadDocumentException, DocumentTooLargeException, IdempotentParameterMismatchException, InternalServerError, InvalidKMSKeyException, InvalidParameterException, InvalidS3ObjectException, LimitExceededException, ProvisionedThroughputExceededException, ThrottlingException, UnsupportedDocumentException]

    # Starts an asynchronous job that analyzes a document using the
    # configuration defined by a project or a set of blueprints. Use
    # GetDocumentInsights to retrieve the results of the job.
    cbor_operation start_document_insights, "StartDocumentInsights", ::AWS::Textract::StartDocumentInsightsRequest, ::AWS::Textract::StartDocumentInsightsResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, LimitExceededException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException]

    # Starts the asynchronous detection of text in a document. Amazon
    # Textract can detect lines of text and the words that make up a line of
    # text.
    #
    # `StartDocumentTextDetection` can analyze text in documents that are in
    # JPEG, PNG, TIFF, and PDF format. The documents are stored in an Amazon
    # S3 bucket. Use DocumentLocation to specify the bucket name and file
    # name of the document.
    #
    # `StartDocumentTextDetection` returns a job identifier (`JobId`) that
    # you use to get the results of the operation. When text detection is
    # finished, Amazon Textract publishes a completion status to the Amazon
    # Simple Notification Service (Amazon SNS) topic that you specify in
    # `NotificationChannel`. To get the results of the text detection
    # operation, first check that the status value published to the Amazon
    # SNS topic is `SUCCEEDED`. If so, call GetDocumentTextDetection, and
    # pass the job identifier (`JobId`) from the initial call to
    # `StartDocumentTextDetection`.
    #
    # For more information, see [Document Text
    # Detection](https://docs.aws.amazon.com/textract/latest/dg/how-it-works-detecting.html).
    cbor_operation start_document_text_detection, "StartDocumentTextDetection", ::AWS::Textract::StartDocumentTextDetectionRequest, ::AWS::Textract::StartDocumentTextDetectionResponse,
      errors: [AccessDeniedException, BadDocumentException, DocumentTooLargeException, IdempotentParameterMismatchException, InternalServerError, InvalidKMSKeyException, InvalidParameterException, InvalidS3ObjectException, LimitExceededException, ProvisionedThroughputExceededException, ThrottlingException, UnsupportedDocumentException]

    # Starts the asynchronous analysis of invoices or receipts for data like
    # contact information, items purchased, and vendor names.
    #
    # `StartExpenseAnalysis` can analyze text in documents that are in JPEG,
    # PNG, and PDF format. The documents must be stored in an Amazon S3
    # bucket. Use the DocumentLocation parameter to specify the name of your
    # S3 bucket and the name of the document in that bucket.
    #
    # `StartExpenseAnalysis` returns a job identifier (`JobId`) that you
    # will provide to `GetExpenseAnalysis` to retrieve the results of the
    # operation. When the analysis of the input invoices/receipts is
    # finished, Amazon Textract publishes a completion status to the Amazon
    # Simple Notification Service (Amazon SNS) topic that you provide to the
    # `NotificationChannel`. To obtain the results of the invoice and
    # receipt analysis operation, ensure that the status value published to
    # the Amazon SNS topic is `SUCCEEDED`. If so, call GetExpenseAnalysis,
    # and pass the job identifier (`JobId`) that was returned by your call
    # to `StartExpenseAnalysis`.
    #
    # For more information, see [Analyzing Invoices and
    # Receipts](https://docs.aws.amazon.com/textract/latest/dg/invoice-receipts.html).
    cbor_operation start_expense_analysis, "StartExpenseAnalysis", ::AWS::Textract::StartExpenseAnalysisRequest, ::AWS::Textract::StartExpenseAnalysisResponse,
      errors: [AccessDeniedException, BadDocumentException, DocumentTooLargeException, IdempotentParameterMismatchException, InternalServerError, InvalidKMSKeyException, InvalidParameterException, InvalidS3ObjectException, LimitExceededException, ProvisionedThroughputExceededException, ThrottlingException, UnsupportedDocumentException]

    # Starts the classification and analysis of an input document.
    # `StartLendingAnalysis` initiates the classification and analysis of a
    # packet of lending documents. `StartLendingAnalysis` operates on a
    # document file located in an Amazon S3 bucket.
    #
    # `StartLendingAnalysis` can analyze text in documents that are in one
    # of the following formats: JPEG, PNG, TIFF, PDF. Use `DocumentLocation`
    # to specify the bucket name and the file name of the document.
    #
    # `StartLendingAnalysis` returns a job identifier (`JobId`) that you use
    # to get the results of the operation. When the text analysis is
    # finished, Amazon Textract publishes a completion status to the Amazon
    # Simple Notification Service (Amazon SNS) topic that you specify in
    # `NotificationChannel`. To get the results of the text analysis
    # operation, first check that the status value published to the Amazon
    # SNS topic is SUCCEEDED. If the status is SUCCEEDED you can call either
    # `GetLendingAnalysis` or `GetLendingAnalysisSummary` and provide the
    # `JobId` to obtain the results of the analysis.
    #
    # If using `OutputConfig` to specify an Amazon S3 bucket, the output
    # will be contained within the specified prefix in a directory labeled
    # with the job-id. In the directory there are 3 sub-directories:
    #
    # - detailedResponse (contains the GetLendingAnalysis response)
    # - summaryResponse (for the GetLendingAnalysisSummary response)
    # - splitDocuments (documents split across logical boundaries)
    cbor_operation start_lending_analysis, "StartLendingAnalysis", ::AWS::Textract::StartLendingAnalysisRequest, ::AWS::Textract::StartLendingAnalysisResponse,
      errors: [AccessDeniedException, BadDocumentException, DocumentTooLargeException, IdempotentParameterMismatchException, InternalServerError, InvalidKMSKeyException, InvalidParameterException, InvalidS3ObjectException, LimitExceededException, ProvisionedThroughputExceededException, ThrottlingException, UnsupportedDocumentException]

    # Adds one or more tags to the specified resource.
    cbor_operation tag_resource, "TagResource", ::AWS::Textract::TagResourceRequest, ::AWS::Textract::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes any tags with the specified keys from the specified resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::Textract::UntagResourceRequest, ::AWS::Textract::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update the configuration for an adapter. FeatureTypes configurations
    # cannot be updated. At least one new parameter must be specified as an
    # argument.
    cbor_operation update_adapter, "UpdateAdapter", ::AWS::Textract::UpdateAdapterRequest, ::AWS::Textract::UpdateAdapterResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing blueprint, replacing its schema and, optionally,
    # its encryption configuration.
    cbor_operation update_blueprint, "UpdateBlueprint", ::AWS::Textract::UpdateBlueprintRequest, ::AWS::Textract::UpdateBlueprintResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerError, InvalidParameterException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException]

    # Updates the configuration of an existing project. If you omit a
    # configuration, UpdateProject leaves it unchanged. A configuration that
    # you supply replaces the stored one, so include every setting that you
    # want to keep.
    cbor_operation update_project, "UpdateProject", ::AWS::Textract::UpdateProjectRequest, ::AWS::Textract::UpdateProjectResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerError, InvalidParameterException, LimitExceededException, ProvisionedThroughputExceededException, ResourceNotFoundException, ValidationException]

    def list_adapters_pages(input : ListAdaptersRequest) : ::Iterator(ListAdaptersResponse)
      Paginators::ListAdapters.new(self, input)
    end

    define_kwargs_overload(:list_adapters_pages, ListAdaptersRequest, ::Iterator(ListAdaptersResponse))

    def list_adapters_each_item(input : ListAdaptersRequest) : ::Iterator(AdapterOverview)
      list_adapters_pages(input).flat_map do |page|
        page.adapters || ::Array(AdapterOverview?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_adapters_each_item, ListAdaptersRequest, ::Iterator(AdapterOverview))

    def list_adapter_versions_pages(input : ListAdapterVersionsRequest) : ::Iterator(ListAdapterVersionsResponse)
      Paginators::ListAdapterVersions.new(self, input)
    end

    define_kwargs_overload(:list_adapter_versions_pages, ListAdapterVersionsRequest, ::Iterator(ListAdapterVersionsResponse))

    def list_adapter_versions_each_item(input : ListAdapterVersionsRequest) : ::Iterator(AdapterVersionOverview)
      list_adapter_versions_pages(input).flat_map do |page|
        page.adapter_versions || ::Array(AdapterVersionOverview?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_adapter_versions_each_item, ListAdapterVersionsRequest, ::Iterator(AdapterVersionOverview))

    def list_blueprints_pages(input : ListBlueprintsRequest) : ::Iterator(ListBlueprintsResponse)
      Paginators::ListBlueprints.new(self, input)
    end

    define_kwargs_overload(:list_blueprints_pages, ListBlueprintsRequest, ::Iterator(ListBlueprintsResponse))

    def list_blueprints_each_item(input : ListBlueprintsRequest) : ::Iterator(BlueprintSummary)
      list_blueprints_pages(input).flat_map do |page|
        page.blueprints || ::Array(BlueprintSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_blueprints_each_item, ListBlueprintsRequest, ::Iterator(BlueprintSummary))

    def list_projects_pages(input : ListProjectsRequest) : ::Iterator(ListProjectsResponse)
      Paginators::ListProjects.new(self, input)
    end

    define_kwargs_overload(:list_projects_pages, ListProjectsRequest, ::Iterator(ListProjectsResponse))

    def list_projects_each_item(input : ListProjectsRequest) : ::Iterator(ProjectSummary)
      list_projects_pages(input).flat_map do |page|
        page.projects || ::Array(ProjectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_projects_each_item, ListProjectsRequest, ::Iterator(ProjectSummary))
    OPERATIONS = {
      {name: :analyze_document, input: AnalyzeDocumentRequest, output: AnalyzeDocumentResponse, kind: :request},
      {name: :analyze_expense, input: AnalyzeExpenseRequest, output: AnalyzeExpenseResponse, kind: :request},
      {name: :analyze_id, input: AnalyzeIDRequest, output: AnalyzeIDResponse, kind: :request},
      {name: :create_adapter, input: CreateAdapterRequest, output: CreateAdapterResponse, kind: :request},
      {name: :create_adapter_version, input: CreateAdapterVersionRequest, output: CreateAdapterVersionResponse, kind: :request},
      {name: :create_blueprint, input: CreateBlueprintRequest, output: CreateBlueprintResponse, kind: :request},
      {name: :create_blueprint_version, input: CreateBlueprintVersionRequest, output: CreateBlueprintVersionResponse, kind: :request},
      {name: :create_project, input: CreateProjectRequest, output: CreateProjectResponse, kind: :request},
      {name: :delete_adapter, input: DeleteAdapterRequest, output: DeleteAdapterResponse, kind: :request},
      {name: :delete_adapter_version, input: DeleteAdapterVersionRequest, output: DeleteAdapterVersionResponse, kind: :request},
      {name: :delete_blueprint, input: DeleteBlueprintRequest, output: DeleteBlueprintResponse, kind: :request},
      {name: :delete_project, input: DeleteProjectRequest, output: DeleteProjectResponse, kind: :request},
      {name: :detect_document_text, input: DetectDocumentTextRequest, output: DetectDocumentTextResponse, kind: :request},
      {name: :get_adapter, input: GetAdapterRequest, output: GetAdapterResponse, kind: :request},
      {name: :get_adapter_version, input: GetAdapterVersionRequest, output: GetAdapterVersionResponse, kind: :request},
      {name: :get_blueprint, input: GetBlueprintRequest, output: GetBlueprintResponse, kind: :request},
      {name: :get_document_analysis, input: GetDocumentAnalysisRequest, output: GetDocumentAnalysisResponse, kind: :request},
      {name: :get_document_insights, input: GetDocumentInsightsRequest, output: GetDocumentInsightsResponse, kind: :request},
      {name: :get_document_text_detection, input: GetDocumentTextDetectionRequest, output: GetDocumentTextDetectionResponse, kind: :request},
      {name: :get_expense_analysis, input: GetExpenseAnalysisRequest, output: GetExpenseAnalysisResponse, kind: :request},
      {name: :get_lending_analysis, input: GetLendingAnalysisRequest, output: GetLendingAnalysisResponse, kind: :request},
      {name: :get_lending_analysis_summary, input: GetLendingAnalysisSummaryRequest, output: GetLendingAnalysisSummaryResponse, kind: :request},
      {name: :get_project, input: GetProjectRequest, output: GetProjectResponse, kind: :request},
      {name: :list_adapters, input: ListAdaptersRequest, output: ListAdaptersResponse, kind: :request},
      {name: :list_adapter_versions, input: ListAdapterVersionsRequest, output: ListAdapterVersionsResponse, kind: :request},
      {name: :list_blueprints, input: ListBlueprintsRequest, output: ListBlueprintsResponse, kind: :request},
      {name: :list_projects, input: ListProjectsRequest, output: ListProjectsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_document_analysis, input: StartDocumentAnalysisRequest, output: StartDocumentAnalysisResponse, kind: :request},
      {name: :start_document_insights, input: StartDocumentInsightsRequest, output: StartDocumentInsightsResponse, kind: :request},
      {name: :start_document_text_detection, input: StartDocumentTextDetectionRequest, output: StartDocumentTextDetectionResponse, kind: :request},
      {name: :start_expense_analysis, input: StartExpenseAnalysisRequest, output: StartExpenseAnalysisResponse, kind: :request},
      {name: :start_lending_analysis, input: StartLendingAnalysisRequest, output: StartLendingAnalysisResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_adapter, input: UpdateAdapterRequest, output: UpdateAdapterResponse, kind: :request},
      {name: :update_blueprint, input: UpdateBlueprintRequest, output: UpdateBlueprintResponse, kind: :request},
      {name: :update_project, input: UpdateProjectRequest, output: UpdateProjectResponse, kind: :request},
    }
  end
end
