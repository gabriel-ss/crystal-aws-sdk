require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::FraudDetector
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSHawksNestServiceFacade", "frauddetector", "1.1", config, sdk_id: "FraudDetector")
    end

    # Creates a batch of variables.
    json_operation batch_create_variable, "BatchCreateVariable", ::AWS::FraudDetector::BatchCreateVariableRequest, ::AWS::FraudDetector::BatchCreateVariableResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Gets a batch of variables.
    json_operation batch_get_variable, "BatchGetVariable", ::AWS::FraudDetector::BatchGetVariableRequest, ::AWS::FraudDetector::BatchGetVariableResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Cancels an in-progress batch import job.
    json_operation cancel_batch_import_job, "CancelBatchImportJob", ::AWS::FraudDetector::CancelBatchImportJobRequest, ::AWS::FraudDetector::CancelBatchImportJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancels the specified batch prediction job.
    json_operation cancel_batch_prediction_job, "CancelBatchPredictionJob", ::AWS::FraudDetector::CancelBatchPredictionJobRequest, ::AWS::FraudDetector::CancelBatchPredictionJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a batch import job.
    json_operation create_batch_import_job, "CreateBatchImportJob", ::AWS::FraudDetector::CreateBatchImportJobRequest, ::AWS::FraudDetector::CreateBatchImportJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a batch prediction job.
    json_operation create_batch_prediction_job, "CreateBatchPredictionJob", ::AWS::FraudDetector::CreateBatchPredictionJobRequest, ::AWS::FraudDetector::CreateBatchPredictionJobResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a detector version. The detector version starts in a `DRAFT`
    # status.
    json_operation create_detector_version, "CreateDetectorVersion", ::AWS::FraudDetector::CreateDetectorVersionRequest, ::AWS::FraudDetector::CreateDetectorVersionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a list.
    #
    # List is a set of input data for a variable in your event dataset. You
    # use the input data in a rule that's associated with your detector. For
    # more information, see
    # [Lists](https://docs.aws.amazon.com/frauddetector/latest/ug/lists.html).
    json_operation create_list, "CreateList", ::AWS::FraudDetector::CreateListRequest, ::AWS::FraudDetector::CreateListResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a model using the specified model type.
    json_operation create_model, "CreateModel", ::AWS::FraudDetector::CreateModelRequest, ::AWS::FraudDetector::CreateModelResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a version of the model using the specified model type and
    # model id.
    json_operation create_model_version, "CreateModelVersion", ::AWS::FraudDetector::CreateModelVersionRequest, ::AWS::FraudDetector::CreateModelVersionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a rule for use with the specified detector.
    json_operation create_rule, "CreateRule", ::AWS::FraudDetector::CreateRuleRequest, ::AWS::FraudDetector::CreateRuleResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a variable.
    json_operation create_variable, "CreateVariable", ::AWS::FraudDetector::CreateVariableRequest, ::AWS::FraudDetector::CreateVariableResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes the specified batch import job ID record. This action does not
    # delete the data that was batch imported.
    json_operation delete_batch_import_job, "DeleteBatchImportJob", ::AWS::FraudDetector::DeleteBatchImportJobRequest, ::AWS::FraudDetector::DeleteBatchImportJobResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a batch prediction job.
    json_operation delete_batch_prediction_job, "DeleteBatchPredictionJob", ::AWS::FraudDetector::DeleteBatchPredictionJobRequest, ::AWS::FraudDetector::DeleteBatchPredictionJobResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes the detector. Before deleting a detector, you must first
    # delete all detector versions and rule versions associated with the
    # detector.
    #
    # When you delete a detector, Amazon Fraud Detector permanently deletes
    # the detector and the data is no longer stored in Amazon Fraud
    # Detector.
    json_operation delete_detector, "DeleteDetector", ::AWS::FraudDetector::DeleteDetectorRequest, ::AWS::FraudDetector::DeleteDetectorResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes the detector version. You cannot delete detector versions that
    # are in `ACTIVE` status.
    #
    # When you delete a detector version, Amazon Fraud Detector permanently
    # deletes the detector and the data is no longer stored in Amazon Fraud
    # Detector.
    json_operation delete_detector_version, "DeleteDetectorVersion", ::AWS::FraudDetector::DeleteDetectorVersionRequest, ::AWS::FraudDetector::DeleteDetectorVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an entity type.
    #
    # You cannot delete an entity type that is included in an event type.
    #
    # When you delete an entity type, Amazon Fraud Detector permanently
    # deletes that entity type and the data is no longer stored in Amazon
    # Fraud Detector.
    json_operation delete_entity_type, "DeleteEntityType", ::AWS::FraudDetector::DeleteEntityTypeRequest, ::AWS::FraudDetector::DeleteEntityTypeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes the specified event.
    #
    # When you delete an event, Amazon Fraud Detector permanently deletes
    # that event and the event data is no longer stored in Amazon Fraud
    # Detector. 	 If `deleteAuditHistory` is `True`, event data is available
    # through search for up to 30 seconds after the delete operation is
    # completed.
    json_operation delete_event, "DeleteEvent", ::AWS::FraudDetector::DeleteEventRequest, ::AWS::FraudDetector::DeleteEventResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes all events of a particular event type.
    json_operation delete_events_by_event_type, "DeleteEventsByEventType", ::AWS::FraudDetector::DeleteEventsByEventTypeRequest, ::AWS::FraudDetector::DeleteEventsByEventTypeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an event type.
    #
    # You cannot delete an event type that is used in a detector or a model.
    #
    # When you delete an event type, Amazon Fraud Detector permanently
    # deletes that event type and the data is no longer stored in Amazon
    # Fraud Detector.
    json_operation delete_event_type, "DeleteEventType", ::AWS::FraudDetector::DeleteEventTypeRequest, ::AWS::FraudDetector::DeleteEventTypeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Removes a SageMaker model from Amazon Fraud Detector.
    #
    # You can remove an Amazon SageMaker model if it is not associated with
    # a detector version. Removing a SageMaker model disconnects it from
    # Amazon Fraud Detector, but the model remains available in SageMaker.
    json_operation delete_external_model, "DeleteExternalModel", ::AWS::FraudDetector::DeleteExternalModelRequest, ::AWS::FraudDetector::DeleteExternalModelResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a label.
    #
    # You cannot delete labels that are included in an event type in Amazon
    # Fraud Detector.
    #
    # You cannot delete a label assigned to an event ID. You must first
    # delete the relevant event ID.
    #
    # When you delete a label, Amazon Fraud Detector permanently deletes
    # that label and the data is no longer stored in Amazon Fraud Detector.
    json_operation delete_label, "DeleteLabel", ::AWS::FraudDetector::DeleteLabelRequest, ::AWS::FraudDetector::DeleteLabelResponse,
      errors: [ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes the list, provided it is not used in a rule.
    #
    # When you delete a list, Amazon Fraud Detector permanently deletes that
    # list and the elements in the list.
    json_operation delete_list, "DeleteList", ::AWS::FraudDetector::DeleteListRequest, ::AWS::FraudDetector::DeleteListResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a model.
    #
    # You can delete models and model versions in Amazon Fraud Detector,
    # provided that they are not associated with a detector version.
    #
    # When you delete a model, Amazon Fraud Detector permanently deletes
    # that model and the data is no longer stored in Amazon Fraud Detector.
    json_operation delete_model, "DeleteModel", ::AWS::FraudDetector::DeleteModelRequest, ::AWS::FraudDetector::DeleteModelResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a model version.
    #
    # You can delete models and model versions in Amazon Fraud Detector,
    # provided that they are not associated with a detector version.
    #
    # When you delete a model version, Amazon Fraud Detector permanently
    # deletes that model version and the data is no longer stored in Amazon
    # Fraud Detector.
    json_operation delete_model_version, "DeleteModelVersion", ::AWS::FraudDetector::DeleteModelVersionRequest, ::AWS::FraudDetector::DeleteModelVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes an outcome.
    #
    # You cannot delete an outcome that is used in a rule version.
    #
    # When you delete an outcome, Amazon Fraud Detector permanently deletes
    # that outcome and the data is no longer stored in Amazon Fraud
    # Detector.
    json_operation delete_outcome, "DeleteOutcome", ::AWS::FraudDetector::DeleteOutcomeRequest, ::AWS::FraudDetector::DeleteOutcomeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes the rule. You cannot delete a rule if it is used by an
    # `ACTIVE` or `INACTIVE` detector version.
    #
    # When you delete a rule, Amazon Fraud Detector permanently deletes that
    # rule and the data is no longer stored in Amazon Fraud Detector.
    json_operation delete_rule, "DeleteRule", ::AWS::FraudDetector::DeleteRuleRequest, ::AWS::FraudDetector::DeleteRuleResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a variable.
    #
    # You can't delete variables that are included in an event type in
    # Amazon Fraud Detector.
    #
    # Amazon Fraud Detector automatically deletes model output variables and
    # SageMaker model output variables when you delete the model. You can't
    # delete these variables manually.
    #
    # When you delete a variable, Amazon Fraud Detector permanently deletes
    # that variable and the data is no longer stored in Amazon Fraud
    # Detector.
    json_operation delete_variable, "DeleteVariable", ::AWS::FraudDetector::DeleteVariableRequest, ::AWS::FraudDetector::DeleteVariableResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Gets all versions for a specified detector.
    json_operation describe_detector, "DescribeDetector", ::AWS::FraudDetector::DescribeDetectorRequest, ::AWS::FraudDetector::DescribeDetectorResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets all of the model versions for the specified model type or for the
    # specified model type and model ID. You can also get details for a
    # single, specified model version.
    json_operation describe_model_versions, "DescribeModelVersions", ::AWS::FraudDetector::DescribeModelVersionsRequest, ::AWS::FraudDetector::DescribeModelVersionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets all batch import jobs or a specific job of the specified ID. This
    # is a paginated API. If you provide a null `maxResults`, this action
    # retrieves a maximum of 50 records per page. If you provide a
    # `maxResults`, the value must be between 1 and 50. To get the next page
    # results, provide the pagination token from the
    # `GetBatchImportJobsResponse` as part of your request. A null
    # pagination token fetches the records from the beginning.
    json_operation get_batch_import_jobs, "GetBatchImportJobs", ::AWS::FraudDetector::GetBatchImportJobsRequest, ::AWS::FraudDetector::GetBatchImportJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets all batch prediction jobs or a specific job if you specify a job
    # ID. This is a paginated API. If you provide a null maxResults, this
    # action retrieves a maximum of 50 records per page. If you provide a
    # maxResults, the value must be between 1 and 50. To get the next page
    # results, provide the pagination token from the
    # GetBatchPredictionJobsResponse as part of your request. A null
    # pagination token fetches the records from the beginning.
    json_operation get_batch_prediction_jobs, "GetBatchPredictionJobs", ::AWS::FraudDetector::GetBatchPredictionJobsRequest, ::AWS::FraudDetector::GetBatchPredictionJobsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the status of a `DeleteEventsByEventType` action.
    json_operation get_delete_events_by_event_type_status, "GetDeleteEventsByEventTypeStatus", ::AWS::FraudDetector::GetDeleteEventsByEventTypeStatusRequest, ::AWS::FraudDetector::GetDeleteEventsByEventTypeStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets all detectors or a single detector if a `detectorId` is
    # specified. This is a paginated API. If you provide a null
    # `maxResults`, this action retrieves a maximum of 10 records per page.
    # If you provide a `maxResults`, the value must be between 5 and 10. To
    # get the next page results, provide the pagination token from the
    # `GetDetectorsResponse` as part of your request. A null pagination
    # token fetches the records from the beginning.
    json_operation get_detectors, "GetDetectors", ::AWS::FraudDetector::GetDetectorsRequest, ::AWS::FraudDetector::GetDetectorsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a particular detector version.
    json_operation get_detector_version, "GetDetectorVersion", ::AWS::FraudDetector::GetDetectorVersionRequest, ::AWS::FraudDetector::GetDetectorVersionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets all entity types or a specific entity type if a name is
    # specified. This is a paginated API. If you provide a null
    # `maxResults`, this action retrieves a maximum of 10 records per page.
    # If you provide a `maxResults`, the value must be between 5 and 10. To
    # get the next page results, provide the pagination token from the
    # `GetEntityTypesResponse` as part of your request. A null pagination
    # token fetches the records from the beginning.
    json_operation get_entity_types, "GetEntityTypes", ::AWS::FraudDetector::GetEntityTypesRequest, ::AWS::FraudDetector::GetEntityTypesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves details of events stored with Amazon Fraud Detector. This
    # action does not retrieve prediction results.
    json_operation get_event, "GetEvent", ::AWS::FraudDetector::GetEventRequest, ::AWS::FraudDetector::GetEventResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Evaluates an event against a detector version. If a version ID is not
    # provided, the detector’s (`ACTIVE`) version is used.
    json_operation get_event_prediction, "GetEventPrediction", ::AWS::FraudDetector::GetEventPredictionRequest, ::AWS::FraudDetector::GetEventPredictionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException, ValidationException]

    # Gets details of the past fraud predictions for the specified event ID,
    # event type, detector ID, and detector version ID that was generated in
    # the specified time period.
    json_operation get_event_prediction_metadata, "GetEventPredictionMetadata", ::AWS::FraudDetector::GetEventPredictionMetadataRequest, ::AWS::FraudDetector::GetEventPredictionMetadataResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets all event types or a specific event type if name is provided.
    # This is a paginated API. If you provide a null `maxResults`, this
    # action retrieves a maximum of 10 records per page. If you provide a
    # `maxResults`, the value must be between 5 and 10. To get the next page
    # results, provide the pagination token from the `GetEventTypesResponse`
    # as part of your request. A null pagination token fetches the records
    # from the beginning.
    json_operation get_event_types, "GetEventTypes", ::AWS::FraudDetector::GetEventTypesRequest, ::AWS::FraudDetector::GetEventTypesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets the details for one or more Amazon SageMaker models that have
    # been imported into the service. This is a paginated API. If you
    # provide a null `maxResults`, this actions retrieves a maximum of 10
    # records per page. If you provide a `maxResults`, the value must be
    # between 5 and 10. To get the next page results, provide the pagination
    # token from the `GetExternalModelsResult` as part of your request. A
    # null pagination token fetches the records from the beginning.
    json_operation get_external_models, "GetExternalModels", ::AWS::FraudDetector::GetExternalModelsRequest, ::AWS::FraudDetector::GetExternalModelsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the encryption key if a KMS key has been specified to be used to
    # encrypt content in Amazon Fraud Detector.
    json_operation get_kms_encryption_key, "GetKMSEncryptionKey", nil, ::AWS::FraudDetector::GetKMSEncryptionKeyResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException]

    # Gets all labels or a specific label if name is provided. This is a
    # paginated API. If you provide a null `maxResults`, this action
    # retrieves a maximum of 50 records per page. If you provide a
    # `maxResults`, the value must be between 10 and 50. To get the next
    # page results, provide the pagination token from the
    # `GetGetLabelsResponse` as part of your request. A null pagination
    # token fetches the records from the beginning.
    json_operation get_labels, "GetLabels", ::AWS::FraudDetector::GetLabelsRequest, ::AWS::FraudDetector::GetLabelsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets all the elements in the specified list.
    json_operation get_list_elements, "GetListElements", ::AWS::FraudDetector::GetListElementsRequest, ::AWS::FraudDetector::GetListElementsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets the metadata of either all the lists under the account or the
    # specified list.
    json_operation get_lists_metadata, "GetListsMetadata", ::AWS::FraudDetector::GetListsMetadataRequest, ::AWS::FraudDetector::GetListsMetadataResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets one or more models. Gets all models for the Amazon Web Services
    # account if no model type and no model id provided. Gets all models for
    # the Amazon Web Services account and model type, if the model type is
    # specified but model id is not provided. Gets a specific model if
    # (model type, model id) tuple is specified.
    #
    # This is a paginated API. If you provide a null `maxResults`, this
    # action retrieves a maximum of 10 records per page. If you provide a
    # `maxResults`, the value must be between 1 and 10. To get the next page
    # results, provide the pagination token from the response as part of
    # your request. A null pagination token fetches the records from the
    # beginning.
    json_operation get_models, "GetModels", ::AWS::FraudDetector::GetModelsRequest, ::AWS::FraudDetector::GetModelsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the details of the specified model version.
    json_operation get_model_version, "GetModelVersion", ::AWS::FraudDetector::GetModelVersionRequest, ::AWS::FraudDetector::GetModelVersionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets one or more outcomes. This is a paginated API. If you provide a
    # null `maxResults`, this actions retrieves a maximum of 100 records per
    # page. If you provide a `maxResults`, the value must be between 50 and
    # 100. To get the next page results, provide the pagination token from
    # the `GetOutcomesResult` as part of your request. A null pagination
    # token fetches the records from the beginning.
    json_operation get_outcomes, "GetOutcomes", ::AWS::FraudDetector::GetOutcomesRequest, ::AWS::FraudDetector::GetOutcomesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get all rules for a detector (paginated) if `ruleId` and `ruleVersion`
    # are not specified. Gets all rules for the detector and the `ruleId` if
    # present (paginated). Gets a specific rule if both the `ruleId` and the
    # `ruleVersion` are specified.
    #
    # This is a paginated API. Providing null maxResults results in
    # retrieving maximum of 100 records per page. If you provide maxResults
    # the value must be between 50 and 100. To get the next page result, a
    # provide a pagination token from GetRulesResult as part of your
    # request. Null pagination token fetches the records from the beginning.
    json_operation get_rules, "GetRules", ::AWS::FraudDetector::GetRulesRequest, ::AWS::FraudDetector::GetRulesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets all of the variables or the specific variable. This is a
    # paginated API. Providing null `maxSizePerPage` results in retrieving
    # maximum of 100 records per page. If you provide `maxSizePerPage` the
    # value must be between 50 and 100. To get the next page result, a
    # provide a pagination token from `GetVariablesResult` as part of your
    # request. Null pagination token fetches the records from the beginning.
    json_operation get_variables, "GetVariables", ::AWS::FraudDetector::GetVariablesRequest, ::AWS::FraudDetector::GetVariablesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a list of past predictions. The list can be filtered by detector
    # ID, detector version ID, event ID, event type, or by specifying a time
    # period. If filter is not specified, the most recent prediction is
    # returned.
    #
    # For example, the following filter lists all past predictions for `xyz`
    # event type - `{ "eventType":{ "value": "xyz" }” }`
    #
    # This is a paginated API. If you provide a null `maxResults`, this
    # action will retrieve a maximum of 10 records per page. If you provide
    # a `maxResults`, the value must be between 50 and 100. To get the next
    # page results, provide the `nextToken` from the response as part of
    # your request. A null `nextToken` fetches the records from the
    # beginning.
    json_operation list_event_predictions, "ListEventPredictions", ::AWS::FraudDetector::ListEventPredictionsRequest, ::AWS::FraudDetector::ListEventPredictionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all tags associated with the resource. This is a paginated API.
    # To get the next page results, provide the pagination token from the
    # response as part of your request. A null pagination token fetches the
    # records from the beginning.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::FraudDetector::ListTagsForResourceRequest, ::AWS::FraudDetector::ListTagsForResourceResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates or updates a detector.
    json_operation put_detector, "PutDetector", ::AWS::FraudDetector::PutDetectorRequest, ::AWS::FraudDetector::PutDetectorResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates or updates an entity type. An entity represents who is
    # performing the event. As part of a fraud prediction, you pass the
    # entity ID to indicate the specific entity who performed the event. An
    # entity type classifies the entity. Example classifications include
    # customer, merchant, or account.
    json_operation put_entity_type, "PutEntityType", ::AWS::FraudDetector::PutEntityTypeRequest, ::AWS::FraudDetector::PutEntityTypeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates or updates an event type. An event is a business activity that
    # is evaluated for fraud risk. With Amazon Fraud Detector, you generate
    # fraud predictions for events. An event type defines the structure for
    # an event sent to Amazon Fraud Detector. This includes the variables
    # sent as part of the event, the entity performing the event (such as a
    # customer), and the labels that classify the event. Example event types
    # include online payment transactions, account registrations, and
    # authentications.
    json_operation put_event_type, "PutEventType", ::AWS::FraudDetector::PutEventTypeRequest, ::AWS::FraudDetector::PutEventTypeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates or updates an Amazon SageMaker model endpoint. You can also
    # use this action to update the configuration of the model endpoint,
    # including the IAM role and/or the mapped variables.
    json_operation put_external_model, "PutExternalModel", ::AWS::FraudDetector::PutExternalModelRequest, ::AWS::FraudDetector::PutExternalModelResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Specifies the KMS key to be used to encrypt content in Amazon Fraud
    # Detector.
    json_operation put_kms_encryption_key, "PutKMSEncryptionKey", ::AWS::FraudDetector::PutKMSEncryptionKeyRequest, ::AWS::FraudDetector::PutKMSEncryptionKeyResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates or updates label. A label classifies an event as fraudulent or
    # legitimate. Labels are associated with event types and used to train
    # supervised machine learning models in Amazon Fraud Detector.
    json_operation put_label, "PutLabel", ::AWS::FraudDetector::PutLabelRequest, ::AWS::FraudDetector::PutLabelResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates or updates an outcome.
    json_operation put_outcome, "PutOutcome", ::AWS::FraudDetector::PutOutcomeRequest, ::AWS::FraudDetector::PutOutcomeResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Stores events in Amazon Fraud Detector without generating fraud
    # predictions for those events. For example, you can use `SendEvent` to
    # upload a historical dataset, which you can then later use to train a
    # model.
    json_operation send_event, "SendEvent", ::AWS::FraudDetector::SendEventRequest, ::AWS::FraudDetector::SendEventResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Assigns tags to a resource.
    json_operation tag_resource, "TagResource", ::AWS::FraudDetector::TagResourceRequest, ::AWS::FraudDetector::TagResourceResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::FraudDetector::UntagResourceRequest, ::AWS::FraudDetector::UntagResourceResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a detector version. The detector version attributes that you
    # can update include models, external model endpoints, rules, rule
    # execution mode, and description. You can only update a `DRAFT`
    # detector version.
    json_operation update_detector_version, "UpdateDetectorVersion", ::AWS::FraudDetector::UpdateDetectorVersionRequest, ::AWS::FraudDetector::UpdateDetectorVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the detector version's description. You can update the
    # metadata for any detector version (`DRAFT, ACTIVE,` or `INACTIVE`).
    json_operation update_detector_version_metadata, "UpdateDetectorVersionMetadata", ::AWS::FraudDetector::UpdateDetectorVersionMetadataRequest, ::AWS::FraudDetector::UpdateDetectorVersionMetadataResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Updates the detector version’s status. You can perform the following
    # promotions or demotions using `UpdateDetectorVersionStatus`: `DRAFT`
    # to `ACTIVE`, `ACTIVE` to `INACTIVE`, and `INACTIVE` to `ACTIVE`.
    json_operation update_detector_version_status, "UpdateDetectorVersionStatus", ::AWS::FraudDetector::UpdateDetectorVersionStatusRequest, ::AWS::FraudDetector::UpdateDetectorVersionStatusResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the specified event with a new label.
    json_operation update_event_label, "UpdateEventLabel", ::AWS::FraudDetector::UpdateEventLabelRequest, ::AWS::FraudDetector::UpdateEventLabelResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a list.
    json_operation update_list, "UpdateList", ::AWS::FraudDetector::UpdateListRequest, ::AWS::FraudDetector::UpdateListResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates model description.
    json_operation update_model, "UpdateModel", ::AWS::FraudDetector::UpdateModelRequest, ::AWS::FraudDetector::UpdateModelResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a model version. Updating a model version retrains an existing
    # model version using updated training data and produces a new minor
    # version of the model. You can update the training data set location
    # and data access role attributes using this action. This action creates
    # and trains a new minor version of the model, for example version 1.01,
    # 1.02, 1.03.
    json_operation update_model_version, "UpdateModelVersion", ::AWS::FraudDetector::UpdateModelVersionRequest, ::AWS::FraudDetector::UpdateModelVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the status of a model version.
    #
    # You can perform the following status updates:
    #
    # - Change the `TRAINING_IN_PROGRESS` status to `TRAINING_CANCELLED`.
    # - Change the `TRAINING_COMPLETE` status to `ACTIVE`.
    # - Change `ACTIVE` to `INACTIVE`.
    json_operation update_model_version_status, "UpdateModelVersionStatus", ::AWS::FraudDetector::UpdateModelVersionStatusRequest, ::AWS::FraudDetector::UpdateModelVersionStatusResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a rule's metadata. The description attribute can be updated.
    json_operation update_rule_metadata, "UpdateRuleMetadata", ::AWS::FraudDetector::UpdateRuleMetadataRequest, ::AWS::FraudDetector::UpdateRuleMetadataResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a rule version resulting in a new rule version. Updates a rule
    # version resulting in a new rule version (version 1, 2, 3 ...).
    json_operation update_rule_version, "UpdateRuleVersion", ::AWS::FraudDetector::UpdateRuleVersionRequest, ::AWS::FraudDetector::UpdateRuleVersionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a variable.
    json_operation update_variable, "UpdateVariable", ::AWS::FraudDetector::UpdateVariableRequest, ::AWS::FraudDetector::UpdateVariableResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def describe_model_versions_pages(input : DescribeModelVersionsRequest) : ::Iterator(DescribeModelVersionsResponse)
      Paginators::DescribeModelVersions.new(self, input)
    end

    define_kwargs_overload(:describe_model_versions_pages, DescribeModelVersionsRequest, ::Iterator(DescribeModelVersionsResponse))

    def describe_model_versions_each_item(input : DescribeModelVersionsRequest) : ::Iterator(ModelVersionDetail)
      describe_model_versions_pages(input).flat_map do |page|
        page.model_version_details || ::Array(ModelVersionDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_model_versions_each_item, DescribeModelVersionsRequest, ::Iterator(ModelVersionDetail))

    def get_batch_import_jobs_pages(input : GetBatchImportJobsRequest) : ::Iterator(GetBatchImportJobsResponse)
      Paginators::GetBatchImportJobs.new(self, input)
    end

    define_kwargs_overload(:get_batch_import_jobs_pages, GetBatchImportJobsRequest, ::Iterator(GetBatchImportJobsResponse))

    def get_batch_import_jobs_each_item(input : GetBatchImportJobsRequest) : ::Iterator(BatchImport)
      get_batch_import_jobs_pages(input).flat_map do |page|
        page.batch_imports || ::Array(BatchImport?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_batch_import_jobs_each_item, GetBatchImportJobsRequest, ::Iterator(BatchImport))

    def get_batch_prediction_jobs_pages(input : GetBatchPredictionJobsRequest) : ::Iterator(GetBatchPredictionJobsResponse)
      Paginators::GetBatchPredictionJobs.new(self, input)
    end

    define_kwargs_overload(:get_batch_prediction_jobs_pages, GetBatchPredictionJobsRequest, ::Iterator(GetBatchPredictionJobsResponse))

    def get_batch_prediction_jobs_each_item(input : GetBatchPredictionJobsRequest) : ::Iterator(BatchPrediction)
      get_batch_prediction_jobs_pages(input).flat_map do |page|
        page.batch_predictions || ::Array(BatchPrediction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_batch_prediction_jobs_each_item, GetBatchPredictionJobsRequest, ::Iterator(BatchPrediction))

    def get_detectors_pages(input : GetDetectorsRequest) : ::Iterator(GetDetectorsResponse)
      Paginators::GetDetectors.new(self, input)
    end

    define_kwargs_overload(:get_detectors_pages, GetDetectorsRequest, ::Iterator(GetDetectorsResponse))

    def get_detectors_each_item(input : GetDetectorsRequest) : ::Iterator(Detector)
      get_detectors_pages(input).flat_map do |page|
        page.detectors || ::Array(Detector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_detectors_each_item, GetDetectorsRequest, ::Iterator(Detector))

    def get_entity_types_pages(input : GetEntityTypesRequest) : ::Iterator(GetEntityTypesResponse)
      Paginators::GetEntityTypes.new(self, input)
    end

    define_kwargs_overload(:get_entity_types_pages, GetEntityTypesRequest, ::Iterator(GetEntityTypesResponse))

    def get_entity_types_each_item(input : GetEntityTypesRequest) : ::Iterator(EntityType)
      get_entity_types_pages(input).flat_map do |page|
        page.entity_types || ::Array(EntityType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_entity_types_each_item, GetEntityTypesRequest, ::Iterator(EntityType))

    def get_event_types_pages(input : GetEventTypesRequest) : ::Iterator(GetEventTypesResponse)
      Paginators::GetEventTypes.new(self, input)
    end

    define_kwargs_overload(:get_event_types_pages, GetEventTypesRequest, ::Iterator(GetEventTypesResponse))

    def get_event_types_each_item(input : GetEventTypesRequest) : ::Iterator(EventType)
      get_event_types_pages(input).flat_map do |page|
        page.event_types || ::Array(EventType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_event_types_each_item, GetEventTypesRequest, ::Iterator(EventType))

    def get_external_models_pages(input : GetExternalModelsRequest) : ::Iterator(GetExternalModelsResponse)
      Paginators::GetExternalModels.new(self, input)
    end

    define_kwargs_overload(:get_external_models_pages, GetExternalModelsRequest, ::Iterator(GetExternalModelsResponse))

    def get_external_models_each_item(input : GetExternalModelsRequest) : ::Iterator(ExternalModel)
      get_external_models_pages(input).flat_map do |page|
        page.external_models || ::Array(ExternalModel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_external_models_each_item, GetExternalModelsRequest, ::Iterator(ExternalModel))

    def get_labels_pages(input : GetLabelsRequest) : ::Iterator(GetLabelsResponse)
      Paginators::GetLabels.new(self, input)
    end

    define_kwargs_overload(:get_labels_pages, GetLabelsRequest, ::Iterator(GetLabelsResponse))

    def get_labels_each_item(input : GetLabelsRequest) : ::Iterator(Label)
      get_labels_pages(input).flat_map do |page|
        page.labels || ::Array(Label?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_labels_each_item, GetLabelsRequest, ::Iterator(Label))

    def get_list_elements_pages(input : GetListElementsRequest) : ::Iterator(GetListElementsResponse)
      Paginators::GetListElements.new(self, input)
    end

    define_kwargs_overload(:get_list_elements_pages, GetListElementsRequest, ::Iterator(GetListElementsResponse))

    def get_list_elements_each_item(input : GetListElementsRequest) : ::Iterator(::String)
      get_list_elements_pages(input).flat_map do |page|
        page.elements || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_list_elements_each_item, GetListElementsRequest, ::Iterator(::String))

    def get_lists_metadata_pages(input : GetListsMetadataRequest) : ::Iterator(GetListsMetadataResponse)
      Paginators::GetListsMetadata.new(self, input)
    end

    define_kwargs_overload(:get_lists_metadata_pages, GetListsMetadataRequest, ::Iterator(GetListsMetadataResponse))

    def get_lists_metadata_each_item(input : GetListsMetadataRequest) : ::Iterator(AllowDenyList)
      get_lists_metadata_pages(input).flat_map do |page|
        page.lists || ::Array(AllowDenyList?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_lists_metadata_each_item, GetListsMetadataRequest, ::Iterator(AllowDenyList))

    def get_models_pages(input : GetModelsRequest) : ::Iterator(GetModelsResponse)
      Paginators::GetModels.new(self, input)
    end

    define_kwargs_overload(:get_models_pages, GetModelsRequest, ::Iterator(GetModelsResponse))

    def get_models_each_item(input : GetModelsRequest) : ::Iterator(Model)
      get_models_pages(input).flat_map do |page|
        page.models || ::Array(Model?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_models_each_item, GetModelsRequest, ::Iterator(Model))

    def get_outcomes_pages(input : GetOutcomesRequest) : ::Iterator(GetOutcomesResponse)
      Paginators::GetOutcomes.new(self, input)
    end

    define_kwargs_overload(:get_outcomes_pages, GetOutcomesRequest, ::Iterator(GetOutcomesResponse))

    def get_outcomes_each_item(input : GetOutcomesRequest) : ::Iterator(Outcome)
      get_outcomes_pages(input).flat_map do |page|
        page.outcomes || ::Array(Outcome?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_outcomes_each_item, GetOutcomesRequest, ::Iterator(Outcome))

    def get_rules_pages(input : GetRulesRequest) : ::Iterator(GetRulesResponse)
      Paginators::GetRules.new(self, input)
    end

    define_kwargs_overload(:get_rules_pages, GetRulesRequest, ::Iterator(GetRulesResponse))

    def get_rules_each_item(input : GetRulesRequest) : ::Iterator(RuleDetail)
      get_rules_pages(input).flat_map do |page|
        page.rule_details || ::Array(RuleDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_rules_each_item, GetRulesRequest, ::Iterator(RuleDetail))

    def get_variables_pages(input : GetVariablesRequest) : ::Iterator(GetVariablesResponse)
      Paginators::GetVariables.new(self, input)
    end

    define_kwargs_overload(:get_variables_pages, GetVariablesRequest, ::Iterator(GetVariablesResponse))

    def get_variables_each_item(input : GetVariablesRequest) : ::Iterator(Variable)
      get_variables_pages(input).flat_map do |page|
        page.variables || ::Array(Variable?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_variables_each_item, GetVariablesRequest, ::Iterator(Variable))

    def list_event_predictions_pages(input : ListEventPredictionsRequest) : ::Iterator(ListEventPredictionsResponse)
      Paginators::ListEventPredictions.new(self, input)
    end

    define_kwargs_overload(:list_event_predictions_pages, ListEventPredictionsRequest, ::Iterator(ListEventPredictionsResponse))

    def list_event_predictions_each_item(input : ListEventPredictionsRequest) : ::Iterator(EventPredictionSummary)
      list_event_predictions_pages(input).flat_map do |page|
        page.event_prediction_summaries || ::Array(EventPredictionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_predictions_each_item, ListEventPredictionsRequest, ::Iterator(EventPredictionSummary))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))
    OPERATIONS = {
      {name: :batch_create_variable, input: BatchCreateVariableRequest, output: BatchCreateVariableResponse, kind: :request},
      {name: :batch_get_variable, input: BatchGetVariableRequest, output: BatchGetVariableResponse, kind: :request},
      {name: :cancel_batch_import_job, input: CancelBatchImportJobRequest, output: CancelBatchImportJobResponse, kind: :request},
      {name: :cancel_batch_prediction_job, input: CancelBatchPredictionJobRequest, output: CancelBatchPredictionJobResponse, kind: :request},
      {name: :create_batch_import_job, input: CreateBatchImportJobRequest, output: CreateBatchImportJobResponse, kind: :request},
      {name: :create_batch_prediction_job, input: CreateBatchPredictionJobRequest, output: CreateBatchPredictionJobResponse, kind: :request},
      {name: :create_detector_version, input: CreateDetectorVersionRequest, output: CreateDetectorVersionResponse, kind: :request},
      {name: :create_list, input: CreateListRequest, output: CreateListResponse, kind: :request},
      {name: :create_model, input: CreateModelRequest, output: CreateModelResponse, kind: :request},
      {name: :create_model_version, input: CreateModelVersionRequest, output: CreateModelVersionResponse, kind: :request},
      {name: :create_rule, input: CreateRuleRequest, output: CreateRuleResponse, kind: :request},
      {name: :create_variable, input: CreateVariableRequest, output: CreateVariableResponse, kind: :request},
      {name: :delete_batch_import_job, input: DeleteBatchImportJobRequest, output: DeleteBatchImportJobResponse, kind: :request},
      {name: :delete_batch_prediction_job, input: DeleteBatchPredictionJobRequest, output: DeleteBatchPredictionJobResponse, kind: :request},
      {name: :delete_detector, input: DeleteDetectorRequest, output: DeleteDetectorResponse, kind: :request},
      {name: :delete_detector_version, input: DeleteDetectorVersionRequest, output: DeleteDetectorVersionResponse, kind: :request},
      {name: :delete_entity_type, input: DeleteEntityTypeRequest, output: DeleteEntityTypeResponse, kind: :request},
      {name: :delete_event, input: DeleteEventRequest, output: DeleteEventResponse, kind: :request},
      {name: :delete_events_by_event_type, input: DeleteEventsByEventTypeRequest, output: DeleteEventsByEventTypeResponse, kind: :request},
      {name: :delete_event_type, input: DeleteEventTypeRequest, output: DeleteEventTypeResponse, kind: :request},
      {name: :delete_external_model, input: DeleteExternalModelRequest, output: DeleteExternalModelResponse, kind: :request},
      {name: :delete_label, input: DeleteLabelRequest, output: DeleteLabelResponse, kind: :request},
      {name: :delete_list, input: DeleteListRequest, output: DeleteListResponse, kind: :request},
      {name: :delete_model, input: DeleteModelRequest, output: DeleteModelResponse, kind: :request},
      {name: :delete_model_version, input: DeleteModelVersionRequest, output: DeleteModelVersionResponse, kind: :request},
      {name: :delete_outcome, input: DeleteOutcomeRequest, output: DeleteOutcomeResponse, kind: :request},
      {name: :delete_rule, input: DeleteRuleRequest, output: DeleteRuleResponse, kind: :request},
      {name: :delete_variable, input: DeleteVariableRequest, output: DeleteVariableResponse, kind: :request},
      {name: :describe_detector, input: DescribeDetectorRequest, output: DescribeDetectorResponse, kind: :request},
      {name: :describe_model_versions, input: DescribeModelVersionsRequest, output: DescribeModelVersionsResponse, kind: :request},
      {name: :get_batch_import_jobs, input: GetBatchImportJobsRequest, output: GetBatchImportJobsResponse, kind: :request},
      {name: :get_batch_prediction_jobs, input: GetBatchPredictionJobsRequest, output: GetBatchPredictionJobsResponse, kind: :request},
      {name: :get_delete_events_by_event_type_status, input: GetDeleteEventsByEventTypeStatusRequest, output: GetDeleteEventsByEventTypeStatusResponse, kind: :request},
      {name: :get_detectors, input: GetDetectorsRequest, output: GetDetectorsResponse, kind: :request},
      {name: :get_detector_version, input: GetDetectorVersionRequest, output: GetDetectorVersionResponse, kind: :request},
      {name: :get_entity_types, input: GetEntityTypesRequest, output: GetEntityTypesResponse, kind: :request},
      {name: :get_event, input: GetEventRequest, output: GetEventResponse, kind: :request},
      {name: :get_event_prediction, input: GetEventPredictionRequest, output: GetEventPredictionResponse, kind: :request},
      {name: :get_event_prediction_metadata, input: GetEventPredictionMetadataRequest, output: GetEventPredictionMetadataResponse, kind: :request},
      {name: :get_event_types, input: GetEventTypesRequest, output: GetEventTypesResponse, kind: :request},
      {name: :get_external_models, input: GetExternalModelsRequest, output: GetExternalModelsResponse, kind: :request},
      {name: :get_kms_encryption_key, input: ::Nil, output: GetKMSEncryptionKeyResponse, kind: :unit_input},
      {name: :get_labels, input: GetLabelsRequest, output: GetLabelsResponse, kind: :request},
      {name: :get_list_elements, input: GetListElementsRequest, output: GetListElementsResponse, kind: :request},
      {name: :get_lists_metadata, input: GetListsMetadataRequest, output: GetListsMetadataResponse, kind: :request},
      {name: :get_models, input: GetModelsRequest, output: GetModelsResponse, kind: :request},
      {name: :get_model_version, input: GetModelVersionRequest, output: GetModelVersionResponse, kind: :request},
      {name: :get_outcomes, input: GetOutcomesRequest, output: GetOutcomesResponse, kind: :request},
      {name: :get_rules, input: GetRulesRequest, output: GetRulesResponse, kind: :request},
      {name: :get_variables, input: GetVariablesRequest, output: GetVariablesResponse, kind: :request},
      {name: :list_event_predictions, input: ListEventPredictionsRequest, output: ListEventPredictionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_detector, input: PutDetectorRequest, output: PutDetectorResponse, kind: :request},
      {name: :put_entity_type, input: PutEntityTypeRequest, output: PutEntityTypeResponse, kind: :request},
      {name: :put_event_type, input: PutEventTypeRequest, output: PutEventTypeResponse, kind: :request},
      {name: :put_external_model, input: PutExternalModelRequest, output: PutExternalModelResponse, kind: :request},
      {name: :put_kms_encryption_key, input: PutKMSEncryptionKeyRequest, output: PutKMSEncryptionKeyResponse, kind: :request},
      {name: :put_label, input: PutLabelRequest, output: PutLabelResponse, kind: :request},
      {name: :put_outcome, input: PutOutcomeRequest, output: PutOutcomeResponse, kind: :request},
      {name: :send_event, input: SendEventRequest, output: SendEventResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_detector_version, input: UpdateDetectorVersionRequest, output: UpdateDetectorVersionResponse, kind: :request},
      {name: :update_detector_version_metadata, input: UpdateDetectorVersionMetadataRequest, output: UpdateDetectorVersionMetadataResponse, kind: :request},
      {name: :update_detector_version_status, input: UpdateDetectorVersionStatusRequest, output: UpdateDetectorVersionStatusResponse, kind: :request},
      {name: :update_event_label, input: UpdateEventLabelRequest, output: UpdateEventLabelResponse, kind: :request},
      {name: :update_list, input: UpdateListRequest, output: UpdateListResponse, kind: :request},
      {name: :update_model, input: UpdateModelRequest, output: UpdateModelResponse, kind: :request},
      {name: :update_model_version, input: UpdateModelVersionRequest, output: UpdateModelVersionResponse, kind: :request},
      {name: :update_model_version_status, input: UpdateModelVersionStatusRequest, output: UpdateModelVersionStatusResponse, kind: :request},
      {name: :update_rule_metadata, input: UpdateRuleMetadataRequest, output: UpdateRuleMetadataResponse, kind: :request},
      {name: :update_rule_version, input: UpdateRuleVersionRequest, output: UpdateRuleVersionResponse, kind: :request},
      {name: :update_variable, input: UpdateVariableRequest, output: UpdateVariableResponse, kind: :request},
    }
  end
end
