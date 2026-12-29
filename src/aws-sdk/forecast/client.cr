require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Forecast
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AmazonForecast", "forecast", "1.1", config, sdk_id: "forecast")
    end

    # Creates an Amazon Forecast predictor.
    #
    # Amazon Forecast creates predictors with AutoPredictor, which involves
    # applying the optimal combination of algorithms to each time series in
    # your datasets. You can use CreateAutoPredictor to create new
    # predictors or upgrade/retrain existing predictors.
    #
    # **Creating new predictors**
    #
    # The following parameters are required when creating a new predictor:
    #
    # - `PredictorName` - A unique name for the predictor.
    # - `DatasetGroupArn` - The ARN of the dataset group used to train the
    #   predictor.
    # - `ForecastFrequency` - The granularity of your forecasts (hourly,
    #   daily, weekly, etc).
    # - `ForecastHorizon` - The number of time-steps that the model
    #   predicts. The forecast horizon is also called the prediction length.
    #
    # When creating a new predictor, do not specify a value for
    # `ReferencePredictorArn`.
    #
    # **Upgrading and retraining predictors**
    #
    # The following parameters are required when retraining or upgrading a
    # predictor:
    #
    # - `PredictorName` - A unique name for the predictor.
    # - `ReferencePredictorArn` - The ARN of the predictor to retrain or
    #   upgrade.
    #
    # When upgrading or retraining a predictor, only specify values for the
    # `ReferencePredictorArn` and `PredictorName`.
    json_operation create_auto_predictor, "CreateAutoPredictor", ::AWS::Forecast::CreateAutoPredictorRequest, ::AWS::Forecast::CreateAutoPredictorResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Creates an Amazon Forecast dataset. The information about the dataset
    # that you provide helps Forecast understand how to consume the data for
    # model training. This includes the following:
    #
    # - *`DataFrequency`* - How frequently your historical time-series data
    #   is collected.
    # - *`Domain`* and *`DatasetType`* - Each dataset has an associated
    #   dataset domain and a type within the domain. Amazon Forecast
    #   provides a list of predefined domains and types within each domain.
    #   For each unique dataset domain and type within the domain, Amazon
    #   Forecast requires your data to include a minimum set of predefined
    #   fields.
    # - *`Schema`* - A schema specifies the fields in the dataset, including
    #   the field name and data type.
    #
    # After creating a dataset, you import your training data into it and
    # add the dataset to a dataset group. You use the dataset group to
    # create a predictor. For more information, see [Importing
    # datasets](https://docs.aws.amazon.com/forecast/latest/dg/howitworks-datasets-groups.html).
    #
    # To get a list of all your datasets, use the
    # [ListDatasets](https://docs.aws.amazon.com/forecast/latest/dg/API_ListDatasets.html)
    # operation.
    #
    # For example Forecast datasets, see the [Amazon Forecast Sample GitHub
    # repository](https://github.com/aws-samples/amazon-forecast-samples).
    #
    # **Note:**
    #
    # The `Status` of a dataset must be `ACTIVE` before you can import
    # training data. Use the
    # [DescribeDataset](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDataset.html)
    # operation to get the status.
    json_operation create_dataset, "CreateDataset", ::AWS::Forecast::CreateDatasetRequest, ::AWS::Forecast::CreateDatasetResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException]

    # Creates a dataset group, which holds a collection of related datasets.
    # You can add datasets to the dataset group when you create the dataset
    # group, or later by using the
    # [UpdateDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_UpdateDatasetGroup.html)
    # operation.
    #
    # After creating a dataset group and adding datasets, you use the
    # dataset group when you create a predictor. For more information, see
    # [Dataset
    # groups](https://docs.aws.amazon.com/forecast/latest/dg/howitworks-datasets-groups.html).
    #
    # To get a list of all your datasets groups, use the
    # [ListDatasetGroups](https://docs.aws.amazon.com/forecast/latest/dg/API_ListDatasetGroups.html)
    # operation.
    #
    # **Note:**
    #
    # The `Status` of a dataset group must be `ACTIVE` before you can use
    # the dataset group to create a predictor. To get the status, use the
    # [DescribeDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetGroup.html)
    # operation.
    json_operation create_dataset_group, "CreateDatasetGroup", ::AWS::Forecast::CreateDatasetGroupRequest, ::AWS::Forecast::CreateDatasetGroupResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Imports your training data to an Amazon Forecast dataset. You provide
    # the location of your training data in an Amazon Simple Storage Service
    # (Amazon S3) bucket and the Amazon Resource Name (ARN) of the dataset
    # that you want to import the data to.
    #
    # You must specify a
    # [DataSource](https://docs.aws.amazon.com/forecast/latest/dg/API_DataSource.html)
    # object that includes an Identity and Access Management (IAM) role that
    # Amazon Forecast can assume to access the data, as Amazon Forecast
    # makes a copy of your data and processes it in an internal Amazon Web
    # Services system. For more information, see [Set up
    # permissions](https://docs.aws.amazon.com/forecast/latest/dg/aws-forecast-iam-roles.html).
    #
    # The training data must be in CSV or Parquet format. The delimiter must
    # be a comma (,).
    #
    # You can specify the path to a specific file, the S3 bucket, or to a
    # folder in the S3 bucket. For the latter two cases, Amazon Forecast
    # imports all files up to the limit of 10,000 files.
    #
    # Because dataset imports are not aggregated, your most recent dataset
    # import is the one that is used when training a predictor or generating
    # a forecast. Make sure that your most recent dataset import contains
    # all of the data you want to model off of, and not just the new data
    # collected since the previous import.
    #
    # To get a list of all your dataset import jobs, filtered by specified
    # criteria, use the
    # [ListDatasetImportJobs](https://docs.aws.amazon.com/forecast/latest/dg/API_ListDatasetImportJobs.html)
    # operation.
    json_operation create_dataset_import_job, "CreateDatasetImportJob", ::AWS::Forecast::CreateDatasetImportJobRequest, ::AWS::Forecast::CreateDatasetImportJobResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # **Note:**
    #
    # Explainability is only available for Forecasts and Predictors
    # generated from an AutoPredictor (CreateAutoPredictor)
    #
    # Creates an Amazon Forecast Explainability.
    #
    # Explainability helps you better understand how the attributes in your
    # datasets impact forecast. Amazon Forecast uses a metric called Impact
    # scores to quantify the relative impact of each attribute and determine
    # whether they increase or decrease forecast values.
    #
    # To enable Forecast Explainability, your predictor must include at
    # least one of the following: related time series, item metadata, or
    # additional datasets like Holidays and the Weather Index.
    #
    # CreateExplainability accepts either a Predictor ARN or Forecast ARN.
    # To receive aggregated Impact scores for all time series and time
    # points in your datasets, provide a Predictor ARN. To receive Impact
    # scores for specific time series and time points, provide a Forecast
    # ARN.
    #
    # **CreateExplainability with a Predictor ARN**
    #
    # **Note:**
    #
    # You can only have one Explainability resource per predictor. If you
    # already enabled `ExplainPredictor` in CreateAutoPredictor, that
    # predictor already has an Explainability resource.
    #
    # The following parameters are required when providing a Predictor ARN:
    #
    # - `ExplainabilityName` - A unique name for the Explainability.
    # - `ResourceArn` - The Arn of the predictor.
    # - `TimePointGranularity` - Must be set to “ALL”.
    # - `TimeSeriesGranularity` - Must be set to “ALL”.
    #
    # Do not specify a value for the following parameters:
    #
    # - `DataSource` - Only valid when TimeSeriesGranularity is
    #   “SPECIFIC”.
    # - `Schema` - Only valid when TimeSeriesGranularity is “SPECIFIC”.
    # - `StartDateTime` - Only valid when TimePointGranularity is
    #   “SPECIFIC”.
    # - `EndDateTime` - Only valid when TimePointGranularity is
    #   “SPECIFIC”.
    #
    # **CreateExplainability with a Forecast ARN**
    #
    # **Note:**
    #
    # You can specify a maximum of 50 time series and 500 time points.
    #
    # The following parameters are required when providing a Predictor ARN:
    #
    # - `ExplainabilityName` - A unique name for the Explainability.
    # - `ResourceArn` - The Arn of the forecast.
    # - `TimePointGranularity` - Either “ALL” or “SPECIFIC”.
    # - `TimeSeriesGranularity` - Either “ALL” or “SPECIFIC”.
    #
    # If you set TimeSeriesGranularity to “SPECIFIC”, you must also
    # provide the following:
    #
    # - `DataSource` - The S3 location of the CSV file specifying your time
    #   series.
    # - `Schema` - The Schema defines the attributes and attribute types
    #   listed in the Data Source.
    #
    # If you set TimePointGranularity to “SPECIFIC”, you must also
    # provide the following:
    #
    # - `StartDateTime` - The first timestamp in the range of time points.
    # - `EndDateTime` - The last timestamp in the range of time points.
    json_operation create_explainability, "CreateExplainability", ::AWS::Forecast::CreateExplainabilityRequest, ::AWS::Forecast::CreateExplainabilityResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Exports an Explainability resource created by the CreateExplainability
    # operation. Exported files are exported to an Amazon Simple Storage
    # Service (Amazon S3) bucket.
    #
    # You must specify a DataDestination object that includes an Amazon S3
    # bucket and an Identity and Access Management (IAM) role that Amazon
    # Forecast can assume to access the Amazon S3 bucket. For more
    # information, see aws-forecast-iam-roles.
    #
    # **Note:**
    #
    # The `Status` of the export job must be `ACTIVE` before you can access
    # the export in your Amazon S3 bucket. To get the status, use the
    # DescribeExplainabilityExport operation.
    json_operation create_explainability_export, "CreateExplainabilityExport", ::AWS::Forecast::CreateExplainabilityExportRequest, ::AWS::Forecast::CreateExplainabilityExportResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Creates a forecast for each item in the `TARGET_TIME_SERIES` dataset
    # that was used to train the predictor. This is known as inference. To
    # retrieve the forecast for a single item at low latency, use the
    # operation. To export the complete forecast into your Amazon Simple
    # Storage Service (Amazon S3) bucket, use the CreateForecastExportJob
    # operation.
    #
    # The range of the forecast is determined by the `ForecastHorizon`
    # value, which you specify in the CreatePredictor request. When you
    # query a forecast, you can request a specific date range within the
    # forecast.
    #
    # To get a list of all your forecasts, use the ListForecasts operation.
    #
    # **Note:**
    #
    # The forecasts generated by Amazon Forecast are in the same time zone
    # as the dataset that was used to create the predictor.
    #
    # For more information, see howitworks-forecast.
    #
    # **Note:**
    #
    # The `Status` of the forecast must be `ACTIVE` before you can query or
    # export the forecast. Use the DescribeForecast operation to get the
    # status.
    #
    # By default, a forecast includes predictions for every item (`item_id`)
    # in the dataset group that was used to train the predictor. However,
    # you can use the `TimeSeriesSelector` object to generate a forecast on
    # a subset of time series. Forecast creation is skipped for any time
    # series that you specify that are not in the input dataset. The
    # forecast export file will not contain these time series or their
    # forecasted values.
    json_operation create_forecast, "CreateForecast", ::AWS::Forecast::CreateForecastRequest, ::AWS::Forecast::CreateForecastResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Exports a forecast created by the CreateForecast operation to your
    # Amazon Simple Storage Service (Amazon S3) bucket. The forecast file
    # name will match the following conventions:
    #
    # __
    #
    # where the component is in Java SimpleDateFormat
    # (yyyy-MM-ddTHH-mm-ssZ).
    #
    # You must specify a DataDestination object that includes an Identity
    # and Access Management (IAM) role that Amazon Forecast can assume to
    # access the Amazon S3 bucket. For more information, see
    # aws-forecast-iam-roles.
    #
    # For more information, see howitworks-forecast.
    #
    # To get a list of all your forecast export jobs, use the
    # ListForecastExportJobs operation.
    #
    # **Note:**
    #
    # The `Status` of the forecast export job must be `ACTIVE` before you
    # can access the forecast in your Amazon S3 bucket. To get the status,
    # use the DescribeForecastExportJob operation.
    json_operation create_forecast_export_job, "CreateForecastExportJob", ::AWS::Forecast::CreateForecastExportJobRequest, ::AWS::Forecast::CreateForecastExportJobResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Creates a predictor monitor resource for an existing auto predictor.
    # Predictor monitoring allows you to see how your predictor's
    # performance changes over time. For more information, see [Predictor
    # Monitoring](https://docs.aws.amazon.com/forecast/latest/dg/predictor-monitoring.html).
    json_operation create_monitor, "CreateMonitor", ::AWS::Forecast::CreateMonitorRequest, ::AWS::Forecast::CreateMonitorResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # **Note:**
    #
    # This operation creates a legacy predictor that does not include all
    # the predictor functionalities provided by Amazon Forecast. To create a
    # predictor that is compatible with all aspects of Forecast, use
    # CreateAutoPredictor.
    #
    # Creates an Amazon Forecast predictor.
    #
    # In the request, provide a dataset group and either specify an
    # algorithm or let Amazon Forecast choose an algorithm for you using
    # AutoML. If you specify an algorithm, you also can override
    # algorithm-specific hyperparameters.
    #
    # Amazon Forecast uses the algorithm to train a predictor using the
    # latest version of the datasets in the specified dataset group. You can
    # then generate a forecast using the CreateForecast operation.
    #
    # To see the evaluation metrics, use the GetAccuracyMetrics operation.
    #
    # You can specify a featurization configuration to fill and aggregate
    # the data fields in the `TARGET_TIME_SERIES` dataset to improve model
    # training. For more information, see FeaturizationConfig.
    #
    # For RELATED_TIME_SERIES datasets, `CreatePredictor` verifies that the
    # `DataFrequency` specified when the dataset was created matches the
    # `ForecastFrequency`. TARGET_TIME_SERIES datasets don't have this
    # restriction. Amazon Forecast also verifies the delimiter and timestamp
    # format. For more information, see howitworks-datasets-groups.
    #
    # By default, predictors are trained and evaluated at the 0.1 (P10), 0.5
    # (P50), and 0.9 (P90) quantiles. You can choose custom forecast types
    # to train and evaluate your predictor by setting the `ForecastTypes`.
    #
    # **AutoML**
    #
    # If you want Amazon Forecast to evaluate each algorithm and choose the
    # one that minimizes the `objective function`, set `PerformAutoML` to
    # `true`. The `objective function` is defined as the mean of the
    # weighted losses over the forecast types. By default, these are the
    # p10, p50, and p90 quantile losses. For more information, see
    # EvaluationResult.
    #
    # When AutoML is enabled, the following properties are disallowed:
    #
    # - `AlgorithmArn`
    # - `HPOConfig`
    # - `PerformHPO`
    # - `TrainingParameters`
    #
    # To get a list of all of your predictors, use the ListPredictors
    # operation.
    #
    # **Note:**
    #
    # Before you can use the predictor to create a forecast, the `Status` of
    # the predictor must be `ACTIVE`, signifying that training has
    # completed. To get the status, use the DescribePredictor operation.
    json_operation create_predictor, "CreatePredictor", ::AWS::Forecast::CreatePredictorRequest, ::AWS::Forecast::CreatePredictorResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Exports backtest forecasts and accuracy metrics generated by the
    # CreateAutoPredictor or CreatePredictor operations. Two folders
    # containing CSV or Parquet files are exported to your specified S3
    # bucket.
    #
    # The export file names will match the following conventions:
    #
    # `__.csv`
    #
    # The component is in Java SimpleDate format (yyyy-MM-ddTHH-mm-ssZ).
    #
    # You must specify a DataDestination object that includes an Amazon S3
    # bucket and an Identity and Access Management (IAM) role that Amazon
    # Forecast can assume to access the Amazon S3 bucket. For more
    # information, see aws-forecast-iam-roles.
    #
    # **Note:**
    #
    # The `Status` of the export job must be `ACTIVE` before you can access
    # the export in your Amazon S3 bucket. To get the status, use the
    # DescribePredictorBacktestExportJob operation.
    json_operation create_predictor_backtest_export_job, "CreatePredictorBacktestExportJob", ::AWS::Forecast::CreatePredictorBacktestExportJobRequest, ::AWS::Forecast::CreatePredictorBacktestExportJobResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # What-if analysis is a scenario modeling technique where you make a
    # hypothetical change to a time series and compare the forecasts
    # generated by these changes against the baseline, unchanged time
    # series. It is important to remember that the purpose of a what-if
    # analysis is to understand how a forecast can change given different
    # modifications to the baseline time series.
    #
    # For example, imagine you are a clothing retailer who is considering an
    # end of season sale to clear space for new styles. After creating a
    # baseline forecast, you can use a what-if analysis to investigate how
    # different sales tactics might affect your goals.
    #
    # You could create a scenario where everything is given a 25% markdown,
    # and another where everything is given a fixed dollar markdown. You
    # could create a scenario where the sale lasts for one week and another
    # where the sale lasts for one month. With a what-if analysis, you can
    # compare many different scenarios against each other.
    #
    # Note that a what-if analysis is meant to display what the forecasting
    # model has learned and how it will behave in the scenarios that you are
    # evaluating. Do not blindly use the results of the what-if analysis to
    # make business decisions. For instance, forecasts might not be accurate
    # for novel scenarios where there is no reference available to determine
    # whether a forecast is good.
    #
    # The TimeSeriesSelector object defines the items that you want in the
    # what-if analysis.
    json_operation create_what_if_analysis, "CreateWhatIfAnalysis", ::AWS::Forecast::CreateWhatIfAnalysisRequest, ::AWS::Forecast::CreateWhatIfAnalysisResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # A what-if forecast is a forecast that is created from a modified
    # version of the baseline forecast. Each what-if forecast incorporates
    # either a replacement dataset or a set of transformations to the
    # original dataset.
    json_operation create_what_if_forecast, "CreateWhatIfForecast", ::AWS::Forecast::CreateWhatIfForecastRequest, ::AWS::Forecast::CreateWhatIfForecastResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Exports a forecast created by the CreateWhatIfForecast operation to
    # your Amazon Simple Storage Service (Amazon S3) bucket. The forecast
    # file name will match the following conventions:
    #
    # `≈__`
    #
    # The component is in Java SimpleDateFormat (yyyy-MM-ddTHH-mm-ssZ).
    #
    # You must specify a DataDestination object that includes an Identity
    # and Access Management (IAM) role that Amazon Forecast can assume to
    # access the Amazon S3 bucket. For more information, see
    # aws-forecast-iam-roles.
    #
    # For more information, see howitworks-forecast.
    #
    # To get a list of all your what-if forecast export jobs, use the
    # ListWhatIfForecastExports operation.
    #
    # **Note:**
    #
    # The `Status` of the forecast export job must be `ACTIVE` before you
    # can access the forecast in your Amazon S3 bucket. To get the status,
    # use the DescribeWhatIfForecastExport operation.
    json_operation create_what_if_forecast_export, "CreateWhatIfForecastExport", ::AWS::Forecast::CreateWhatIfForecastExportRequest, ::AWS::Forecast::CreateWhatIfForecastExportResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceAlreadyExistsException, ResourceInUseException, ResourceNotFoundException]

    # Deletes an Amazon Forecast dataset that was created using the
    # [CreateDataset](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDataset.html)
    # operation. You can only delete datasets that have a status of `ACTIVE`
    # or `CREATE_FAILED`. To get the status use the
    # [DescribeDataset](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDataset.html)
    # operation.
    #
    # **Note:**
    #
    # Forecast does not automatically update any dataset groups that contain
    # the deleted dataset. In order to update the dataset group, use the
    # [UpdateDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_UpdateDatasetGroup.html)
    # operation, omitting the deleted dataset's ARN.
    json_operation delete_dataset, "DeleteDataset", ::AWS::Forecast::DeleteDatasetRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a dataset group created using the
    # [CreateDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetGroup.html)
    # operation. You can only delete dataset groups that have a status of
    # `ACTIVE`, `CREATE_FAILED`, or `UPDATE_FAILED`. To get the status, use
    # the
    # [DescribeDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetGroup.html)
    # operation.
    #
    # This operation deletes only the dataset group, not the datasets in the
    # group.
    json_operation delete_dataset_group, "DeleteDatasetGroup", ::AWS::Forecast::DeleteDatasetGroupRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a dataset import job created using the
    # [CreateDatasetImportJob](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetImportJob.html)
    # operation. You can delete only dataset import jobs that have a status
    # of `ACTIVE` or `CREATE_FAILED`. To get the status, use the
    # [DescribeDatasetImportJob](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetImportJob.html)
    # operation.
    json_operation delete_dataset_import_job, "DeleteDatasetImportJob", ::AWS::Forecast::DeleteDatasetImportJobRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes an Explainability resource.
    #
    # You can delete only predictor that have a status of `ACTIVE` or
    # `CREATE_FAILED`. To get the status, use the DescribeExplainability
    # operation.
    json_operation delete_explainability, "DeleteExplainability", ::AWS::Forecast::DeleteExplainabilityRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes an Explainability export.
    json_operation delete_explainability_export, "DeleteExplainabilityExport", ::AWS::Forecast::DeleteExplainabilityExportRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a forecast created using the CreateForecast operation. You can
    # delete only forecasts that have a status of `ACTIVE` or
    # `CREATE_FAILED`. To get the status, use the DescribeForecast
    # operation.
    #
    # You can't delete a forecast while it is being exported. After a
    # forecast is deleted, you can no longer query the forecast.
    json_operation delete_forecast, "DeleteForecast", ::AWS::Forecast::DeleteForecastRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a forecast export job created using the
    # CreateForecastExportJob operation. You can delete only export jobs
    # that have a status of `ACTIVE` or `CREATE_FAILED`. To get the status,
    # use the DescribeForecastExportJob operation.
    json_operation delete_forecast_export_job, "DeleteForecastExportJob", ::AWS::Forecast::DeleteForecastExportJobRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a monitor resource. You can only delete a monitor resource
    # with a status of `ACTIVE`, `ACTIVE_STOPPED`, `CREATE_FAILED`, or
    # `CREATE_STOPPED`.
    json_operation delete_monitor, "DeleteMonitor", ::AWS::Forecast::DeleteMonitorRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a predictor created using the DescribePredictor or
    # CreatePredictor operations. You can delete only predictor that have a
    # status of `ACTIVE` or `CREATE_FAILED`. To get the status, use the
    # DescribePredictor operation.
    json_operation delete_predictor, "DeletePredictor", ::AWS::Forecast::DeletePredictorRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a predictor backtest export job.
    json_operation delete_predictor_backtest_export_job, "DeletePredictorBacktestExportJob", ::AWS::Forecast::DeletePredictorBacktestExportJobRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes an entire resource tree. This operation will delete the parent
    # resource and its child resources.
    #
    # Child resources are resources that were created from another resource.
    # For example, when a forecast is generated from a predictor, the
    # forecast is the child resource and the predictor is the parent
    # resource.
    #
    # Amazon Forecast resources possess the following parent-child resource
    # hierarchies:
    #
    # - **Dataset**: dataset import jobs
    # - **Dataset Group**: predictors, predictor backtest export jobs,
    #   forecasts, forecast export jobs
    # - **Predictor**: predictor backtest export jobs, forecasts, forecast
    #   export jobs
    # - **Forecast**: forecast export jobs
    #
    # **Note:**
    #
    # `DeleteResourceTree` will only delete Amazon Forecast resources, and
    # will not delete datasets or exported files stored in Amazon S3.
    json_operation delete_resource_tree, "DeleteResourceTree", ::AWS::Forecast::DeleteResourceTreeRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a what-if analysis created using the CreateWhatIfAnalysis
    # operation. You can delete only what-if analyses that have a status of
    # `ACTIVE` or `CREATE_FAILED`. To get the status, use the
    # DescribeWhatIfAnalysis operation.
    #
    # You can't delete a what-if analysis while any of its forecasts are
    # being exported.
    json_operation delete_what_if_analysis, "DeleteWhatIfAnalysis", ::AWS::Forecast::DeleteWhatIfAnalysisRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a what-if forecast created using the CreateWhatIfForecast
    # operation. You can delete only what-if forecasts that have a status of
    # `ACTIVE` or `CREATE_FAILED`. To get the status, use the
    # DescribeWhatIfForecast operation.
    #
    # You can't delete a what-if forecast while it is being exported. After
    # a what-if forecast is deleted, you can no longer query the what-if
    # analysis.
    json_operation delete_what_if_forecast, "DeleteWhatIfForecast", ::AWS::Forecast::DeleteWhatIfForecastRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a what-if forecast export created using the
    # CreateWhatIfForecastExport operation. You can delete only what-if
    # forecast exports that have a status of `ACTIVE` or `CREATE_FAILED`. To
    # get the status, use the DescribeWhatIfForecastExport operation.
    json_operation delete_what_if_forecast_export, "DeleteWhatIfForecastExport", ::AWS::Forecast::DeleteWhatIfForecastExportRequest, nil, return_type: Nil,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Describes a predictor created using the CreateAutoPredictor operation.
    json_operation describe_auto_predictor, "DescribeAutoPredictor", ::AWS::Forecast::DescribeAutoPredictorRequest, ::AWS::Forecast::DescribeAutoPredictorResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes an Amazon Forecast dataset created using the
    # [CreateDataset](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDataset.html)
    # operation.
    #
    # In addition to listing the parameters specified in the `CreateDataset`
    # request, this operation includes the following dataset properties:
    #
    # - `CreationTime`
    # - `LastModificationTime`
    # - `Status`
    json_operation describe_dataset, "DescribeDataset", ::AWS::Forecast::DescribeDatasetRequest, ::AWS::Forecast::DescribeDatasetResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a dataset group created using the
    # [CreateDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetGroup.html)
    # operation.
    #
    # In addition to listing the parameters provided in the
    # `CreateDatasetGroup` request, this operation includes the following
    # properties:
    #
    # - `DatasetArns` - The datasets belonging to the group.
    # - `CreationTime`
    # - `LastModificationTime`
    # - `Status`
    json_operation describe_dataset_group, "DescribeDatasetGroup", ::AWS::Forecast::DescribeDatasetGroupRequest, ::AWS::Forecast::DescribeDatasetGroupResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a dataset import job created using the
    # [CreateDatasetImportJob](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetImportJob.html)
    # operation.
    #
    # In addition to listing the parameters provided in the
    # `CreateDatasetImportJob` request, this operation includes the
    # following properties:
    #
    # - `CreationTime`
    # - `LastModificationTime`
    # - `DataSize`
    # - `FieldStatistics`
    # - `Status`
    # - `Message` - If an error occurred, information about the error.
    json_operation describe_dataset_import_job, "DescribeDatasetImportJob", ::AWS::Forecast::DescribeDatasetImportJobRequest, ::AWS::Forecast::DescribeDatasetImportJobResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes an Explainability resource created using the
    # CreateExplainability operation.
    json_operation describe_explainability, "DescribeExplainability", ::AWS::Forecast::DescribeExplainabilityRequest, ::AWS::Forecast::DescribeExplainabilityResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes an Explainability export created using the
    # CreateExplainabilityExport operation.
    json_operation describe_explainability_export, "DescribeExplainabilityExport", ::AWS::Forecast::DescribeExplainabilityExportRequest, ::AWS::Forecast::DescribeExplainabilityExportResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a forecast created using the CreateForecast operation.
    #
    # In addition to listing the properties provided in the `CreateForecast`
    # request, this operation lists the following properties:
    #
    # - `DatasetGroupArn` - The dataset group that provided the training
    #   data.
    # - `CreationTime`
    # - `LastModificationTime`
    # - `Status`
    # - `Message` - If an error occurred, information about the error.
    json_operation describe_forecast, "DescribeForecast", ::AWS::Forecast::DescribeForecastRequest, ::AWS::Forecast::DescribeForecastResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a forecast export job created using the
    # CreateForecastExportJob operation.
    #
    # In addition to listing the properties provided by the user in the
    # `CreateForecastExportJob` request, this operation lists the following
    # properties:
    #
    # - `CreationTime`
    # - `LastModificationTime`
    # - `Status`
    # - `Message` - If an error occurred, information about the error.
    json_operation describe_forecast_export_job, "DescribeForecastExportJob", ::AWS::Forecast::DescribeForecastExportJobRequest, ::AWS::Forecast::DescribeForecastExportJobResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a monitor resource. In addition to listing the properties
    # provided in the CreateMonitor request, this operation lists the
    # following properties:
    #
    # - `Baseline`
    # - `CreationTime`
    # - `LastEvaluationTime`
    # - `LastEvaluationState`
    # - `LastModificationTime`
    # - `Message`
    # - `Status`
    json_operation describe_monitor, "DescribeMonitor", ::AWS::Forecast::DescribeMonitorRequest, ::AWS::Forecast::DescribeMonitorResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # **Note:**
    #
    # This operation is only valid for legacy predictors created with
    # CreatePredictor. If you are not using a legacy predictor, use
    # DescribeAutoPredictor.
    #
    # Describes a predictor created using the CreatePredictor operation.
    #
    # In addition to listing the properties provided in the
    # `CreatePredictor` request, this operation lists the following
    # properties:
    #
    # - `DatasetImportJobArns` - The dataset import jobs used to import
    #   training data.
    # - `AutoMLAlgorithmArns` - If AutoML is performed, the algorithms that
    #   were evaluated.
    # - `CreationTime`
    # - `LastModificationTime`
    # - `Status`
    # - `Message` - If an error occurred, information about the error.
    json_operation describe_predictor, "DescribePredictor", ::AWS::Forecast::DescribePredictorRequest, ::AWS::Forecast::DescribePredictorResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes a predictor backtest export job created using the
    # CreatePredictorBacktestExportJob operation.
    #
    # In addition to listing the properties provided by the user in the
    # `CreatePredictorBacktestExportJob` request, this operation lists the
    # following properties:
    #
    # - `CreationTime`
    # - `LastModificationTime`
    # - `Status`
    # - `Message` (if an error occurred)
    json_operation describe_predictor_backtest_export_job, "DescribePredictorBacktestExportJob", ::AWS::Forecast::DescribePredictorBacktestExportJobRequest, ::AWS::Forecast::DescribePredictorBacktestExportJobResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the what-if analysis created using the CreateWhatIfAnalysis
    # operation.
    #
    # In addition to listing the properties provided in the
    # `CreateWhatIfAnalysis` request, this operation lists the following
    # properties:
    #
    # - `CreationTime`
    # - `LastModificationTime`
    # - `Message` - If an error occurred, information about the error.
    # - `Status`
    json_operation describe_what_if_analysis, "DescribeWhatIfAnalysis", ::AWS::Forecast::DescribeWhatIfAnalysisRequest, ::AWS::Forecast::DescribeWhatIfAnalysisResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the what-if forecast created using the CreateWhatIfForecast
    # operation.
    #
    # In addition to listing the properties provided in the
    # `CreateWhatIfForecast` request, this operation lists the following
    # properties:
    #
    # - `CreationTime`
    # - `LastModificationTime`
    # - `Message` - If an error occurred, information about the error.
    # - `Status`
    json_operation describe_what_if_forecast, "DescribeWhatIfForecast", ::AWS::Forecast::DescribeWhatIfForecastRequest, ::AWS::Forecast::DescribeWhatIfForecastResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Describes the what-if forecast export created using the
    # CreateWhatIfForecastExport operation.
    #
    # In addition to listing the properties provided in the
    # `CreateWhatIfForecastExport` request, this operation lists the
    # following properties:
    #
    # - `CreationTime`
    # - `LastModificationTime`
    # - `Message` - If an error occurred, information about the error.
    # - `Status`
    json_operation describe_what_if_forecast_export, "DescribeWhatIfForecastExport", ::AWS::Forecast::DescribeWhatIfForecastExportRequest, ::AWS::Forecast::DescribeWhatIfForecastExportResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Provides metrics on the accuracy of the models that were trained by
    # the CreatePredictor operation. Use metrics to see how well the model
    # performed and to decide whether to use the predictor to generate a
    # forecast. For more information, see [Predictor
    # Metrics](https://docs.aws.amazon.com/forecast/latest/dg/metrics.html).
    #
    # This operation generates metrics for each backtest window that was
    # evaluated. The number of backtest windows (`NumberOfBacktestWindows`)
    # is specified using the EvaluationParameters object, which is
    # optionally included in the `CreatePredictor` request. If
    # `NumberOfBacktestWindows` isn't specified, the number defaults to one.
    #
    # The parameters of the `filling` method determine which items
    # contribute to the metrics. If you want all items to contribute,
    # specify `zero`. If you want only those items that have complete data
    # in the range being evaluated to contribute, specify `nan`. For more
    # information, see FeaturizationMethod.
    #
    # **Note:**
    #
    # Before you can get accuracy metrics, the `Status` of the predictor
    # must be `ACTIVE`, signifying that training has completed. To get the
    # status, use the DescribePredictor operation.
    json_operation get_accuracy_metrics, "GetAccuracyMetrics", ::AWS::Forecast::GetAccuracyMetricsRequest, ::AWS::Forecast::GetAccuracyMetricsResponse,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    # Returns a list of dataset groups created using the
    # [CreateDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetGroup.html)
    # operation. For each dataset group, this operation returns a summary of
    # its properties, including its Amazon Resource Name (ARN). You can
    # retrieve the complete set of properties by using the dataset group ARN
    # with the
    # [DescribeDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetGroup.html)
    # operation.
    json_operation list_dataset_groups, "ListDatasetGroups", ::AWS::Forecast::ListDatasetGroupsRequest, ::AWS::Forecast::ListDatasetGroupsResponse,
      errors: [InvalidNextTokenException]

    # Returns a list of dataset import jobs created using the
    # [CreateDatasetImportJob](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDatasetImportJob.html)
    # operation. For each import job, this operation returns a summary of
    # its properties, including its Amazon Resource Name (ARN). You can
    # retrieve the complete set of properties by using the ARN with the
    # [DescribeDatasetImportJob](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetImportJob.html)
    # operation. You can filter the list by providing an array of
    # [Filter](https://docs.aws.amazon.com/forecast/latest/dg/API_Filter.html)
    # objects.
    json_operation list_dataset_import_jobs, "ListDatasetImportJobs", ::AWS::Forecast::ListDatasetImportJobsRequest, ::AWS::Forecast::ListDatasetImportJobsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of datasets created using the
    # [CreateDataset](https://docs.aws.amazon.com/forecast/latest/dg/API_CreateDataset.html)
    # operation. For each dataset, a summary of its properties, including
    # its Amazon Resource Name (ARN), is returned. To retrieve the complete
    # set of properties, use the ARN with the
    # [DescribeDataset](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDataset.html)
    # operation.
    json_operation list_datasets, "ListDatasets", ::AWS::Forecast::ListDatasetsRequest, ::AWS::Forecast::ListDatasetsResponse,
      errors: [InvalidNextTokenException]

    # Returns a list of Explainability resources created using the
    # CreateExplainability operation. This operation returns a summary for
    # each Explainability. You can filter the list using an array of Filter
    # objects.
    #
    # To retrieve the complete set of properties for a particular
    # Explainability resource, use the ARN with the DescribeExplainability
    # operation.
    json_operation list_explainabilities, "ListExplainabilities", ::AWS::Forecast::ListExplainabilitiesRequest, ::AWS::Forecast::ListExplainabilitiesResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of Explainability exports created using the
    # CreateExplainabilityExport operation. This operation returns a summary
    # for each Explainability export. You can filter the list using an array
    # of Filter objects.
    #
    # To retrieve the complete set of properties for a particular
    # Explainability export, use the ARN with the DescribeExplainability
    # operation.
    json_operation list_explainability_exports, "ListExplainabilityExports", ::AWS::Forecast::ListExplainabilityExportsRequest, ::AWS::Forecast::ListExplainabilityExportsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of forecast export jobs created using the
    # CreateForecastExportJob operation. For each forecast export job, this
    # operation returns a summary of its properties, including its Amazon
    # Resource Name (ARN). To retrieve the complete set of properties, use
    # the ARN with the DescribeForecastExportJob operation. You can filter
    # the list using an array of Filter objects.
    json_operation list_forecast_export_jobs, "ListForecastExportJobs", ::AWS::Forecast::ListForecastExportJobsRequest, ::AWS::Forecast::ListForecastExportJobsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of forecasts created using the CreateForecast
    # operation. For each forecast, this operation returns a summary of its
    # properties, including its Amazon Resource Name (ARN). To retrieve the
    # complete set of properties, specify the ARN with the DescribeForecast
    # operation. You can filter the list using an array of Filter objects.
    json_operation list_forecasts, "ListForecasts", ::AWS::Forecast::ListForecastsRequest, ::AWS::Forecast::ListForecastsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of the monitoring evaluation results and predictor
    # events collected by the monitor resource during different windows of
    # time.
    #
    # For information about monitoring see predictor-monitoring. For more
    # information about retrieving monitoring results see [Viewing
    # Monitoring
    # Results](https://docs.aws.amazon.com/forecast/latest/dg/predictor-monitoring-results.html).
    json_operation list_monitor_evaluations, "ListMonitorEvaluations", ::AWS::Forecast::ListMonitorEvaluationsRequest, ::AWS::Forecast::ListMonitorEvaluationsResponse,
      errors: [InvalidInputException, InvalidNextTokenException, ResourceNotFoundException]

    # Returns a list of monitors created with the CreateMonitor operation
    # and CreateAutoPredictor operation. For each monitor resource, this
    # operation returns of a summary of its properties, including its Amazon
    # Resource Name (ARN). You can retrieve a complete set of properties of
    # a monitor resource by specify the monitor's ARN in the DescribeMonitor
    # operation.
    json_operation list_monitors, "ListMonitors", ::AWS::Forecast::ListMonitorsRequest, ::AWS::Forecast::ListMonitorsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of predictor backtest export jobs created using the
    # CreatePredictorBacktestExportJob operation. This operation returns a
    # summary for each backtest export job. You can filter the list using an
    # array of Filter objects.
    #
    # To retrieve the complete set of properties for a particular backtest
    # export job, use the ARN with the DescribePredictorBacktestExportJob
    # operation.
    json_operation list_predictor_backtest_export_jobs, "ListPredictorBacktestExportJobs", ::AWS::Forecast::ListPredictorBacktestExportJobsRequest, ::AWS::Forecast::ListPredictorBacktestExportJobsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of predictors created using the CreateAutoPredictor or
    # CreatePredictor operations. For each predictor, this operation returns
    # a summary of its properties, including its Amazon Resource Name (ARN).
    #
    # You can retrieve the complete set of properties by using the ARN with
    # the DescribeAutoPredictor and DescribePredictor operations. You can
    # filter the list using an array of Filter objects.
    json_operation list_predictors, "ListPredictors", ::AWS::Forecast::ListPredictorsRequest, ::AWS::Forecast::ListPredictorsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Lists the tags for an Amazon Forecast resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Forecast::ListTagsForResourceRequest, ::AWS::Forecast::ListTagsForResourceResponse,
      errors: [InvalidInputException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Returns a list of what-if analyses created using the
    # CreateWhatIfAnalysis operation. For each what-if analysis, this
    # operation returns a summary of its properties, including its Amazon
    # Resource Name (ARN). You can retrieve the complete set of properties
    # by using the what-if analysis ARN with the DescribeWhatIfAnalysis
    # operation.
    json_operation list_what_if_analyses, "ListWhatIfAnalyses", ::AWS::Forecast::ListWhatIfAnalysesRequest, ::AWS::Forecast::ListWhatIfAnalysesResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of what-if forecast exports created using the
    # CreateWhatIfForecastExport operation. For each what-if forecast
    # export, this operation returns a summary of its properties, including
    # its Amazon Resource Name (ARN). You can retrieve the complete set of
    # properties by using the what-if forecast export ARN with the
    # DescribeWhatIfForecastExport operation.
    json_operation list_what_if_forecast_exports, "ListWhatIfForecastExports", ::AWS::Forecast::ListWhatIfForecastExportsRequest, ::AWS::Forecast::ListWhatIfForecastExportsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Returns a list of what-if forecasts created using the
    # CreateWhatIfForecast operation. For each what-if forecast, this
    # operation returns a summary of its properties, including its Amazon
    # Resource Name (ARN). You can retrieve the complete set of properties
    # by using the what-if forecast ARN with the DescribeWhatIfForecast
    # operation.
    json_operation list_what_if_forecasts, "ListWhatIfForecasts", ::AWS::Forecast::ListWhatIfForecastsRequest, ::AWS::Forecast::ListWhatIfForecastsResponse,
      errors: [InvalidInputException, InvalidNextTokenException]

    # Resumes a stopped monitor resource.
    json_operation resume_resource, "ResumeResource", ::AWS::Forecast::ResumeResourceRequest, nil, return_type: Nil,
      errors: [InvalidInputException, LimitExceededException, ResourceInUseException, ResourceNotFoundException]

    # Stops a resource.
    #
    # The resource undergoes the following states: `CREATE_STOPPING` and
    # `CREATE_STOPPED`. You cannot resume a resource once it has been
    # stopped.
    #
    # This operation can be applied to the following resources (and their
    # corresponding child resources):
    #
    # - Dataset Import Job
    # - Predictor Job
    # - Forecast Job
    # - Forecast Export Job
    # - Predictor Backtest Export Job
    # - Explainability Job
    # - Explainability Export Job
    json_operation stop_resource, "StopResource", ::AWS::Forecast::StopResourceRequest, nil, return_type: Nil,
      errors: [InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Associates the specified tags to a resource with the specified
    # `resourceArn`. If existing tags on a resource are not specified in the
    # request parameters, they are not changed. When a resource is deleted,
    # the tags associated with that resource are also deleted.
    json_operation tag_resource, "TagResource", ::AWS::Forecast::TagResourceRequest, ::AWS::Forecast::TagResourceResponse,
      errors: [InvalidInputException, LimitExceededException, ResourceNotFoundException]

    # Deletes the specified tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::Forecast::UntagResourceRequest, ::AWS::Forecast::UntagResourceResponse,
      errors: [InvalidInputException, ResourceNotFoundException]

    # Replaces the datasets in a dataset group with the specified datasets.
    #
    # **Note:**
    #
    # The `Status` of the dataset group must be `ACTIVE` before you can use
    # the dataset group to create a predictor. Use the
    # [DescribeDatasetGroup](https://docs.aws.amazon.com/forecast/latest/dg/API_DescribeDatasetGroup.html)
    # operation to get the status.
    json_operation update_dataset_group, "UpdateDatasetGroup", ::AWS::Forecast::UpdateDatasetGroupRequest, ::AWS::Forecast::UpdateDatasetGroupResponse,
      errors: [InvalidInputException, ResourceInUseException, ResourceNotFoundException]

    def list_dataset_groups_pages(input : ListDatasetGroupsRequest) : ::Iterator(ListDatasetGroupsResponse)
      Paginators::ListDatasetGroups.new(self, input)
    end

    define_kwargs_overload(:list_dataset_groups_pages, ListDatasetGroupsRequest, ::Iterator(ListDatasetGroupsResponse))

    def list_dataset_groups_each_item(input : ListDatasetGroupsRequest) : ::Iterator(DatasetGroupSummary)
      list_dataset_groups_pages(input).flat_map do |page|
        page.dataset_groups || ::Array(DatasetGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_groups_each_item, ListDatasetGroupsRequest, ::Iterator(DatasetGroupSummary))

    def list_dataset_import_jobs_pages(input : ListDatasetImportJobsRequest) : ::Iterator(ListDatasetImportJobsResponse)
      Paginators::ListDatasetImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_dataset_import_jobs_pages, ListDatasetImportJobsRequest, ::Iterator(ListDatasetImportJobsResponse))

    def list_dataset_import_jobs_each_item(input : ListDatasetImportJobsRequest) : ::Iterator(DatasetImportJobSummary)
      list_dataset_import_jobs_pages(input).flat_map do |page|
        page.dataset_import_jobs || ::Array(DatasetImportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_import_jobs_each_item, ListDatasetImportJobsRequest, ::Iterator(DatasetImportJobSummary))

    def list_datasets_pages(input : ListDatasetsRequest) : ::Iterator(ListDatasetsResponse)
      Paginators::ListDatasets.new(self, input)
    end

    define_kwargs_overload(:list_datasets_pages, ListDatasetsRequest, ::Iterator(ListDatasetsResponse))

    def list_datasets_each_item(input : ListDatasetsRequest) : ::Iterator(DatasetSummary)
      list_datasets_pages(input).flat_map do |page|
        page.datasets || ::Array(DatasetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_datasets_each_item, ListDatasetsRequest, ::Iterator(DatasetSummary))

    def list_explainabilities_pages(input : ListExplainabilitiesRequest) : ::Iterator(ListExplainabilitiesResponse)
      Paginators::ListExplainabilities.new(self, input)
    end

    define_kwargs_overload(:list_explainabilities_pages, ListExplainabilitiesRequest, ::Iterator(ListExplainabilitiesResponse))

    def list_explainabilities_each_item(input : ListExplainabilitiesRequest) : ::Iterator(ExplainabilitySummary)
      list_explainabilities_pages(input).flat_map do |page|
        page.explainabilities || ::Array(ExplainabilitySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_explainabilities_each_item, ListExplainabilitiesRequest, ::Iterator(ExplainabilitySummary))

    def list_explainability_exports_pages(input : ListExplainabilityExportsRequest) : ::Iterator(ListExplainabilityExportsResponse)
      Paginators::ListExplainabilityExports.new(self, input)
    end

    define_kwargs_overload(:list_explainability_exports_pages, ListExplainabilityExportsRequest, ::Iterator(ListExplainabilityExportsResponse))

    def list_explainability_exports_each_item(input : ListExplainabilityExportsRequest) : ::Iterator(ExplainabilityExportSummary)
      list_explainability_exports_pages(input).flat_map do |page|
        page.explainability_exports || ::Array(ExplainabilityExportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_explainability_exports_each_item, ListExplainabilityExportsRequest, ::Iterator(ExplainabilityExportSummary))

    def list_forecast_export_jobs_pages(input : ListForecastExportJobsRequest) : ::Iterator(ListForecastExportJobsResponse)
      Paginators::ListForecastExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_forecast_export_jobs_pages, ListForecastExportJobsRequest, ::Iterator(ListForecastExportJobsResponse))

    def list_forecast_export_jobs_each_item(input : ListForecastExportJobsRequest) : ::Iterator(ForecastExportJobSummary)
      list_forecast_export_jobs_pages(input).flat_map do |page|
        page.forecast_export_jobs || ::Array(ForecastExportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_forecast_export_jobs_each_item, ListForecastExportJobsRequest, ::Iterator(ForecastExportJobSummary))

    def list_forecasts_pages(input : ListForecastsRequest) : ::Iterator(ListForecastsResponse)
      Paginators::ListForecasts.new(self, input)
    end

    define_kwargs_overload(:list_forecasts_pages, ListForecastsRequest, ::Iterator(ListForecastsResponse))

    def list_forecasts_each_item(input : ListForecastsRequest) : ::Iterator(ForecastSummary)
      list_forecasts_pages(input).flat_map do |page|
        page.forecasts || ::Array(ForecastSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_forecasts_each_item, ListForecastsRequest, ::Iterator(ForecastSummary))

    def list_monitor_evaluations_pages(input : ListMonitorEvaluationsRequest) : ::Iterator(ListMonitorEvaluationsResponse)
      Paginators::ListMonitorEvaluations.new(self, input)
    end

    define_kwargs_overload(:list_monitor_evaluations_pages, ListMonitorEvaluationsRequest, ::Iterator(ListMonitorEvaluationsResponse))

    def list_monitor_evaluations_each_item(input : ListMonitorEvaluationsRequest) : ::Iterator(PredictorMonitorEvaluation)
      list_monitor_evaluations_pages(input).flat_map do |page|
        page.predictor_monitor_evaluations || ::Array(PredictorMonitorEvaluation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_monitor_evaluations_each_item, ListMonitorEvaluationsRequest, ::Iterator(PredictorMonitorEvaluation))

    def list_monitors_pages(input : ListMonitorsRequest) : ::Iterator(ListMonitorsResponse)
      Paginators::ListMonitors.new(self, input)
    end

    define_kwargs_overload(:list_monitors_pages, ListMonitorsRequest, ::Iterator(ListMonitorsResponse))

    def list_monitors_each_item(input : ListMonitorsRequest) : ::Iterator(MonitorSummary)
      list_monitors_pages(input).flat_map do |page|
        page.monitors || ::Array(MonitorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_monitors_each_item, ListMonitorsRequest, ::Iterator(MonitorSummary))

    def list_predictor_backtest_export_jobs_pages(input : ListPredictorBacktestExportJobsRequest) : ::Iterator(ListPredictorBacktestExportJobsResponse)
      Paginators::ListPredictorBacktestExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_predictor_backtest_export_jobs_pages, ListPredictorBacktestExportJobsRequest, ::Iterator(ListPredictorBacktestExportJobsResponse))

    def list_predictor_backtest_export_jobs_each_item(input : ListPredictorBacktestExportJobsRequest) : ::Iterator(PredictorBacktestExportJobSummary)
      list_predictor_backtest_export_jobs_pages(input).flat_map do |page|
        page.predictor_backtest_export_jobs || ::Array(PredictorBacktestExportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_predictor_backtest_export_jobs_each_item, ListPredictorBacktestExportJobsRequest, ::Iterator(PredictorBacktestExportJobSummary))

    def list_predictors_pages(input : ListPredictorsRequest) : ::Iterator(ListPredictorsResponse)
      Paginators::ListPredictors.new(self, input)
    end

    define_kwargs_overload(:list_predictors_pages, ListPredictorsRequest, ::Iterator(ListPredictorsResponse))

    def list_predictors_each_item(input : ListPredictorsRequest) : ::Iterator(PredictorSummary)
      list_predictors_pages(input).flat_map do |page|
        page.predictors || ::Array(PredictorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_predictors_each_item, ListPredictorsRequest, ::Iterator(PredictorSummary))

    def list_what_if_analyses_pages(input : ListWhatIfAnalysesRequest) : ::Iterator(ListWhatIfAnalysesResponse)
      Paginators::ListWhatIfAnalyses.new(self, input)
    end

    define_kwargs_overload(:list_what_if_analyses_pages, ListWhatIfAnalysesRequest, ::Iterator(ListWhatIfAnalysesResponse))

    def list_what_if_analyses_each_item(input : ListWhatIfAnalysesRequest) : ::Iterator(WhatIfAnalysisSummary)
      list_what_if_analyses_pages(input).flat_map do |page|
        page.what_if_analyses || ::Array(WhatIfAnalysisSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_what_if_analyses_each_item, ListWhatIfAnalysesRequest, ::Iterator(WhatIfAnalysisSummary))

    def list_what_if_forecast_exports_pages(input : ListWhatIfForecastExportsRequest) : ::Iterator(ListWhatIfForecastExportsResponse)
      Paginators::ListWhatIfForecastExports.new(self, input)
    end

    define_kwargs_overload(:list_what_if_forecast_exports_pages, ListWhatIfForecastExportsRequest, ::Iterator(ListWhatIfForecastExportsResponse))

    def list_what_if_forecast_exports_each_item(input : ListWhatIfForecastExportsRequest) : ::Iterator(WhatIfForecastExportSummary)
      list_what_if_forecast_exports_pages(input).flat_map do |page|
        page.what_if_forecast_exports || ::Array(WhatIfForecastExportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_what_if_forecast_exports_each_item, ListWhatIfForecastExportsRequest, ::Iterator(WhatIfForecastExportSummary))

    def list_what_if_forecasts_pages(input : ListWhatIfForecastsRequest) : ::Iterator(ListWhatIfForecastsResponse)
      Paginators::ListWhatIfForecasts.new(self, input)
    end

    define_kwargs_overload(:list_what_if_forecasts_pages, ListWhatIfForecastsRequest, ::Iterator(ListWhatIfForecastsResponse))

    def list_what_if_forecasts_each_item(input : ListWhatIfForecastsRequest) : ::Iterator(WhatIfForecastSummary)
      list_what_if_forecasts_pages(input).flat_map do |page|
        page.what_if_forecasts || ::Array(WhatIfForecastSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_what_if_forecasts_each_item, ListWhatIfForecastsRequest, ::Iterator(WhatIfForecastSummary))
    OPERATIONS = {
      {name: :create_auto_predictor, input: CreateAutoPredictorRequest, output: CreateAutoPredictorResponse, kind: :request},
      {name: :create_dataset, input: CreateDatasetRequest, output: CreateDatasetResponse, kind: :request},
      {name: :create_dataset_group, input: CreateDatasetGroupRequest, output: CreateDatasetGroupResponse, kind: :request},
      {name: :create_dataset_import_job, input: CreateDatasetImportJobRequest, output: CreateDatasetImportJobResponse, kind: :request},
      {name: :create_explainability, input: CreateExplainabilityRequest, output: CreateExplainabilityResponse, kind: :request},
      {name: :create_explainability_export, input: CreateExplainabilityExportRequest, output: CreateExplainabilityExportResponse, kind: :request},
      {name: :create_forecast, input: CreateForecastRequest, output: CreateForecastResponse, kind: :request},
      {name: :create_forecast_export_job, input: CreateForecastExportJobRequest, output: CreateForecastExportJobResponse, kind: :request},
      {name: :create_monitor, input: CreateMonitorRequest, output: CreateMonitorResponse, kind: :request},
      {name: :create_predictor, input: CreatePredictorRequest, output: CreatePredictorResponse, kind: :request},
      {name: :create_predictor_backtest_export_job, input: CreatePredictorBacktestExportJobRequest, output: CreatePredictorBacktestExportJobResponse, kind: :request},
      {name: :create_what_if_analysis, input: CreateWhatIfAnalysisRequest, output: CreateWhatIfAnalysisResponse, kind: :request},
      {name: :create_what_if_forecast, input: CreateWhatIfForecastRequest, output: CreateWhatIfForecastResponse, kind: :request},
      {name: :create_what_if_forecast_export, input: CreateWhatIfForecastExportRequest, output: CreateWhatIfForecastExportResponse, kind: :request},
      {name: :delete_dataset, input: DeleteDatasetRequest, output: Nil, kind: :request},
      {name: :delete_dataset_group, input: DeleteDatasetGroupRequest, output: Nil, kind: :request},
      {name: :delete_dataset_import_job, input: DeleteDatasetImportJobRequest, output: Nil, kind: :request},
      {name: :delete_explainability, input: DeleteExplainabilityRequest, output: Nil, kind: :request},
      {name: :delete_explainability_export, input: DeleteExplainabilityExportRequest, output: Nil, kind: :request},
      {name: :delete_forecast, input: DeleteForecastRequest, output: Nil, kind: :request},
      {name: :delete_forecast_export_job, input: DeleteForecastExportJobRequest, output: Nil, kind: :request},
      {name: :delete_monitor, input: DeleteMonitorRequest, output: Nil, kind: :request},
      {name: :delete_predictor, input: DeletePredictorRequest, output: Nil, kind: :request},
      {name: :delete_predictor_backtest_export_job, input: DeletePredictorBacktestExportJobRequest, output: Nil, kind: :request},
      {name: :delete_resource_tree, input: DeleteResourceTreeRequest, output: Nil, kind: :request},
      {name: :delete_what_if_analysis, input: DeleteWhatIfAnalysisRequest, output: Nil, kind: :request},
      {name: :delete_what_if_forecast, input: DeleteWhatIfForecastRequest, output: Nil, kind: :request},
      {name: :delete_what_if_forecast_export, input: DeleteWhatIfForecastExportRequest, output: Nil, kind: :request},
      {name: :describe_auto_predictor, input: DescribeAutoPredictorRequest, output: DescribeAutoPredictorResponse, kind: :request},
      {name: :describe_dataset, input: DescribeDatasetRequest, output: DescribeDatasetResponse, kind: :request},
      {name: :describe_dataset_group, input: DescribeDatasetGroupRequest, output: DescribeDatasetGroupResponse, kind: :request},
      {name: :describe_dataset_import_job, input: DescribeDatasetImportJobRequest, output: DescribeDatasetImportJobResponse, kind: :request},
      {name: :describe_explainability, input: DescribeExplainabilityRequest, output: DescribeExplainabilityResponse, kind: :request},
      {name: :describe_explainability_export, input: DescribeExplainabilityExportRequest, output: DescribeExplainabilityExportResponse, kind: :request},
      {name: :describe_forecast, input: DescribeForecastRequest, output: DescribeForecastResponse, kind: :request},
      {name: :describe_forecast_export_job, input: DescribeForecastExportJobRequest, output: DescribeForecastExportJobResponse, kind: :request},
      {name: :describe_monitor, input: DescribeMonitorRequest, output: DescribeMonitorResponse, kind: :request},
      {name: :describe_predictor, input: DescribePredictorRequest, output: DescribePredictorResponse, kind: :request},
      {name: :describe_predictor_backtest_export_job, input: DescribePredictorBacktestExportJobRequest, output: DescribePredictorBacktestExportJobResponse, kind: :request},
      {name: :describe_what_if_analysis, input: DescribeWhatIfAnalysisRequest, output: DescribeWhatIfAnalysisResponse, kind: :request},
      {name: :describe_what_if_forecast, input: DescribeWhatIfForecastRequest, output: DescribeWhatIfForecastResponse, kind: :request},
      {name: :describe_what_if_forecast_export, input: DescribeWhatIfForecastExportRequest, output: DescribeWhatIfForecastExportResponse, kind: :request},
      {name: :get_accuracy_metrics, input: GetAccuracyMetricsRequest, output: GetAccuracyMetricsResponse, kind: :request},
      {name: :list_dataset_groups, input: ListDatasetGroupsRequest, output: ListDatasetGroupsResponse, kind: :request},
      {name: :list_dataset_import_jobs, input: ListDatasetImportJobsRequest, output: ListDatasetImportJobsResponse, kind: :request},
      {name: :list_datasets, input: ListDatasetsRequest, output: ListDatasetsResponse, kind: :request},
      {name: :list_explainabilities, input: ListExplainabilitiesRequest, output: ListExplainabilitiesResponse, kind: :request},
      {name: :list_explainability_exports, input: ListExplainabilityExportsRequest, output: ListExplainabilityExportsResponse, kind: :request},
      {name: :list_forecast_export_jobs, input: ListForecastExportJobsRequest, output: ListForecastExportJobsResponse, kind: :request},
      {name: :list_forecasts, input: ListForecastsRequest, output: ListForecastsResponse, kind: :request},
      {name: :list_monitor_evaluations, input: ListMonitorEvaluationsRequest, output: ListMonitorEvaluationsResponse, kind: :request},
      {name: :list_monitors, input: ListMonitorsRequest, output: ListMonitorsResponse, kind: :request},
      {name: :list_predictor_backtest_export_jobs, input: ListPredictorBacktestExportJobsRequest, output: ListPredictorBacktestExportJobsResponse, kind: :request},
      {name: :list_predictors, input: ListPredictorsRequest, output: ListPredictorsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_what_if_analyses, input: ListWhatIfAnalysesRequest, output: ListWhatIfAnalysesResponse, kind: :request},
      {name: :list_what_if_forecast_exports, input: ListWhatIfForecastExportsRequest, output: ListWhatIfForecastExportsResponse, kind: :request},
      {name: :list_what_if_forecasts, input: ListWhatIfForecastsRequest, output: ListWhatIfForecastsResponse, kind: :request},
      {name: :resume_resource, input: ResumeResourceRequest, output: Nil, kind: :request},
      {name: :stop_resource, input: StopResourceRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_dataset_group, input: UpdateDatasetGroupRequest, output: UpdateDatasetGroupResponse, kind: :request},
    }
  end
end
