require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LookoutEquipment
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSLookoutEquipmentFrontendService", "lookoutequipment", "1.0", config, sdk_id: "LookoutEquipment")
    end

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Creates a container for a collection of data being ingested for
    # analysis. The dataset contains the metadata describing where the data
    # is and what the data actually looks like. For example, it contains the
    # location of the data source, the data schema, and other information. A
    # dataset also contains any tags associated with the ingested data.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation create_dataset, "CreateDataset", ::AWS::LookoutEquipment::CreateDatasetRequest, ::AWS::LookoutEquipment::CreateDatasetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Creates a scheduled inference. Scheduling an inference is setting up a
    # continuous real-time inference plan to analyze new measurement data.
    # When setting up the schedule, you provide an S3 bucket location for
    # the input data, assign it a delimiter between separate entries in the
    # data, set an offset delay if desired, and set the frequency of
    # inferencing. You must also provide an S3 bucket location for the
    # output data.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation create_inference_scheduler, "CreateInferenceScheduler", ::AWS::LookoutEquipment::CreateInferenceSchedulerRequest, ::AWS::LookoutEquipment::CreateInferenceSchedulerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Creates a label for an event.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation create_label, "CreateLabel", ::AWS::LookoutEquipment::CreateLabelRequest, ::AWS::LookoutEquipment::CreateLabelResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Creates a group of labels.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation create_label_group, "CreateLabelGroup", ::AWS::LookoutEquipment::CreateLabelGroupRequest, ::AWS::LookoutEquipment::CreateLabelGroupResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Creates a machine learning model for data inference.
    #
    # A machine-learning (ML) model is a mathematical model that finds
    # patterns in your data. In Amazon Lookout for Equipment, the model
    # learns the patterns of normal behavior and detects abnormal behavior
    # that could be potential equipment failure (or maintenance events). The
    # models are made by analyzing normal data and abnormalities in machine
    # behavior that have already occurred.
    #
    # Your model is trained using a portion of the data from your dataset
    # and uses that data to learn patterns of normal behavior and abnormal
    # patterns that lead to equipment failure. Another portion of the data
    # is used to evaluate the model's accuracy.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation create_model, "CreateModel", ::AWS::LookoutEquipment::CreateModelRequest, ::AWS::LookoutEquipment::CreateModelResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Creates a retraining scheduler on the specified model.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation create_retraining_scheduler, "CreateRetrainingScheduler", ::AWS::LookoutEquipment::CreateRetrainingSchedulerRequest, ::AWS::LookoutEquipment::CreateRetrainingSchedulerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Deletes a dataset and associated artifacts. The operation will check
    # to see if any inference scheduler or data ingestion job is currently
    # using the dataset, and if there isn't, the dataset, its metadata, and
    # any associated data stored in S3 will be deleted. This does not affect
    # any models that used this dataset for training and evaluation, but
    # does prevent it from being used in the future.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation delete_dataset, "DeleteDataset", ::AWS::LookoutEquipment::DeleteDatasetRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Deletes an inference scheduler that has been set up. Prior inference
    # results will not be deleted.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation delete_inference_scheduler, "DeleteInferenceScheduler", ::AWS::LookoutEquipment::DeleteInferenceSchedulerRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Deletes a label.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation delete_label, "DeleteLabel", ::AWS::LookoutEquipment::DeleteLabelRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Deletes a group of labels.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation delete_label_group, "DeleteLabelGroup", ::AWS::LookoutEquipment::DeleteLabelGroupRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Deletes a machine learning model currently available for Amazon
    # Lookout for Equipment. This will prevent it from being used with an
    # inference scheduler, even one that is already set up.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation delete_model, "DeleteModel", ::AWS::LookoutEquipment::DeleteModelRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Deletes the resource policy attached to the resource.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::LookoutEquipment::DeleteResourcePolicyRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Deletes a retraining scheduler from a model. The retraining scheduler
    # must be in the `STOPPED` status.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation delete_retraining_scheduler, "DeleteRetrainingScheduler", ::AWS::LookoutEquipment::DeleteRetrainingSchedulerRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Provides information on a specific data ingestion job such as creation
    # time, dataset ARN, and status.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation describe_data_ingestion_job, "DescribeDataIngestionJob", ::AWS::LookoutEquipment::DescribeDataIngestionJobRequest, ::AWS::LookoutEquipment::DescribeDataIngestionJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Provides a JSON description of the data in each time series dataset,
    # including names, column names, and data types.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation describe_dataset, "DescribeDataset", ::AWS::LookoutEquipment::DescribeDatasetRequest, ::AWS::LookoutEquipment::DescribeDatasetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Specifies information about the inference scheduler being used,
    # including name, model, status, and associated metadata
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation describe_inference_scheduler, "DescribeInferenceScheduler", ::AWS::LookoutEquipment::DescribeInferenceSchedulerRequest, ::AWS::LookoutEquipment::DescribeInferenceSchedulerResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Returns the name of the label.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation describe_label, "DescribeLabel", ::AWS::LookoutEquipment::DescribeLabelRequest, ::AWS::LookoutEquipment::DescribeLabelResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Returns information about the label group.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation describe_label_group, "DescribeLabelGroup", ::AWS::LookoutEquipment::DescribeLabelGroupRequest, ::AWS::LookoutEquipment::DescribeLabelGroupResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Provides a JSON containing the overall information about a specific
    # machine learning model, including model name and ARN, dataset,
    # training and evaluation information, status, and so on.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation describe_model, "DescribeModel", ::AWS::LookoutEquipment::DescribeModelRequest, ::AWS::LookoutEquipment::DescribeModelResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Retrieves information about a specific machine learning model version.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation describe_model_version, "DescribeModelVersion", ::AWS::LookoutEquipment::DescribeModelVersionRequest, ::AWS::LookoutEquipment::DescribeModelVersionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Provides the details of a resource policy attached to a resource.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation describe_resource_policy, "DescribeResourcePolicy", ::AWS::LookoutEquipment::DescribeResourcePolicyRequest, ::AWS::LookoutEquipment::DescribeResourcePolicyResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Provides a description of the retraining scheduler, including
    # information such as the model name and retraining parameters.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation describe_retraining_scheduler, "DescribeRetrainingScheduler", ::AWS::LookoutEquipment::DescribeRetrainingSchedulerRequest, ::AWS::LookoutEquipment::DescribeRetrainingSchedulerResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Imports a dataset.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation import_dataset, "ImportDataset", ::AWS::LookoutEquipment::ImportDatasetRequest, ::AWS::LookoutEquipment::ImportDatasetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Imports a model that has been trained successfully.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation import_model_version, "ImportModelVersion", ::AWS::LookoutEquipment::ImportModelVersionRequest, ::AWS::LookoutEquipment::ImportModelVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Provides a list of all data ingestion jobs, including dataset name and
    # ARN, S3 location of the input data, status, and so on.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_data_ingestion_jobs, "ListDataIngestionJobs", ::AWS::LookoutEquipment::ListDataIngestionJobsRequest, ::AWS::LookoutEquipment::ListDataIngestionJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Lists all datasets currently available in your account, filtering on
    # the dataset name.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_datasets, "ListDatasets", ::AWS::LookoutEquipment::ListDatasetsRequest, ::AWS::LookoutEquipment::ListDatasetsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Lists all inference events that have been found for the specified
    # inference scheduler.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_inference_events, "ListInferenceEvents", ::AWS::LookoutEquipment::ListInferenceEventsRequest, ::AWS::LookoutEquipment::ListInferenceEventsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Lists all inference executions that have been performed by the
    # specified inference scheduler.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_inference_executions, "ListInferenceExecutions", ::AWS::LookoutEquipment::ListInferenceExecutionsRequest, ::AWS::LookoutEquipment::ListInferenceExecutionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Retrieves a list of all inference schedulers currently available for
    # your account.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_inference_schedulers, "ListInferenceSchedulers", ::AWS::LookoutEquipment::ListInferenceSchedulersRequest, ::AWS::LookoutEquipment::ListInferenceSchedulersResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Returns a list of the label groups.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_label_groups, "ListLabelGroups", ::AWS::LookoutEquipment::ListLabelGroupsRequest, ::AWS::LookoutEquipment::ListLabelGroupsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Provides a list of labels.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_labels, "ListLabels", ::AWS::LookoutEquipment::ListLabelsRequest, ::AWS::LookoutEquipment::ListLabelsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Generates a list of all models in the account, including model name
    # and ARN, dataset, and status.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_models, "ListModels", ::AWS::LookoutEquipment::ListModelsRequest, ::AWS::LookoutEquipment::ListModelsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Generates a list of all model versions for a given model, including
    # the model version, model version ARN, and status. To list a subset of
    # versions, use the `MaxModelVersion` and `MinModelVersion` fields.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_model_versions, "ListModelVersions", ::AWS::LookoutEquipment::ListModelVersionsRequest, ::AWS::LookoutEquipment::ListModelVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Lists all retraining schedulers in your account, filtering by model
    # name prefix and status.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_retraining_schedulers, "ListRetrainingSchedulers", ::AWS::LookoutEquipment::ListRetrainingSchedulersRequest, ::AWS::LookoutEquipment::ListRetrainingSchedulersResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Lists statistics about the data collected for each of the sensors that
    # have been successfully ingested in the particular dataset. Can also be
    # used to retreive Sensor Statistics for a previous ingestion job.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_sensor_statistics, "ListSensorStatistics", ::AWS::LookoutEquipment::ListSensorStatisticsRequest, ::AWS::LookoutEquipment::ListSensorStatisticsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Lists all the tags for a specified resource, including key and value.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::LookoutEquipment::ListTagsForResourceRequest, ::AWS::LookoutEquipment::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Creates a resource control policy for a given resource.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation put_resource_policy, "PutResourcePolicy", ::AWS::LookoutEquipment::PutResourcePolicyRequest, ::AWS::LookoutEquipment::PutResourcePolicyResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Starts a data ingestion job. Amazon Lookout for Equipment returns the
    # job status.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation start_data_ingestion_job, "StartDataIngestionJob", ::AWS::LookoutEquipment::StartDataIngestionJobRequest, ::AWS::LookoutEquipment::StartDataIngestionJobResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Starts an inference scheduler.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation start_inference_scheduler, "StartInferenceScheduler", ::AWS::LookoutEquipment::StartInferenceSchedulerRequest, ::AWS::LookoutEquipment::StartInferenceSchedulerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Starts a retraining scheduler.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation start_retraining_scheduler, "StartRetrainingScheduler", ::AWS::LookoutEquipment::StartRetrainingSchedulerRequest, ::AWS::LookoutEquipment::StartRetrainingSchedulerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Stops an inference scheduler.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation stop_inference_scheduler, "StopInferenceScheduler", ::AWS::LookoutEquipment::StopInferenceSchedulerRequest, ::AWS::LookoutEquipment::StopInferenceSchedulerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Stops a retraining scheduler.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation stop_retraining_scheduler, "StopRetrainingScheduler", ::AWS::LookoutEquipment::StopRetrainingSchedulerRequest, ::AWS::LookoutEquipment::StopRetrainingSchedulerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Associates a given tag to a resource in your account. A tag is a
    # key-value pair which can be added to an Amazon Lookout for Equipment
    # resource as metadata. Tags can be used for organizing your resources
    # as well as helping you to search and filter by tag. Multiple tags can
    # be added to a resource, either when you create it, or later. Up to 50
    # tags can be associated with each resource.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation tag_resource, "TagResource", ::AWS::LookoutEquipment::TagResourceRequest, ::AWS::LookoutEquipment::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Removes a specific tag from a given resource. The tag is specified by
    # its key.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation untag_resource, "UntagResource", ::AWS::LookoutEquipment::UntagResourceRequest, ::AWS::LookoutEquipment::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Sets the active model version for a given machine learning model.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation update_active_model_version, "UpdateActiveModelVersion", ::AWS::LookoutEquipment::UpdateActiveModelVersionRequest, ::AWS::LookoutEquipment::UpdateActiveModelVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Updates an inference scheduler.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation update_inference_scheduler, "UpdateInferenceScheduler", ::AWS::LookoutEquipment::UpdateInferenceSchedulerRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Updates the label group.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation update_label_group, "UpdateLabelGroup", ::AWS::LookoutEquipment::UpdateLabelGroupRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Updates a model in the account.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation update_model, "UpdateModel", ::AWS::LookoutEquipment::UpdateModelRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated since 2026-10-07.** End of support notice: On October 7,
    # 2026, AWS ended support for Amazon Lookout for Equipment. For more
    # information, see https://aws.amazon.com/products/lifecycle/
    #
    # Updates a retraining scheduler.
    @[Deprecated("End of support notice: On October 7, 2026, AWS ended support for Amazon Lookout for Equipment. For more information, see https://aws.amazon.com/products/lifecycle/ (since 2026-10-07)")]
    json_operation update_retraining_scheduler, "UpdateRetrainingScheduler", ::AWS::LookoutEquipment::UpdateRetrainingSchedulerRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_data_ingestion_jobs_pages(input : ListDataIngestionJobsRequest) : ::Iterator(ListDataIngestionJobsResponse)
      Paginators::ListDataIngestionJobs.new(self, input)
    end

    define_kwargs_overload(:list_data_ingestion_jobs_pages, ListDataIngestionJobsRequest, ::Iterator(ListDataIngestionJobsResponse))

    def list_data_ingestion_jobs_each_item(input : ListDataIngestionJobsRequest) : ::Iterator(DataIngestionJobSummary)
      list_data_ingestion_jobs_pages(input).flat_map do |page|
        page.data_ingestion_job_summaries || ::Array(DataIngestionJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_ingestion_jobs_each_item, ListDataIngestionJobsRequest, ::Iterator(DataIngestionJobSummary))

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

    def list_inference_events_pages(input : ListInferenceEventsRequest) : ::Iterator(ListInferenceEventsResponse)
      Paginators::ListInferenceEvents.new(self, input)
    end

    define_kwargs_overload(:list_inference_events_pages, ListInferenceEventsRequest, ::Iterator(ListInferenceEventsResponse))

    def list_inference_events_each_item(input : ListInferenceEventsRequest) : ::Iterator(InferenceEventSummary)
      list_inference_events_pages(input).flat_map do |page|
        page.inference_event_summaries || ::Array(InferenceEventSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inference_events_each_item, ListInferenceEventsRequest, ::Iterator(InferenceEventSummary))

    def list_inference_executions_pages(input : ListInferenceExecutionsRequest) : ::Iterator(ListInferenceExecutionsResponse)
      Paginators::ListInferenceExecutions.new(self, input)
    end

    define_kwargs_overload(:list_inference_executions_pages, ListInferenceExecutionsRequest, ::Iterator(ListInferenceExecutionsResponse))

    def list_inference_executions_each_item(input : ListInferenceExecutionsRequest) : ::Iterator(InferenceExecutionSummary)
      list_inference_executions_pages(input).flat_map do |page|
        page.inference_execution_summaries || ::Array(InferenceExecutionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inference_executions_each_item, ListInferenceExecutionsRequest, ::Iterator(InferenceExecutionSummary))

    def list_inference_schedulers_pages(input : ListInferenceSchedulersRequest) : ::Iterator(ListInferenceSchedulersResponse)
      Paginators::ListInferenceSchedulers.new(self, input)
    end

    define_kwargs_overload(:list_inference_schedulers_pages, ListInferenceSchedulersRequest, ::Iterator(ListInferenceSchedulersResponse))

    def list_inference_schedulers_each_item(input : ListInferenceSchedulersRequest) : ::Iterator(InferenceSchedulerSummary)
      list_inference_schedulers_pages(input).flat_map do |page|
        page.inference_scheduler_summaries || ::Array(InferenceSchedulerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_inference_schedulers_each_item, ListInferenceSchedulersRequest, ::Iterator(InferenceSchedulerSummary))

    def list_label_groups_pages(input : ListLabelGroupsRequest) : ::Iterator(ListLabelGroupsResponse)
      Paginators::ListLabelGroups.new(self, input)
    end

    define_kwargs_overload(:list_label_groups_pages, ListLabelGroupsRequest, ::Iterator(ListLabelGroupsResponse))

    def list_label_groups_each_item(input : ListLabelGroupsRequest) : ::Iterator(LabelGroupSummary)
      list_label_groups_pages(input).flat_map do |page|
        page.label_group_summaries || ::Array(LabelGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_label_groups_each_item, ListLabelGroupsRequest, ::Iterator(LabelGroupSummary))

    def list_labels_pages(input : ListLabelsRequest) : ::Iterator(ListLabelsResponse)
      Paginators::ListLabels.new(self, input)
    end

    define_kwargs_overload(:list_labels_pages, ListLabelsRequest, ::Iterator(ListLabelsResponse))

    def list_labels_each_item(input : ListLabelsRequest) : ::Iterator(LabelSummary)
      list_labels_pages(input).flat_map do |page|
        page.label_summaries || ::Array(LabelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_labels_each_item, ListLabelsRequest, ::Iterator(LabelSummary))

    def list_models_pages(input : ListModelsRequest) : ::Iterator(ListModelsResponse)
      Paginators::ListModels.new(self, input)
    end

    define_kwargs_overload(:list_models_pages, ListModelsRequest, ::Iterator(ListModelsResponse))

    def list_models_each_item(input : ListModelsRequest) : ::Iterator(ModelSummary)
      list_models_pages(input).flat_map do |page|
        page.model_summaries || ::Array(ModelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_models_each_item, ListModelsRequest, ::Iterator(ModelSummary))

    def list_model_versions_pages(input : ListModelVersionsRequest) : ::Iterator(ListModelVersionsResponse)
      Paginators::ListModelVersions.new(self, input)
    end

    define_kwargs_overload(:list_model_versions_pages, ListModelVersionsRequest, ::Iterator(ListModelVersionsResponse))

    def list_model_versions_each_item(input : ListModelVersionsRequest) : ::Iterator(ModelVersionSummary)
      list_model_versions_pages(input).flat_map do |page|
        page.model_version_summaries || ::Array(ModelVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_versions_each_item, ListModelVersionsRequest, ::Iterator(ModelVersionSummary))

    def list_retraining_schedulers_pages(input : ListRetrainingSchedulersRequest) : ::Iterator(ListRetrainingSchedulersResponse)
      Paginators::ListRetrainingSchedulers.new(self, input)
    end

    define_kwargs_overload(:list_retraining_schedulers_pages, ListRetrainingSchedulersRequest, ::Iterator(ListRetrainingSchedulersResponse))

    def list_retraining_schedulers_each_item(input : ListRetrainingSchedulersRequest) : ::Iterator(RetrainingSchedulerSummary)
      list_retraining_schedulers_pages(input).flat_map do |page|
        page.retraining_scheduler_summaries || ::Array(RetrainingSchedulerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_retraining_schedulers_each_item, ListRetrainingSchedulersRequest, ::Iterator(RetrainingSchedulerSummary))

    def list_sensor_statistics_pages(input : ListSensorStatisticsRequest) : ::Iterator(ListSensorStatisticsResponse)
      Paginators::ListSensorStatistics.new(self, input)
    end

    define_kwargs_overload(:list_sensor_statistics_pages, ListSensorStatisticsRequest, ::Iterator(ListSensorStatisticsResponse))

    def list_sensor_statistics_each_item(input : ListSensorStatisticsRequest) : ::Iterator(SensorStatisticsSummary)
      list_sensor_statistics_pages(input).flat_map do |page|
        page.sensor_statistics_summaries || ::Array(SensorStatisticsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sensor_statistics_each_item, ListSensorStatisticsRequest, ::Iterator(SensorStatisticsSummary))
    OPERATIONS = {
      {name: :create_dataset, input: CreateDatasetRequest, output: CreateDatasetResponse, kind: :request},
      {name: :create_inference_scheduler, input: CreateInferenceSchedulerRequest, output: CreateInferenceSchedulerResponse, kind: :request},
      {name: :create_label, input: CreateLabelRequest, output: CreateLabelResponse, kind: :request},
      {name: :create_label_group, input: CreateLabelGroupRequest, output: CreateLabelGroupResponse, kind: :request},
      {name: :create_model, input: CreateModelRequest, output: CreateModelResponse, kind: :request},
      {name: :create_retraining_scheduler, input: CreateRetrainingSchedulerRequest, output: CreateRetrainingSchedulerResponse, kind: :request},
      {name: :delete_dataset, input: DeleteDatasetRequest, output: Nil, kind: :request},
      {name: :delete_inference_scheduler, input: DeleteInferenceSchedulerRequest, output: Nil, kind: :request},
      {name: :delete_label, input: DeleteLabelRequest, output: Nil, kind: :request},
      {name: :delete_label_group, input: DeleteLabelGroupRequest, output: Nil, kind: :request},
      {name: :delete_model, input: DeleteModelRequest, output: Nil, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: Nil, kind: :request},
      {name: :delete_retraining_scheduler, input: DeleteRetrainingSchedulerRequest, output: Nil, kind: :request},
      {name: :describe_data_ingestion_job, input: DescribeDataIngestionJobRequest, output: DescribeDataIngestionJobResponse, kind: :request},
      {name: :describe_dataset, input: DescribeDatasetRequest, output: DescribeDatasetResponse, kind: :request},
      {name: :describe_inference_scheduler, input: DescribeInferenceSchedulerRequest, output: DescribeInferenceSchedulerResponse, kind: :request},
      {name: :describe_label, input: DescribeLabelRequest, output: DescribeLabelResponse, kind: :request},
      {name: :describe_label_group, input: DescribeLabelGroupRequest, output: DescribeLabelGroupResponse, kind: :request},
      {name: :describe_model, input: DescribeModelRequest, output: DescribeModelResponse, kind: :request},
      {name: :describe_model_version, input: DescribeModelVersionRequest, output: DescribeModelVersionResponse, kind: :request},
      {name: :describe_resource_policy, input: DescribeResourcePolicyRequest, output: DescribeResourcePolicyResponse, kind: :request},
      {name: :describe_retraining_scheduler, input: DescribeRetrainingSchedulerRequest, output: DescribeRetrainingSchedulerResponse, kind: :request},
      {name: :import_dataset, input: ImportDatasetRequest, output: ImportDatasetResponse, kind: :request},
      {name: :import_model_version, input: ImportModelVersionRequest, output: ImportModelVersionResponse, kind: :request},
      {name: :list_data_ingestion_jobs, input: ListDataIngestionJobsRequest, output: ListDataIngestionJobsResponse, kind: :request},
      {name: :list_datasets, input: ListDatasetsRequest, output: ListDatasetsResponse, kind: :request},
      {name: :list_inference_events, input: ListInferenceEventsRequest, output: ListInferenceEventsResponse, kind: :request},
      {name: :list_inference_executions, input: ListInferenceExecutionsRequest, output: ListInferenceExecutionsResponse, kind: :request},
      {name: :list_inference_schedulers, input: ListInferenceSchedulersRequest, output: ListInferenceSchedulersResponse, kind: :request},
      {name: :list_label_groups, input: ListLabelGroupsRequest, output: ListLabelGroupsResponse, kind: :request},
      {name: :list_labels, input: ListLabelsRequest, output: ListLabelsResponse, kind: :request},
      {name: :list_models, input: ListModelsRequest, output: ListModelsResponse, kind: :request},
      {name: :list_model_versions, input: ListModelVersionsRequest, output: ListModelVersionsResponse, kind: :request},
      {name: :list_retraining_schedulers, input: ListRetrainingSchedulersRequest, output: ListRetrainingSchedulersResponse, kind: :request},
      {name: :list_sensor_statistics, input: ListSensorStatisticsRequest, output: ListSensorStatisticsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :start_data_ingestion_job, input: StartDataIngestionJobRequest, output: StartDataIngestionJobResponse, kind: :request},
      {name: :start_inference_scheduler, input: StartInferenceSchedulerRequest, output: StartInferenceSchedulerResponse, kind: :request},
      {name: :start_retraining_scheduler, input: StartRetrainingSchedulerRequest, output: StartRetrainingSchedulerResponse, kind: :request},
      {name: :stop_inference_scheduler, input: StopInferenceSchedulerRequest, output: StopInferenceSchedulerResponse, kind: :request},
      {name: :stop_retraining_scheduler, input: StopRetrainingSchedulerRequest, output: StopRetrainingSchedulerResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_active_model_version, input: UpdateActiveModelVersionRequest, output: UpdateActiveModelVersionResponse, kind: :request},
      {name: :update_inference_scheduler, input: UpdateInferenceSchedulerRequest, output: Nil, kind: :request},
      {name: :update_label_group, input: UpdateLabelGroupRequest, output: Nil, kind: :request},
      {name: :update_model, input: UpdateModelRequest, output: Nil, kind: :request},
      {name: :update_retraining_scheduler, input: UpdateRetrainingSchedulerRequest, output: Nil, kind: :request},
    }
  end
end
