require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"
require "../core/middleware/machinelearning_predict"

module AWS::MachineLearning
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonML_20141212", "machinelearning", "1.1", config, service_middlewares: [AWS::MachineLearningPredictMiddleware.new] of AWS::Middleware::Base, sdk_id: "Machine Learning")
    end

    # Adds one or more tags to an object, up to a limit of 10. Each tag
    # consists of a key 		 and an optional value. If you add a tag using a
    # key that is already associated with the ML object, 			`AddTags`
    # updates the tag's value.
    json_operation add_tags, "AddTags", ::AWS::MachineLearning::AddTagsRequest, ::AWS::MachineLearning::AddTagsResponse,
      errors: [InternalServerException, InvalidInputException, InvalidTagException, ResourceNotFoundException, TagLimitExceededException]

    # Generates predictions for a group of observations. The observations to
    # process exist in one or more data files referenced by a `DataSource`.
    # This operation creates a new `BatchPrediction`, and uses an `MLModel`
    # and the data files referenced by the `DataSource` as information
    # sources.
    #
    # `CreateBatchPrediction` is an asynchronous operation. In response to
    # `CreateBatchPrediction`, Amazon Machine Learning (Amazon ML)
    # immediately returns and sets the `BatchPrediction` status to
    # `PENDING`. After the `BatchPrediction` completes, Amazon ML sets the
    # status to `COMPLETED`.
    #
    # You can poll for status updates by using the GetBatchPrediction
    # operation and checking the `Status` parameter of the result. After the
    # `COMPLETED` status appears, the results are available in the location
    # specified by the `OutputUri` parameter.
    json_operation create_batch_prediction, "CreateBatchPrediction", ::AWS::MachineLearning::CreateBatchPredictionRequest, ::AWS::MachineLearning::CreateBatchPredictionResponse,
      errors: [IdempotentParameterMismatchException, InternalServerException, InvalidInputException]

    # Creates a `DataSource` object from an [Amazon Relational Database
    # Service](http://aws.amazon.com/rds/) (Amazon RDS). A `DataSource`
    # references data that can be used to perform `CreateMLModel`,
    # `CreateEvaluation`, or `CreateBatchPrediction` operations.
    #
    # `CreateDataSourceFromRDS` is an asynchronous operation. In response to
    # `CreateDataSourceFromRDS`, Amazon Machine Learning (Amazon ML)
    # immediately returns and sets the `DataSource` status to `PENDING`.
    # After the `DataSource` is created and ready for use, Amazon ML sets
    # the `Status` parameter to `COMPLETED`. `DataSource` in the `COMPLETED`
    # or `PENDING` state can be used only to perform `>CreateMLModel`>,
    # `CreateEvaluation`, or `CreateBatchPrediction` operations.
    #
    # If Amazon ML cannot accept the input source, it sets the `Status`
    # parameter to `FAILED` and includes an error message in the `Message`
    # attribute of the `GetDataSource` operation response.
    json_operation create_data_source_from_rds, "CreateDataSourceFromRDS", ::AWS::MachineLearning::CreateDataSourceFromRDSRequest, ::AWS::MachineLearning::CreateDataSourceFromRDSResponse,
      errors: [IdempotentParameterMismatchException, InternalServerException, InvalidInputException]

    # Creates a `DataSource` from a database hosted on an Amazon Redshift
    # cluster. A 		`DataSource` references data that can be used to perform
    # either `CreateMLModel`, `CreateEvaluation`, or `CreateBatchPrediction`
    # 		operations.
    #
    # `CreateDataSourceFromRedshift` is an asynchronous operation. In
    # response to `CreateDataSourceFromRedshift`, Amazon Machine Learning
    # (Amazon ML) immediately returns and sets the `DataSource` status to
    # `PENDING`. After the `DataSource` is created and ready for use, Amazon
    # ML sets the `Status` parameter to `COMPLETED`. `DataSource` in
    # `COMPLETED` or `PENDING` states can be used to perform only
    # `CreateMLModel`, `CreateEvaluation`, or `CreateBatchPrediction`
    # operations.
    #
    # If Amazon ML can't accept the input source, it sets the `Status`
    # parameter to `FAILED` and includes an error message in the `Message`
    # 		 attribute of the `GetDataSource` operation response.
    #
    # The observations should be contained in the database hosted on an
    # Amazon Redshift cluster and should be specified by a `SelectSqlQuery`
    # query. Amazon ML executes an `Unload` command in Amazon Redshift to
    # transfer the result set of the `SelectSqlQuery` query to
    # `S3StagingLocation`.
    #
    # After the `DataSource` has been created, it's ready for use in
    # evaluations and batch predictions. If you plan to use the `DataSource`
    # to train an `MLModel`, the `DataSource` also requires a recipe. A
    # recipe describes how each input variable will be used in training an
    # `MLModel`. Will the variable be included or excluded from training?
    # Will the variable be manipulated; for example, will it be combined
    # with another variable or will it be split apart into word
    # combinations? The recipe provides answers to these questions.
    #
    # You can't change an existing datasource, but you can copy and modify
    # the settings from an existing Amazon Redshift datasource to create a
    # new datasource. To do so, call `GetDataSource` for an existing
    # datasource and copy the values to a `CreateDataSource` call. Change
    # the settings that you want to change and make sure that all required
    # fields have the appropriate values.
    json_operation create_data_source_from_redshift, "CreateDataSourceFromRedshift", ::AWS::MachineLearning::CreateDataSourceFromRedshiftRequest, ::AWS::MachineLearning::CreateDataSourceFromRedshiftResponse,
      errors: [IdempotentParameterMismatchException, InternalServerException, InvalidInputException]

    # Creates a `DataSource` object. A `DataSource` references data that can
    # be used to perform `CreateMLModel`, `CreateEvaluation`, or
    # `CreateBatchPrediction` operations.
    #
    # `CreateDataSourceFromS3` is an asynchronous operation. In response to
    # `CreateDataSourceFromS3`, Amazon Machine Learning (Amazon ML)
    # immediately returns and sets the `DataSource` status to `PENDING`.
    # After the `DataSource` has been created and is ready for use, Amazon
    # ML sets the `Status` parameter to `COMPLETED`. `DataSource` in the
    # `COMPLETED` or `PENDING` state can be used to perform only
    # `CreateMLModel`, `CreateEvaluation` or `CreateBatchPrediction`
    # operations.
    #
    # If Amazon ML can't accept the input source, it sets the `Status`
    # parameter to `FAILED` and includes an error message in the `Message`
    # attribute of the `GetDataSource` operation response.
    #
    # The observation data used in a `DataSource` should be ready to use;
    # that is, it should have a consistent structure, and missing data
    # values should be kept to a minimum. The observation data must reside
    # in one or more .csv files in an Amazon Simple Storage Service (Amazon
    # S3) location, along with a schema that describes the data items by
    # name and type. The same schema must be used for all of the data files
    # referenced by the `DataSource`.
    #
    # After the `DataSource` has been created, it's ready to use in
    # evaluations and batch predictions. If you plan to use the `DataSource`
    # to train an `MLModel`, the `DataSource` also needs a recipe. A recipe
    # describes how each input variable will be used in training an
    # `MLModel`. Will the variable be included or excluded from training?
    # Will the variable be manipulated; for example, will it be combined
    # with another variable or will it be split apart into word
    # combinations? The recipe provides answers to these questions.
    json_operation create_data_source_from_s3, "CreateDataSourceFromS3", ::AWS::MachineLearning::CreateDataSourceFromS3Request, ::AWS::MachineLearning::CreateDataSourceFromS3Response,
      errors: [IdempotentParameterMismatchException, InternalServerException, InvalidInputException]

    # Creates a new `Evaluation` of an `MLModel`. An `MLModel` is evaluated
    # on a set of observations associated to a `DataSource`. Like a
    # `DataSource` for an `MLModel`, the `DataSource` for an `Evaluation`
    # contains values for the `Target Variable`. The `Evaluation` compares
    # the predicted result for each observation to the actual outcome and
    # provides a summary so that you know how effective the `MLModel`
    # functions on the test data. Evaluation generates a relevant
    # performance metric, such as BinaryAUC, RegressionRMSE or
    # MulticlassAvgFScore based on the corresponding `MLModelType`:
    # `BINARY`, `REGRESSION` or `MULTICLASS`.
    #
    # `CreateEvaluation` is an asynchronous operation. In response to
    # `CreateEvaluation`, Amazon Machine Learning (Amazon ML) immediately
    # returns and sets the evaluation status to `PENDING`. After the
    # `Evaluation` is created and ready for use, Amazon ML sets the status
    # to `COMPLETED`.
    #
    # You can use the `GetEvaluation` operation to check progress of the
    # evaluation during the creation operation.
    json_operation create_evaluation, "CreateEvaluation", ::AWS::MachineLearning::CreateEvaluationRequest, ::AWS::MachineLearning::CreateEvaluationResponse,
      errors: [IdempotentParameterMismatchException, InternalServerException, InvalidInputException]

    # Creates a new `MLModel` using the `DataSource` and the recipe as
    # information sources.
    #
    # An `MLModel` is nearly immutable. Users can update only the
    # `MLModelName` and the `ScoreThreshold` in an `MLModel` without
    # creating a new `MLModel`.
    #
    # `CreateMLModel` is an asynchronous operation. In response to
    # `CreateMLModel`, Amazon Machine Learning (Amazon ML) immediately
    # returns and sets the `MLModel` status to `PENDING`. After the
    # `MLModel` has been created and ready is for use, Amazon ML sets the
    # status to `COMPLETED`.
    #
    # You can use the `GetMLModel` operation to check the progress of the
    # `MLModel` during the creation operation.
    #
    # `CreateMLModel` requires a `DataSource` with computed statistics,
    # which can be created by setting `ComputeStatistics` to `true` in
    # `CreateDataSourceFromRDS`, `CreateDataSourceFromS3`, or
    # `CreateDataSourceFromRedshift` operations.
    json_operation create_ml_model, "CreateMLModel", ::AWS::MachineLearning::CreateMLModelRequest, ::AWS::MachineLearning::CreateMLModelResponse,
      errors: [IdempotentParameterMismatchException, InternalServerException, InvalidInputException]

    # Creates a real-time endpoint for the `MLModel`. The endpoint contains
    # the URI of the `MLModel`; that is, the location to send real-time
    # prediction requests for the specified `MLModel`.
    json_operation create_realtime_endpoint, "CreateRealtimeEndpoint", ::AWS::MachineLearning::CreateRealtimeEndpointRequest, ::AWS::MachineLearning::CreateRealtimeEndpointResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Assigns the DELETED status to a `BatchPrediction`, rendering it
    # unusable.
    #
    # After using the `DeleteBatchPrediction` operation, you can use the
    # GetBatchPrediction operation to verify that the status of the
    # `BatchPrediction` changed to DELETED.
    #
    # **Caution:** The result of the `DeleteBatchPrediction` operation is
    # irreversible.
    json_operation delete_batch_prediction, "DeleteBatchPrediction", ::AWS::MachineLearning::DeleteBatchPredictionRequest, ::AWS::MachineLearning::DeleteBatchPredictionResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Assigns the DELETED status to a `DataSource`, rendering it unusable.
    #
    # After using the `DeleteDataSource` operation, you can use the
    # GetDataSource operation to verify that the status of the `DataSource`
    # changed to DELETED.
    #
    # **Caution:** The results of the `DeleteDataSource` operation are
    # irreversible.
    json_operation delete_data_source, "DeleteDataSource", ::AWS::MachineLearning::DeleteDataSourceRequest, ::AWS::MachineLearning::DeleteDataSourceResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Assigns the `DELETED` status to an `Evaluation`, rendering it
    # unusable.
    #
    # After invoking the `DeleteEvaluation` operation, you can use the
    # `GetEvaluation` operation to verify that the status of the
    # `Evaluation` changed to `DELETED`.
    #
    # **Caution:** The results of the `DeleteEvaluation` operation are
    # irreversible.
    json_operation delete_evaluation, "DeleteEvaluation", ::AWS::MachineLearning::DeleteEvaluationRequest, ::AWS::MachineLearning::DeleteEvaluationResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Assigns the `DELETED` status to an `MLModel`, rendering it unusable.
    #
    # After using the `DeleteMLModel` operation, you can use the
    # `GetMLModel` operation to verify that the status of the `MLModel`
    # changed to DELETED.
    #
    # **Caution:** The result of the `DeleteMLModel` operation is
    # irreversible.
    json_operation delete_ml_model, "DeleteMLModel", ::AWS::MachineLearning::DeleteMLModelRequest, ::AWS::MachineLearning::DeleteMLModelResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Deletes a real time endpoint of an `MLModel`.
    json_operation delete_realtime_endpoint, "DeleteRealtimeEndpoint", ::AWS::MachineLearning::DeleteRealtimeEndpointRequest, ::AWS::MachineLearning::DeleteRealtimeEndpointResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Deletes the specified tags associated with an ML object. After this
    # operation is complete, you can't recover deleted tags.
    #
    # If you specify a tag that doesn't exist, Amazon ML ignores it.
    json_operation delete_tags, "DeleteTags", ::AWS::MachineLearning::DeleteTagsRequest, ::AWS::MachineLearning::DeleteTagsResponse,
      errors: [InternalServerException, InvalidInputException, InvalidTagException, ResourceNotFoundException]

    # Returns a list of `BatchPrediction` operations that match the search
    # criteria in the request.
    json_operation describe_batch_predictions, "DescribeBatchPredictions", ::AWS::MachineLearning::DescribeBatchPredictionsRequest, ::AWS::MachineLearning::DescribeBatchPredictionsResponse,
      errors: [InternalServerException, InvalidInputException]

    # Returns a list of `DataSource` that match the search criteria in the
    # request.
    json_operation describe_data_sources, "DescribeDataSources", ::AWS::MachineLearning::DescribeDataSourcesRequest, ::AWS::MachineLearning::DescribeDataSourcesResponse,
      errors: [InternalServerException, InvalidInputException]

    # Returns a list of `DescribeEvaluations` that match the search criteria
    # in the request.
    json_operation describe_evaluations, "DescribeEvaluations", ::AWS::MachineLearning::DescribeEvaluationsRequest, ::AWS::MachineLearning::DescribeEvaluationsResponse,
      errors: [InternalServerException, InvalidInputException]

    # Returns a list of `MLModel` that match the search criteria in the
    # request.
    json_operation describe_ml_models, "DescribeMLModels", ::AWS::MachineLearning::DescribeMLModelsRequest, ::AWS::MachineLearning::DescribeMLModelsResponse,
      errors: [InternalServerException, InvalidInputException]

    # Describes one or more of the tags for your Amazon ML object.
    json_operation describe_tags, "DescribeTags", ::AWS::MachineLearning::DescribeTagsRequest, ::AWS::MachineLearning::DescribeTagsResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Returns a `BatchPrediction` that includes detailed metadata, status,
    # and data file information for a `Batch Prediction` request.
    json_operation get_batch_prediction, "GetBatchPrediction", ::AWS::MachineLearning::GetBatchPredictionRequest, ::AWS::MachineLearning::GetBatchPredictionResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Returns a `DataSource` that includes metadata and data file
    # information, as well as the current status of the `DataSource`.
    #
    # `GetDataSource` provides results in normal or verbose format. The
    # verbose format adds the schema description and the list of files
    # pointed to by the DataSource to the normal format.
    json_operation get_data_source, "GetDataSource", ::AWS::MachineLearning::GetDataSourceRequest, ::AWS::MachineLearning::GetDataSourceResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Returns an `Evaluation` that includes metadata as well as the current
    # status of the `Evaluation`.
    json_operation get_evaluation, "GetEvaluation", ::AWS::MachineLearning::GetEvaluationRequest, ::AWS::MachineLearning::GetEvaluationResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Returns an `MLModel` that includes detailed metadata, data source
    # information, and the current status of the `MLModel`.
    #
    # `GetMLModel` provides results in normal or verbose format.
    json_operation get_ml_model, "GetMLModel", ::AWS::MachineLearning::GetMLModelRequest, ::AWS::MachineLearning::GetMLModelResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Generates a prediction for the observation using the specified `ML
    # Model`.
    #
    # **Note:** Not all response parameters will be populated. Whether a
    # response parameter is populated depends on the type of model
    # requested.
    json_operation predict, "Predict", ::AWS::MachineLearning::PredictRequest, ::AWS::MachineLearning::PredictResponse,
      errors: [InternalServerException, InvalidInputException, LimitExceededException, PredictorNotMountedException, ResourceNotFoundException]

    # Updates the `BatchPredictionName` of a `BatchPrediction`.
    #
    # You can use the `GetBatchPrediction` operation to view the contents of
    # the updated data element.
    json_operation update_batch_prediction, "UpdateBatchPrediction", ::AWS::MachineLearning::UpdateBatchPredictionRequest, ::AWS::MachineLearning::UpdateBatchPredictionResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Updates the `DataSourceName` of a `DataSource`.
    #
    # You can use the `GetDataSource` operation to view the contents of the
    # updated data element.
    json_operation update_data_source, "UpdateDataSource", ::AWS::MachineLearning::UpdateDataSourceRequest, ::AWS::MachineLearning::UpdateDataSourceResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Updates the `EvaluationName` of an `Evaluation`.
    #
    # You can use the `GetEvaluation` operation to view the contents of the
    # updated data element.
    json_operation update_evaluation, "UpdateEvaluation", ::AWS::MachineLearning::UpdateEvaluationRequest, ::AWS::MachineLearning::UpdateEvaluationResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    # Updates the `MLModelName` and the `ScoreThreshold` of an `MLModel`.
    #
    # You can use the `GetMLModel` operation to view the contents of the
    # updated data element.
    json_operation update_ml_model, "UpdateMLModel", ::AWS::MachineLearning::UpdateMLModelRequest, ::AWS::MachineLearning::UpdateMLModelResponse,
      errors: [InternalServerException, InvalidInputException, ResourceNotFoundException]

    def describe_batch_predictions_pages(input : DescribeBatchPredictionsRequest) : ::Iterator(DescribeBatchPredictionsResponse)
      Paginators::DescribeBatchPredictions.new(self, input)
    end

    define_kwargs_overload(:describe_batch_predictions_pages, DescribeBatchPredictionsRequest, ::Iterator(DescribeBatchPredictionsResponse))

    def describe_batch_predictions_each_item(input : DescribeBatchPredictionsRequest) : ::Iterator(BatchPrediction)
      describe_batch_predictions_pages(input).flat_map do |page|
        page.results || ::Array(BatchPrediction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_batch_predictions_each_item, DescribeBatchPredictionsRequest, ::Iterator(BatchPrediction))

    def describe_data_sources_pages(input : DescribeDataSourcesRequest) : ::Iterator(DescribeDataSourcesResponse)
      Paginators::DescribeDataSources.new(self, input)
    end

    define_kwargs_overload(:describe_data_sources_pages, DescribeDataSourcesRequest, ::Iterator(DescribeDataSourcesResponse))

    def describe_data_sources_each_item(input : DescribeDataSourcesRequest) : ::Iterator(DataSource)
      describe_data_sources_pages(input).flat_map do |page|
        page.results || ::Array(DataSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_data_sources_each_item, DescribeDataSourcesRequest, ::Iterator(DataSource))

    def describe_evaluations_pages(input : DescribeEvaluationsRequest) : ::Iterator(DescribeEvaluationsResponse)
      Paginators::DescribeEvaluations.new(self, input)
    end

    define_kwargs_overload(:describe_evaluations_pages, DescribeEvaluationsRequest, ::Iterator(DescribeEvaluationsResponse))

    def describe_evaluations_each_item(input : DescribeEvaluationsRequest) : ::Iterator(Evaluation)
      describe_evaluations_pages(input).flat_map do |page|
        page.results || ::Array(Evaluation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_evaluations_each_item, DescribeEvaluationsRequest, ::Iterator(Evaluation))

    def describe_ml_models_pages(input : DescribeMLModelsRequest) : ::Iterator(DescribeMLModelsResponse)
      Paginators::DescribeMLModels.new(self, input)
    end

    define_kwargs_overload(:describe_ml_models_pages, DescribeMLModelsRequest, ::Iterator(DescribeMLModelsResponse))

    def describe_ml_models_each_item(input : DescribeMLModelsRequest) : ::Iterator(MLModel)
      describe_ml_models_pages(input).flat_map do |page|
        page.results || ::Array(MLModel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_ml_models_each_item, DescribeMLModelsRequest, ::Iterator(MLModel))

    def wait_until_batch_prediction_available(input : DescribeBatchPredictionsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBatchPredictionsResponse
      AWS::Waiters.poll(
        waiter_name: "BatchPredictionAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeBatchPredictionsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_batch_predictions(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.results).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.results).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeBatchPredictionsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_batch_prediction_available, DescribeBatchPredictionsRequest, DescribeBatchPredictionsResponse)

    def wait_until_data_source_available(input : DescribeDataSourcesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeDataSourcesResponse
      AWS::Waiters.poll(
        waiter_name: "DataSourceAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeDataSourcesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_data_sources(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.results).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.results).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeDataSourcesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_data_source_available, DescribeDataSourcesRequest, DescribeDataSourcesResponse)

    def wait_until_evaluation_available(input : DescribeEvaluationsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeEvaluationsResponse
      AWS::Waiters.poll(
        waiter_name: "EvaluationAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeEvaluationsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_evaluations(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.results).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.results).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeEvaluationsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_evaluation_available, DescribeEvaluationsRequest, DescribeEvaluationsResponse)

    def wait_until_ml_model_available(input : DescribeMLModelsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeMLModelsResponse
      AWS::Waiters.poll(
        waiter_name: "MLModelAvailable",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeMLModelsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_ml_models(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.results).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.results).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "FAILED" }))))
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
      end.as(DescribeMLModelsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_ml_model_available, DescribeMLModelsRequest, DescribeMLModelsResponse)
    OPERATIONS = {
      {name: :add_tags, input: AddTagsRequest, output: AddTagsResponse, kind: :request},
      {name: :create_batch_prediction, input: CreateBatchPredictionRequest, output: CreateBatchPredictionResponse, kind: :request},
      {name: :create_data_source_from_rds, input: CreateDataSourceFromRDSRequest, output: CreateDataSourceFromRDSResponse, kind: :request},
      {name: :create_data_source_from_redshift, input: CreateDataSourceFromRedshiftRequest, output: CreateDataSourceFromRedshiftResponse, kind: :request},
      {name: :create_data_source_from_s3, input: CreateDataSourceFromS3Request, output: CreateDataSourceFromS3Response, kind: :request},
      {name: :create_evaluation, input: CreateEvaluationRequest, output: CreateEvaluationResponse, kind: :request},
      {name: :create_ml_model, input: CreateMLModelRequest, output: CreateMLModelResponse, kind: :request},
      {name: :create_realtime_endpoint, input: CreateRealtimeEndpointRequest, output: CreateRealtimeEndpointResponse, kind: :request},
      {name: :delete_batch_prediction, input: DeleteBatchPredictionRequest, output: DeleteBatchPredictionResponse, kind: :request},
      {name: :delete_data_source, input: DeleteDataSourceRequest, output: DeleteDataSourceResponse, kind: :request},
      {name: :delete_evaluation, input: DeleteEvaluationRequest, output: DeleteEvaluationResponse, kind: :request},
      {name: :delete_ml_model, input: DeleteMLModelRequest, output: DeleteMLModelResponse, kind: :request},
      {name: :delete_realtime_endpoint, input: DeleteRealtimeEndpointRequest, output: DeleteRealtimeEndpointResponse, kind: :request},
      {name: :delete_tags, input: DeleteTagsRequest, output: DeleteTagsResponse, kind: :request},
      {name: :describe_batch_predictions, input: DescribeBatchPredictionsRequest, output: DescribeBatchPredictionsResponse, kind: :request},
      {name: :describe_data_sources, input: DescribeDataSourcesRequest, output: DescribeDataSourcesResponse, kind: :request},
      {name: :describe_evaluations, input: DescribeEvaluationsRequest, output: DescribeEvaluationsResponse, kind: :request},
      {name: :describe_ml_models, input: DescribeMLModelsRequest, output: DescribeMLModelsResponse, kind: :request},
      {name: :describe_tags, input: DescribeTagsRequest, output: DescribeTagsResponse, kind: :request},
      {name: :get_batch_prediction, input: GetBatchPredictionRequest, output: GetBatchPredictionResponse, kind: :request},
      {name: :get_data_source, input: GetDataSourceRequest, output: GetDataSourceResponse, kind: :request},
      {name: :get_evaluation, input: GetEvaluationRequest, output: GetEvaluationResponse, kind: :request},
      {name: :get_ml_model, input: GetMLModelRequest, output: GetMLModelResponse, kind: :request},
      {name: :predict, input: PredictRequest, output: PredictResponse, kind: :request},
      {name: :update_batch_prediction, input: UpdateBatchPredictionRequest, output: UpdateBatchPredictionResponse, kind: :request},
      {name: :update_data_source, input: UpdateDataSourceRequest, output: UpdateDataSourceResponse, kind: :request},
      {name: :update_evaluation, input: UpdateEvaluationRequest, output: UpdateEvaluationResponse, kind: :request},
      {name: :update_ml_model, input: UpdateMLModelRequest, output: UpdateMLModelResponse, kind: :request},
    }
  end
end
