require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoTSiteWise
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("iotsitewise", config, sdk_id: "IoTSiteWise")
    end

    # Associates a child asset with the given parent asset through a
    # hierarchy defined in the parent asset's model. For more information,
    # see [Associating
    # assets](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/add-associated-assets.html)
    # in the *IoT SiteWise User Guide*.
    rest_operation associate_assets, "AssociateAssets", ::AWS::IoTSiteWise::AssociateAssetsRequest, nil, "POST", "/assets/{assetId}/associate", return_type: Nil, path_shape: "AssociateAssetsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Associates a time series (data stream) with an asset property.
    rest_operation associate_time_series_to_asset_property, "AssociateTimeSeriesToAssetProperty", ::AWS::IoTSiteWise::AssociateTimeSeriesToAssetPropertyRequest, nil, "POST", "/timeseries/associate", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Associates a batch of data segments with a curated dataset. Data
    # segments are time-bounded slices of time series data selected from
    # source session datasets. Data segments that belong to the same time
    # series can't overlap in time, regardless of which dataset they belong
    # to.
    rest_operation batch_associate_data_segments_to_dataset, "BatchAssociateDataSegmentsToDataset", ::AWS::IoTSiteWise::BatchAssociateDataSegmentsToDatasetRequest, ::AWS::IoTSiteWise::BatchAssociateDataSegmentsToDatasetResponse, "POST", "/datasets/{datasetId}/data-segments/associate", path_shape: "BatchAssociateDataSegmentsToDatasetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # **Important:**
    #
    # The IoT SiteWise Monitor feature will no longer be open to new
    # customers starting November 7, 2025. If you would like to use the IoT
    # SiteWise Monitor feature, sign up prior to that date. Existing
    # customers can continue to use the service as normal. For more
    # information, see [IoT SiteWise Monitor availability
    # change](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html).
    #
    # Associates a group (batch) of assets with an IoT SiteWise Monitor
    # project.
    rest_operation batch_associate_project_assets, "BatchAssociateProjectAssets", ::AWS::IoTSiteWise::BatchAssociateProjectAssetsRequest, ::AWS::IoTSiteWise::BatchAssociateProjectAssetsResponse, "POST", "/projects/{projectId}/assets/associate", path_shape: "BatchAssociateProjectAssetsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Deletes a batch of data segments from a session dataset. Deleting a
    # data segment deletes the underlying time series data for the segment's
    # time range.
    rest_operation batch_delete_dataset_data_segments, "BatchDeleteDatasetDataSegments", ::AWS::IoTSiteWise::BatchDeleteDatasetDataSegmentsRequest, ::AWS::IoTSiteWise::BatchDeleteDatasetDataSegmentsResponse, "POST", "/datasets/{datasetId}/data-segments/batch-delete", path_shape: "BatchDeleteDatasetDataSegmentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Disassociates a batch of data segments from a curated dataset.
    # Disassociating a data segment doesn't delete the underlying data in
    # the source session dataset.
    rest_operation batch_disassociate_data_segments_from_dataset, "BatchDisassociateDataSegmentsFromDataset", ::AWS::IoTSiteWise::BatchDisassociateDataSegmentsFromDatasetRequest, ::AWS::IoTSiteWise::BatchDisassociateDataSegmentsFromDatasetResponse, "POST", "/datasets/{datasetId}/data-segments/disassociate", path_shape: "BatchDisassociateDataSegmentsFromDatasetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Disassociates a group (batch) of assets from an IoT SiteWise Monitor
    # project.
    rest_operation batch_disassociate_project_assets, "BatchDisassociateProjectAssets", ::AWS::IoTSiteWise::BatchDisassociateProjectAssetsRequest, ::AWS::IoTSiteWise::BatchDisassociateProjectAssetsResponse, "POST", "/projects/{projectId}/assets/disassociate", path_shape: "BatchDisassociateProjectAssetsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Gets aggregated values (for example, average, minimum, and maximum)
    # for one or more asset properties. For more information, see [Querying
    # aggregates](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#aggregates)
    # in the *IoT SiteWise User Guide*.
    rest_operation batch_get_asset_property_aggregates, "BatchGetAssetPropertyAggregates", ::AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesRequest, ::AWS::IoTSiteWise::BatchGetAssetPropertyAggregatesResponse, "POST", "/properties/batch/aggregates",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException],
      host_prefix: "data."

    # Gets the current value for one or more asset properties. For more
    # information, see [Querying current
    # values](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#current-values)
    # in the *IoT SiteWise User Guide*.
    rest_operation batch_get_asset_property_value, "BatchGetAssetPropertyValue", ::AWS::IoTSiteWise::BatchGetAssetPropertyValueRequest, ::AWS::IoTSiteWise::BatchGetAssetPropertyValueResponse, "POST", "/properties/batch/latest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException],
      host_prefix: "data."

    # Gets the historical values for one or more asset properties. For more
    # information, see [Querying historical
    # values](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#historical-values)
    # in the *IoT SiteWise User Guide*.
    rest_operation batch_get_asset_property_value_history, "BatchGetAssetPropertyValueHistory", ::AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryRequest, ::AWS::IoTSiteWise::BatchGetAssetPropertyValueHistoryResponse, "POST", "/properties/batch/history",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ServiceUnavailableException, ThrottlingException],
      host_prefix: "data."

    # Sends a list of asset property values to IoT SiteWise. Each value is a
    # timestamp-quality-value (TQV) data point. For more information, see
    # [Ingesting data using the
    # API](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/ingest-api.html)
    # in the *IoT SiteWise User Guide*.
    #
    # To identify an asset property, you must specify one of the following:
    #
    # - The `assetId` and `propertyId` of an asset property.
    # - A `propertyAlias`, which is a data stream alias (for example,
    #   `/company/windfarm/3/turbine/7/temperature`). To define an asset
    #   property's alias, see
    #   [UpdateAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html).
    #
    # **Important:**
    #
    # With respect to Unix epoch time, IoT SiteWise accepts only TQVs that
    # have a timestamp of no more than 7 days in the past and no more than
    # 10 minutes in the future. IoT SiteWise rejects timestamps outside of
    # the inclusive range of [-7 days, +10 minutes] and returns a
    # `TimestampOutOfRangeException` error.
    #
    # For each asset property, IoT SiteWise overwrites TQVs with duplicate
    # timestamps unless the newer TQV has a different quality. For example,
    # if you store a TQV `{T1, GOOD, V1}`, then storing `{T1, GOOD, V2}`
    # replaces the existing TQV.
    #
    # IoT SiteWise authorizes access to each `BatchPutAssetPropertyValue`
    # entry individually. For more information, see
    # [BatchPutAssetPropertyValue
    # authorization](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/security_iam_service-with-iam.html#security_iam_service-with-iam-id-based-policies-batchputassetpropertyvalue-action)
    # in the *IoT SiteWise User Guide*.
    rest_operation batch_put_asset_property_value, "BatchPutAssetPropertyValue", ::AWS::IoTSiteWise::BatchPutAssetPropertyValueRequest, ::AWS::IoTSiteWise::BatchPutAssetPropertyValueResponse, "POST", "/properties",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      host_prefix: "data."

    # Cancels a running or pending enrichment job. This is an idempotent
    # operation—calling it multiple times with the same jobId is safe and
    # returns the current status.
    #
    # Behavior
    #
    # - Jobs in PENDING or RUNNING status transition to CANCELLED
    # - Jobs in RUNNING state may not be cancellable once they have
    #   progressed to certain processing stages
    # - Jobs already in terminal states (COMPLETED, FAILED, TIMED_OUT)
    #   cannot be cancelled; the operation returns a
    #   ConflictingOperationException
    # - Cancelling an already-CANCELLED job is a no-op and returns the
    #   current status (idempotent behavior)
    # - The API responds immediately after recording the cancellation
    # - Cleanup of job resources happens asynchronously in the background
    #
    # When to Cancel
    #
    # Cancel a job when:
    #
    # - The job is taking longer than expected
    # - The job was created with incorrect parameters
    # - You no longer need the results
    #
    # Idempotency
    #
    # You can safely retry cancellation requests. Calling
    # CancelEnrichmentJob multiple times for the same job returns the
    # current status without error as long as the job is not in a terminal
    # state other than CANCELLED.
    rest_operation cancel_enrichment_job, "CancelEnrichmentJob", ::AWS::IoTSiteWise::CancelEnrichmentJobRequest, ::AWS::IoTSiteWise::CancelEnrichmentJobResponse, "POST", "/workspaces/{workspaceName}/enrichment-jobs/{jobId}/cancel", path_shape: "CancelEnrichmentJobRequest",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Cancels a pipeline execution in the specified workspace. If the
    # execution is not in a terminal state (such as NOT_STARTED or RUNNING),
    # it transitions to CANCELLING and asynchronously to CANCELLED. This
    # operation is idempotent: calling it on an execution that is already
    # CANCELLING or CANCELLED returns success with the current state.
    # Calling it on a terminal execution (SUCCEEDED or FAILED) returns a
    # conflict error. You can optionally provide a reason; it is returned in
    # the stateDetails field when you describe the execution.
    rest_operation cancel_pipeline_execution, "CancelPipelineExecution", ::AWS::IoTSiteWise::CancelPipelineExecutionRequest, ::AWS::IoTSiteWise::CancelPipelineExecutionResponse, "POST", "/workspaces/{workspaceName}/pipelines/{pipelineName}/executions/{pipelineExecutionId}/cancel", path_shape: "CancelPipelineExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Cancels a running query.
    rest_operation cancel_query, "CancelQuery", ::AWS::IoTSiteWise::CancelQueryRequest, ::AWS::IoTSiteWise::CancelQueryResponse, "POST", "/workspaces/{workspaceName}/queries/{queryId}/cancel", path_shape: "CancelQueryRequest",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # **Important:**
    #
    # The IoT SiteWise Monitor feature will no longer be open to new
    # customers starting November 7, 2025. If you would like to use the IoT
    # SiteWise Monitor feature, sign up prior to that date. Existing
    # customers can continue to use the service as normal. For more
    # information, see [IoT SiteWise Monitor availability
    # change](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html).
    #
    # Creates an access policy that grants the specified identity (IAM
    # Identity Center user, IAM Identity Center group, or IAM user) access
    # to the specified IoT SiteWise Monitor portal or project resource.
    #
    # **Note:**
    #
    # Support for access policies that use an SSO Group as the identity is
    # not supported at this time.
    rest_operation create_access_policy, "CreateAccessPolicy", ::AWS::IoTSiteWise::CreateAccessPolicyRequest, ::AWS::IoTSiteWise::CreateAccessPolicyResponse, "POST", "/access-policies",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Creates a new application for the workspace and IdC application
    # provided
    rest_operation create_application, "CreateApplication", ::AWS::IoTSiteWise::CreateApplicationRequest, ::AWS::IoTSiteWise::CreateApplicationResponse, "POST", "/applications",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Creates an asset from an existing asset model. For more information,
    # see [Creating
    # assets](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/create-assets.html)
    # in the *IoT SiteWise User Guide*.
    rest_operation create_asset, "CreateAsset", ::AWS::IoTSiteWise::CreateAssetRequest, ::AWS::IoTSiteWise::CreateAssetResponse, "POST", "/assets",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Creates an asset model from specified property and hierarchy
    # definitions. You create assets from asset models. With asset models,
    # you can easily create assets of the same type that have standardized
    # definitions. Each asset created from a model inherits the asset
    # model's property and hierarchy definitions. For more information, see
    # [Defining asset
    # models](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/define-models.html)
    # in the *IoT SiteWise User Guide*.
    #
    # You can create three types of asset models, `ASSET_MODEL`,
    # `COMPONENT_MODEL`, or an `INTERFACE`.
    #
    # - **ASSET_MODEL** – (default) An asset model that you can use to
    #   create assets. Can't be included as a component in another asset
    #   model.
    # - **COMPONENT_MODEL** – A reusable component that you can include in
    #   the composite models of other asset models. You can't create assets
    #   directly from this type of asset model.
    # - **INTERFACE** – An interface is a type of model that defines a
    #   standard structure that can be applied to different asset models.
    rest_operation create_asset_model, "CreateAssetModel", ::AWS::IoTSiteWise::CreateAssetModelRequest, ::AWS::IoTSiteWise::CreateAssetModelResponse, "POST", "/asset-models",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Creates a custom composite model from specified property and hierarchy
    # definitions. There are two types of custom composite models, `inline`
    # and `component-model-based`.
    #
    # Use component-model-based custom composite models to define standard,
    # reusable components. A component-model-based custom composite model
    # consists of a name, a description, and the ID of the component model
    # it references. A component-model-based custom composite model has no
    # properties of its own; its referenced component model provides its
    # associated properties to any created assets. For more information, see
    # [Custom composite models
    # (Components)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/custom-composite-models.html)
    # in the *IoT SiteWise User Guide*.
    #
    # Use inline custom composite models to organize the properties of an
    # asset model. The properties of inline custom composite models are
    # local to the asset model where they are included and can't be used to
    # create multiple assets.
    #
    # To create a component-model-based model, specify the
    # `composedAssetModelId` of an existing asset model with
    # `assetModelType` of `COMPONENT_MODEL`.
    #
    # To create an inline model, specify the
    # `assetModelCompositeModelProperties` and don't include an
    # `composedAssetModelId`.
    rest_operation create_asset_model_composite_model, "CreateAssetModelCompositeModel", ::AWS::IoTSiteWise::CreateAssetModelCompositeModelRequest, ::AWS::IoTSiteWise::CreateAssetModelCompositeModelResponse, "POST", "/asset-models/{assetModelId}/composite-models", path_shape: "CreateAssetModelCompositeModelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, PreconditionFailedException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Defines a job to ingest data to IoT SiteWise from Amazon S3. For more
    # information, see [Create a bulk import job
    # (CLI)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/CreateBulkImportJob.html)
    # in the *Amazon Simple Storage Service User Guide*.
    #
    # **Important:**
    #
    # Before you create a bulk import job that ingests data into time series
    # outside of a workspace, you must enable IoT SiteWise warm tier or IoT
    # SiteWise cold tier. For more information about how to configure
    # storage settings, see
    # [PutStorageConfiguration](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_PutStorageConfiguration.html).
    # This requirement doesn't apply to bulk import jobs that ingest data
    # into a session dataset in a workspace (jobs that specify a
    # `workspaceName` and `datasetId`). Those jobs don't use IoT SiteWise
    # warm or cold tier storage.
    #
    # Bulk import is designed to store historical data to IoT SiteWise.
    #
    # - Newly ingested data in the hot tier triggers notifications and
    #   computations.
    # - After data moves from the hot tier to the warm or cold tier based on
    #   retention settings, it does not trigger computations or
    #   notifications.
    # - Data older than 7 days does not trigger computations or
    #   notifications.
    rest_operation create_bulk_import_job, "CreateBulkImportJob", ::AWS::IoTSiteWise::CreateBulkImportJobRequest, ::AWS::IoTSiteWise::CreateBulkImportJobResponse, "POST", "/jobs",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Create a computation model with a configuration and data binding.
    rest_operation create_computation_model, "CreateComputationModel", ::AWS::IoTSiteWise::CreateComputationModelRequest, ::AWS::IoTSiteWise::CreateComputationModelResponse, "POST", "/computation-models",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # **Important:**
    #
    # The IoT SiteWise Monitor feature will no longer be open to new
    # customers starting November 7, 2025. If you would like to use the IoT
    # SiteWise Monitor feature, sign up prior to that date. Existing
    # customers can continue to use the service as normal. For more
    # information, see [IoT SiteWise Monitor availability
    # change](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html).
    #
    # Creates a dashboard in an IoT SiteWise Monitor project.
    rest_operation create_dashboard, "CreateDashboard", ::AWS::IoTSiteWise::CreateDashboardRequest, ::AWS::IoTSiteWise::CreateDashboardResponse, "POST", "/dashboards",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Creates a dataset. Session and curated datasets are created in a
    # workspace. A session dataset contains data segments of time series
    # data, and a curated dataset curates data segments selected from source
    # session datasets. A dataset that connects to an external datasource is
    # created outside of a workspace.
    rest_operation create_dataset, "CreateDataset", ::AWS::IoTSiteWise::CreateDatasetRequest, ::AWS::IoTSiteWise::CreateDatasetResponse, "POST", "/datasets",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Starts an asynchronous job that exports dataset and time-series data
    # from a workspace to Amazon S3. The operation returns a jobId
    # immediately; poll DescribeDatasetExportJob to track progress and
    # ListDatasetExportJobs to enumerate a workspace's jobs.
    rest_operation create_dataset_export_job, "CreateDatasetExportJob", ::AWS::IoTSiteWise::CreateDatasetExportJobRequest, ::AWS::IoTSiteWise::CreateDatasetExportJobResponse, "POST", "/workspaces/{workspaceName}/dataset-export-jobs", path_shape: "CreateDatasetExportJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data.",
      idempotency_token: true

    # Creates an asynchronous enrichment job to analyze time-series sensor
    # data. The operation returns immediately with job details while
    # processing continues in the background.
    #
    # Idempotency
    #
    # Include a clientToken to make the operation idempotent. If you submit
    # the same request with the same token within the idempotency window,
    # you receive the original job details without creating a duplicate.
    #
    # Prerequisites
    #
    # Before creating a job, ensure:
    #
    # - The workspace is in ACTIVE state (not being deleted)
    # - You have IAM permissions for the workspace, dataset, and time-series
    #   resources
    # - You have KMS Decrypt permission on the workspace's customer-managed
    #   encryption key
    # - No duplicate job (same workspace, dataset, property, and job type)
    #   is currently running
    #
    # Workflow
    #
    # - Submit the job with configuration specifying which video data to
    #   analyze and the time range
    # - Capture the jobId from the response
    # - Use DescribeEnrichmentJob to monitor progress and check job status
    # - When status reaches a terminal state (COMPLETED, FAILED, TIMED_OUT,
    #   CANCELLED), check results
    # - For COMPLETED jobs, query IoT SiteWise for semantic search on video
    #   events
    #
    # Error Handling
    #
    # - ConflictingOperationException: A duplicate job is already running
    #   for the same configuration
    # - InvalidRequestException: Invalid parameters (e.g., both timeSeriesId
    #   and propertyAlias specified)
    # - AccessDeniedException: Insufficient IAM or KMS permissions
    # - LimitExceededException: Too many concurrent jobs or requests
    rest_operation create_enrichment_job, "CreateEnrichmentJob", ::AWS::IoTSiteWise::CreateEnrichmentJobRequest, ::AWS::IoTSiteWise::CreateEnrichmentJobResponse, "POST", "/workspaces/{workspaceName}/enrichment-jobs", path_shape: "CreateEnrichmentJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data.",
      idempotency_token: true

    # Creates a gateway, which is a virtual or edge device that delivers
    # industrial data streams from local servers to IoT SiteWise. For more
    # information, see [Ingesting data using a
    # gateway](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/gateway-connector.html)
    # in the *IoT SiteWise User Guide*.
    rest_operation create_gateway, "CreateGateway", ::AWS::IoTSiteWise::CreateGatewayRequest, ::AWS::IoTSiteWise::CreateGatewayResponse, "POST", "/20200301/gateways",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ThrottlingException],
      host_prefix: "api."

    # Creates a new pipeline in the specified workspace. A pipeline defines
    # a directed acyclic graph (DAG) of compute nodes, where each node
    # references a task and can declare dependencies on other nodes. Cyclic
    # dependencies are not allowed. Nodes without dependencies run in
    # parallel, while nodes with dependencies wait for all upstream nodes to
    # complete successfully before starting.
    #
    # You can set environment variables at the pipeline level that are
    # shared across all compute nodes, and override them at the individual
    # compute node level.
    rest_operation create_pipeline, "CreatePipeline", ::AWS::IoTSiteWise::CreatePipelineRequest, ::AWS::IoTSiteWise::CreatePipelineResponse, "POST", "/workspaces/{workspaceName}/pipelines", path_shape: "CreatePipelineRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # **Important:**
    #
    # The IoT SiteWise Monitor feature will no longer be open to new
    # customers starting November 7, 2025. If you would like to use the IoT
    # SiteWise Monitor feature, sign up prior to that date. Existing
    # customers can continue to use the service as normal. For more
    # information, see [IoT SiteWise Monitor availability
    # change](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html).
    #
    # Creates a portal, which can contain projects and dashboards. IoT
    # SiteWise Monitor uses IAM Identity Center or IAM to authenticate
    # portal users and manage user permissions.
    #
    # **Note:**
    #
    # Before you can sign in to a new portal, you must add at least one
    # identity to that portal. For more information, see [Adding or removing
    # portal
    # administrators](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/administer-portals.html#portal-change-admins)
    # in the *IoT SiteWise User Guide*.
    rest_operation create_portal, "CreatePortal", ::AWS::IoTSiteWise::CreatePortalRequest, ::AWS::IoTSiteWise::CreatePortalResponse, "POST", "/portals",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # **Important:**
    #
    # The IoT SiteWise Monitor feature will no longer be open to new
    # customers starting November 7, 2025. If you would like to use the IoT
    # SiteWise Monitor feature, sign up prior to that date. Existing
    # customers can continue to use the service as normal. For more
    # information, see [IoT SiteWise Monitor availability
    # change](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html).
    #
    # Creates a project in the specified portal.
    #
    # **Note:**
    #
    # Make sure that the project name and description don't contain
    # confidential information.
    rest_operation create_project, "CreateProject", ::AWS::IoTSiteWise::CreateProjectRequest, ::AWS::IoTSiteWise::CreateProjectResponse, "POST", "/projects",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Creates a new task in the specified workspace. A task defines a
    # reusable containerized compute workload that can be referenced by one
    # or more pipeline compute nodes.
    #
    # Specify a
    # [`containerTaskConfiguration`](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_ContainerTaskConfiguration.html)
    # for custom container workloads with configurable ECR image, processing
    # type, processing unit, and environment variables.
    rest_operation create_task, "CreateTask", ::AWS::IoTSiteWise::CreateTaskRequest, ::AWS::IoTSiteWise::CreateTaskResponse, "POST", "/workspaces/{workspaceName}/tasks", path_shape: "CreateTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Creates a workspace in IoT SiteWise. A workspace isolates its
    # resources, such as datasets, time series, pipelines, and tasks, and
    # their data from other workspaces, and has its own quotas and
    # throttling limits. You must specify an encryption configuration when
    # you create a workspace. The operation returns immediately with the
    # workspace in the `CREATING` state. Provisioning completes
    # asynchronously, after which the workspace state is `ACTIVE`, or
    # `FAILED` if provisioning doesn't complete.
    rest_operation create_workspace, "CreateWorkspace", ::AWS::IoTSiteWise::CreateWorkspaceRequest, ::AWS::IoTSiteWise::CreateWorkspaceResponse, "POST", "/workspaces",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Deletes an access policy that grants the specified identity access to
    # the specified IoT SiteWise Monitor resource. You can use this
    # operation to revoke access to an IoT SiteWise Monitor resource.
    rest_operation delete_access_policy, "DeleteAccessPolicy", ::AWS::IoTSiteWise::DeleteAccessPolicyRequest, ::AWS::IoTSiteWise::DeleteAccessPolicyResponse, "DELETE", "/access-policies/{accessPolicyId}", path_shape: "DeleteAccessPolicyRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Deletes an application by ID
    rest_operation delete_application, "DeleteApplication", ::AWS::IoTSiteWise::DeleteApplicationRequest, ::AWS::IoTSiteWise::DeleteApplicationResponse, "DELETE", "/workspaces/{workspaceName}/applications/{id}", path_shape: "DeleteApplicationRequest",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Deletes an asset. This action can't be undone. For more information,
    # see [Deleting assets and
    # models](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/delete-assets-and-models.html)
    # in the *IoT SiteWise User Guide*.
    #
    # **Note:**
    #
    # You can't delete an asset that's associated to another asset. For more
    # information, see
    # [DisassociateAssets](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DisassociateAssets.html).
    rest_operation delete_asset, "DeleteAsset", ::AWS::IoTSiteWise::DeleteAssetRequest, ::AWS::IoTSiteWise::DeleteAssetResponse, "DELETE", "/assets/{assetId}", path_shape: "DeleteAssetRequest",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Deletes an asset model. This action can't be undone. You must delete
    # all assets created from an asset model before you can delete the
    # model. Also, you can't delete an asset model if a parent asset model
    # exists that contains a property formula expression that depends on the
    # asset model that you want to delete. For more information, see
    # [Deleting assets and
    # models](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/delete-assets-and-models.html)
    # in the *IoT SiteWise User Guide*.
    rest_operation delete_asset_model, "DeleteAssetModel", ::AWS::IoTSiteWise::DeleteAssetModelRequest, ::AWS::IoTSiteWise::DeleteAssetModelResponse, "DELETE", "/asset-models/{assetModelId}", path_shape: "DeleteAssetModelRequest",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, PreconditionFailedException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Deletes a composite model. This action can't be undone. You must
    # delete all assets created from a composite model before you can delete
    # the model. Also, you can't delete a composite model if a parent asset
    # model exists that contains a property formula expression that depends
    # on the asset model that you want to delete. For more information, see
    # [Deleting assets and
    # models](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/delete-assets-and-models.html)
    # in the *IoT SiteWise User Guide*.
    rest_operation delete_asset_model_composite_model, "DeleteAssetModelCompositeModel", ::AWS::IoTSiteWise::DeleteAssetModelCompositeModelRequest, ::AWS::IoTSiteWise::DeleteAssetModelCompositeModelResponse, "DELETE", "/asset-models/{assetModelId}/composite-models/{assetModelCompositeModelId}", path_shape: "DeleteAssetModelCompositeModelRequest",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, PreconditionFailedException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Deletes an interface relationship between an asset model and an
    # interface asset model.
    rest_operation delete_asset_model_interface_relationship, "DeleteAssetModelInterfaceRelationship", ::AWS::IoTSiteWise::DeleteAssetModelInterfaceRelationshipRequest, ::AWS::IoTSiteWise::DeleteAssetModelInterfaceRelationshipResponse, "DELETE", "/asset-models/{assetModelId}/interface/{interfaceAssetModelId}/asset-model-interface-relationship", path_shape: "DeleteAssetModelInterfaceRelationshipRequest",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Deletes a computation model. This action can't be undone.
    rest_operation delete_computation_model, "DeleteComputationModel", ::AWS::IoTSiteWise::DeleteComputationModelRequest, ::AWS::IoTSiteWise::DeleteComputationModelResponse, "DELETE", "/computation-models/{computationModelId}", path_shape: "DeleteComputationModelRequest",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Deletes a dashboard from IoT SiteWise Monitor.
    rest_operation delete_dashboard, "DeleteDashboard", ::AWS::IoTSiteWise::DeleteDashboardRequest, ::AWS::IoTSiteWise::DeleteDashboardResponse, "DELETE", "/dashboards/{dashboardId}", path_shape: "DeleteDashboardRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Deletes a dataset. This can't be undone. Deleting a session dataset
    # also deletes the underlying time series data in the session. You can't
    # delete a session dataset while a curated dataset references its data
    # segments. First delete the curated dataset or disassociate the data
    # segments. Deleting a curated dataset doesn't delete the underlying
    # data in the source session datasets.
    rest_operation delete_dataset, "DeleteDataset", ::AWS::IoTSiteWise::DeleteDatasetRequest, ::AWS::IoTSiteWise::DeleteDatasetResponse, "DELETE", "/datasets/{datasetId}", path_shape: "DeleteDatasetRequest",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Deletes a gateway from IoT SiteWise. When you delete a gateway, some
    # of the gateway's files remain in your gateway's file system.
    rest_operation delete_gateway, "DeleteGateway", ::AWS::IoTSiteWise::DeleteGatewayRequest, nil, "DELETE", "/20200301/gateways/{gatewayId}", return_type: Nil, path_shape: "DeleteGatewayRequest",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Deletes a pipeline from the specified workspace. A pipeline cannot be
    # deleted if it has any active executions. Wait for all executions to
    # complete before attempting to delete the pipeline, or use
    # [CancelPipelineExecution](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_CancelPipelineExecution.html)
    # to stop a running execution.
    rest_operation delete_pipeline, "DeletePipeline", ::AWS::IoTSiteWise::DeletePipelineRequest, ::AWS::IoTSiteWise::DeletePipelineResponse, "DELETE", "/workspaces/{workspaceName}/pipelines/{pipelineName}", path_shape: "DeletePipelineRequest",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Deletes the retained artifacts of a FAILED pipeline execution before
    # their retention period ends, including the shared storage that its
    # compute nodes used. The pipeline execution remains FAILED, but it can
    # no longer be re-driven once deletion begins. This operation is
    # asynchronous: it returns DELETING while the retained artifacts are
    # being deleted and DELETED once they are deleted. This operation is
    # idempotent: calling it when retained artifacts are already DELETING or
    # DELETED returns success with the current status. Calling it on an
    # execution that is not FAILED returns a conflict error. Use
    # DescribePipelineExecution to check the deletion status.
    rest_operation delete_pipeline_execution_artifacts, "DeletePipelineExecutionArtifacts", ::AWS::IoTSiteWise::DeletePipelineExecutionArtifactsRequest, ::AWS::IoTSiteWise::DeletePipelineExecutionArtifactsResponse, "DELETE", "/workspaces/{workspaceName}/pipelines/{pipelineName}/executions/{pipelineExecutionId}/artifacts", path_shape: "DeletePipelineExecutionArtifactsRequest",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Deletes a portal from IoT SiteWise Monitor.
    rest_operation delete_portal, "DeletePortal", ::AWS::IoTSiteWise::DeletePortalRequest, ::AWS::IoTSiteWise::DeletePortalResponse, "DELETE", "/portals/{portalId}", path_shape: "DeletePortalRequest",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Deletes a project from IoT SiteWise Monitor.
    rest_operation delete_project, "DeleteProject", ::AWS::IoTSiteWise::DeleteProjectRequest, ::AWS::IoTSiteWise::DeleteProjectResponse, "DELETE", "/projects/{projectId}", path_shape: "DeleteProjectRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Deletes a task from the specified workspace. A task cannot be deleted
    # if it is currently referenced by any existing pipeline. Remove the
    # task from all pipelines before attempting to delete it.
    rest_operation delete_task, "DeleteTask", ::AWS::IoTSiteWise::DeleteTaskRequest, ::AWS::IoTSiteWise::DeleteTaskResponse, "DELETE", "/workspaces/{workspaceName}/tasks/{taskName}", path_shape: "DeleteTaskRequest",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Deletes a time series (data stream). If you delete a time series
    # that's associated with an asset property, the asset property still
    # exists, but the time series will no longer be associated with this
    # asset property. You can't delete a time series until all of its data
    # segments have been deleted from session datasets.
    #
    # To identify a time series, do one of the following:
    #
    # - If the time series isn't associated with an asset property, specify
    #   the `alias` of the time series.
    # - If the time series is associated with an asset property, specify one
    #   of the following: The `alias` of the time series.
    # - The `assetId` and `propertyId` that identifies the asset property.
    rest_operation delete_time_series, "DeleteTimeSeries", ::AWS::IoTSiteWise::DeleteTimeSeriesRequest, nil, "POST", "/timeseries/delete", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Deletes a workspace. Before you delete a workspace, you must delete
    # all resources contained in or associated with the workspace, such as
    # datasets, time series, pipelines, and tasks.
    rest_operation delete_workspace, "DeleteWorkspace", ::AWS::IoTSiteWise::DeleteWorkspaceRequest, ::AWS::IoTSiteWise::DeleteWorkspaceResponse, "DELETE", "/workspaces/{workspaceName}", path_shape: "DeleteWorkspaceRequest",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Describes an access policy, which specifies an identity's access to an
    # IoT SiteWise Monitor portal or project.
    rest_operation describe_access_policy, "DescribeAccessPolicy", ::AWS::IoTSiteWise::DescribeAccessPolicyRequest, ::AWS::IoTSiteWise::DescribeAccessPolicyResponse, "GET", "/access-policies/{accessPolicyId}", path_shape: "DescribeAccessPolicyRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor."

    # Retrieves information about an action.
    rest_operation describe_action, "DescribeAction", ::AWS::IoTSiteWise::DescribeActionRequest, ::AWS::IoTSiteWise::DescribeActionResponse, "GET", "/actions/{actionId}", path_shape: "DescribeActionRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves Application details based on the ID
    rest_operation describe_application, "DescribeApplication", ::AWS::IoTSiteWise::DescribeApplicationRequest, ::AWS::IoTSiteWise::DescribeApplicationResponse, "GET", "/workspaces/{workspaceName}/applications/{id}", path_shape: "DescribeApplicationRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about an asset.
    rest_operation describe_asset, "DescribeAsset", ::AWS::IoTSiteWise::DescribeAssetRequest, ::AWS::IoTSiteWise::DescribeAssetResponse, "GET", "/assets/{assetId}", path_shape: "DescribeAssetRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about an asset composite model (also known as an
    # asset component). An `AssetCompositeModel` is an instance of an
    # `AssetModelCompositeModel`. If you want to see information about the
    # model this is based on, call
    # [DescribeAssetModelCompositeModel](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribeAssetModelCompositeModel.html).
    rest_operation describe_asset_composite_model, "DescribeAssetCompositeModel", ::AWS::IoTSiteWise::DescribeAssetCompositeModelRequest, ::AWS::IoTSiteWise::DescribeAssetCompositeModelResponse, "GET", "/assets/{assetId}/composite-models/{assetCompositeModelId}", path_shape: "DescribeAssetCompositeModelRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about an asset model. This includes details
    # about the asset model's properties, hierarchies, composite models, and
    # any interface relationships if the asset model implements interfaces.
    rest_operation describe_asset_model, "DescribeAssetModel", ::AWS::IoTSiteWise::DescribeAssetModelRequest, ::AWS::IoTSiteWise::DescribeAssetModelResponse, "GET", "/asset-models/{assetModelId}", path_shape: "DescribeAssetModelRequest", decode: :response,
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about an asset model composite model (also known
    # as an asset model component). For more information, see [Custom
    # composite models
    # (Components)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/custom-composite-models.html)
    # in the *IoT SiteWise User Guide*.
    rest_operation describe_asset_model_composite_model, "DescribeAssetModelCompositeModel", ::AWS::IoTSiteWise::DescribeAssetModelCompositeModelRequest, ::AWS::IoTSiteWise::DescribeAssetModelCompositeModelResponse, "GET", "/asset-models/{assetModelId}/composite-models/{assetModelCompositeModelId}", path_shape: "DescribeAssetModelCompositeModelRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about an interface relationship between an asset
    # model and an interface asset model.
    rest_operation describe_asset_model_interface_relationship, "DescribeAssetModelInterfaceRelationship", ::AWS::IoTSiteWise::DescribeAssetModelInterfaceRelationshipRequest, ::AWS::IoTSiteWise::DescribeAssetModelInterfaceRelationshipResponse, "GET", "/asset-models/{assetModelId}/interface/{interfaceAssetModelId}/asset-model-interface-relationship", path_shape: "DescribeAssetModelInterfaceRelationshipRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about an asset property.
    #
    # **Note:**
    #
    # When you call this operation for an attribute property, this response
    # includes the default attribute value that you define in the asset
    # model. If you update the default value in the model, this operation's
    # response includes the new default value.
    #
    # This operation doesn't return the value of the asset property. To get
    # the value of an asset property, use
    # [GetAssetPropertyValue](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_GetAssetPropertyValue.html).
    rest_operation describe_asset_property, "DescribeAssetProperty", ::AWS::IoTSiteWise::DescribeAssetPropertyRequest, ::AWS::IoTSiteWise::DescribeAssetPropertyResponse, "GET", "/assets/{assetId}/properties/{propertyId}", path_shape: "DescribeAssetPropertyRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about a bulk import job request. For more
    # information, see [Describe a bulk import job
    # (CLI)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/DescribeBulkImportJob.html)
    # in the *Amazon Simple Storage Service User Guide*.
    rest_operation describe_bulk_import_job, "DescribeBulkImportJob", ::AWS::IoTSiteWise::DescribeBulkImportJobRequest, ::AWS::IoTSiteWise::DescribeBulkImportJobResponse, "GET", "/jobs/{jobId}", path_shape: "DescribeBulkImportJobRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Retrieves information about a computation model.
    rest_operation describe_computation_model, "DescribeComputationModel", ::AWS::IoTSiteWise::DescribeComputationModelRequest, ::AWS::IoTSiteWise::DescribeComputationModelResponse, "GET", "/computation-models/{computationModelId}", path_shape: "DescribeComputationModelRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about the execution summary of a computation
    # model.
    rest_operation describe_computation_model_execution_summary, "DescribeComputationModelExecutionSummary", ::AWS::IoTSiteWise::DescribeComputationModelExecutionSummaryRequest, ::AWS::IoTSiteWise::DescribeComputationModelExecutionSummaryResponse, "GET", "/computation-models/{computationModelId}/execution-summary", path_shape: "DescribeComputationModelExecutionSummaryRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about a dashboard.
    rest_operation describe_dashboard, "DescribeDashboard", ::AWS::IoTSiteWise::DescribeDashboardRequest, ::AWS::IoTSiteWise::DescribeDashboardResponse, "GET", "/dashboards/{dashboardId}", path_shape: "DescribeDashboardRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor."

    # Retrieves information about a dataset.
    rest_operation describe_dataset, "DescribeDataset", ::AWS::IoTSiteWise::DescribeDatasetRequest, ::AWS::IoTSiteWise::DescribeDatasetResponse, "GET", "/datasets/{datasetId}", path_shape: "DescribeDatasetRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about a dataset export job.
    rest_operation describe_dataset_export_job, "DescribeDatasetExportJob", ::AWS::IoTSiteWise::DescribeDatasetExportJobRequest, ::AWS::IoTSiteWise::DescribeDatasetExportJobResponse, "GET", "/workspaces/{workspaceName}/dataset-export-jobs/{jobId}", path_shape: "DescribeDatasetExportJobRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Retrieves information about the default encryption configuration for
    # the Amazon Web Services account in the default or specified Region.
    # For more information, see [Key
    # management](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/key-management.html)
    # in the *IoT SiteWise User Guide*.
    rest_operation describe_default_encryption_configuration, "DescribeDefaultEncryptionConfiguration", ::AWS::IoTSiteWise::DescribeDefaultEncryptionConfigurationRequest, ::AWS::IoTSiteWise::DescribeDefaultEncryptionConfigurationResponse, "GET", "/configuration/account/encryption",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves detailed information about a specific enrichment job,
    # including its current status, configuration, and timestamps.
    #
    # Use Cases
    #
    # - Monitor job progress by checking status updates with
    #   DescribeEnrichmentJob
    # - Retrieve the complete job configuration submitted during creation
    # - Debug failed jobs by examining the failureMessage field
    # - Track job lifecycle with creation, update, completion, and
    #   cancellation timestamps
    #
    # Status Monitoring
    #
    # Jobs progress through statuses: PENDING → RUNNING → terminal state
    #
    # Terminal states:
    #
    # - COMPLETED: Job finished successfully; query IoT SiteWise for
    #   semantic search results
    # - FAILED: Job encountered an error; check failureMessage for details
    # - TIMED_OUT: Job exceeded maximum processing time
    # - CANCELLED: Job was cancelled via CancelEnrichmentJob
    #
    # Response Fields
    #
    # The response includes:
    #
    # - Current job status and type
    # - Full job configuration as originally submitted
    # - Lifecycle timestamps (created, updated, completed, cancelled)
    # - Failure details if status is FAILED
    rest_operation describe_enrichment_job, "DescribeEnrichmentJob", ::AWS::IoTSiteWise::DescribeEnrichmentJobRequest, ::AWS::IoTSiteWise::DescribeEnrichmentJobResponse, "GET", "/workspaces/{workspaceName}/enrichment-jobs/{jobId}", path_shape: "DescribeEnrichmentJobRequest",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Retrieves information about the execution.
    rest_operation describe_execution, "DescribeExecution", ::AWS::IoTSiteWise::DescribeExecutionRequest, ::AWS::IoTSiteWise::DescribeExecutionResponse, "GET", "/executions/{executionId}", path_shape: "DescribeExecutionRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about a gateway.
    rest_operation describe_gateway, "DescribeGateway", ::AWS::IoTSiteWise::DescribeGatewayRequest, ::AWS::IoTSiteWise::DescribeGatewayResponse, "GET", "/20200301/gateways/{gatewayId}", path_shape: "DescribeGatewayRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Each gateway capability defines data sources for a gateway. This is
    # the namespace of the gateway capability.
    #
    # . The namespace follows the format `service:capability:version`,
    # where:
    #
    # - `service` - The service providing the capability, or `iotsitewise`.
    # - `capability` - The specific capability type. Options include:
    #   `opcuacollector` for the OPC UA data source collector, or
    #   `publisher` for data publisher capability.
    # - `version` - The version number of the capability. Option include `2`
    #   for Classic streams, V2 gateways, and `3` for MQTT-enabled, V3
    #   gateways.
    #
    # After updating a capability configuration, the sync status becomes
    # `OUT_OF_SYNC` until the gateway processes the configuration.Use
    # `DescribeGatewayCapabilityConfiguration` to check the sync status and
    # verify the configuration was applied.
    #
    # A gateway can have multiple capability configurations with different
    # namespaces.
    rest_operation describe_gateway_capability_configuration, "DescribeGatewayCapabilityConfiguration", ::AWS::IoTSiteWise::DescribeGatewayCapabilityConfigurationRequest, ::AWS::IoTSiteWise::DescribeGatewayCapabilityConfigurationResponse, "GET", "/20200301/gateways/{gatewayId}/capability/{capabilityNamespace}", path_shape: "DescribeGatewayCapabilityConfigurationRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves the current IoT SiteWise logging options.
    rest_operation describe_logging_options, "DescribeLoggingOptions", ::AWS::IoTSiteWise::DescribeLoggingOptionsRequest, ::AWS::IoTSiteWise::DescribeLoggingOptionsResponse, "GET", "/logging",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves detailed information about a specific pipeline in a
    # workspace.
    rest_operation describe_pipeline, "DescribePipeline", ::AWS::IoTSiteWise::DescribePipelineRequest, ::AWS::IoTSiteWise::DescribePipelineResponse, "GET", "/workspaces/{workspaceName}/pipelines/{pipelineName}", path_shape: "DescribePipelineRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api."

    # Retrieves detailed information about a specific pipeline execution,
    # including the overall execution status and the status of each
    # individual compute node. Use this operation to monitor execution
    # progress and inspect per-node results, environment variables, error
    # details, and the lifecycle of retained execution artifacts.
    rest_operation describe_pipeline_execution, "DescribePipelineExecution", ::AWS::IoTSiteWise::DescribePipelineExecutionRequest, ::AWS::IoTSiteWise::DescribePipelineExecutionResponse, "GET", "/workspaces/{workspaceName}/pipelines/{pipelineName}/executions/{pipelineExecutionId}", path_shape: "DescribePipelineExecutionRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      host_prefix: "data."

    # Retrieves information about a portal.
    rest_operation describe_portal, "DescribePortal", ::AWS::IoTSiteWise::DescribePortalRequest, ::AWS::IoTSiteWise::DescribePortalResponse, "GET", "/portals/{portalId}", path_shape: "DescribePortalRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      host_prefix: "monitor."

    # Retrieves information about a project.
    rest_operation describe_project, "DescribeProject", ::AWS::IoTSiteWise::DescribeProjectRequest, ::AWS::IoTSiteWise::DescribeProjectResponse, "GET", "/projects/{projectId}", path_shape: "DescribeProjectRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor."

    # Retrieves information about a query, including its status.
    rest_operation describe_query, "DescribeQuery", ::AWS::IoTSiteWise::DescribeQueryRequest, ::AWS::IoTSiteWise::DescribeQueryResponse, "GET", "/workspaces/{workspaceName}/queries/{queryId}", path_shape: "DescribeQueryRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Returns the current status and metadata of a single search, including
    # the query that was submitted, the search type, and — when the search
    # has failed — the reason. Use this to poll a search started with
    # `StartSearch` until it reaches a terminal status (`SUCCEEDED` or
    # `FAILED`).
    rest_operation describe_search, "DescribeSearch", ::AWS::IoTSiteWise::DescribeSearchRequest, ::AWS::IoTSiteWise::DescribeSearchResponse, "GET", "/workspaces/{workspaceName}/searches/{searchId}", path_shape: "DescribeSearchRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      host_prefix: "data."

    # Retrieves information about the storage configuration for IoT
    # SiteWise.
    rest_operation describe_storage_configuration, "DescribeStorageConfiguration", ::AWS::IoTSiteWise::DescribeStorageConfigurationRequest, ::AWS::IoTSiteWise::DescribeStorageConfigurationResponse, "GET", "/configuration/account/storage",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves detailed information about a specific task in a workspace.
    rest_operation describe_task, "DescribeTask", ::AWS::IoTSiteWise::DescribeTaskRequest, ::AWS::IoTSiteWise::DescribeTaskResponse, "GET", "/workspaces/{workspaceName}/tasks/{taskName}", path_shape: "DescribeTaskRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      host_prefix: "api."

    # Retrieves information about a time series (data stream).
    #
    # To identify a time series, do one of the following:
    #
    # - If the time series isn't associated with an asset property, specify
    #   the `alias` of the time series.
    # - If the time series is associated with an asset property, specify one
    #   of the following: The `alias` of the time series.
    # - The `assetId` and `propertyId` that identifies the asset property.
    rest_operation describe_time_series, "DescribeTimeSeries", ::AWS::IoTSiteWise::DescribeTimeSeriesRequest, ::AWS::IoTSiteWise::DescribeTimeSeriesResponse, "GET", "/timeseries/describe",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves information about a workspace.
    rest_operation describe_workspace, "DescribeWorkspace", ::AWS::IoTSiteWise::DescribeWorkspaceRequest, ::AWS::IoTSiteWise::DescribeWorkspaceResponse, "GET", "/workspaces/{workspaceName}", path_shape: "DescribeWorkspaceRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Disassociates a child asset from the given parent asset through a
    # hierarchy defined in the parent asset's model.
    rest_operation disassociate_assets, "DisassociateAssets", ::AWS::IoTSiteWise::DisassociateAssetsRequest, nil, "POST", "/assets/{assetId}/disassociate", return_type: Nil, path_shape: "DisassociateAssetsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Disassociates a time series (data stream) from an asset property.
    rest_operation disassociate_time_series_from_asset_property, "DisassociateTimeSeriesFromAssetProperty", ::AWS::IoTSiteWise::DisassociateTimeSeriesFromAssetPropertyRequest, nil, "POST", "/timeseries/disassociate", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Executes an action on a target resource.
    rest_operation execute_action, "ExecuteAction", ::AWS::IoTSiteWise::ExecuteActionRequest, ::AWS::IoTSiteWise::ExecuteActionResponse, "POST", "/actions",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Run SQL queries to retrieve metadata and time-series data from asset
    # models, assets, measurements, metrics, transforms, and aggregates.
    rest_operation execute_query, "ExecuteQuery", ::AWS::IoTSiteWise::ExecuteQueryRequest, ::AWS::IoTSiteWise::ExecuteQueryResponse, "POST", "/queries/execution",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, QueryTimeoutException, ServiceUnavailableException, ThrottlingException, ValidationException],
      host_prefix: "data.",
      idempotency_token: true

    # Gets aggregated values for an asset property. For more information,
    # see [Querying
    # aggregates](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#aggregates)
    # in the *IoT SiteWise User Guide*.
    #
    # To identify an asset property, you must specify one of the following:
    #
    # - The `assetId` and `propertyId` of an asset property.
    # - A `propertyAlias`, which is a data stream alias (for example,
    #   `/company/windfarm/3/turbine/7/temperature`). To define an asset
    #   property's alias, see
    #   [UpdateAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html).
    rest_operation get_asset_property_aggregates, "GetAssetPropertyAggregates", ::AWS::IoTSiteWise::GetAssetPropertyAggregatesRequest, ::AWS::IoTSiteWise::GetAssetPropertyAggregatesResponse, "GET", "/properties/aggregates",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      host_prefix: "data."

    # Gets an asset property's current value. For more information, see
    # [Querying current
    # values](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#current-values)
    # in the *IoT SiteWise User Guide*.
    #
    # To identify an asset property, you must specify one of the following:
    #
    # - The `assetId` and `propertyId` of an asset property.
    # - A `propertyAlias`, which is a data stream alias (for example,
    #   `/company/windfarm/3/turbine/7/temperature`). To define an asset
    #   property's alias, see
    #   [UpdateAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html).
    rest_operation get_asset_property_value, "GetAssetPropertyValue", ::AWS::IoTSiteWise::GetAssetPropertyValueRequest, ::AWS::IoTSiteWise::GetAssetPropertyValueResponse, "GET", "/properties/latest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      host_prefix: "data."

    # Gets the history of an asset property's values. For more information,
    # see [Querying historical
    # values](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/query-industrial-data.html#historical-values)
    # in the *IoT SiteWise User Guide*.
    #
    # To identify an asset property, you must specify one of the following:
    #
    # - The `assetId` and `propertyId` of an asset property.
    # - A `propertyAlias`, which is a data stream alias (for example,
    #   `/company/windfarm/3/turbine/7/temperature`). To define an asset
    #   property's alias, see
    #   [UpdateAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html).
    rest_operation get_asset_property_value_history, "GetAssetPropertyValueHistory", ::AWS::IoTSiteWise::GetAssetPropertyValueHistoryRequest, ::AWS::IoTSiteWise::GetAssetPropertyValueHistoryResponse, "GET", "/properties/history",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      host_prefix: "data."

    # Retrieves video data for a specific time range.
    rest_operation get_capture_data, "GetCaptureData", ::AWS::IoTSiteWise::GetCaptureDataRequest, ::AWS::IoTSiteWise::GetCaptureDataResponse, "POST", "/workspaces/{workspaceName}/get-capture-data", path_shape: "GetCaptureDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Get interpolated values for an asset property for a specified time
    # interval, during a period of time. If your time series is missing data
    # points during the specified time interval, you can use interpolation
    # to estimate the missing data.
    #
    # For example, you can use this operation to return the interpolated
    # temperature values for a wind turbine every 24 hours over a duration
    # of 7 days.
    #
    # To identify an asset property, you must specify one of the following:
    #
    # - The `assetId` and `propertyId` of an asset property.
    # - A `propertyAlias`, which is a data stream alias (for example,
    #   `/company/windfarm/3/turbine/7/temperature`). To define an asset
    #   property's alias, see
    #   [UpdateAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_UpdateAssetProperty.html).
    rest_operation get_interpolated_asset_property_values, "GetInterpolatedAssetPropertyValues", ::AWS::IoTSiteWise::GetInterpolatedAssetPropertyValuesRequest, ::AWS::IoTSiteWise::GetInterpolatedAssetPropertyValuesResponse, "GET", "/properties/interpolated",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException],
      host_prefix: "data."

    # Retrieves the paginated results of a query. Returns empty rows if the
    # query is not yet complete.
    rest_operation get_query_results, "GetQueryResults", ::AWS::IoTSiteWise::GetQueryResultsRequest, ::AWS::IoTSiteWise::GetQueryResultsResponse, "GET", "/workspaces/{workspaceName}/queries/{queryId}/results", path_shape: "GetQueryResultsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Retrieves the ranked results of a search, ordered by descending
    # relevance score. Results are available only after the search has
    # reached the `SUCCEEDED` status. Calling this on a search that exists
    # but has not yet completed returns `InvalidRequestException`, while
    # calling it on a search that does not exist returns
    # `ResourceNotFoundException`. The response is paginated: when
    # `nextToken` is present, pass it on a subsequent call to retrieve the
    # next page.
    rest_operation get_search_results, "GetSearchResults", ::AWS::IoTSiteWise::GetSearchResultsRequest, ::AWS::IoTSiteWise::GetSearchResultsResponse, "GET", "/workspaces/{workspaceName}/searches/{searchId}/results", path_shape: "GetSearchResultsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Invokes SiteWise Assistant to start or continue a conversation.
    def invoke_assistant(input : InvokeAssistantRequest, &__user_block : ::AWS::IoTSiteWise::InvokeAssistantResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = "/assistant/invocation"
      headers = input.make_headers
      body = input.to_json
      stream_exec("POST", path, "InvokeAssistant", headers, body, input.make_params, content_type: "application/json", traits: AWS::Middleware::OperationTraits.new(response_streaming: true, event_stream: true), endpoint_params: ::AWS::IoTSiteWise::Client::EndpointParams.new, static_endpoint_params: ::AWS::IoTSiteWise::Client::EndpointParams.new, host_prefix: "data.") do |__response|
        if __response.success?
          __on_event = ->(__event_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) {
            case __event_type
            when "trace"
              ::AWS::IoTSiteWise::ResponseStream::Variants::Trace.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::IoTSiteWise::ResponseStream::Type?)
            when "output"
              ::AWS::IoTSiteWise::ResponseStream::Variants::Output.new(::JSON::PullParser.new(__payload.empty? ? "{}" : ::String.new(__payload))).as(::AWS::IoTSiteWise::ResponseStream::Type?)
            else ::AWS::IoTSiteWise::ResponseStream::Unknown.new.as(::AWS::IoTSiteWise::ResponseStream::Type?)
            end
          }
          __on_exception = ->(__exception_type : ::String, __payload : ::Bytes, __headers : ::Hash(::String, ::AWS::Core::EventStream::HeaderValue)) : ::Exception? {
            case __exception_type
            when "accessDeniedException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::IoTSiteWise::AccessDeniedException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "conflictingOperationException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::IoTSiteWise::ConflictingOperationException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "internalFailureException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::IoTSiteWise::InternalFailureException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "invalidRequestException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::IoTSiteWise::InvalidRequestException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "limitExceededException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::IoTSiteWise::LimitExceededException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "resourceNotFoundException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::IoTSiteWise::ResourceNotFoundException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            when "throttlingException"
              __payload_str = ::String.new(__payload)
              __ex = ::AWS::IoTSiteWise::ThrottlingException.from_json(__payload_str.empty? ? "{}" : __payload_str)
              __ex.aws_error_code = __exception_type
              __ex.as(::Exception?)
            end
          }
          __stream = ::AWS::Core::EventStream::EventStream(::AWS::IoTSiteWise::ResponseStream::Type).from_io((__response.body_io? || ::IO::Memory.new(__response.body || "")), __on_event, __on_exception)
          __user_block.call(::AWS::IoTSiteWise::InvokeAssistantResponse.from_event_stream_response(__response, __stream))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "ConflictingOperationException" then raise ConflictingOperationException.from_response(__response, __err_body)
          when "InternalFailureException"      then raise InternalFailureException.from_response(__response, __err_body)
          when "InvalidRequestException"       then raise InvalidRequestException.from_response(__response, __err_body)
          when "LimitExceededException"        then raise LimitExceededException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ThrottlingException"           then raise ThrottlingException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:invoke_assistant, ::AWS::IoTSiteWise::InvokeAssistantRequest, ::AWS::IoTSiteWise::InvokeAssistantResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _invoke_assistant_request_parts(input : InvokeAssistantRequest) : ::AWS::PreparedRequest(::AWS::IoTSiteWise::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/assistant/invocation"
      ::AWS::PreparedRequest(::AWS::IoTSiteWise::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InvokeAssistant",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::IoTSiteWise::Client::EndpointParams.new,
        host_prefix: "data.",
        body: input.to_json,
        content_type: "application/json",
      )
    end

    # Retrieves a paginated list of access policies for an identity (an IAM
    # Identity Center user, an IAM Identity Center group, or an IAM user) or
    # an IoT SiteWise Monitor resource (a portal or project).
    rest_operation list_access_policies, "ListAccessPolicies", ::AWS::IoTSiteWise::ListAccessPoliciesRequest, ::AWS::IoTSiteWise::ListAccessPoliciesResponse, "GET", "/access-policies",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException],
      host_prefix: "monitor."

    # Retrieves a paginated list of actions for a specific target resource.
    rest_operation list_actions, "ListActions", ::AWS::IoTSiteWise::ListActionsRequest, ::AWS::IoTSiteWise::ListActionsResponse, "GET", "/actions",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of existing applications
    rest_operation list_applications, "ListApplications", ::AWS::IoTSiteWise::ListApplicationsRequest, ::AWS::IoTSiteWise::ListApplicationsResponse, "GET", "/applications",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of composite models associated with the
    # asset model
    rest_operation list_asset_model_composite_models, "ListAssetModelCompositeModels", ::AWS::IoTSiteWise::ListAssetModelCompositeModelsRequest, ::AWS::IoTSiteWise::ListAssetModelCompositeModelsResponse, "GET", "/asset-models/{assetModelId}/composite-models", path_shape: "ListAssetModelCompositeModelsRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of properties associated with an asset
    # model. If you update properties associated with the model before you
    # finish listing all the properties, you need to start all over again.
    rest_operation list_asset_model_properties, "ListAssetModelProperties", ::AWS::IoTSiteWise::ListAssetModelPropertiesRequest, ::AWS::IoTSiteWise::ListAssetModelPropertiesResponse, "GET", "/asset-models/{assetModelId}/properties", path_shape: "ListAssetModelPropertiesRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of summaries of all asset models.
    rest_operation list_asset_models, "ListAssetModels", ::AWS::IoTSiteWise::ListAssetModelsRequest, ::AWS::IoTSiteWise::ListAssetModelsResponse, "GET", "/asset-models",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of properties associated with an asset. If
    # you update properties associated with the model before you finish
    # listing all the properties, you need to start all over again.
    rest_operation list_asset_properties, "ListAssetProperties", ::AWS::IoTSiteWise::ListAssetPropertiesRequest, ::AWS::IoTSiteWise::ListAssetPropertiesResponse, "GET", "/assets/{assetId}/properties", path_shape: "ListAssetPropertiesRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of asset relationships for an asset. You
    # can use this operation to identify an asset's root asset and all
    # associated assets between that asset and its root.
    rest_operation list_asset_relationships, "ListAssetRelationships", ::AWS::IoTSiteWise::ListAssetRelationshipsRequest, ::AWS::IoTSiteWise::ListAssetRelationshipsResponse, "GET", "/assets/{assetId}/assetRelationships", path_shape: "ListAssetRelationshipsRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of asset summaries.
    #
    # You can use this operation to do the following:
    #
    # - List assets based on a specific asset model.
    # - List top-level assets.
    #
    # You can't use this operation to list all assets. To retrieve summaries
    # for all of your assets, use
    # [ListAssetModels](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_ListAssetModels.html)
    # to get all of your asset model IDs. Then, use ListAssets to get all
    # assets for each asset model.
    rest_operation list_assets, "ListAssets", ::AWS::IoTSiteWise::ListAssetsRequest, ::AWS::IoTSiteWise::ListAssetsResponse, "GET", "/assets",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of associated assets.
    #
    # You can use this operation to do the following:
    #
    # - `CHILD` - List all child assets associated to the asset.
    # - `PARENT` - List the asset's parent asset.
    rest_operation list_associated_assets, "ListAssociatedAssets", ::AWS::IoTSiteWise::ListAssociatedAssetsRequest, ::AWS::IoTSiteWise::ListAssociatedAssetsResponse, "GET", "/assets/{assetId}/hierarchies", path_shape: "ListAssociatedAssetsRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of bulk import job requests. For more
    # information, see [List bulk import jobs
    # (CLI)](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/ListBulkImportJobs.html)
    # in the *IoT SiteWise User Guide*.
    rest_operation list_bulk_import_jobs, "ListBulkImportJobs", ::AWS::IoTSiteWise::ListBulkImportJobsRequest, ::AWS::IoTSiteWise::ListBulkImportJobsResponse, "GET", "/jobs",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Retrieves a paginated list of composition relationships for an asset
    # model of type `COMPONENT_MODEL`.
    rest_operation list_composition_relationships, "ListCompositionRelationships", ::AWS::IoTSiteWise::ListCompositionRelationshipsRequest, ::AWS::IoTSiteWise::ListCompositionRelationshipsResponse, "GET", "/asset-models/{assetModelId}/composition-relationships", path_shape: "ListCompositionRelationshipsRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Lists all data binding usages for computation models. This allows to
    # identify where specific data bindings are being utilized across the
    # computation models. This track dependencies between data sources and
    # computation models.
    rest_operation list_computation_model_data_binding_usages, "ListComputationModelDataBindingUsages", ::AWS::IoTSiteWise::ListComputationModelDataBindingUsagesRequest, ::AWS::IoTSiteWise::ListComputationModelDataBindingUsagesResponse, "POST", "/computation-models/data-binding-usages",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException],
      host_prefix: "api."

    # Lists all distinct resources that are resolved from the executed
    # actions of the computation model.
    rest_operation list_computation_model_resolve_to_resources, "ListComputationModelResolveToResources", ::AWS::IoTSiteWise::ListComputationModelResolveToResourcesRequest, ::AWS::IoTSiteWise::ListComputationModelResolveToResourcesResponse, "GET", "/computation-models/{computationModelId}/resolve-to-resources", path_shape: "ListComputationModelResolveToResourcesRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of summaries of all computation models.
    rest_operation list_computation_models, "ListComputationModels", ::AWS::IoTSiteWise::ListComputationModelsRequest, ::AWS::IoTSiteWise::ListComputationModelsResponse, "GET", "/computation-models",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of dashboards for an IoT SiteWise Monitor
    # project.
    rest_operation list_dashboards, "ListDashboards", ::AWS::IoTSiteWise::ListDashboardsRequest, ::AWS::IoTSiteWise::ListDashboardsResponse, "GET", "/dashboards",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException],
      host_prefix: "monitor."

    # Retrieves a paginated list of data segment relationships for a session
    # dataset. Use this operation to find the curated datasets that
    # reference data segments of the specified session dataset. Use the
    # `nextToken` parameter to retrieve additional results.
    rest_operation list_dataset_data_segment_relationships, "ListDatasetDataSegmentRelationships", ::AWS::IoTSiteWise::ListDatasetDataSegmentRelationshipsRequest, ::AWS::IoTSiteWise::ListDatasetDataSegmentRelationshipsResponse, "GET", "/datasets/{datasetId}/data-segment-relationships", path_shape: "ListDatasetDataSegmentRelationshipsRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of data segments associated with a dataset.
    # Use the `nextToken` parameter to retrieve additional results.
    rest_operation list_dataset_data_segments, "ListDatasetDataSegments", ::AWS::IoTSiteWise::ListDatasetDataSegmentsRequest, ::AWS::IoTSiteWise::ListDatasetDataSegmentsResponse, "GET", "/datasets/{datasetId}/data-segments", path_shape: "ListDatasetDataSegmentsRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of dataset export jobs for a workspace.
    rest_operation list_dataset_export_jobs, "ListDatasetExportJobs", ::AWS::IoTSiteWise::ListDatasetExportJobsRequest, ::AWS::IoTSiteWise::ListDatasetExportJobsResponse, "GET", "/workspaces/{workspaceName}/dataset-export-jobs", path_shape: "ListDatasetExportJobsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Retrieves a paginated list of datasets for a specific target resource.
    rest_operation list_datasets, "ListDatasets", ::AWS::IoTSiteWise::ListDatasetsRequest, ::AWS::IoTSiteWise::ListDatasetsResponse, "GET", "/datasets",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Lists enrichment jobs within a workspace with optional filtering and
    # pagination. Results are ordered by createdAt timestamp descending
    # (newest first).
    #
    # Filtering
    #
    # Combine filters to narrow results:
    #
    # - **datasetId**: Filter by dataset
    # - **propertyAlias** OR **timeSeriesId**: Filter by time series
    #   (specify one, not both)
    # - **status**: Filter by job status (e.g., RUNNING to find active jobs)
    # - **jobType**: Filter by enrichment type (currently only
    #   EVENT_DETECTION)
    # - **startDate** and **endDate**: Filter by job creation time range
    #
    # Important Constraints
    #
    # - You must specify either propertyAlias OR timeSeriesId, but not both
    # - Attempting to specify both results in an InvalidRequestException
    # - Date filters use ISO 8601 format
    # - startDate is exclusive, endDate is inclusive
    #
    # Pagination
    #
    # The operation returns up to maxResults jobs per page (default 50). If
    # more results exist, the response includes a nextToken. Submit this
    # token in a subsequent request to retrieve the next page.
    #
    # Common Use Cases
    #
    # - Find all running jobs: Filter by status=RUNNING
    # - List recent jobs for a dataset: Filter by datasetId with optional
    #   date range
    # - Monitor jobs for a specific sensor: Filter by propertyAlias or
    #   timeSeriesId
    # - Track all event detection jobs: Filter by jobType=EVENT_DETECTION
    #
    # Performance
    #
    # Performance is optimal when filtering by supported fields (datasetId,
    # propertyAlias, timeSeriesId, status, jobType).
    rest_operation list_enrichment_jobs, "ListEnrichmentJobs", ::AWS::IoTSiteWise::ListEnrichmentJobsRequest, ::AWS::IoTSiteWise::ListEnrichmentJobsResponse, "GET", "/workspaces/{workspaceName}/enrichment-jobs", path_shape: "ListEnrichmentJobsRequest",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Retrieves a paginated list of summaries of all executions.
    rest_operation list_executions, "ListExecutions", ::AWS::IoTSiteWise::ListExecutionsRequest, ::AWS::IoTSiteWise::ListExecutionsResponse, "GET", "/executions",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of gateways.
    rest_operation list_gateways, "ListGateways", ::AWS::IoTSiteWise::ListGatewaysRequest, ::AWS::IoTSiteWise::ListGatewaysResponse, "GET", "/20200301/gateways",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of asset models that have a specific
    # interface asset model applied to them.
    rest_operation list_interface_relationships, "ListInterfaceRelationships", ::AWS::IoTSiteWise::ListInterfaceRelationshipsRequest, ::AWS::IoTSiteWise::ListInterfaceRelationshipsResponse, "GET", "/interface/{interfaceAssetModelId}/asset-models", path_shape: "ListInterfaceRelationshipsRequest",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Lists pipeline executions for a specific pipeline in a workspace.
    # Supports filtering by state and time range. State can be combined with
    # either startTime or endTime filters. Time range filters are grouped:
    # use startTime filters (startTimeAfter, startTimeBefore) or endTime
    # filters (endTimeAfter, endTimeBefore), but not both. Combining
    # startTime and endTime filters returns an InvalidRequestException.
    # Note: endTime filters only return executions in terminal states, as
    # in-progress executions have no endTime.
    rest_operation list_pipeline_executions, "ListPipelineExecutions", ::AWS::IoTSiteWise::ListPipelineExecutionsRequest, ::AWS::IoTSiteWise::ListPipelineExecutionsResponse, "GET", "/workspaces/{workspaceName}/pipelines/{pipelineName}/executions", path_shape: "ListPipelineExecutionsRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Lists pipelines in a workspace. To get complete details about a
    # pipeline, use
    # [DescribePipeline](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribePipeline.html).
    rest_operation list_pipelines, "ListPipelines", ::AWS::IoTSiteWise::ListPipelinesRequest, ::AWS::IoTSiteWise::ListPipelinesResponse, "GET", "/workspaces/{workspaceName}/pipelines", path_shape: "ListPipelinesRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of IoT SiteWise Monitor portals.
    rest_operation list_portals, "ListPortals", ::AWS::IoTSiteWise::ListPortalsRequest, ::AWS::IoTSiteWise::ListPortalsResponse, "GET", "/portals",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException],
      host_prefix: "monitor."

    # Retrieves a paginated list of assets associated with an IoT SiteWise
    # Monitor project.
    rest_operation list_project_assets, "ListProjectAssets", ::AWS::IoTSiteWise::ListProjectAssetsRequest, ::AWS::IoTSiteWise::ListProjectAssetsResponse, "GET", "/projects/{projectId}/assets", path_shape: "ListProjectAssetsRequest",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException],
      host_prefix: "monitor."

    # Retrieves a paginated list of projects for an IoT SiteWise Monitor
    # portal.
    rest_operation list_projects, "ListProjects", ::AWS::IoTSiteWise::ListProjectsRequest, ::AWS::IoTSiteWise::ListProjectsResponse, "GET", "/projects",
      errors: [InternalFailureException, InvalidRequestException, ThrottlingException],
      host_prefix: "monitor."

    # Retrieves a paginated list of queries for a workspace.
    rest_operation list_queries, "ListQueries", ::AWS::IoTSiteWise::ListQueriesRequest, ::AWS::IoTSiteWise::ListQueriesResponse, "GET", "/workspaces/{workspaceName}/queries", path_shape: "ListQueriesRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data."

    # Lists the searches in a workspace, most recently started first.
    # Results can be narrowed with optional filters (status, search type,
    # group, and started-at time range) and are paginated: when `nextToken`
    # is present, pass it on a subsequent call to retrieve the next page.
    rest_operation list_searches, "ListSearches", ::AWS::IoTSiteWise::ListSearchesRequest, ::AWS::IoTSiteWise::ListSearchesResponse, "POST", "/workspaces/{workspaceName}/searches/list", path_shape: "ListSearchesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true},
      host_prefix: "data."

    # Retrieves the list of tags for an IoT SiteWise resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IoTSiteWise::ListTagsForResourceRequest, ::AWS::IoTSiteWise::ListTagsForResourceResponse, "GET", "/tags",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnauthorizedException],
      host_prefix: "api."

    # Lists tasks in a workspace. To get complete details about a task, use
    # [DescribeTask](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribeTask.html).
    rest_operation list_tasks, "ListTasks", ::AWS::IoTSiteWise::ListTasksRequest, ::AWS::IoTSiteWise::ListTasksResponse, "GET", "/workspaces/{workspaceName}/tasks", path_shape: "ListTasksRequest",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of time series (data streams).
    rest_operation list_time_series, "ListTimeSeries", ::AWS::IoTSiteWise::ListTimeSeriesRequest, ::AWS::IoTSiteWise::ListTimeSeriesResponse, "GET", "/timeseries",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Retrieves a paginated list of workspaces. Use the `nextToken`
    # parameter to retrieve additional results.
    rest_operation list_workspaces, "ListWorkspaces", ::AWS::IoTSiteWise::ListWorkspacesRequest, ::AWS::IoTSiteWise::ListWorkspacesResponse, "GET", "/workspaces",
      errors: [AccessDeniedException, InternalFailureException, InvalidRequestException, ThrottlingException],
      host_prefix: "api."

    # Creates or updates an interface relationship between an asset model
    # and an interface asset model. This operation applies an interface to
    # an asset model.
    rest_operation put_asset_model_interface_relationship, "PutAssetModelInterfaceRelationship", ::AWS::IoTSiteWise::PutAssetModelInterfaceRelationshipRequest, ::AWS::IoTSiteWise::PutAssetModelInterfaceRelationshipResponse, "PUT", "/asset-models/{assetModelId}/interface/{interfaceAssetModelId}/asset-model-interface-relationship", path_shape: "PutAssetModelInterfaceRelationshipRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Sets the default encryption configuration for the Amazon Web Services
    # account. For more information, see [Key
    # management](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/key-management.html)
    # in the *IoT SiteWise User Guide*.
    rest_operation put_default_encryption_configuration, "PutDefaultEncryptionConfiguration", ::AWS::IoTSiteWise::PutDefaultEncryptionConfigurationRequest, ::AWS::IoTSiteWise::PutDefaultEncryptionConfigurationResponse, "POST", "/configuration/account/encryption",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Sets logging options for IoT SiteWise.
    rest_operation put_logging_options, "PutLoggingOptions", ::AWS::IoTSiteWise::PutLoggingOptionsRequest, ::AWS::IoTSiteWise::PutLoggingOptionsResponse, "PUT", "/logging",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Configures storage settings for IoT SiteWise.
    rest_operation put_storage_configuration, "PutStorageConfiguration", ::AWS::IoTSiteWise::PutStorageConfigurationRequest, ::AWS::IoTSiteWise::PutStorageConfigurationResponse, "POST", "/configuration/account/storage",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Re-runs the failed compute nodes of a pipeline execution in place, on
    # the same pipeline execution. Compute nodes that succeeded are not
    # re-run, and compute nodes that were blocked by a failure run after
    # their parents succeed. The execution keeps its inputs.
    #
    # When computeNodeNames is omitted, every compute node that is FAILED at
    # the time of the call is re-run. When computeNodeNames is provided,
    # only the named compute nodes are re-run. In both cases the pipeline
    # execution can be FAILED or RUNNING.
    #
    # A FAILED pipeline execution can be re-driven only while its retained
    # artifacts have not expired or been deleted. Calling it on an execution
    # in any state other than FAILED or RUNNING returns a conflict error.
    # Calling it on a FAILED execution whose retained artifacts have
    # expired, are being deleted or have been deleted returns a conflict
    # error. Calling it when no compute node is FAILED, or when a named
    # compute node is not FAILED (for example, because it is already being
    # re-run), returns a conflict error. This operation is asynchronous; use
    # DescribePipelineExecution to see the execution status.
    rest_operation redrive_pipeline_execution, "RedrivePipelineExecution", ::AWS::IoTSiteWise::RedrivePipelineExecutionRequest, ::AWS::IoTSiteWise::RedrivePipelineExecutionResponse, "POST", "/workspaces/{workspaceName}/pipelines/{pipelineName}/executions/{pipelineExecutionId}/redrive", path_shape: "RedrivePipelineExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data.",
      idempotency_token: true

    # Starts execution of a pipeline in the specified workspace. Each
    # compute node runs according to the DAG dependency order defined in the
    # pipeline. Nodes without dependencies start immediately, while
    # dependent nodes wait for all upstream nodes to complete successfully.
    #
    # You can provide runtime environment variable overrides that take the
    # highest priority in the environment variable hierarchy, without
    # modifying the pipeline definition.
    rest_operation start_pipeline_execution, "StartPipelineExecution", ::AWS::IoTSiteWise::StartPipelineExecutionRequest, ::AWS::IoTSiteWise::StartPipelineExecutionResponse, "POST", "/workspaces/{workspaceName}/pipelines/{pipelineName}/executions", path_shape: "StartPipelineExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data.",
      idempotency_token: true

    # Starts an asynchronous SQL query against workspace telemetry,
    # annotations, data segment, and dataset data.
    rest_operation start_query, "StartQuery", ::AWS::IoTSiteWise::StartQueryRequest, ::AWS::IoTSiteWise::StartQueryResponse, "POST", "/workspaces/{workspaceName}/queries", path_shape: "StartQueryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data.",
      idempotency_token: true

    # Starts an asynchronous search over the data in a workspace. The search
    # runs in the background; the response returns immediately with a
    # `searchId` and an initial status of `QUEUED`. Use `DescribeSearch` to
    # poll for completion and `GetSearchResults` to retrieve the results
    # once the search reaches `SUCCEEDED`. The request is idempotent on
    # `clientToken`: repeating a call with the same token returns the
    # original search instead of starting a new one.
    rest_operation start_search, "StartSearch", ::AWS::IoTSiteWise::StartSearchRequest, ::AWS::IoTSiteWise::StartSearchResponse, "POST", "/workspaces/{workspaceName}/searches", path_shape: "StartSearchRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "data.",
      idempotency_token: true

    # Adds tags to an IoT SiteWise resource. If a tag already exists for the
    # resource, this operation updates the tag's value.
    rest_operation tag_resource, "TagResource", ::AWS::IoTSiteWise::TagResourceRequest, ::AWS::IoTSiteWise::TagResourceResponse, "POST", "/tags",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException, TooManyTagsException, UnauthorizedException],
      host_prefix: "api."

    # Removes a tag from an IoT SiteWise resource.
    rest_operation untag_resource, "UntagResource", ::AWS::IoTSiteWise::UntagResourceRequest, ::AWS::IoTSiteWise::UntagResourceResponse, "DELETE", "/tags",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException, UnauthorizedException],
      host_prefix: "api."

    # **Important:**
    #
    # The IoT SiteWise Monitor feature will no longer be open to new
    # customers starting November 7, 2025. If you would like to use the IoT
    # SiteWise Monitor feature, sign up prior to that date. Existing
    # customers can continue to use the service as normal. For more
    # information, see [IoT SiteWise Monitor availability
    # change](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html).
    #
    # Updates an existing access policy that specifies an identity's access
    # to an IoT SiteWise Monitor portal or project resource.
    rest_operation update_access_policy, "UpdateAccessPolicy", ::AWS::IoTSiteWise::UpdateAccessPolicyRequest, ::AWS::IoTSiteWise::UpdateAccessPolicyResponse, "PUT", "/access-policies/{accessPolicyId}", path_shape: "UpdateAccessPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Updates an asset's name. For more information, see [Updating assets
    # and
    # models](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/update-assets-and-models.html)
    # in the *IoT SiteWise User Guide*.
    rest_operation update_asset, "UpdateAsset", ::AWS::IoTSiteWise::UpdateAssetRequest, ::AWS::IoTSiteWise::UpdateAssetResponse, "PUT", "/assets/{assetId}", path_shape: "UpdateAssetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Updates an asset model and all of the assets that were created from
    # the model. Each asset created from the model inherits the updated
    # asset model's property and hierarchy definitions. For more
    # information, see [Updating assets and
    # models](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/update-assets-and-models.html)
    # in the *IoT SiteWise User Guide*.
    #
    # **Important:**
    #
    # If you remove a property from an asset model, IoT SiteWise deletes all
    # previous data for that property. You can’t change the type or data
    # type of an existing property.
    #
    # To replace an existing asset model property with a new one with the
    # same `name`, do the following:
    #
    # - Submit an `UpdateAssetModel` request with the entire existing
    #   property removed.
    # - Submit a second `UpdateAssetModel` request that includes the new
    #   property. The new asset property will have the same `name` as the
    #   previous one and IoT SiteWise will generate a new unique `id`.
    rest_operation update_asset_model, "UpdateAssetModel", ::AWS::IoTSiteWise::UpdateAssetModelRequest, ::AWS::IoTSiteWise::UpdateAssetModelResponse, "PUT", "/asset-models/{assetModelId}", path_shape: "UpdateAssetModelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, PreconditionFailedException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Updates a composite model and all of the assets that were created from
    # the model. Each asset created from the model inherits the updated
    # asset model's property and hierarchy definitions. For more
    # information, see [Updating assets and
    # models](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/update-assets-and-models.html)
    # in the *IoT SiteWise User Guide*.
    #
    # **Important:**
    #
    # If you remove a property from a composite asset model, IoT SiteWise
    # deletes all previous data for that property. You can’t change the
    # type or data type of an existing property.
    #
    # To replace an existing composite asset model property with a new one
    # with the same `name`, do the following:
    #
    # - Submit an `UpdateAssetModelCompositeModel` request with the entire
    #   existing property removed.
    # - Submit a second `UpdateAssetModelCompositeModel` request that
    #   includes the new property. The new asset property will have the same
    #   `name` as the previous one and IoT SiteWise will generate a new
    #   unique `id`.
    rest_operation update_asset_model_composite_model, "UpdateAssetModelCompositeModel", ::AWS::IoTSiteWise::UpdateAssetModelCompositeModelRequest, ::AWS::IoTSiteWise::UpdateAssetModelCompositeModelResponse, "PUT", "/asset-models/{assetModelId}/composite-models/{assetModelCompositeModelId}", path_shape: "UpdateAssetModelCompositeModelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, PreconditionFailedException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Updates an asset property's alias and notification state.
    #
    # **Important:**
    #
    # This operation overwrites the property's existing alias and
    # notification state. To keep your existing property's alias or
    # notification state, you must include the existing values in the
    # UpdateAssetProperty request. For more information, see
    # [DescribeAssetProperty](https://docs.aws.amazon.com/iot-sitewise/latest/APIReference/API_DescribeAssetProperty.html).
    rest_operation update_asset_property, "UpdateAssetProperty", ::AWS::IoTSiteWise::UpdateAssetPropertyRequest, nil, "PUT", "/assets/{assetId}/properties/{propertyId}", return_type: Nil, path_shape: "UpdateAssetPropertyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Updates the computation model.
    rest_operation update_computation_model, "UpdateComputationModel", ::AWS::IoTSiteWise::UpdateComputationModelRequest, ::AWS::IoTSiteWise::UpdateComputationModelResponse, "POST", "/computation-models/{computationModelId}", path_shape: "UpdateComputationModelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # **Important:**
    #
    # The IoT SiteWise Monitor feature will no longer be open to new
    # customers starting November 7, 2025. If you would like to use the IoT
    # SiteWise Monitor feature, sign up prior to that date. Existing
    # customers can continue to use the service as normal. For more
    # information, see [IoT SiteWise Monitor availability
    # change](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html).
    #
    # Updates an IoT SiteWise Monitor dashboard.
    rest_operation update_dashboard, "UpdateDashboard", ::AWS::IoTSiteWise::UpdateDashboardRequest, ::AWS::IoTSiteWise::UpdateDashboardResponse, "PUT", "/dashboards/{dashboardId}", path_shape: "UpdateDashboardRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Updates a dataset.
    rest_operation update_dataset, "UpdateDataset", ::AWS::IoTSiteWise::UpdateDatasetRequest, ::AWS::IoTSiteWise::UpdateDatasetResponse, "PUT", "/datasets/{datasetId}", path_shape: "UpdateDatasetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceAlreadyExistsException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    # Updates a gateway's name.
    rest_operation update_gateway, "UpdateGateway", ::AWS::IoTSiteWise::UpdateGatewayRequest, nil, "PUT", "/20200301/gateways/{gatewayId}", return_type: Nil, path_shape: "UpdateGatewayRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Updates a gateway capability configuration or defines a new capability
    # configuration. Each gateway capability defines data sources for a
    # gateway.
    #
    # Important workflow notes:
    #
    # Each gateway capability defines data sources for a gateway. This is
    # the namespace of the gateway capability.
    #
    # . The namespace follows the format `service:capability:version`,
    # where:
    #
    # - `service` - The service providing the capability, or `iotsitewise`.
    # - `capability` - The specific capability type. Options include:
    #   `opcuacollector` for the OPC UA data source collector, or
    #   `publisher` for data publisher capability.
    # - `version` - The version number of the capability. Option include `2`
    #   for Classic streams, V2 gateways, and `3` for MQTT-enabled, V3
    #   gateways.
    #
    # After updating a capability configuration, the sync status becomes
    # `OUT_OF_SYNC` until the gateway processes the configuration.Use
    # `DescribeGatewayCapabilityConfiguration` to check the sync status and
    # verify the configuration was applied.
    #
    # A gateway can have multiple capability configurations with different
    # namespaces.
    rest_operation update_gateway_capability_configuration, "UpdateGatewayCapabilityConfiguration", ::AWS::IoTSiteWise::UpdateGatewayCapabilityConfigurationRequest, ::AWS::IoTSiteWise::UpdateGatewayCapabilityConfigurationResponse, "POST", "/20200301/gateways/{gatewayId}/capability", path_shape: "UpdateGatewayCapabilityConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Updates an existing pipeline in the specified workspace. Only the
    # fields provided in the request are updated; fields not included in the
    # request are preserved unchanged. You can update the pipeline
    # description, environment variables, and the list of compute nodes
    # independently.
    rest_operation update_pipeline, "UpdatePipeline", ::AWS::IoTSiteWise::UpdatePipelineRequest, ::AWS::IoTSiteWise::UpdatePipelineResponse, "PUT", "/workspaces/{workspaceName}/pipelines/{pipelineName}", path_shape: "UpdatePipelineRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # **Important:**
    #
    # The IoT SiteWise Monitor feature will no longer be open to new
    # customers starting November 7, 2025. If you would like to use the IoT
    # SiteWise Monitor feature, sign up prior to that date. Existing
    # customers can continue to use the service as normal. For more
    # information, see [IoT SiteWise Monitor availability
    # change](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html).
    #
    # Updates an IoT SiteWise Monitor portal.
    rest_operation update_portal, "UpdatePortal", ::AWS::IoTSiteWise::UpdatePortalRequest, ::AWS::IoTSiteWise::UpdatePortalResponse, "PUT", "/portals/{portalId}", path_shape: "UpdatePortalRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # **Important:**
    #
    # The IoT SiteWise Monitor feature will no longer be open to new
    # customers starting November 7, 2025. If you would like to use the IoT
    # SiteWise Monitor feature, sign up prior to that date. Existing
    # customers can continue to use the service as normal. For more
    # information, see [IoT SiteWise Monitor availability
    # change](https://docs.aws.amazon.com/iot-sitewise/latest/appguide/iotsitewise-monitor-availability-change.html).
    #
    # Updates an IoT SiteWise Monitor project.
    rest_operation update_project, "UpdateProject", ::AWS::IoTSiteWise::UpdateProjectRequest, ::AWS::IoTSiteWise::UpdateProjectResponse, "PUT", "/projects/{projectId}", path_shape: "UpdateProjectRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "monitor.",
      idempotency_token: true

    # Updates an existing task in the specified workspace. Only the fields
    # provided in the request are updated; fields not included in the
    # request are preserved unchanged.
    rest_operation update_task, "UpdateTask", ::AWS::IoTSiteWise::UpdateTaskRequest, ::AWS::IoTSiteWise::UpdateTaskResponse, "PUT", "/workspaces/{workspaceName}/tasks/{taskName}", path_shape: "UpdateTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api."

    # Updates a workspace. You can update only workspaces in the `ACTIVE` or
    # `FAILED` state. Fields that you omit from the request are left
    # unchanged. To recover a workspace in the `FAILED` state, call this
    # operation and supply its encryption configuration again.
    rest_operation update_workspace, "UpdateWorkspace", ::AWS::IoTSiteWise::UpdateWorkspaceRequest, ::AWS::IoTSiteWise::UpdateWorkspaceResponse, "PUT", "/workspaces/{workspaceName}", path_shape: "UpdateWorkspaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictingOperationException, InternalFailureException, InvalidRequestException, ResourceNotFoundException, ThrottlingException],
      host_prefix: "api.",
      idempotency_token: true

    def batch_get_asset_property_aggregates_pages(input : BatchGetAssetPropertyAggregatesRequest) : ::Iterator(BatchGetAssetPropertyAggregatesResponse)
      Paginators::BatchGetAssetPropertyAggregates.new(self, input)
    end

    define_kwargs_overload(:batch_get_asset_property_aggregates_pages, BatchGetAssetPropertyAggregatesRequest, ::Iterator(BatchGetAssetPropertyAggregatesResponse))

    def batch_get_asset_property_value_pages(input : BatchGetAssetPropertyValueRequest) : ::Iterator(BatchGetAssetPropertyValueResponse)
      Paginators::BatchGetAssetPropertyValue.new(self, input)
    end

    define_kwargs_overload(:batch_get_asset_property_value_pages, BatchGetAssetPropertyValueRequest, ::Iterator(BatchGetAssetPropertyValueResponse))

    def batch_get_asset_property_value_history_pages(input : BatchGetAssetPropertyValueHistoryRequest) : ::Iterator(BatchGetAssetPropertyValueHistoryResponse)
      Paginators::BatchGetAssetPropertyValueHistory.new(self, input)
    end

    define_kwargs_overload(:batch_get_asset_property_value_history_pages, BatchGetAssetPropertyValueHistoryRequest, ::Iterator(BatchGetAssetPropertyValueHistoryResponse))

    def describe_pipeline_execution_pages(input : DescribePipelineExecutionRequest) : ::Iterator(DescribePipelineExecutionResponse)
      Paginators::DescribePipelineExecution.new(self, input)
    end

    define_kwargs_overload(:describe_pipeline_execution_pages, DescribePipelineExecutionRequest, ::Iterator(DescribePipelineExecutionResponse))

    def describe_pipeline_execution_each_item(input : DescribePipelineExecutionRequest) : ::Iterator(ComputeNodeExecutionDetails)
      describe_pipeline_execution_pages(input).flat_map do |page|
        page.compute_node_execution_details || ::Array(ComputeNodeExecutionDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_pipeline_execution_each_item, DescribePipelineExecutionRequest, ::Iterator(ComputeNodeExecutionDetails))

    def execute_query_pages(input : ExecuteQueryRequest) : ::Iterator(ExecuteQueryResponse)
      Paginators::ExecuteQuery.new(self, input)
    end

    define_kwargs_overload(:execute_query_pages, ExecuteQueryRequest, ::Iterator(ExecuteQueryResponse))

    def execute_query_each_item(input : ExecuteQueryRequest) : ::Iterator(Row)
      execute_query_pages(input).flat_map do |page|
        page.rows || ::Array(Row?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:execute_query_each_item, ExecuteQueryRequest, ::Iterator(Row))

    def get_asset_property_aggregates_pages(input : GetAssetPropertyAggregatesRequest) : ::Iterator(GetAssetPropertyAggregatesResponse)
      Paginators::GetAssetPropertyAggregates.new(self, input)
    end

    define_kwargs_overload(:get_asset_property_aggregates_pages, GetAssetPropertyAggregatesRequest, ::Iterator(GetAssetPropertyAggregatesResponse))

    def get_asset_property_aggregates_each_item(input : GetAssetPropertyAggregatesRequest) : ::Iterator(AggregatedValue)
      get_asset_property_aggregates_pages(input).flat_map do |page|
        page.aggregated_values || ::Array(AggregatedValue?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_asset_property_aggregates_each_item, GetAssetPropertyAggregatesRequest, ::Iterator(AggregatedValue))

    def get_asset_property_value_history_pages(input : GetAssetPropertyValueHistoryRequest) : ::Iterator(GetAssetPropertyValueHistoryResponse)
      Paginators::GetAssetPropertyValueHistory.new(self, input)
    end

    define_kwargs_overload(:get_asset_property_value_history_pages, GetAssetPropertyValueHistoryRequest, ::Iterator(GetAssetPropertyValueHistoryResponse))

    def get_asset_property_value_history_each_item(input : GetAssetPropertyValueHistoryRequest) : ::Iterator(AssetPropertyValue)
      get_asset_property_value_history_pages(input).flat_map do |page|
        page.asset_property_value_history || ::Array(AssetPropertyValue?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_asset_property_value_history_each_item, GetAssetPropertyValueHistoryRequest, ::Iterator(AssetPropertyValue))

    def get_interpolated_asset_property_values_pages(input : GetInterpolatedAssetPropertyValuesRequest) : ::Iterator(GetInterpolatedAssetPropertyValuesResponse)
      Paginators::GetInterpolatedAssetPropertyValues.new(self, input)
    end

    define_kwargs_overload(:get_interpolated_asset_property_values_pages, GetInterpolatedAssetPropertyValuesRequest, ::Iterator(GetInterpolatedAssetPropertyValuesResponse))

    def get_interpolated_asset_property_values_each_item(input : GetInterpolatedAssetPropertyValuesRequest) : ::Iterator(InterpolatedAssetPropertyValue)
      get_interpolated_asset_property_values_pages(input).flat_map do |page|
        page.interpolated_asset_property_values || ::Array(InterpolatedAssetPropertyValue?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_interpolated_asset_property_values_each_item, GetInterpolatedAssetPropertyValuesRequest, ::Iterator(InterpolatedAssetPropertyValue))

    def get_query_results_pages(input : GetQueryResultsRequest) : ::Iterator(GetQueryResultsResponse)
      Paginators::GetQueryResults.new(self, input)
    end

    define_kwargs_overload(:get_query_results_pages, GetQueryResultsRequest, ::Iterator(GetQueryResultsResponse))

    def get_query_results_each_item(input : GetQueryResultsRequest) : ::Iterator(::Array(::String?))
      get_query_results_pages(input).flat_map do |page|
        page.rows || ::Array(::Array(::String?)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_query_results_each_item, GetQueryResultsRequest, ::Iterator(::Array(::String?)))

    def get_search_results_pages(input : GetSearchResultsRequest) : ::Iterator(GetSearchResultsResponse)
      Paginators::GetSearchResults.new(self, input)
    end

    define_kwargs_overload(:get_search_results_pages, GetSearchResultsRequest, ::Iterator(GetSearchResultsResponse))

    def get_search_results_each_item(input : GetSearchResultsRequest) : ::Iterator(SearchResult)
      get_search_results_pages(input).flat_map do |page|
        page.search_results || ::Array(SearchResult?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_search_results_each_item, GetSearchResultsRequest, ::Iterator(SearchResult))

    def list_access_policies_pages(input : ListAccessPoliciesRequest) : ::Iterator(ListAccessPoliciesResponse)
      Paginators::ListAccessPolicies.new(self, input)
    end

    define_kwargs_overload(:list_access_policies_pages, ListAccessPoliciesRequest, ::Iterator(ListAccessPoliciesResponse))

    def list_access_policies_each_item(input : ListAccessPoliciesRequest) : ::Iterator(AccessPolicySummary)
      list_access_policies_pages(input).flat_map do |page|
        page.access_policy_summaries || ::Array(AccessPolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_policies_each_item, ListAccessPoliciesRequest, ::Iterator(AccessPolicySummary))

    def list_actions_pages(input : ListActionsRequest) : ::Iterator(ListActionsResponse)
      Paginators::ListActions.new(self, input)
    end

    define_kwargs_overload(:list_actions_pages, ListActionsRequest, ::Iterator(ListActionsResponse))

    def list_actions_each_item(input : ListActionsRequest) : ::Iterator(ActionSummary)
      list_actions_pages(input).flat_map do |page|
        page.action_summaries || ::Array(ActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_actions_each_item, ListActionsRequest, ::Iterator(ActionSummary))

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.applications || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_asset_model_composite_models_pages(input : ListAssetModelCompositeModelsRequest) : ::Iterator(ListAssetModelCompositeModelsResponse)
      Paginators::ListAssetModelCompositeModels.new(self, input)
    end

    define_kwargs_overload(:list_asset_model_composite_models_pages, ListAssetModelCompositeModelsRequest, ::Iterator(ListAssetModelCompositeModelsResponse))

    def list_asset_model_composite_models_each_item(input : ListAssetModelCompositeModelsRequest) : ::Iterator(AssetModelCompositeModelSummary)
      list_asset_model_composite_models_pages(input).flat_map do |page|
        page.asset_model_composite_model_summaries || ::Array(AssetModelCompositeModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_model_composite_models_each_item, ListAssetModelCompositeModelsRequest, ::Iterator(AssetModelCompositeModelSummary))

    def list_asset_model_properties_pages(input : ListAssetModelPropertiesRequest) : ::Iterator(ListAssetModelPropertiesResponse)
      Paginators::ListAssetModelProperties.new(self, input)
    end

    define_kwargs_overload(:list_asset_model_properties_pages, ListAssetModelPropertiesRequest, ::Iterator(ListAssetModelPropertiesResponse))

    def list_asset_model_properties_each_item(input : ListAssetModelPropertiesRequest) : ::Iterator(AssetModelPropertySummary)
      list_asset_model_properties_pages(input).flat_map do |page|
        page.asset_model_property_summaries || ::Array(AssetModelPropertySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_model_properties_each_item, ListAssetModelPropertiesRequest, ::Iterator(AssetModelPropertySummary))

    def list_asset_models_pages(input : ListAssetModelsRequest) : ::Iterator(ListAssetModelsResponse)
      Paginators::ListAssetModels.new(self, input)
    end

    define_kwargs_overload(:list_asset_models_pages, ListAssetModelsRequest, ::Iterator(ListAssetModelsResponse))

    def list_asset_models_each_item(input : ListAssetModelsRequest) : ::Iterator(AssetModelSummary)
      list_asset_models_pages(input).flat_map do |page|
        page.asset_model_summaries || ::Array(AssetModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_models_each_item, ListAssetModelsRequest, ::Iterator(AssetModelSummary))

    def list_asset_properties_pages(input : ListAssetPropertiesRequest) : ::Iterator(ListAssetPropertiesResponse)
      Paginators::ListAssetProperties.new(self, input)
    end

    define_kwargs_overload(:list_asset_properties_pages, ListAssetPropertiesRequest, ::Iterator(ListAssetPropertiesResponse))

    def list_asset_properties_each_item(input : ListAssetPropertiesRequest) : ::Iterator(AssetPropertySummary)
      list_asset_properties_pages(input).flat_map do |page|
        page.asset_property_summaries || ::Array(AssetPropertySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_properties_each_item, ListAssetPropertiesRequest, ::Iterator(AssetPropertySummary))

    def list_asset_relationships_pages(input : ListAssetRelationshipsRequest) : ::Iterator(ListAssetRelationshipsResponse)
      Paginators::ListAssetRelationships.new(self, input)
    end

    define_kwargs_overload(:list_asset_relationships_pages, ListAssetRelationshipsRequest, ::Iterator(ListAssetRelationshipsResponse))

    def list_asset_relationships_each_item(input : ListAssetRelationshipsRequest) : ::Iterator(AssetRelationshipSummary)
      list_asset_relationships_pages(input).flat_map do |page|
        page.asset_relationship_summaries || ::Array(AssetRelationshipSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_relationships_each_item, ListAssetRelationshipsRequest, ::Iterator(AssetRelationshipSummary))

    def list_assets_pages(input : ListAssetsRequest) : ::Iterator(ListAssetsResponse)
      Paginators::ListAssets.new(self, input)
    end

    define_kwargs_overload(:list_assets_pages, ListAssetsRequest, ::Iterator(ListAssetsResponse))

    def list_assets_each_item(input : ListAssetsRequest) : ::Iterator(AssetSummary)
      list_assets_pages(input).flat_map do |page|
        page.asset_summaries || ::Array(AssetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assets_each_item, ListAssetsRequest, ::Iterator(AssetSummary))

    def list_associated_assets_pages(input : ListAssociatedAssetsRequest) : ::Iterator(ListAssociatedAssetsResponse)
      Paginators::ListAssociatedAssets.new(self, input)
    end

    define_kwargs_overload(:list_associated_assets_pages, ListAssociatedAssetsRequest, ::Iterator(ListAssociatedAssetsResponse))

    def list_associated_assets_each_item(input : ListAssociatedAssetsRequest) : ::Iterator(AssociatedAssetsSummary)
      list_associated_assets_pages(input).flat_map do |page|
        page.asset_summaries || ::Array(AssociatedAssetsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associated_assets_each_item, ListAssociatedAssetsRequest, ::Iterator(AssociatedAssetsSummary))

    def list_bulk_import_jobs_pages(input : ListBulkImportJobsRequest) : ::Iterator(ListBulkImportJobsResponse)
      Paginators::ListBulkImportJobs.new(self, input)
    end

    define_kwargs_overload(:list_bulk_import_jobs_pages, ListBulkImportJobsRequest, ::Iterator(ListBulkImportJobsResponse))

    def list_bulk_import_jobs_each_item(input : ListBulkImportJobsRequest) : ::Iterator(JobSummary)
      list_bulk_import_jobs_pages(input).flat_map do |page|
        page.job_summaries || ::Array(JobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bulk_import_jobs_each_item, ListBulkImportJobsRequest, ::Iterator(JobSummary))

    def list_composition_relationships_pages(input : ListCompositionRelationshipsRequest) : ::Iterator(ListCompositionRelationshipsResponse)
      Paginators::ListCompositionRelationships.new(self, input)
    end

    define_kwargs_overload(:list_composition_relationships_pages, ListCompositionRelationshipsRequest, ::Iterator(ListCompositionRelationshipsResponse))

    def list_composition_relationships_each_item(input : ListCompositionRelationshipsRequest) : ::Iterator(CompositionRelationshipSummary)
      list_composition_relationships_pages(input).flat_map do |page|
        page.composition_relationship_summaries || ::Array(CompositionRelationshipSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_composition_relationships_each_item, ListCompositionRelationshipsRequest, ::Iterator(CompositionRelationshipSummary))

    def list_computation_model_data_binding_usages_pages(input : ListComputationModelDataBindingUsagesRequest) : ::Iterator(ListComputationModelDataBindingUsagesResponse)
      Paginators::ListComputationModelDataBindingUsages.new(self, input)
    end

    define_kwargs_overload(:list_computation_model_data_binding_usages_pages, ListComputationModelDataBindingUsagesRequest, ::Iterator(ListComputationModelDataBindingUsagesResponse))

    def list_computation_model_data_binding_usages_each_item(input : ListComputationModelDataBindingUsagesRequest) : ::Iterator(ComputationModelDataBindingUsageSummary)
      list_computation_model_data_binding_usages_pages(input).flat_map do |page|
        page.data_binding_usage_summaries || ::Array(ComputationModelDataBindingUsageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_computation_model_data_binding_usages_each_item, ListComputationModelDataBindingUsagesRequest, ::Iterator(ComputationModelDataBindingUsageSummary))

    def list_computation_model_resolve_to_resources_pages(input : ListComputationModelResolveToResourcesRequest) : ::Iterator(ListComputationModelResolveToResourcesResponse)
      Paginators::ListComputationModelResolveToResources.new(self, input)
    end

    define_kwargs_overload(:list_computation_model_resolve_to_resources_pages, ListComputationModelResolveToResourcesRequest, ::Iterator(ListComputationModelResolveToResourcesResponse))

    def list_computation_model_resolve_to_resources_each_item(input : ListComputationModelResolveToResourcesRequest) : ::Iterator(ComputationModelResolveToResourceSummary)
      list_computation_model_resolve_to_resources_pages(input).flat_map do |page|
        page.computation_model_resolve_to_resource_summaries || ::Array(ComputationModelResolveToResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_computation_model_resolve_to_resources_each_item, ListComputationModelResolveToResourcesRequest, ::Iterator(ComputationModelResolveToResourceSummary))

    def list_computation_models_pages(input : ListComputationModelsRequest) : ::Iterator(ListComputationModelsResponse)
      Paginators::ListComputationModels.new(self, input)
    end

    define_kwargs_overload(:list_computation_models_pages, ListComputationModelsRequest, ::Iterator(ListComputationModelsResponse))

    def list_computation_models_each_item(input : ListComputationModelsRequest) : ::Iterator(ComputationModelSummary)
      list_computation_models_pages(input).flat_map do |page|
        page.computation_model_summaries || ::Array(ComputationModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_computation_models_each_item, ListComputationModelsRequest, ::Iterator(ComputationModelSummary))

    def list_dashboards_pages(input : ListDashboardsRequest) : ::Iterator(ListDashboardsResponse)
      Paginators::ListDashboards.new(self, input)
    end

    define_kwargs_overload(:list_dashboards_pages, ListDashboardsRequest, ::Iterator(ListDashboardsResponse))

    def list_dashboards_each_item(input : ListDashboardsRequest) : ::Iterator(DashboardSummary)
      list_dashboards_pages(input).flat_map do |page|
        page.dashboard_summaries || ::Array(DashboardSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dashboards_each_item, ListDashboardsRequest, ::Iterator(DashboardSummary))

    def list_dataset_data_segment_relationships_pages(input : ListDatasetDataSegmentRelationshipsRequest) : ::Iterator(ListDatasetDataSegmentRelationshipsResponse)
      Paginators::ListDatasetDataSegmentRelationships.new(self, input)
    end

    define_kwargs_overload(:list_dataset_data_segment_relationships_pages, ListDatasetDataSegmentRelationshipsRequest, ::Iterator(ListDatasetDataSegmentRelationshipsResponse))

    def list_dataset_data_segment_relationships_each_item(input : ListDatasetDataSegmentRelationshipsRequest) : ::Iterator(DataSegmentRelationshipSummary)
      list_dataset_data_segment_relationships_pages(input).flat_map do |page|
        page.data_segment_relationship_summaries || ::Array(DataSegmentRelationshipSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_data_segment_relationships_each_item, ListDatasetDataSegmentRelationshipsRequest, ::Iterator(DataSegmentRelationshipSummary))

    def list_dataset_data_segments_pages(input : ListDatasetDataSegmentsRequest) : ::Iterator(ListDatasetDataSegmentsResponse)
      Paginators::ListDatasetDataSegments.new(self, input)
    end

    define_kwargs_overload(:list_dataset_data_segments_pages, ListDatasetDataSegmentsRequest, ::Iterator(ListDatasetDataSegmentsResponse))

    def list_dataset_data_segments_each_item(input : ListDatasetDataSegmentsRequest) : ::Iterator(DataSegmentSummary)
      list_dataset_data_segments_pages(input).flat_map do |page|
        page.data_segments || ::Array(DataSegmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_data_segments_each_item, ListDatasetDataSegmentsRequest, ::Iterator(DataSegmentSummary))

    def list_dataset_export_jobs_pages(input : ListDatasetExportJobsRequest) : ::Iterator(ListDatasetExportJobsResponse)
      Paginators::ListDatasetExportJobs.new(self, input)
    end

    define_kwargs_overload(:list_dataset_export_jobs_pages, ListDatasetExportJobsRequest, ::Iterator(ListDatasetExportJobsResponse))

    def list_dataset_export_jobs_each_item(input : ListDatasetExportJobsRequest) : ::Iterator(ExportJobSummary)
      list_dataset_export_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(ExportJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dataset_export_jobs_each_item, ListDatasetExportJobsRequest, ::Iterator(ExportJobSummary))

    def list_datasets_pages(input : ListDatasetsRequest) : ::Iterator(ListDatasetsResponse)
      Paginators::ListDatasets.new(self, input)
    end

    define_kwargs_overload(:list_datasets_pages, ListDatasetsRequest, ::Iterator(ListDatasetsResponse))

    def list_datasets_each_item(input : ListDatasetsRequest) : ::Iterator(DatasetSummary)
      list_datasets_pages(input).flat_map do |page|
        page.dataset_summaries || ::Array(DatasetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_datasets_each_item, ListDatasetsRequest, ::Iterator(DatasetSummary))

    def list_enrichment_jobs_pages(input : ListEnrichmentJobsRequest) : ::Iterator(ListEnrichmentJobsResponse)
      Paginators::ListEnrichmentJobs.new(self, input)
    end

    define_kwargs_overload(:list_enrichment_jobs_pages, ListEnrichmentJobsRequest, ::Iterator(ListEnrichmentJobsResponse))

    def list_enrichment_jobs_each_item(input : ListEnrichmentJobsRequest) : ::Iterator(EnrichmentJobSummary)
      list_enrichment_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(EnrichmentJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_enrichment_jobs_each_item, ListEnrichmentJobsRequest, ::Iterator(EnrichmentJobSummary))

    def list_executions_pages(input : ListExecutionsRequest) : ::Iterator(ListExecutionsResponse)
      Paginators::ListExecutions.new(self, input)
    end

    define_kwargs_overload(:list_executions_pages, ListExecutionsRequest, ::Iterator(ListExecutionsResponse))

    def list_executions_each_item(input : ListExecutionsRequest) : ::Iterator(ExecutionSummary)
      list_executions_pages(input).flat_map do |page|
        page.execution_summaries || ::Array(ExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_executions_each_item, ListExecutionsRequest, ::Iterator(ExecutionSummary))

    def list_gateways_pages(input : ListGatewaysRequest) : ::Iterator(ListGatewaysResponse)
      Paginators::ListGateways.new(self, input)
    end

    define_kwargs_overload(:list_gateways_pages, ListGatewaysRequest, ::Iterator(ListGatewaysResponse))

    def list_gateways_each_item(input : ListGatewaysRequest) : ::Iterator(GatewaySummary)
      list_gateways_pages(input).flat_map do |page|
        page.gateway_summaries || ::Array(GatewaySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_gateways_each_item, ListGatewaysRequest, ::Iterator(GatewaySummary))

    def list_interface_relationships_pages(input : ListInterfaceRelationshipsRequest) : ::Iterator(ListInterfaceRelationshipsResponse)
      Paginators::ListInterfaceRelationships.new(self, input)
    end

    define_kwargs_overload(:list_interface_relationships_pages, ListInterfaceRelationshipsRequest, ::Iterator(ListInterfaceRelationshipsResponse))

    def list_interface_relationships_each_item(input : ListInterfaceRelationshipsRequest) : ::Iterator(InterfaceRelationshipSummary)
      list_interface_relationships_pages(input).flat_map do |page|
        page.interface_relationship_summaries || ::Array(InterfaceRelationshipSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_interface_relationships_each_item, ListInterfaceRelationshipsRequest, ::Iterator(InterfaceRelationshipSummary))

    def list_pipeline_executions_pages(input : ListPipelineExecutionsRequest) : ::Iterator(ListPipelineExecutionsResponse)
      Paginators::ListPipelineExecutions.new(self, input)
    end

    define_kwargs_overload(:list_pipeline_executions_pages, ListPipelineExecutionsRequest, ::Iterator(ListPipelineExecutionsResponse))

    def list_pipeline_executions_each_item(input : ListPipelineExecutionsRequest) : ::Iterator(PipelineExecutionSummary)
      list_pipeline_executions_pages(input).flat_map do |page|
        page.pipeline_execution_summaries || ::Array(PipelineExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipeline_executions_each_item, ListPipelineExecutionsRequest, ::Iterator(PipelineExecutionSummary))

    def list_pipelines_pages(input : ListPipelinesRequest) : ::Iterator(ListPipelinesResponse)
      Paginators::ListPipelines.new(self, input)
    end

    define_kwargs_overload(:list_pipelines_pages, ListPipelinesRequest, ::Iterator(ListPipelinesResponse))

    def list_pipelines_each_item(input : ListPipelinesRequest) : ::Iterator(PipelineSummary)
      list_pipelines_pages(input).flat_map do |page|
        page.pipeline_summaries || ::Array(PipelineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pipelines_each_item, ListPipelinesRequest, ::Iterator(PipelineSummary))

    def list_portals_pages(input : ListPortalsRequest) : ::Iterator(ListPortalsResponse)
      Paginators::ListPortals.new(self, input)
    end

    define_kwargs_overload(:list_portals_pages, ListPortalsRequest, ::Iterator(ListPortalsResponse))

    def list_portals_each_item(input : ListPortalsRequest) : ::Iterator(PortalSummary)
      list_portals_pages(input).flat_map do |page|
        page.portal_summaries || ::Array(PortalSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_portals_each_item, ListPortalsRequest, ::Iterator(PortalSummary))

    def list_project_assets_pages(input : ListProjectAssetsRequest) : ::Iterator(ListProjectAssetsResponse)
      Paginators::ListProjectAssets.new(self, input)
    end

    define_kwargs_overload(:list_project_assets_pages, ListProjectAssetsRequest, ::Iterator(ListProjectAssetsResponse))

    def list_project_assets_each_item(input : ListProjectAssetsRequest) : ::Iterator(::String)
      list_project_assets_pages(input).flat_map do |page|
        page.asset_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_project_assets_each_item, ListProjectAssetsRequest, ::Iterator(::String))

    def list_projects_pages(input : ListProjectsRequest) : ::Iterator(ListProjectsResponse)
      Paginators::ListProjects.new(self, input)
    end

    define_kwargs_overload(:list_projects_pages, ListProjectsRequest, ::Iterator(ListProjectsResponse))

    def list_projects_each_item(input : ListProjectsRequest) : ::Iterator(ProjectSummary)
      list_projects_pages(input).flat_map do |page|
        page.project_summaries || ::Array(ProjectSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_projects_each_item, ListProjectsRequest, ::Iterator(ProjectSummary))

    def list_queries_pages(input : ListQueriesRequest) : ::Iterator(ListQueriesResponse)
      Paginators::ListQueries.new(self, input)
    end

    define_kwargs_overload(:list_queries_pages, ListQueriesRequest, ::Iterator(ListQueriesResponse))

    def list_queries_each_item(input : ListQueriesRequest) : ::Iterator(QuerySummary)
      list_queries_pages(input).flat_map do |page|
        page.queries || ::Array(QuerySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queries_each_item, ListQueriesRequest, ::Iterator(QuerySummary))

    def list_searches_pages(input : ListSearchesRequest) : ::Iterator(ListSearchesResponse)
      Paginators::ListSearches.new(self, input)
    end

    define_kwargs_overload(:list_searches_pages, ListSearchesRequest, ::Iterator(ListSearchesResponse))

    def list_searches_each_item(input : ListSearchesRequest) : ::Iterator(SearchSummary)
      list_searches_pages(input).flat_map do |page|
        page.search_summaries || ::Array(SearchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_searches_each_item, ListSearchesRequest, ::Iterator(SearchSummary))

    def list_tasks_pages(input : ListTasksRequest) : ::Iterator(ListTasksResponse)
      Paginators::ListTasks.new(self, input)
    end

    define_kwargs_overload(:list_tasks_pages, ListTasksRequest, ::Iterator(ListTasksResponse))

    def list_tasks_each_item(input : ListTasksRequest) : ::Iterator(TaskSummary)
      list_tasks_pages(input).flat_map do |page|
        page.task_summaries || ::Array(TaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tasks_each_item, ListTasksRequest, ::Iterator(TaskSummary))

    def list_time_series_pages(input : ListTimeSeriesRequest) : ::Iterator(ListTimeSeriesResponse)
      Paginators::ListTimeSeries.new(self, input)
    end

    define_kwargs_overload(:list_time_series_pages, ListTimeSeriesRequest, ::Iterator(ListTimeSeriesResponse))

    def list_time_series_each_item(input : ListTimeSeriesRequest) : ::Iterator(TimeSeriesSummary)
      list_time_series_pages(input).flat_map do |page|
        page.time_series_summaries || ::Array(TimeSeriesSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_time_series_each_item, ListTimeSeriesRequest, ::Iterator(TimeSeriesSummary))

    def list_workspaces_pages(input : ListWorkspacesRequest) : ::Iterator(ListWorkspacesResponse)
      Paginators::ListWorkspaces.new(self, input)
    end

    define_kwargs_overload(:list_workspaces_pages, ListWorkspacesRequest, ::Iterator(ListWorkspacesResponse))

    def list_workspaces_each_item(input : ListWorkspacesRequest) : ::Iterator(WorkspaceSummary)
      list_workspaces_pages(input).flat_map do |page|
        page.workspace_summaries || ::Array(WorkspaceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workspaces_each_item, ListWorkspacesRequest, ::Iterator(WorkspaceSummary))

    def wait_until_asset_active(input : DescribeAssetRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeAssetResponse
      AWS::Waiters.poll(
        waiter_name: "AssetActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAssetResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_asset(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.asset_status).try(&.state).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.asset_status).try(&.state).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(DescribeAssetResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_asset_active, DescribeAssetRequest, DescribeAssetResponse)

    def wait_until_asset_not_exists(input : DescribeAssetRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "AssetNotExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAssetResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_asset(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_asset_not_exists, DescribeAssetRequest, ::Nil)

    def wait_until_asset_model_active(input : DescribeAssetModelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeAssetModelResponse
      AWS::Waiters.poll(
        waiter_name: "AssetModelActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAssetModelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_asset_model(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.asset_model_status).try(&.state).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.asset_model_status).try(&.state).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(DescribeAssetModelResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_asset_model_active, DescribeAssetModelRequest, DescribeAssetModelResponse)

    def wait_until_asset_model_not_exists(input : DescribeAssetModelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "AssetModelNotExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeAssetModelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_asset_model(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_asset_model_not_exists, DescribeAssetModelRequest, ::Nil)

    def wait_until_portal_active(input : DescribePortalRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribePortalResponse
      AWS::Waiters.poll(
        waiter_name: "PortalActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribePortalResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_portal(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.portal_status).try(&.state).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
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
      end.as(DescribePortalResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_portal_active, DescribePortalRequest, DescribePortalResponse)

    def wait_until_portal_not_exists(input : DescribePortalRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "PortalNotExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 3.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribePortalResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_portal(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_portal_not_exists, DescribePortalRequest, ::Nil)
    OPERATIONS = {
      {name: :associate_assets, input: AssociateAssetsRequest, output: Nil, kind: :request},
      {name: :associate_time_series_to_asset_property, input: AssociateTimeSeriesToAssetPropertyRequest, output: Nil, kind: :request},
      {name: :batch_associate_data_segments_to_dataset, input: BatchAssociateDataSegmentsToDatasetRequest, output: BatchAssociateDataSegmentsToDatasetResponse, kind: :request},
      {name: :batch_associate_project_assets, input: BatchAssociateProjectAssetsRequest, output: BatchAssociateProjectAssetsResponse, kind: :request},
      {name: :batch_delete_dataset_data_segments, input: BatchDeleteDatasetDataSegmentsRequest, output: BatchDeleteDatasetDataSegmentsResponse, kind: :request},
      {name: :batch_disassociate_data_segments_from_dataset, input: BatchDisassociateDataSegmentsFromDatasetRequest, output: BatchDisassociateDataSegmentsFromDatasetResponse, kind: :request},
      {name: :batch_disassociate_project_assets, input: BatchDisassociateProjectAssetsRequest, output: BatchDisassociateProjectAssetsResponse, kind: :request},
      {name: :batch_get_asset_property_aggregates, input: BatchGetAssetPropertyAggregatesRequest, output: BatchGetAssetPropertyAggregatesResponse, kind: :request},
      {name: :batch_get_asset_property_value, input: BatchGetAssetPropertyValueRequest, output: BatchGetAssetPropertyValueResponse, kind: :request},
      {name: :batch_get_asset_property_value_history, input: BatchGetAssetPropertyValueHistoryRequest, output: BatchGetAssetPropertyValueHistoryResponse, kind: :request},
      {name: :batch_put_asset_property_value, input: BatchPutAssetPropertyValueRequest, output: BatchPutAssetPropertyValueResponse, kind: :request},
      {name: :cancel_enrichment_job, input: CancelEnrichmentJobRequest, output: CancelEnrichmentJobResponse, kind: :request},
      {name: :cancel_pipeline_execution, input: CancelPipelineExecutionRequest, output: CancelPipelineExecutionResponse, kind: :request},
      {name: :cancel_query, input: CancelQueryRequest, output: CancelQueryResponse, kind: :request},
      {name: :create_access_policy, input: CreateAccessPolicyRequest, output: CreateAccessPolicyResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_asset, input: CreateAssetRequest, output: CreateAssetResponse, kind: :request},
      {name: :create_asset_model, input: CreateAssetModelRequest, output: CreateAssetModelResponse, kind: :request},
      {name: :create_asset_model_composite_model, input: CreateAssetModelCompositeModelRequest, output: CreateAssetModelCompositeModelResponse, kind: :request},
      {name: :create_bulk_import_job, input: CreateBulkImportJobRequest, output: CreateBulkImportJobResponse, kind: :request},
      {name: :create_computation_model, input: CreateComputationModelRequest, output: CreateComputationModelResponse, kind: :request},
      {name: :create_dashboard, input: CreateDashboardRequest, output: CreateDashboardResponse, kind: :request},
      {name: :create_dataset, input: CreateDatasetRequest, output: CreateDatasetResponse, kind: :request},
      {name: :create_dataset_export_job, input: CreateDatasetExportJobRequest, output: CreateDatasetExportJobResponse, kind: :request},
      {name: :create_enrichment_job, input: CreateEnrichmentJobRequest, output: CreateEnrichmentJobResponse, kind: :request},
      {name: :create_gateway, input: CreateGatewayRequest, output: CreateGatewayResponse, kind: :request},
      {name: :create_pipeline, input: CreatePipelineRequest, output: CreatePipelineResponse, kind: :request},
      {name: :create_portal, input: CreatePortalRequest, output: CreatePortalResponse, kind: :request},
      {name: :create_project, input: CreateProjectRequest, output: CreateProjectResponse, kind: :request},
      {name: :create_task, input: CreateTaskRequest, output: CreateTaskResponse, kind: :request},
      {name: :create_workspace, input: CreateWorkspaceRequest, output: CreateWorkspaceResponse, kind: :request},
      {name: :delete_access_policy, input: DeleteAccessPolicyRequest, output: DeleteAccessPolicyResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :delete_asset, input: DeleteAssetRequest, output: DeleteAssetResponse, kind: :request},
      {name: :delete_asset_model, input: DeleteAssetModelRequest, output: DeleteAssetModelResponse, kind: :request},
      {name: :delete_asset_model_composite_model, input: DeleteAssetModelCompositeModelRequest, output: DeleteAssetModelCompositeModelResponse, kind: :request},
      {name: :delete_asset_model_interface_relationship, input: DeleteAssetModelInterfaceRelationshipRequest, output: DeleteAssetModelInterfaceRelationshipResponse, kind: :request},
      {name: :delete_computation_model, input: DeleteComputationModelRequest, output: DeleteComputationModelResponse, kind: :request},
      {name: :delete_dashboard, input: DeleteDashboardRequest, output: DeleteDashboardResponse, kind: :request},
      {name: :delete_dataset, input: DeleteDatasetRequest, output: DeleteDatasetResponse, kind: :request},
      {name: :delete_gateway, input: DeleteGatewayRequest, output: Nil, kind: :request},
      {name: :delete_pipeline, input: DeletePipelineRequest, output: DeletePipelineResponse, kind: :request},
      {name: :delete_pipeline_execution_artifacts, input: DeletePipelineExecutionArtifactsRequest, output: DeletePipelineExecutionArtifactsResponse, kind: :request},
      {name: :delete_portal, input: DeletePortalRequest, output: DeletePortalResponse, kind: :request},
      {name: :delete_project, input: DeleteProjectRequest, output: DeleteProjectResponse, kind: :request},
      {name: :delete_task, input: DeleteTaskRequest, output: DeleteTaskResponse, kind: :request},
      {name: :delete_time_series, input: DeleteTimeSeriesRequest, output: Nil, kind: :request},
      {name: :delete_workspace, input: DeleteWorkspaceRequest, output: DeleteWorkspaceResponse, kind: :request},
      {name: :describe_access_policy, input: DescribeAccessPolicyRequest, output: DescribeAccessPolicyResponse, kind: :request},
      {name: :describe_action, input: DescribeActionRequest, output: DescribeActionResponse, kind: :request},
      {name: :describe_application, input: DescribeApplicationRequest, output: DescribeApplicationResponse, kind: :request},
      {name: :describe_asset, input: DescribeAssetRequest, output: DescribeAssetResponse, kind: :request},
      {name: :describe_asset_composite_model, input: DescribeAssetCompositeModelRequest, output: DescribeAssetCompositeModelResponse, kind: :request},
      {name: :describe_asset_model, input: DescribeAssetModelRequest, output: DescribeAssetModelResponse, kind: :request},
      {name: :describe_asset_model_composite_model, input: DescribeAssetModelCompositeModelRequest, output: DescribeAssetModelCompositeModelResponse, kind: :request},
      {name: :describe_asset_model_interface_relationship, input: DescribeAssetModelInterfaceRelationshipRequest, output: DescribeAssetModelInterfaceRelationshipResponse, kind: :request},
      {name: :describe_asset_property, input: DescribeAssetPropertyRequest, output: DescribeAssetPropertyResponse, kind: :request},
      {name: :describe_bulk_import_job, input: DescribeBulkImportJobRequest, output: DescribeBulkImportJobResponse, kind: :request},
      {name: :describe_computation_model, input: DescribeComputationModelRequest, output: DescribeComputationModelResponse, kind: :request},
      {name: :describe_computation_model_execution_summary, input: DescribeComputationModelExecutionSummaryRequest, output: DescribeComputationModelExecutionSummaryResponse, kind: :request},
      {name: :describe_dashboard, input: DescribeDashboardRequest, output: DescribeDashboardResponse, kind: :request},
      {name: :describe_dataset, input: DescribeDatasetRequest, output: DescribeDatasetResponse, kind: :request},
      {name: :describe_dataset_export_job, input: DescribeDatasetExportJobRequest, output: DescribeDatasetExportJobResponse, kind: :request},
      {name: :describe_default_encryption_configuration, input: DescribeDefaultEncryptionConfigurationRequest, output: DescribeDefaultEncryptionConfigurationResponse, kind: :request},
      {name: :describe_enrichment_job, input: DescribeEnrichmentJobRequest, output: DescribeEnrichmentJobResponse, kind: :request},
      {name: :describe_execution, input: DescribeExecutionRequest, output: DescribeExecutionResponse, kind: :request},
      {name: :describe_gateway, input: DescribeGatewayRequest, output: DescribeGatewayResponse, kind: :request},
      {name: :describe_gateway_capability_configuration, input: DescribeGatewayCapabilityConfigurationRequest, output: DescribeGatewayCapabilityConfigurationResponse, kind: :request},
      {name: :describe_logging_options, input: DescribeLoggingOptionsRequest, output: DescribeLoggingOptionsResponse, kind: :request},
      {name: :describe_pipeline, input: DescribePipelineRequest, output: DescribePipelineResponse, kind: :request},
      {name: :describe_pipeline_execution, input: DescribePipelineExecutionRequest, output: DescribePipelineExecutionResponse, kind: :request},
      {name: :describe_portal, input: DescribePortalRequest, output: DescribePortalResponse, kind: :request},
      {name: :describe_project, input: DescribeProjectRequest, output: DescribeProjectResponse, kind: :request},
      {name: :describe_query, input: DescribeQueryRequest, output: DescribeQueryResponse, kind: :request},
      {name: :describe_search, input: DescribeSearchRequest, output: DescribeSearchResponse, kind: :request},
      {name: :describe_storage_configuration, input: DescribeStorageConfigurationRequest, output: DescribeStorageConfigurationResponse, kind: :request},
      {name: :describe_task, input: DescribeTaskRequest, output: DescribeTaskResponse, kind: :request},
      {name: :describe_time_series, input: DescribeTimeSeriesRequest, output: DescribeTimeSeriesResponse, kind: :request},
      {name: :describe_workspace, input: DescribeWorkspaceRequest, output: DescribeWorkspaceResponse, kind: :request},
      {name: :disassociate_assets, input: DisassociateAssetsRequest, output: Nil, kind: :request},
      {name: :disassociate_time_series_from_asset_property, input: DisassociateTimeSeriesFromAssetPropertyRequest, output: Nil, kind: :request},
      {name: :execute_action, input: ExecuteActionRequest, output: ExecuteActionResponse, kind: :request},
      {name: :execute_query, input: ExecuteQueryRequest, output: ExecuteQueryResponse, kind: :request},
      {name: :get_asset_property_aggregates, input: GetAssetPropertyAggregatesRequest, output: GetAssetPropertyAggregatesResponse, kind: :request},
      {name: :get_asset_property_value, input: GetAssetPropertyValueRequest, output: GetAssetPropertyValueResponse, kind: :request},
      {name: :get_asset_property_value_history, input: GetAssetPropertyValueHistoryRequest, output: GetAssetPropertyValueHistoryResponse, kind: :request},
      {name: :get_capture_data, input: GetCaptureDataRequest, output: GetCaptureDataResponse, kind: :request},
      {name: :get_interpolated_asset_property_values, input: GetInterpolatedAssetPropertyValuesRequest, output: GetInterpolatedAssetPropertyValuesResponse, kind: :request},
      {name: :get_query_results, input: GetQueryResultsRequest, output: GetQueryResultsResponse, kind: :request},
      {name: :get_search_results, input: GetSearchResultsRequest, output: GetSearchResultsResponse, kind: :request},
      {name: :invoke_assistant, input: InvokeAssistantRequest, output: InvokeAssistantResponse, kind: :event_stream},
      {name: :list_access_policies, input: ListAccessPoliciesRequest, output: ListAccessPoliciesResponse, kind: :request},
      {name: :list_actions, input: ListActionsRequest, output: ListActionsResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_asset_model_composite_models, input: ListAssetModelCompositeModelsRequest, output: ListAssetModelCompositeModelsResponse, kind: :request},
      {name: :list_asset_model_properties, input: ListAssetModelPropertiesRequest, output: ListAssetModelPropertiesResponse, kind: :request},
      {name: :list_asset_models, input: ListAssetModelsRequest, output: ListAssetModelsResponse, kind: :request},
      {name: :list_asset_properties, input: ListAssetPropertiesRequest, output: ListAssetPropertiesResponse, kind: :request},
      {name: :list_asset_relationships, input: ListAssetRelationshipsRequest, output: ListAssetRelationshipsResponse, kind: :request},
      {name: :list_assets, input: ListAssetsRequest, output: ListAssetsResponse, kind: :request},
      {name: :list_associated_assets, input: ListAssociatedAssetsRequest, output: ListAssociatedAssetsResponse, kind: :request},
      {name: :list_bulk_import_jobs, input: ListBulkImportJobsRequest, output: ListBulkImportJobsResponse, kind: :request},
      {name: :list_composition_relationships, input: ListCompositionRelationshipsRequest, output: ListCompositionRelationshipsResponse, kind: :request},
      {name: :list_computation_model_data_binding_usages, input: ListComputationModelDataBindingUsagesRequest, output: ListComputationModelDataBindingUsagesResponse, kind: :request},
      {name: :list_computation_model_resolve_to_resources, input: ListComputationModelResolveToResourcesRequest, output: ListComputationModelResolveToResourcesResponse, kind: :request},
      {name: :list_computation_models, input: ListComputationModelsRequest, output: ListComputationModelsResponse, kind: :request},
      {name: :list_dashboards, input: ListDashboardsRequest, output: ListDashboardsResponse, kind: :request},
      {name: :list_dataset_data_segment_relationships, input: ListDatasetDataSegmentRelationshipsRequest, output: ListDatasetDataSegmentRelationshipsResponse, kind: :request},
      {name: :list_dataset_data_segments, input: ListDatasetDataSegmentsRequest, output: ListDatasetDataSegmentsResponse, kind: :request},
      {name: :list_dataset_export_jobs, input: ListDatasetExportJobsRequest, output: ListDatasetExportJobsResponse, kind: :request},
      {name: :list_datasets, input: ListDatasetsRequest, output: ListDatasetsResponse, kind: :request},
      {name: :list_enrichment_jobs, input: ListEnrichmentJobsRequest, output: ListEnrichmentJobsResponse, kind: :request},
      {name: :list_executions, input: ListExecutionsRequest, output: ListExecutionsResponse, kind: :request},
      {name: :list_gateways, input: ListGatewaysRequest, output: ListGatewaysResponse, kind: :request},
      {name: :list_interface_relationships, input: ListInterfaceRelationshipsRequest, output: ListInterfaceRelationshipsResponse, kind: :request},
      {name: :list_pipeline_executions, input: ListPipelineExecutionsRequest, output: ListPipelineExecutionsResponse, kind: :request},
      {name: :list_pipelines, input: ListPipelinesRequest, output: ListPipelinesResponse, kind: :request},
      {name: :list_portals, input: ListPortalsRequest, output: ListPortalsResponse, kind: :request},
      {name: :list_project_assets, input: ListProjectAssetsRequest, output: ListProjectAssetsResponse, kind: :request},
      {name: :list_projects, input: ListProjectsRequest, output: ListProjectsResponse, kind: :request},
      {name: :list_queries, input: ListQueriesRequest, output: ListQueriesResponse, kind: :request},
      {name: :list_searches, input: ListSearchesRequest, output: ListSearchesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_tasks, input: ListTasksRequest, output: ListTasksResponse, kind: :request},
      {name: :list_time_series, input: ListTimeSeriesRequest, output: ListTimeSeriesResponse, kind: :request},
      {name: :list_workspaces, input: ListWorkspacesRequest, output: ListWorkspacesResponse, kind: :request},
      {name: :put_asset_model_interface_relationship, input: PutAssetModelInterfaceRelationshipRequest, output: PutAssetModelInterfaceRelationshipResponse, kind: :request},
      {name: :put_default_encryption_configuration, input: PutDefaultEncryptionConfigurationRequest, output: PutDefaultEncryptionConfigurationResponse, kind: :request},
      {name: :put_logging_options, input: PutLoggingOptionsRequest, output: PutLoggingOptionsResponse, kind: :request},
      {name: :put_storage_configuration, input: PutStorageConfigurationRequest, output: PutStorageConfigurationResponse, kind: :request},
      {name: :redrive_pipeline_execution, input: RedrivePipelineExecutionRequest, output: RedrivePipelineExecutionResponse, kind: :request},
      {name: :start_pipeline_execution, input: StartPipelineExecutionRequest, output: StartPipelineExecutionResponse, kind: :request},
      {name: :start_query, input: StartQueryRequest, output: StartQueryResponse, kind: :request},
      {name: :start_search, input: StartSearchRequest, output: StartSearchResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_access_policy, input: UpdateAccessPolicyRequest, output: UpdateAccessPolicyResponse, kind: :request},
      {name: :update_asset, input: UpdateAssetRequest, output: UpdateAssetResponse, kind: :request},
      {name: :update_asset_model, input: UpdateAssetModelRequest, output: UpdateAssetModelResponse, kind: :request},
      {name: :update_asset_model_composite_model, input: UpdateAssetModelCompositeModelRequest, output: UpdateAssetModelCompositeModelResponse, kind: :request},
      {name: :update_asset_property, input: UpdateAssetPropertyRequest, output: Nil, kind: :request},
      {name: :update_computation_model, input: UpdateComputationModelRequest, output: UpdateComputationModelResponse, kind: :request},
      {name: :update_dashboard, input: UpdateDashboardRequest, output: UpdateDashboardResponse, kind: :request},
      {name: :update_dataset, input: UpdateDatasetRequest, output: UpdateDatasetResponse, kind: :request},
      {name: :update_gateway, input: UpdateGatewayRequest, output: Nil, kind: :request},
      {name: :update_gateway_capability_configuration, input: UpdateGatewayCapabilityConfigurationRequest, output: UpdateGatewayCapabilityConfigurationResponse, kind: :request},
      {name: :update_pipeline, input: UpdatePipelineRequest, output: UpdatePipelineResponse, kind: :request},
      {name: :update_portal, input: UpdatePortalRequest, output: UpdatePortalResponse, kind: :request},
      {name: :update_project, input: UpdateProjectRequest, output: UpdateProjectResponse, kind: :request},
      {name: :update_task, input: UpdateTaskRequest, output: UpdateTaskResponse, kind: :request},
      {name: :update_workspace, input: UpdateWorkspaceRequest, output: UpdateWorkspaceResponse, kind: :request},
    }
  end
end
