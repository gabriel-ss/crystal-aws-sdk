require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Neptunedata
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "neptune-db", sdk_id: "neptunedata")
    end

    private RETRYABLE_ERRORS_CANCELGREMLINQUERY            = ::Set(::String){"ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CANCELINDEXREBUILD            = ::Set(::String){"CancelledByMaintenanceException", "ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CANCELLOADERJOB               = ::Set(::String){"BulkLoadIdNotFoundException", "ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CANCELMLDATAPROCESSINGJOB     = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CANCELMLMODELTRAININGJOB      = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CANCELMLMODELTRANSFORMJOB     = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CANCELOPENCYPHERQUERY         = ::Set(::String){"ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_CREATEMLENDPOINT              = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEMLENDPOINT              = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETEPROPERTYGRAPHSTATISTICS = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_DELETESPARQLSTATISTICS        = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_EXECUTEFASTRESET              = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_EXECUTEGREMLINEXPLAINQUERY    = ::Set(::String){"CancelledByMaintenanceException", "ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "MemoryLimitExceededException", "QueryLimitExceededException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_EXECUTEGREMLINPROFILEQUERY    = ::Set(::String){"CancelledByMaintenanceException", "ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "MemoryLimitExceededException", "QueryLimitExceededException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_EXECUTEGREMLINQUERY           = ::Set(::String){"CancelledByMaintenanceException", "ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "MemoryLimitExceededException", "QueryLimitExceededException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_EXECUTEOPENCYPHEREXPLAINQUERY = ::Set(::String){"CancelledByMaintenanceException", "ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "MemoryLimitExceededException", "QueryLimitExceededException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_EXECUTEOPENCYPHERQUERY        = ::Set(::String){"CancelledByMaintenanceException", "ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "MemoryLimitExceededException", "QueryLimitExceededException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETENGINESTATUS               = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETGREMLINQUERYSTATUS         = ::Set(::String){"ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETINDEXREBUILDSTATUS         = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETLOADERJOBSTATUS            = ::Set(::String){"BulkLoadIdNotFoundException", "ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETMLDATAPROCESSINGJOB        = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETMLENDPOINT                 = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETMLMODELTRAININGJOB         = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETMLMODELTRANSFORMJOB        = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETOPENCYPHERQUERYSTATUS      = ::Set(::String){"ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETPROPERTYGRAPHSTATISTICS    = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETPROPERTYGRAPHSTREAM        = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "MemoryLimitExceededException", "ThrottlingException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETPROPERTYGRAPHSUMMARY       = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETRDFGRAPHSUMMARY            = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETSPARQLSTATISTICS           = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETSPARQLSTREAM               = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "MemoryLimitExceededException", "ThrottlingException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_GETSTORAGEINFO                = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTGREMLINQUERIES            = ::Set(::String){"ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTINDEXREBUILDS             = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTLOADERJOBS                = ::Set(::String){"BulkLoadIdNotFoundException", "ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTMLDATAPROCESSINGJOBS      = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTMLENDPOINTS               = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTMLMODELTRAININGJOBS       = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTMLMODELTRANSFORMJOBS      = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_LISTOPENCYPHERQUERIES         = ::Set(::String){"ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "FailureByQueryException", "TimeLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_MANAGEPROPERTYGRAPHSTATISTICS = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_MANAGESPARQLSTATISTICS        = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STARTINDEXREBUILD             = ::Set(::String){"ClientTimeoutException", "ConcurrentModificationException", "ConstraintViolationException", "MemoryLimitExceededException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STARTLOADERJOB                = ::Set(::String){"BulkLoadIdNotFoundException", "ClientTimeoutException", "ConstraintViolationException", "S3Exception", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STARTMLDATAPROCESSINGJOB      = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STARTMLMODELTRAININGJOB       = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    private RETRYABLE_ERRORS_STARTMLMODELTRANSFORMJOB      = ::Set(::String){"ClientTimeoutException", "ConstraintViolationException", "TooManyRequestsException"}
    # Cancels a Gremlin query. See [Gremlin query
    # cancellation](https://docs.aws.amazon.com/neptune/latest/userguide/gremlin-api-status-cancel.html)
    # for more information.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:CancelQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#cancelquery)
    # IAM action in that cluster.
    rest_operation cancel_gremlin_query, "CancelGremlinQuery", ::AWS::Neptunedata::CancelGremlinQueryRequest, ::AWS::Neptunedata::CancelGremlinQueryResponse, "DELETE", "/gremlin/status/{queryId}", path_shape: "CancelGremlinQueryInput",
      errors: [BadRequestException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, ParsingException, PreconditionsFailedException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELGREMLINQUERY}

    # Cancels an in-progress index rebuild operation.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:CancelIndexRebuild](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#cancelindexrebuild)
    # IAM action in that cluster.
    rest_operation cancel_index_rebuild, "CancelIndexRebuild", ::AWS::Neptunedata::CancelIndexRebuildRequest, ::AWS::Neptunedata::CancelIndexRebuildResponse, "POST", "/storage/indexes/rebuilds/{rebuildId}/cancel", path_shape: "CancelIndexRebuildInput",
      errors: [AccessDeniedException, CancelledByMaintenanceException, CancelledByUserException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InternalFailureException, InvalidArgumentException, InvalidParameterException, MethodNotAllowedException, PreconditionsFailedException, ReadOnlyViolationException, ServerShutdownException, TooManyRequestsException, UnsupportedOperationException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELINDEXREBUILD}

    # Cancels a specified load job. This is an HTTP `DELETE` request. See
    # [Neptune Loader Get-Status
    # API](https://docs.aws.amazon.com/neptune/latest/userguide/load-api-reference-status.htm)
    # for more information.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:CancelLoaderJob](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#cancelloaderjob)
    # IAM action in that cluster..
    rest_operation cancel_loader_job, "CancelLoaderJob", ::AWS::Neptunedata::CancelLoaderJobRequest, ::AWS::Neptunedata::CancelLoaderJobResponse, "DELETE", "/loader/{loadId}", path_shape: "CancelLoaderJobInput",
      errors: [BadRequestException, BulkLoadIdNotFoundException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InternalFailureException, InvalidArgumentException, InvalidParameterException, LoadUrlAccessDeniedException, MissingParameterException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELLOADERJOB}

    # Cancels a Neptune ML data processing job. See [The `dataprocessing`
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-dataprocessing.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:CancelMLDataProcessingJob](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#cancelmldataprocessingjob)
    # IAM action in that cluster.
    rest_operation cancel_ml_data_processing_job, "CancelMLDataProcessingJob", ::AWS::Neptunedata::CancelMLDataProcessingJobRequest, ::AWS::Neptunedata::CancelMLDataProcessingJobResponse, "DELETE", "/ml/dataprocessing/{id}", path_shape: "CancelMLDataProcessingJobInput",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELMLDATAPROCESSINGJOB}

    # Cancels a Neptune ML model training job. See [Model training using the
    # `modeltraining`
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-modeltraining.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:CancelMLModelTrainingJob](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#cancelmlmodeltrainingjob)
    # IAM action in that cluster.
    rest_operation cancel_ml_model_training_job, "CancelMLModelTrainingJob", ::AWS::Neptunedata::CancelMLModelTrainingJobRequest, ::AWS::Neptunedata::CancelMLModelTrainingJobResponse, "DELETE", "/ml/modeltraining/{id}", path_shape: "CancelMLModelTrainingJobInput",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELMLMODELTRAININGJOB}

    # Cancels a specified model transform job. See [Use a trained model to
    # generate new model
    # artifacts](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-model-transform.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:CancelMLModelTransformJob](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#cancelmlmodeltransformjob)
    # IAM action in that cluster.
    rest_operation cancel_ml_model_transform_job, "CancelMLModelTransformJob", ::AWS::Neptunedata::CancelMLModelTransformJobRequest, ::AWS::Neptunedata::CancelMLModelTransformJobResponse, "DELETE", "/ml/modeltransform/{id}", path_shape: "CancelMLModelTransformJobInput",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELMLMODELTRANSFORMJOB}

    # Cancels a specified openCypher query. See [Neptune openCypher status
    # endpoint](https://docs.aws.amazon.com/neptune/latest/userguide/access-graph-opencypher-status.html)
    # for more information.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:CancelQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#cancelquery)
    # IAM action in that cluster.
    rest_operation cancel_open_cypher_query, "CancelOpenCypherQuery", ::AWS::Neptunedata::CancelOpenCypherQueryRequest, ::AWS::Neptunedata::CancelOpenCypherQueryResponse, "DELETE", "/opencypher/status/{queryId}", path_shape: "CancelOpenCypherQueryInput",
      errors: [BadRequestException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidNumericDataException, InvalidParameterException, MissingParameterException, ParsingException, PreconditionsFailedException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELOPENCYPHERQUERY}

    # Creates a new Neptune ML inference endpoint that lets you query one
    # specific model that the model-training process constructed. See
    # [Managing inference endpoints using the endpoints
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-endpoints.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:CreateMLEndpoint](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#createmlendpoint)
    # IAM action in that cluster.
    rest_operation create_ml_endpoint, "CreateMLEndpoint", ::AWS::Neptunedata::CreateMLEndpointRequest, ::AWS::Neptunedata::CreateMLEndpointResponse, "POST", "/ml/endpoints",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMLENDPOINT}

    # Cancels the creation of a Neptune ML inference endpoint. See [Managing
    # inference endpoints using the endpoints
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-endpoints.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:DeleteMLEndpoint](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#deletemlendpoint)
    # IAM action in that cluster.
    rest_operation delete_ml_endpoint, "DeleteMLEndpoint", ::AWS::Neptunedata::DeleteMLEndpointRequest, ::AWS::Neptunedata::DeleteMLEndpointResponse, "DELETE", "/ml/endpoints/{id}", path_shape: "DeleteMLEndpointInput",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEMLENDPOINT}

    # Deletes statistics for Gremlin and openCypher (property graph) data.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:DeleteStatistics](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#deletestatistics)
    # IAM action in that cluster.
    rest_operation delete_propertygraph_statistics, "DeletePropertygraphStatistics", nil, ::AWS::Neptunedata::DeletePropertygraphStatisticsResponse, "DELETE", "/propertygraph/statistics", decode: :response,
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, PreconditionsFailedException, ReadOnlyViolationException, StatisticsNotAvailableException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROPERTYGRAPHSTATISTICS}

    # Deletes SPARQL statistics
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:DeleteStatistics](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#deletestatistics)
    # IAM action in that cluster.
    rest_operation delete_sparql_statistics, "DeleteSparqlStatistics", nil, ::AWS::Neptunedata::DeleteSparqlStatisticsResponse, "DELETE", "/sparql/statistics", decode: :response,
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, PreconditionsFailedException, ReadOnlyViolationException, StatisticsNotAvailableException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESPARQLSTATISTICS}

    # The fast reset REST API lets you reset a Neptune graph quicky and
    # easily, removing all of its data.
    #
    # Neptune fast reset is a two-step process. First you call
    # `ExecuteFastReset` with `action` set to `initiateDatabaseReset`. This
    # returns a UUID token which you then include when calling
    # `ExecuteFastReset` again with `action` set to `performDatabaseReset`.
    # See [Empty an Amazon Neptune DB cluster using the fast reset
    # API](https://docs.aws.amazon.com/neptune/latest/userguide/manage-console-fast-reset.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:ResetDatabase](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#resetdatabase)
    # IAM action in that cluster.
    rest_operation execute_fast_reset, "ExecuteFastReset", ::AWS::Neptunedata::ExecuteFastResetRequest, ::AWS::Neptunedata::ExecuteFastResetResponse, "POST", "/system",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MethodNotAllowedException, MissingParameterException, PreconditionsFailedException, ReadOnlyViolationException, ServerShutdownException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_EXECUTEFASTRESET}

    # Executes a Gremlin Explain query.
    #
    # Amazon Neptune has added a Gremlin feature named `explain` that
    # provides is a self-service tool for understanding the execution
    # approach being taken by the Neptune engine for the query. You invoke
    # it by adding an `explain` parameter to an HTTP call that submits a
    # Gremlin query.
    #
    # The explain feature provides information about the logical structure
    # of query execution plans. You can use this information to identify
    # potential evaluation and execution bottlenecks and to tune your query,
    # as explained in [Tuning Gremlin
    # queries](https://docs.aws.amazon.com/neptune/latest/userguide/gremlin-traversal-tuning.html).
    # You can also use query hints to improve query execution plans.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows one of the following IAM actions in
    # that cluster, depending on the query:
    #
    # - [neptune-db:ReadDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#readdataviaquery)
    # - [neptune-db:WriteDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#writedataviaquery)
    # - [neptune-db:DeleteDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#deletedataviaquery)
    #
    # Note that the
    # [neptune-db:QueryLanguage:Gremlin](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # IAM condition key can be used in the policy document to restrict the
    # use of Gremlin queries (see [Condition keys available in Neptune IAM
    # data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation execute_gremlin_explain_query, "ExecuteGremlinExplainQuery", ::AWS::Neptunedata::ExecuteGremlinExplainQueryRequest, ::AWS::Neptunedata::ExecuteGremlinExplainQueryResponse, "POST", "/gremlin/explain", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, CancelledByMaintenanceException, CancelledByUserException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MalformedQueryException, MemoryLimitExceededException, MissingParameterException, ParsingException, PreconditionsFailedException, QueryLimitExceededException, QueryLimitException, QueryTooLargeException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_EXECUTEGREMLINEXPLAINQUERY}

    # Executes a Gremlin Profile query, which runs a specified traversal,
    # collects various metrics about the run, and produces a profile report
    # as output. See [Gremlin profile API in
    # Neptune](https://docs.aws.amazon.com/neptune/latest/userguide/gremlin-profile-api.html)
    # for details.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:ReadDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#readdataviaquery)
    # IAM action in that cluster.
    #
    # Note that the
    # [neptune-db:QueryLanguage:Gremlin](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # IAM condition key can be used in the policy document to restrict the
    # use of Gremlin queries (see [Condition keys available in Neptune IAM
    # data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation execute_gremlin_profile_query, "ExecuteGremlinProfileQuery", ::AWS::Neptunedata::ExecuteGremlinProfileQueryRequest, ::AWS::Neptunedata::ExecuteGremlinProfileQueryResponse, "POST", "/gremlin/profile", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, CancelledByMaintenanceException, CancelledByUserException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MalformedQueryException, MemoryLimitExceededException, MissingParameterException, ParsingException, PreconditionsFailedException, QueryLimitExceededException, QueryLimitException, QueryTooLargeException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_EXECUTEGREMLINPROFILEQUERY}

    # This commands executes a Gremlin query. Amazon Neptune is compatible
    # with Apache TinkerPop3 and Gremlin, so you can use the Gremlin
    # traversal language to query the graph, as described under [The
    # Graph](https://tinkerpop.apache.org/docs/current/reference/#graph) in
    # the Apache TinkerPop3 documentation. More details can also be found in
    # [Accessing a Neptune graph with
    # Gremlin](https://docs.aws.amazon.com/neptune/latest/userguide/access-graph-gremlin.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that enables one of the following IAM actions
    # in that cluster, depending on the query:
    #
    # - [neptune-db:ReadDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#readdataviaquery)
    # - [neptune-db:WriteDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#writedataviaquery)
    # - [neptune-db:DeleteDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#deletedataviaquery)
    #
    # Note that the
    # [neptune-db:QueryLanguage:Gremlin](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # IAM condition key can be used in the policy document to restrict the
    # use of Gremlin queries (see [Condition keys available in Neptune IAM
    # data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation execute_gremlin_query, "ExecuteGremlinQuery", ::AWS::Neptunedata::ExecuteGremlinQueryRequest, ::AWS::Neptunedata::ExecuteGremlinQueryResponse, "POST", "/gremlin",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, CancelledByMaintenanceException, CancelledByUserException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MalformedQueryException, MemoryLimitExceededException, MissingParameterException, ParsingException, PreconditionsFailedException, QueryLimitExceededException, QueryLimitException, QueryTooLargeException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_EXECUTEGREMLINQUERY}

    # Executes an openCypher `explain` request. See [The openCypher explain
    # feature](https://docs.aws.amazon.com/neptune/latest/userguide/access-graph-opencypher-explain.html)
    # for more information.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:ReadDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#readdataviaquery)
    # IAM action in that cluster.
    #
    # Note that the
    # [neptune-db:QueryLanguage:OpenCypher](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # IAM condition key can be used in the policy document to restrict the
    # use of openCypher queries (see [Condition keys available in Neptune
    # IAM data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation execute_open_cypher_explain_query, "ExecuteOpenCypherExplainQuery", ::AWS::Neptunedata::ExecuteOpenCypherExplainQueryRequest, ::AWS::Neptunedata::ExecuteOpenCypherExplainQueryResponse, "POST", "/opencypher/explain", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, CancelledByMaintenanceException, CancelledByUserException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidNumericDataException, InvalidParameterException, MalformedQueryException, MemoryLimitExceededException, MissingParameterException, ParsingException, PreconditionsFailedException, QueryLimitExceededException, QueryLimitException, QueryTooLargeException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_EXECUTEOPENCYPHEREXPLAINQUERY}

    # Executes an openCypher query. See [Accessing the Neptune Graph with
    # openCypher](https://docs.aws.amazon.com/neptune/latest/userguide/access-graph-opencypher.html)
    # for more information.
    #
    # Neptune supports building graph applications using openCypher, which
    # is currently one of the most popular query languages among developers
    # working with graph databases. Developers, business analysts, and data
    # scientists like openCypher's declarative, SQL-inspired syntax because
    # it provides a familiar structure in which to querying property graphs.
    #
    # The openCypher language was originally developed by Neo4j, then
    # open-sourced in 2015 and contributed to the [openCypher
    # project](https://opencypher.org/) under an Apache 2 open-source
    # license.
    #
    # Note that when invoking this operation in a Neptune cluster that has
    # IAM authentication enabled, the IAM user or role making the request
    # must have a policy attached that allows one of the following IAM
    # actions in that cluster, depending on the query:
    #
    # - [neptune-db:ReadDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#readdataviaquery)
    # - [neptune-db:WriteDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#writedataviaquery)
    # - [neptune-db:DeleteDataViaQuery](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#deletedataviaquery)
    #
    # Note also that the
    # [neptune-db:QueryLanguage:OpenCypher](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # IAM condition key can be used in the policy document to restrict the
    # use of openCypher queries (see [Condition keys available in Neptune
    # IAM data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation execute_open_cypher_query, "ExecuteOpenCypherQuery", ::AWS::Neptunedata::ExecuteOpenCypherQueryRequest, ::AWS::Neptunedata::ExecuteOpenCypherQueryResponse, "POST", "/opencypher",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, CancelledByMaintenanceException, CancelledByUserException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidNumericDataException, InvalidParameterException, MalformedQueryException, MemoryLimitExceededException, MissingParameterException, ParsingException, PreconditionsFailedException, QueryLimitExceededException, QueryLimitException, QueryTooLargeException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_EXECUTEOPENCYPHERQUERY}

    # Retrieves the status of the graph database on the host.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetEngineStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getenginestatus)
    # IAM action in that cluster.
    rest_operation get_engine_status, "GetEngineStatus", nil, ::AWS::Neptunedata::GetEngineStatusResponse, "GET", "/status",
      errors: [ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InternalFailureException, InvalidArgumentException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENGINESTATUS}

    # Gets the status of a specified Gremlin query.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetQueryStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getquerystatus)
    # IAM action in that cluster.
    #
    # Note that the
    # [neptune-db:QueryLanguage:Gremlin](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # IAM condition key can be used in the policy document to restrict the
    # use of Gremlin queries (see [Condition keys available in Neptune IAM
    # data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation get_gremlin_query_status, "GetGremlinQueryStatus", ::AWS::Neptunedata::GetGremlinQueryStatusRequest, ::AWS::Neptunedata::GetGremlinQueryStatusResponse, "GET", "/gremlin/status/{queryId}", path_shape: "GetGremlinQueryStatusInput",
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, ParsingException, PreconditionsFailedException, ReadOnlyViolationException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETGREMLINQUERYSTATUS}

    # Retrieves the status of an index rebuild operation.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetIndexRebuildStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getindexrebuildstatus)
    # IAM action in that cluster.
    rest_operation get_index_rebuild_status, "GetIndexRebuildStatus", ::AWS::Neptunedata::GetIndexRebuildStatusRequest, ::AWS::Neptunedata::GetIndexRebuildStatusResponse, "GET", "/storage/indexes/rebuilds/{rebuildId}", path_shape: "GetIndexRebuildStatusInput",
      errors: [AccessDeniedException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InternalFailureException, InvalidArgumentException, InvalidParameterException, MethodNotAllowedException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINDEXREBUILDSTATUS}

    # Gets status information about a specified load job. Neptune keeps
    # track of the most recent 1,024 bulk load jobs, and stores the last
    # 10,000 error details per job.
    #
    # See [Neptune Loader Get-Status
    # API](https://docs.aws.amazon.com/neptune/latest/userguide/load-api-reference-status.htm)
    # for more information.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetLoaderJobStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getloaderjobstatus)
    # IAM action in that cluster..
    rest_operation get_loader_job_status, "GetLoaderJobStatus", ::AWS::Neptunedata::GetLoaderJobStatusRequest, ::AWS::Neptunedata::GetLoaderJobStatusResponse, "GET", "/loader/{loadId}", path_shape: "GetLoaderJobStatusInput",
      errors: [BadRequestException, BulkLoadIdNotFoundException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InternalFailureException, InvalidArgumentException, InvalidParameterException, LoadUrlAccessDeniedException, MissingParameterException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLOADERJOBSTATUS}

    # Retrieves information about a specified data processing job. See [The
    # `dataprocessing`
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-dataprocessing.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:neptune-db:GetMLDataProcessingJobStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getmldataprocessingjobstatus)
    # IAM action in that cluster.
    rest_operation get_ml_data_processing_job, "GetMLDataProcessingJob", ::AWS::Neptunedata::GetMLDataProcessingJobRequest, ::AWS::Neptunedata::GetMLDataProcessingJobResponse, "GET", "/ml/dataprocessing/{id}", path_shape: "GetMLDataProcessingJobInput",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMLDATAPROCESSINGJOB}

    # Retrieves details about an inference endpoint. See [Managing inference
    # endpoints using the endpoints
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-endpoints.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetMLEndpointStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getmlendpointstatus)
    # IAM action in that cluster.
    rest_operation get_ml_endpoint, "GetMLEndpoint", ::AWS::Neptunedata::GetMLEndpointRequest, ::AWS::Neptunedata::GetMLEndpointResponse, "GET", "/ml/endpoints/{id}", path_shape: "GetMLEndpointInput",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMLENDPOINT}

    # Retrieves information about a Neptune ML model training job. See
    # [Model training using the `modeltraining`
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-modeltraining.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetMLModelTrainingJobStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getmlmodeltrainingjobstatus)
    # IAM action in that cluster.
    rest_operation get_ml_model_training_job, "GetMLModelTrainingJob", ::AWS::Neptunedata::GetMLModelTrainingJobRequest, ::AWS::Neptunedata::GetMLModelTrainingJobResponse, "GET", "/ml/modeltraining/{id}", path_shape: "GetMLModelTrainingJobInput",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMLMODELTRAININGJOB}

    # Gets information about a specified model transform job. See [Use a
    # trained model to generate new model
    # artifacts](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-model-transform.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetMLModelTransformJobStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getmlmodeltransformjobstatus)
    # IAM action in that cluster.
    rest_operation get_ml_model_transform_job, "GetMLModelTransformJob", ::AWS::Neptunedata::GetMLModelTransformJobRequest, ::AWS::Neptunedata::GetMLModelTransformJobResponse, "GET", "/ml/modeltransform/{id}", path_shape: "GetMLModelTransformJobInput",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMLMODELTRANSFORMJOB}

    # Retrieves the status of a specified openCypher query.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetQueryStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getquerystatus)
    # IAM action in that cluster.
    #
    # Note that the
    # [neptune-db:QueryLanguage:OpenCypher](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # IAM condition key can be used in the policy document to restrict the
    # use of openCypher queries (see [Condition keys available in Neptune
    # IAM data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation get_open_cypher_query_status, "GetOpenCypherQueryStatus", ::AWS::Neptunedata::GetOpenCypherQueryStatusRequest, ::AWS::Neptunedata::GetOpenCypherQueryStatusResponse, "GET", "/opencypher/status/{queryId}", path_shape: "GetOpenCypherQueryStatusInput",
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidNumericDataException, InvalidParameterException, MissingParameterException, ParsingException, PreconditionsFailedException, ReadOnlyViolationException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETOPENCYPHERQUERYSTATUS}

    # Gets property graph statistics (Gremlin and openCypher).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetStatisticsStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getstatisticsstatus)
    # IAM action in that cluster.
    rest_operation get_propertygraph_statistics, "GetPropertygraphStatistics", nil, ::AWS::Neptunedata::GetPropertygraphStatisticsResponse, "GET", "/propertygraph/statistics",
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, PreconditionsFailedException, ReadOnlyViolationException, StatisticsNotAvailableException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROPERTYGRAPHSTATISTICS}

    # Gets a stream for a property graph.
    #
    # With the Neptune Streams feature, you can generate a complete sequence
    # of change-log entries that record every change made to your graph data
    # as it happens. `GetPropertygraphStream` lets you collect these
    # change-log entries for a property graph.
    #
    # The Neptune streams feature needs to be enabled on your Neptune
    # DBcluster. To enable streams, set the
    # [neptune_streams](https://docs.aws.amazon.com/neptune/latest/userguide/parameters.html#parameters-db-cluster-parameters-neptune_streams)
    # DB cluster parameter to `1`.
    #
    # See [Capturing graph changes in real time using Neptune
    # streams](https://docs.aws.amazon.com/neptune/latest/userguide/streams.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetStreamRecords](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getstreamrecords)
    # IAM action in that cluster.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that enables one of the following IAM actions,
    # depending on the query:
    #
    # Note that you can restrict property-graph queries using the following
    # IAM context keys:
    #
    # - [neptune-db:QueryLanguage:Gremlin](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # - [neptune-db:QueryLanguage:OpenCypher](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    #
    # See [Condition keys available in Neptune IAM data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation get_propertygraph_stream, "GetPropertygraphStream", ::AWS::Neptunedata::GetPropertygraphStreamRequest, ::AWS::Neptunedata::GetPropertygraphStreamResponse, "GET", "/propertygraph/stream",
      errors: [ClientTimeoutException, ConstraintViolationException, ExpiredStreamException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MemoryLimitExceededException, PreconditionsFailedException, StreamRecordsNotFoundException, ThrottlingException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROPERTYGRAPHSTREAM}

    # Gets a graph summary for a property graph.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetGraphSummary](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getgraphsummary)
    # IAM action in that cluster.
    rest_operation get_propertygraph_summary, "GetPropertygraphSummary", ::AWS::Neptunedata::GetPropertygraphSummaryRequest, ::AWS::Neptunedata::GetPropertygraphSummaryResponse, "GET", "/propertygraph/statistics/summary", decode: :response,
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, PreconditionsFailedException, ReadOnlyViolationException, StatisticsNotAvailableException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROPERTYGRAPHSUMMARY}

    # Gets a graph summary for an RDF graph.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetGraphSummary](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getgraphsummary)
    # IAM action in that cluster.
    rest_operation get_rdf_graph_summary, "GetRDFGraphSummary", ::AWS::Neptunedata::GetRDFGraphSummaryRequest, ::AWS::Neptunedata::GetRDFGraphSummaryResponse, "GET", "/rdf/statistics/summary", decode: :response,
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, PreconditionsFailedException, ReadOnlyViolationException, StatisticsNotAvailableException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRDFGRAPHSUMMARY}

    # Gets RDF statistics (SPARQL).
    rest_operation get_sparql_statistics, "GetSparqlStatistics", nil, ::AWS::Neptunedata::GetSparqlStatisticsResponse, "GET", "/sparql/statistics",
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, PreconditionsFailedException, ReadOnlyViolationException, StatisticsNotAvailableException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSPARQLSTATISTICS}

    # Gets a stream for an RDF graph.
    #
    # With the Neptune Streams feature, you can generate a complete sequence
    # of change-log entries that record every change made to your graph data
    # as it happens. `GetSparqlStream` lets you collect these change-log
    # entries for an RDF graph.
    #
    # The Neptune streams feature needs to be enabled on your Neptune
    # DBcluster. To enable streams, set the
    # [neptune_streams](https://docs.aws.amazon.com/neptune/latest/userguide/parameters.html#parameters-db-cluster-parameters-neptune_streams)
    # DB cluster parameter to `1`.
    #
    # See [Capturing graph changes in real time using Neptune
    # streams](https://docs.aws.amazon.com/neptune/latest/userguide/streams.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetStreamRecords](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getstreamrecords)
    # IAM action in that cluster.
    #
    # Note that the
    # [neptune-db:QueryLanguage:Sparql](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # IAM condition key can be used in the policy document to restrict the
    # use of SPARQL queries (see [Condition keys available in Neptune IAM
    # data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation get_sparql_stream, "GetSparqlStream", ::AWS::Neptunedata::GetSparqlStreamRequest, ::AWS::Neptunedata::GetSparqlStreamResponse, "GET", "/sparql/stream",
      errors: [ClientTimeoutException, ConstraintViolationException, ExpiredStreamException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MemoryLimitExceededException, PreconditionsFailedException, StreamRecordsNotFoundException, ThrottlingException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSPARQLSTREAM}

    # Retrieves storage information for the Neptune database instance,
    # including approximate total storage used and per-category size and
    # entry counts. Storage categories include:
    #
    # - *Quad indexes* - the indexes that store graph data, for both RDF
    #   (SPARQL) and Property Graph (Gremlin/openCypher) models.
    # - *Dictionaries* - the term dictionaries, including total dictionary
    #   storage and the portion used by blob (large value) entries.
    # - *Undo logs* - the undo logs, reported as a total size and the number
    #   of entries in the undo log list.
    # - *Streams* - the change-log streams.
    # - *Schema* - the schema.
    # - *DFE statistics* - the DFE engine statistics.
    # - *System metadata* - internal system metadata.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetStorageInfo](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getstorageinfo)
    # IAM action in that cluster.
    rest_operation get_storage_info, "GetStorageInfo", nil, ::AWS::Neptunedata::GetStorageResponse, "GET", "/storage/info",
      errors: [AccessDeniedException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InternalFailureException, InvalidArgumentException, InvalidParameterException, MethodNotAllowedException, PreconditionsFailedException, ServerShutdownException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSTORAGEINFO}

    # Lists active Gremlin queries. See [Gremlin query status
    # API](https://docs.aws.amazon.com/neptune/latest/userguide/gremlin-api-status.html)
    # for details about the output.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetQueryStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getquerystatus)
    # IAM action in that cluster.
    #
    # Note that the
    # [neptune-db:QueryLanguage:Gremlin](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # IAM condition key can be used in the policy document to restrict the
    # use of Gremlin queries (see [Condition keys available in Neptune IAM
    # data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation list_gremlin_queries, "ListGremlinQueries", ::AWS::Neptunedata::ListGremlinQueriesRequest, ::AWS::Neptunedata::ListGremlinQueriesResponse, "GET", "/gremlin/status",
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, ParsingException, PreconditionsFailedException, ReadOnlyViolationException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGREMLINQUERIES}

    # Retrieves a list of all index rebuild operation identifiers.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:ListIndexRebuilds](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#listindexrebuilds)
    # IAM action in that cluster.
    rest_operation list_index_rebuilds, "ListIndexRebuilds", nil, ::AWS::Neptunedata::ListIndexRebuildsResponse, "GET", "/storage/indexes/rebuilds",
      errors: [AccessDeniedException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InternalFailureException, InvalidArgumentException, InvalidParameterException, MethodNotAllowedException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINDEXREBUILDS}

    # Retrieves a list of the `loadIds` for all active loader jobs.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:ListLoaderJobs](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#listloaderjobs)
    # IAM action in that cluster..
    rest_operation list_loader_jobs, "ListLoaderJobs", ::AWS::Neptunedata::ListLoaderJobsRequest, ::AWS::Neptunedata::ListLoaderJobsResponse, "GET", "/loader",
      errors: [BadRequestException, BulkLoadIdNotFoundException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InternalFailureException, InvalidArgumentException, InvalidParameterException, LoadUrlAccessDeniedException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLOADERJOBS}

    # Returns a list of Neptune ML data processing jobs. See [Listing active
    # data-processing jobs using the Neptune ML dataprocessing
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-dataprocessing.html#machine-learning-api-dataprocessing-list-jobs).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:ListMLDataProcessingJobs](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#listmldataprocessingjobs)
    # IAM action in that cluster.
    rest_operation list_ml_data_processing_jobs, "ListMLDataProcessingJobs", ::AWS::Neptunedata::ListMLDataProcessingJobsRequest, ::AWS::Neptunedata::ListMLDataProcessingJobsResponse, "GET", "/ml/dataprocessing",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMLDATAPROCESSINGJOBS}

    # Lists existing inference endpoints. See [Managing inference endpoints
    # using the endpoints
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-endpoints.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:ListMLEndpoints](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#listmlendpoints)
    # IAM action in that cluster.
    rest_operation list_ml_endpoints, "ListMLEndpoints", ::AWS::Neptunedata::ListMLEndpointsRequest, ::AWS::Neptunedata::ListMLEndpointsResponse, "GET", "/ml/endpoints",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMLENDPOINTS}

    # Lists Neptune ML model-training jobs. See [Model training using the
    # `modeltraining`
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-modeltraining.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:neptune-db:ListMLModelTrainingJobs](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#neptune-db:listmlmodeltrainingjobs)
    # IAM action in that cluster.
    rest_operation list_ml_model_training_jobs, "ListMLModelTrainingJobs", ::AWS::Neptunedata::ListMLModelTrainingJobsRequest, ::AWS::Neptunedata::ListMLModelTrainingJobsResponse, "GET", "/ml/modeltraining",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMLMODELTRAININGJOBS}

    # Returns a list of model transform job IDs. See [Use a trained model to
    # generate new model
    # artifacts](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-model-transform.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:ListMLModelTransformJobs](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#listmlmodeltransformjobs)
    # IAM action in that cluster.
    rest_operation list_ml_model_transform_jobs, "ListMLModelTransformJobs", ::AWS::Neptunedata::ListMLModelTransformJobsRequest, ::AWS::Neptunedata::ListMLModelTransformJobsResponse, "GET", "/ml/modeltransform",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMLMODELTRANSFORMJOBS}

    # Lists active openCypher queries. See [Neptune openCypher status
    # endpoint](https://docs.aws.amazon.com/neptune/latest/userguide/access-graph-opencypher-status.html)
    # for more information.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:GetQueryStatus](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#getquerystatus)
    # IAM action in that cluster.
    #
    # Note that the
    # [neptune-db:QueryLanguage:OpenCypher](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html#iam-neptune-condition-keys)
    # IAM condition key can be used in the policy document to restrict the
    # use of openCypher queries (see [Condition keys available in Neptune
    # IAM data-access policy
    # statements](https://docs.aws.amazon.com/neptune/latest/userguide/iam-data-condition-keys.html)).
    rest_operation list_open_cypher_queries, "ListOpenCypherQueries", ::AWS::Neptunedata::ListOpenCypherQueriesRequest, ::AWS::Neptunedata::ListOpenCypherQueriesResponse, "GET", "/opencypher/status",
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, FailureByQueryException, IllegalArgumentException, InvalidArgumentException, InvalidNumericDataException, InvalidParameterException, MissingParameterException, ParsingException, PreconditionsFailedException, ReadOnlyViolationException, TimeLimitExceededException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTOPENCYPHERQUERIES}

    # Manages the generation and use of property graph statistics.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:ManageStatistics](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#managestatistics)
    # IAM action in that cluster.
    rest_operation manage_propertygraph_statistics, "ManagePropertygraphStatistics", ::AWS::Neptunedata::ManagePropertygraphStatisticsRequest, ::AWS::Neptunedata::ManagePropertygraphStatisticsResponse, "POST", "/propertygraph/statistics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, PreconditionsFailedException, ReadOnlyViolationException, StatisticsNotAvailableException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_MANAGEPROPERTYGRAPHSTATISTICS}

    # Manages the generation and use of RDF graph statistics.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:ManageStatistics](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#managestatistics)
    # IAM action in that cluster.
    rest_operation manage_sparql_statistics, "ManageSparqlStatistics", ::AWS::Neptunedata::ManageSparqlStatisticsRequest, ::AWS::Neptunedata::ManageSparqlStatisticsResponse, "POST", "/sparql/statistics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, PreconditionsFailedException, ReadOnlyViolationException, StatisticsNotAvailableException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_MANAGESPARQLSTATISTICS}

    # Initiates an index rebuild operation to optimize storage and improve
    # query performance. The rebuild operation reorganizes index to reclaim
    # space and improve efficiency.
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:StartIndexRebuild](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#startindexrebuild)
    # IAM action in that cluster.
    rest_operation start_index_rebuild, "StartIndexRebuild", ::AWS::Neptunedata::StartIndexRebuildRequest, ::AWS::Neptunedata::StartIndexRebuildResponse, "POST", "/storage/indexes/rebuilds",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ClientTimeoutException, ConcurrentModificationException, ConstraintViolationException, IllegalArgumentException, InternalFailureException, InvalidArgumentException, InvalidParameterException, MemoryLimitExceededException, MethodNotAllowedException, PreconditionsFailedException, ReadOnlyViolationException, ResourceNotFoundException, ServerShutdownException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTINDEXREBUILD},
      idempotency_token: true

    # Starts a Neptune bulk loader job to load data from an Amazon S3 bucket
    # into a Neptune DB instance. See [Using the Amazon Neptune Bulk Loader
    # to Ingest
    # Data](https://docs.aws.amazon.com/neptune/latest/userguide/bulk-load.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:StartLoaderJob](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#startloaderjob)
    # IAM action in that cluster.
    rest_operation start_loader_job, "StartLoaderJob", ::AWS::Neptunedata::StartLoaderJobRequest, ::AWS::Neptunedata::StartLoaderJobResponse, "POST", "/loader",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, BulkLoadIdNotFoundException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InternalFailureException, InvalidArgumentException, InvalidParameterException, LoadUrlAccessDeniedException, MissingParameterException, PreconditionsFailedException, S3Exception, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTLOADERJOB}

    # Creates a new Neptune ML data processing job for processing the graph
    # data exported from Neptune for training. See [The `dataprocessing`
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-dataprocessing.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:StartMLModelDataProcessingJob](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#startmlmodeldataprocessingjob)
    # IAM action in that cluster.
    rest_operation start_ml_data_processing_job, "StartMLDataProcessingJob", ::AWS::Neptunedata::StartMLDataProcessingJobRequest, ::AWS::Neptunedata::StartMLDataProcessingJobResponse, "POST", "/ml/dataprocessing",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTMLDATAPROCESSINGJOB}

    # Creates a new Neptune ML model training job. See [Model training using
    # the `modeltraining`
    # command](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-api-modeltraining.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:StartMLModelTrainingJob](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#startmlmodeltrainingjob)
    # IAM action in that cluster.
    rest_operation start_ml_model_training_job, "StartMLModelTrainingJob", ::AWS::Neptunedata::StartMLModelTrainingJobRequest, ::AWS::Neptunedata::StartMLModelTrainingJobResponse, "POST", "/ml/modeltraining",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTMLMODELTRAININGJOB}

    # Creates a new model transform job. See [Use a trained model to
    # generate new model
    # artifacts](https://docs.aws.amazon.com/neptune/latest/userguide/machine-learning-model-transform.html).
    #
    # When invoking this operation in a Neptune cluster that has IAM
    # authentication enabled, the IAM user or role making the request must
    # have a policy attached that allows the
    # [neptune-db:StartMLModelTransformJob](https://docs.aws.amazon.com/neptune/latest/userguide/iam-dp-actions.html#startmlmodeltransformjob)
    # IAM action in that cluster.
    rest_operation start_ml_model_transform_job, "StartMLModelTransformJob", ::AWS::Neptunedata::StartMLModelTransformJobRequest, ::AWS::Neptunedata::StartMLModelTransformJobResponse, "POST", "/ml/modeltransform",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ClientTimeoutException, ConstraintViolationException, IllegalArgumentException, InvalidArgumentException, InvalidParameterException, MissingParameterException, MLResourceNotFoundException, PreconditionsFailedException, TooManyRequestsException, UnsupportedOperationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTMLMODELTRANSFORMJOB}

    OPERATIONS = {
      {name: :cancel_gremlin_query, input: CancelGremlinQueryRequest, output: CancelGremlinQueryResponse, kind: :request},
      {name: :cancel_index_rebuild, input: CancelIndexRebuildRequest, output: CancelIndexRebuildResponse, kind: :request},
      {name: :cancel_loader_job, input: CancelLoaderJobRequest, output: CancelLoaderJobResponse, kind: :request},
      {name: :cancel_ml_data_processing_job, input: CancelMLDataProcessingJobRequest, output: CancelMLDataProcessingJobResponse, kind: :request},
      {name: :cancel_ml_model_training_job, input: CancelMLModelTrainingJobRequest, output: CancelMLModelTrainingJobResponse, kind: :request},
      {name: :cancel_ml_model_transform_job, input: CancelMLModelTransformJobRequest, output: CancelMLModelTransformJobResponse, kind: :request},
      {name: :cancel_open_cypher_query, input: CancelOpenCypherQueryRequest, output: CancelOpenCypherQueryResponse, kind: :request},
      {name: :create_ml_endpoint, input: CreateMLEndpointRequest, output: CreateMLEndpointResponse, kind: :request},
      {name: :delete_ml_endpoint, input: DeleteMLEndpointRequest, output: DeleteMLEndpointResponse, kind: :request},
      {name: :delete_propertygraph_statistics, input: ::Nil, output: DeletePropertygraphStatisticsResponse, kind: :unit_input},
      {name: :delete_sparql_statistics, input: ::Nil, output: DeleteSparqlStatisticsResponse, kind: :unit_input},
      {name: :execute_fast_reset, input: ExecuteFastResetRequest, output: ExecuteFastResetResponse, kind: :request},
      {name: :execute_gremlin_explain_query, input: ExecuteGremlinExplainQueryRequest, output: ExecuteGremlinExplainQueryResponse, kind: :request},
      {name: :execute_gremlin_profile_query, input: ExecuteGremlinProfileQueryRequest, output: ExecuteGremlinProfileQueryResponse, kind: :request},
      {name: :execute_gremlin_query, input: ExecuteGremlinQueryRequest, output: ExecuteGremlinQueryResponse, kind: :request},
      {name: :execute_open_cypher_explain_query, input: ExecuteOpenCypherExplainQueryRequest, output: ExecuteOpenCypherExplainQueryResponse, kind: :request},
      {name: :execute_open_cypher_query, input: ExecuteOpenCypherQueryRequest, output: ExecuteOpenCypherQueryResponse, kind: :request},
      {name: :get_engine_status, input: ::Nil, output: GetEngineStatusResponse, kind: :unit_input},
      {name: :get_gremlin_query_status, input: GetGremlinQueryStatusRequest, output: GetGremlinQueryStatusResponse, kind: :request},
      {name: :get_index_rebuild_status, input: GetIndexRebuildStatusRequest, output: GetIndexRebuildStatusResponse, kind: :request},
      {name: :get_loader_job_status, input: GetLoaderJobStatusRequest, output: GetLoaderJobStatusResponse, kind: :request},
      {name: :get_ml_data_processing_job, input: GetMLDataProcessingJobRequest, output: GetMLDataProcessingJobResponse, kind: :request},
      {name: :get_ml_endpoint, input: GetMLEndpointRequest, output: GetMLEndpointResponse, kind: :request},
      {name: :get_ml_model_training_job, input: GetMLModelTrainingJobRequest, output: GetMLModelTrainingJobResponse, kind: :request},
      {name: :get_ml_model_transform_job, input: GetMLModelTransformJobRequest, output: GetMLModelTransformJobResponse, kind: :request},
      {name: :get_open_cypher_query_status, input: GetOpenCypherQueryStatusRequest, output: GetOpenCypherQueryStatusResponse, kind: :request},
      {name: :get_propertygraph_statistics, input: ::Nil, output: GetPropertygraphStatisticsResponse, kind: :unit_input},
      {name: :get_propertygraph_stream, input: GetPropertygraphStreamRequest, output: GetPropertygraphStreamResponse, kind: :request},
      {name: :get_propertygraph_summary, input: GetPropertygraphSummaryRequest, output: GetPropertygraphSummaryResponse, kind: :request},
      {name: :get_rdf_graph_summary, input: GetRDFGraphSummaryRequest, output: GetRDFGraphSummaryResponse, kind: :request},
      {name: :get_sparql_statistics, input: ::Nil, output: GetSparqlStatisticsResponse, kind: :unit_input},
      {name: :get_sparql_stream, input: GetSparqlStreamRequest, output: GetSparqlStreamResponse, kind: :request},
      {name: :get_storage_info, input: ::Nil, output: GetStorageResponse, kind: :unit_input},
      {name: :list_gremlin_queries, input: ListGremlinQueriesRequest, output: ListGremlinQueriesResponse, kind: :request},
      {name: :list_index_rebuilds, input: ::Nil, output: ListIndexRebuildsResponse, kind: :unit_input},
      {name: :list_loader_jobs, input: ListLoaderJobsRequest, output: ListLoaderJobsResponse, kind: :request},
      {name: :list_ml_data_processing_jobs, input: ListMLDataProcessingJobsRequest, output: ListMLDataProcessingJobsResponse, kind: :request},
      {name: :list_ml_endpoints, input: ListMLEndpointsRequest, output: ListMLEndpointsResponse, kind: :request},
      {name: :list_ml_model_training_jobs, input: ListMLModelTrainingJobsRequest, output: ListMLModelTrainingJobsResponse, kind: :request},
      {name: :list_ml_model_transform_jobs, input: ListMLModelTransformJobsRequest, output: ListMLModelTransformJobsResponse, kind: :request},
      {name: :list_open_cypher_queries, input: ListOpenCypherQueriesRequest, output: ListOpenCypherQueriesResponse, kind: :request},
      {name: :manage_propertygraph_statistics, input: ManagePropertygraphStatisticsRequest, output: ManagePropertygraphStatisticsResponse, kind: :request},
      {name: :manage_sparql_statistics, input: ManageSparqlStatisticsRequest, output: ManageSparqlStatisticsResponse, kind: :request},
      {name: :start_index_rebuild, input: StartIndexRebuildRequest, output: StartIndexRebuildResponse, kind: :request},
      {name: :start_loader_job, input: StartLoaderJobRequest, output: StartLoaderJobResponse, kind: :request},
      {name: :start_ml_data_processing_job, input: StartMLDataProcessingJobRequest, output: StartMLDataProcessingJobResponse, kind: :request},
      {name: :start_ml_model_training_job, input: StartMLModelTrainingJobRequest, output: StartMLModelTrainingJobResponse, kind: :request},
      {name: :start_ml_model_transform_job, input: StartMLModelTransformJobRequest, output: StartMLModelTransformJobResponse, kind: :request},
    }
  end
end
