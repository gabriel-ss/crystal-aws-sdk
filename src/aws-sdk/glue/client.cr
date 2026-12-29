require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Glue
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSGlue", "glue", "1.1", config, sdk_id: "Glue")
    end

    # Associates one or more glossary terms with an asset in Glue Data
    # Catalog.
    json_operation associate_glossary_terms, "AssociateGlossaryTerms", ::AWS::Glue::AssociateGlossaryTermsRequest, ::AWS::Glue::AssociateGlossaryTermsResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Creates one or more partitions in a batch operation.
    json_operation batch_create_partition, "BatchCreatePartition", ::AWS::Glue::BatchCreatePartitionRequest, ::AWS::Glue::BatchCreatePartitionResponse,
      errors: [AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Deletes a list of connection definitions from the Data Catalog.
    json_operation batch_delete_connection, "BatchDeleteConnection", ::AWS::Glue::BatchDeleteConnectionRequest, ::AWS::Glue::BatchDeleteConnectionResponse,
      errors: [InternalServiceException, OperationTimeoutException]

    # Deletes one or more partitions in a batch operation.
    json_operation batch_delete_partition, "BatchDeletePartition", ::AWS::Glue::BatchDeletePartitionRequest, ::AWS::Glue::BatchDeletePartitionResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes multiple tables at once.
    #
    # **Note:**
    #
    # After completing this operation, you no longer have access to the
    # table versions and partitions that belong to the deleted table. Glue
    # deletes these "orphaned" resources asynchronously in a timely manner,
    # at the discretion of the service.
    #
    # To ensure the immediate deletion of all related resources, before
    # calling `BatchDeleteTable`, use `DeleteTableVersion` or
    # `BatchDeleteTableVersion`, and `DeletePartition` or
    # `BatchDeletePartition`, to delete any resources that belong to the
    # table.
    json_operation batch_delete_table, "BatchDeleteTable", ::AWS::Glue::BatchDeleteTableRequest, ::AWS::Glue::BatchDeleteTableResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNotReadyException]

    # Deletes a specified batch of versions of a table.
    json_operation batch_delete_table_version, "BatchDeleteTableVersion", ::AWS::Glue::BatchDeleteTableVersionRequest, ::AWS::Glue::BatchDeleteTableVersionResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves information about a list of blueprints.
    json_operation batch_get_blueprints, "BatchGetBlueprints", ::AWS::Glue::BatchGetBlueprintsRequest, ::AWS::Glue::BatchGetBlueprintsResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns a list of resource metadata for a given list of crawler names.
    # After calling the `ListCrawlers` operation, you can call this
    # operation to access the data to which you have been granted
    # permissions. This operation supports all IAM permissions, including
    # permission conditions that uses tags.
    json_operation batch_get_crawlers, "BatchGetCrawlers", ::AWS::Glue::BatchGetCrawlersRequest, ::AWS::Glue::BatchGetCrawlersResponse,
      errors: [InvalidInputException, OperationTimeoutException]

    # Retrieves the details for the custom patterns specified by a list of
    # names.
    json_operation batch_get_custom_entity_types, "BatchGetCustomEntityTypes", ::AWS::Glue::BatchGetCustomEntityTypesRequest, ::AWS::Glue::BatchGetCustomEntityTypesResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves a list of data quality results for the specified result IDs.
    json_operation batch_get_data_quality_result, "BatchGetDataQualityResult", ::AWS::Glue::BatchGetDataQualityResultRequest, ::AWS::Glue::BatchGetDataQualityResultResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException],
      traits: {response_contains_sensitive: true}

    # Retrieves a list of data quality results for the specified result IDs.
    # You can specify up to 100 result IDs in a single request.
    json_operation batch_get_data_quality_result_v2, "BatchGetDataQualityResultV2", ::AWS::Glue::BatchGetDataQualityResultV2Request, ::AWS::Glue::BatchGetDataQualityResultV2Response,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException],
      traits: {response_contains_sensitive: true}

    # Retrieves the details of multiple evaluation runs in a single request.
    json_operation batch_get_data_quality_ruleset_evaluation_run, "BatchGetDataQualityRulesetEvaluationRun", ::AWS::Glue::BatchGetDataQualityRulesetEvaluationRunRequest, ::AWS::Glue::BatchGetDataQualityRulesetEvaluationRunResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns a list of resource metadata for a given list of development
    # endpoint names. After calling the `ListDevEndpoints` operation, you
    # can call this operation to access the data to which you have been
    # granted permissions. This operation supports all IAM permissions,
    # including permission conditions that uses tags.
    json_operation batch_get_dev_endpoints, "BatchGetDevEndpoints", ::AWS::Glue::BatchGetDevEndpointsRequest, ::AWS::Glue::BatchGetDevEndpointsResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves multiple items from an iterable form on an asset in Glue
    # Data Catalog in a single request.
    json_operation batch_get_iterable_forms, "BatchGetIterableForms", ::AWS::Glue::BatchGetIterableFormsRequest, ::AWS::Glue::BatchGetIterableFormsResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Returns a list of resource metadata for a given list of job names.
    # After calling the `ListJobs` operation, you can call this operation to
    # access the data to which you have been granted permissions. This
    # operation supports all IAM permissions, including permission
    # conditions that uses tags.
    json_operation batch_get_jobs, "BatchGetJobs", ::AWS::Glue::BatchGetJobsRequest, ::AWS::Glue::BatchGetJobsResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException],
      traits: {response_contains_sensitive: true}

    # Retrieves partitions in a batch request.
    json_operation batch_get_partition, "BatchGetPartition", ::AWS::Glue::BatchGetPartitionRequest, ::AWS::Glue::BatchGetPartitionResponse,
      errors: [EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, InvalidStateException, OperationTimeoutException]

    # Returns the configuration for the specified table optimizers.
    json_operation batch_get_table_optimizer, "BatchGetTableOptimizer", ::AWS::Glue::BatchGetTableOptimizerRequest, ::AWS::Glue::BatchGetTableOptimizerResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Returns a list of resource metadata for a given list of trigger names.
    # After calling the `ListTriggers` operation, you can call this
    # operation to access the data to which you have been granted
    # permissions. This operation supports all IAM permissions, including
    # permission conditions that uses tags.
    json_operation batch_get_triggers, "BatchGetTriggers", ::AWS::Glue::BatchGetTriggersRequest, ::AWS::Glue::BatchGetTriggersResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns a list of resource metadata for a given list of workflow
    # names. After calling the `ListWorkflows` operation, you can call this
    # operation to access the data to which you have been granted
    # permissions. This operation supports all IAM permissions, including
    # permission conditions that uses tags.
    json_operation batch_get_workflows, "BatchGetWorkflows", ::AWS::Glue::BatchGetWorkflowsRequest, ::AWS::Glue::BatchGetWorkflowsResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Annotate datapoints over time for a specific data quality statistic.
    # The API requires both profileID and statisticID as part of the
    # InclusionAnnotation input. The API only works for a single statisticId
    # across multiple profiles.
    json_operation batch_put_data_quality_statistic_annotation, "BatchPutDataQualityStatisticAnnotation", ::AWS::Glue::BatchPutDataQualityStatisticAnnotationRequest, ::AWS::Glue::BatchPutDataQualityStatisticAnnotationResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, ResourceNumberLimitExceededException]

    # Stops one or more job runs for a specified job definition.
    json_operation batch_stop_job_run, "BatchStopJobRun", ::AWS::Glue::BatchStopJobRunRequest, ::AWS::Glue::BatchStopJobRunResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates one or more partitions in a batch operation.
    json_operation batch_update_partition, "BatchUpdatePartition", ::AWS::Glue::BatchUpdatePartitionRequest, ::AWS::Glue::BatchUpdatePartitionResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Cancels the specified recommendation run that was being used to
    # generate rules.
    json_operation cancel_data_quality_rule_recommendation_run, "CancelDataQualityRuleRecommendationRun", ::AWS::Glue::CancelDataQualityRuleRecommendationRunRequest, ::AWS::Glue::CancelDataQualityRuleRecommendationRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Cancels a run where a ruleset is being evaluated against a data
    # source.
    json_operation cancel_data_quality_ruleset_evaluation_run, "CancelDataQualityRulesetEvaluationRun", ::AWS::Glue::CancelDataQualityRulesetEvaluationRunRequest, ::AWS::Glue::CancelDataQualityRulesetEvaluationRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Cancels (stops) a task run. Machine learning task runs are
    # asynchronous tasks that Glue runs on your behalf as part of various
    # machine learning workflows. You can cancel a machine learning task run
    # at any time by calling `CancelMLTaskRun` with a task run's parent
    # transform's `TransformID` and the task run's `TaskRunId`.
    json_operation cancel_ml_task_run, "CancelMLTaskRun", ::AWS::Glue::CancelMLTaskRunRequest, ::AWS::Glue::CancelMLTaskRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Cancels the statement.
    json_operation cancel_statement, "CancelStatement", ::AWS::Glue::CancelStatementRequest, ::AWS::Glue::CancelStatementResponse,
      errors: [AccessDeniedException, EntityNotFoundException, IllegalSessionStateException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Validates the supplied schema. This call has no side effects, it
    # simply validates using the supplied schema using `DataFormat` as the
    # format. Since it does not take a schema set name, no compatibility
    # checks are performed.
    json_operation check_schema_version_validity, "CheckSchemaVersionValidity", ::AWS::Glue::CheckSchemaVersionValidityRequest, ::AWS::Glue::CheckSchemaVersionValidityResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException]

    # Registers a blueprint with Glue.
    json_operation create_blueprint, "CreateBlueprint", ::AWS::Glue::CreateBlueprintRequest, ::AWS::Glue::CreateBlueprintResponse,
      errors: [AlreadyExistsException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a new catalog in the Glue Data Catalog.
    json_operation create_catalog, "CreateCatalog", ::AWS::Glue::CreateCatalogRequest, ::AWS::Glue::CreateCatalogResponse,
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, FederatedResourceAlreadyExistsException, FederationSourceException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a classifier in the user's account. This can be a
    # `GrokClassifier`, an `XMLClassifier`, a `JsonClassifier`, or a
    # `CsvClassifier`, depending on which field of the request is present.
    json_operation create_classifier, "CreateClassifier", ::AWS::Glue::CreateClassifierRequest, ::AWS::Glue::CreateClassifierResponse,
      errors: [AlreadyExistsException, InvalidInputException, OperationTimeoutException]

    # Creates settings for a column statistics task.
    json_operation create_column_statistics_task_settings, "CreateColumnStatisticsTaskSettings", ::AWS::Glue::CreateColumnStatisticsTaskSettingsRequest, ::AWS::Glue::CreateColumnStatisticsTaskSettingsResponse,
      errors: [AccessDeniedException, AlreadyExistsException, ColumnStatisticsTaskRunningException, EntityNotFoundException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a connection definition in the Data Catalog.
    #
    # Connections used for creating federated resources require the IAM
    # `glue:PassConnection` permission.
    json_operation create_connection, "CreateConnection", ::AWS::Glue::CreateConnectionRequest, ::AWS::Glue::CreateConnectionResponse,
      errors: [AlreadyExistsException, GlueEncryptionException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a new crawler with specified targets, role, configuration, and
    # optional schedule. At least one crawl target must be specified, in the
    # `s3Targets` field, the `jdbcTargets` field, or the `DynamoDBTargets`
    # field.
    json_operation create_crawler, "CreateCrawler", ::AWS::Glue::CreateCrawlerRequest, ::AWS::Glue::CreateCrawlerResponse,
      errors: [AlreadyExistsException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a custom pattern that is used to detect sensitive data across
    # the columns and rows of your structured data.
    #
    # Each custom pattern you create specifies a regular expression and an
    # optional list of context words. If no context words are passed only a
    # regular expression is checked.
    json_operation create_custom_entity_type, "CreateCustomEntityType", ::AWS::Glue::CreateCustomEntityTypeRequest, ::AWS::Glue::CreateCustomEntityTypeResponse,
      errors: [AccessDeniedException, AlreadyExistsException, IdempotentParameterMismatchException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a new database in a Data Catalog.
    json_operation create_database, "CreateDatabase", ::AWS::Glue::CreateDatabaseRequest, ::AWS::Glue::CreateDatabaseResponse,
      errors: [AlreadyExistsException, ConcurrentModificationException, FederatedResourceAlreadyExistsException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a data quality evaluation configuration, which evaluates the
    # data quality of a collection of tables in the Glue Data Catalog once,
    # on a schedule, or when table metadata changes. A configuration applies
    # to a catalog, a database, or a single table, and evaluates every table
    # in scope, including tables added later, without per-table setup.
    #
    # When configurations at more than one level apply to the same table,
    # the most specific configuration applies. Each table is evaluated at
    # most once an hour, whichever triggers you choose.
    json_operation create_data_quality_evaluation_config, "CreateDataQualityEvaluationConfig", ::AWS::Glue::CreateDataQualityEvaluationConfigRequest, ::AWS::Glue::CreateDataQualityEvaluationConfigResponse,
      errors: [AccessDeniedException, AlreadyExistsException, EntityNotFoundException, IdempotentParameterMismatchException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException],
      idempotency_token: true

    # Creates a data quality ruleset with DQDL rules applied to a specified
    # Glue table.
    #
    # You create the ruleset using the Data Quality Definition Language
    # (DQDL). For more information, see the Glue developer guide.
    json_operation create_data_quality_ruleset, "CreateDataQualityRuleset", ::AWS::Glue::CreateDataQualityRulesetRequest, ::AWS::Glue::CreateDataQualityRulesetResponse,
      errors: [AlreadyExistsException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a new development endpoint.
    json_operation create_dev_endpoint, "CreateDevEndpoint", ::AWS::Glue::CreateDevEndpointRequest, ::AWS::Glue::CreateDevEndpointResponse,
      errors: [AccessDeniedException, AlreadyExistsException, IdempotentParameterMismatchException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException, ValidationException]

    # Creates a business glossary in Glue Data Catalog. A glossary is a
    # container for glossary terms that define business concepts.
    json_operation create_glossary, "CreateGlossary", ::AWS::Glue::CreateGlossaryRequest, ::AWS::Glue::CreateGlossaryResponse,
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Creates a glossary term within a business glossary in Glue Data
    # Catalog.
    json_operation create_glossary_term, "CreateGlossaryTerm", ::AWS::Glue::CreateGlossaryTermRequest, ::AWS::Glue::CreateGlossaryTermResponse,
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Creates a new Glue Identity Center configuration to enable integration
    # between Glue and Amazon Web Services IAM Identity Center for
    # authentication and authorization.
    json_operation create_glue_identity_center_configuration, "CreateGlueIdentityCenterConfiguration", ::AWS::Glue::CreateGlueIdentityCenterConfigurationRequest, ::AWS::Glue::CreateGlueIdentityCenterConfigurationResponse,
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Creates a Zero-ETL integration in the caller's account between two
    # resources with Amazon Resource Names (ARNs): the `SourceArn` and
    # `TargetArn`.
    json_operation create_integration, "CreateIntegration", ::AWS::Glue::CreateIntegrationRequest, ::AWS::Glue::CreateIntegrationResponse,
      errors: [AccessDeniedException, ConflictException, EntityNotFoundException, IntegrationConflictOperationFault, IntegrationQuotaExceededFault, InternalServerException, InternalServiceException, InvalidInputException, KMSKeyNotAccessibleFault, ResourceNotFoundException, ResourceNumberLimitExceededException, ValidationException]

    # This API can be used for setting up the `ResourceProperty` of the Glue
    # connection (for the source) or Glue database ARN (for the target).
    # These properties can include the role to access the connection or
    # database. To set both source and target properties the same API needs
    # to be invoked with the Glue connection ARN as `ResourceArn` with
    # `SourceProcessingProperties` and the Glue database ARN as
    # `ResourceArn` with `TargetProcessingProperties` respectively.
    json_operation create_integration_resource_property, "CreateIntegrationResourceProperty", ::AWS::Glue::CreateIntegrationResourcePropertyRequest, ::AWS::Glue::CreateIntegrationResourcePropertyResponse,
      errors: [AccessDeniedException, ConflictException, EntityNotFoundException, InternalServerException, InternalServiceException, InvalidInputException, ResourceNotFoundException, ValidationException]

    # This API is used to provide optional override properties for the the
    # tables that need to be replicated. These properties can include
    # properties for filtering and partitioning for the source and target
    # tables. To set both source and target properties the same API need to
    # be invoked with the Glue connection ARN as `ResourceArn` with
    # `SourceTableConfig`, and the Glue database ARN as `ResourceArn` with
    # `TargetTableConfig` respectively.
    json_operation create_integration_table_properties, "CreateIntegrationTableProperties", ::AWS::Glue::CreateIntegrationTablePropertiesRequest, ::AWS::Glue::CreateIntegrationTablePropertiesResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServerException, InternalServiceException, InvalidInputException, ResourceNotFoundException, ValidationException]

    # Creates a new job definition.
    json_operation create_job, "CreateJob", ::AWS::Glue::CreateJobRequest, ::AWS::Glue::CreateJobResponse,
      errors: [AlreadyExistsException, ConcurrentModificationException, IdempotentParameterMismatchException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates an Glue machine learning transform. This operation creates the
    # transform and all the necessary parameters to train it.
    #
    # Call this operation as the first step in the process of using a
    # machine learning transform (such as the `FindMatches` transform) for
    # deduplicating data. You can provide an optional `Description`, in
    # addition to the parameters that you want to use for your algorithm.
    #
    # You must also specify certain parameters for the tasks that Glue runs
    # on your behalf as part of learning from your data and creating a
    # high-quality machine learning transform. These parameters include
    # `Role`, and optionally, `AllocatedCapacity`, `Timeout`, and
    # `MaxRetries`. For more information, see
    # [Jobs](https://docs.aws.amazon.com/glue/latest/dg/aws-glue-api-jobs-job.html).
    json_operation create_ml_transform, "CreateMLTransform", ::AWS::Glue::CreateMLTransformRequest, ::AWS::Glue::CreateMLTransformResponse,
      errors: [AccessDeniedException, AlreadyExistsException, IdempotentParameterMismatchException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a new partition.
    json_operation create_partition, "CreatePartition", ::AWS::Glue::CreatePartitionRequest, ::AWS::Glue::CreatePartitionResponse,
      errors: [AlreadyExistsException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a specified partition index in an existing table.
    json_operation create_partition_index, "CreatePartitionIndex", ::AWS::Glue::CreatePartitionIndexRequest, ::AWS::Glue::CreatePartitionIndexResponse,
      errors: [AlreadyExistsException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a new registry which may be used to hold a collection of
    # schemas.
    json_operation create_registry, "CreateRegistry", ::AWS::Glue::CreateRegistryRequest, ::AWS::Glue::CreateRegistryResponse,
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, InternalServiceException, InvalidInputException, ResourceNumberLimitExceededException]

    # Creates a new schema set and registers the schema definition. Returns
    # an error if the schema set already exists without actually registering
    # the version.
    #
    # When the schema set is created, a version checkpoint will be set to
    # the first version. Compatibility mode "DISABLED" restricts any
    # additional schema versions from being added after the first schema
    # version. For all other compatibility modes, validation of
    # compatibility settings will be applied only from the second version
    # onwards when the `RegisterSchemaVersion` API is used.
    #
    # When this API is called without a `RegistryId`, this will create an
    # entry for a "default-registry" in the registry database tables, if it
    # is not already present.
    json_operation create_schema, "CreateSchema", ::AWS::Glue::CreateSchemaRequest, ::AWS::Glue::CreateSchemaResponse,
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ResourceNumberLimitExceededException]

    # Transforms a directed acyclic graph (DAG) into code.
    json_operation create_script, "CreateScript", ::AWS::Glue::CreateScriptRequest, ::AWS::Glue::CreateScriptResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Creates a new security configuration. A security configuration is a
    # set of security properties that can be used by Glue. You can use a
    # security configuration to encrypt data at rest. For information about
    # using security configurations in Glue, see [Encrypting Data Written by
    # Crawlers, Jobs, and Development
    # Endpoints](https://docs.aws.amazon.com/glue/latest/dg/encryption-security-configuration.html).
    json_operation create_security_configuration, "CreateSecurityConfiguration", ::AWS::Glue::CreateSecurityConfigurationRequest, ::AWS::Glue::CreateSecurityConfigurationResponse,
      errors: [AlreadyExistsException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a new session.
    json_operation create_session, "CreateSession", ::AWS::Glue::CreateSessionRequest, ::AWS::Glue::CreateSessionResponse,
      errors: [AccessDeniedException, AlreadyExistsException, IdempotentParameterMismatchException, InternalServiceException, InvalidInputException, OperationNotSupportedException, OperationTimeoutException, ResourceNumberLimitExceededException, ValidationException]

    # Creates a new table definition in the Data Catalog.
    json_operation create_table, "CreateTable", ::AWS::Glue::CreateTableRequest, ::AWS::Glue::CreateTableResponse,
      errors: [AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNotReadyException, ResourceNumberLimitExceededException]

    # Creates a new table optimizer for a specific function.
    json_operation create_table_optimizer, "CreateTableOptimizer", ::AWS::Glue::CreateTableOptimizerRequest, ::AWS::Glue::CreateTableOptimizerResponse,
      errors: [AccessDeniedException, AlreadyExistsException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException, ValidationException]

    # Creates a new trigger.
    #
    # Job arguments may be logged. Do not pass plaintext secrets as
    # arguments. Retrieve secrets from a Glue Connection, Amazon Web
    # Services Secrets Manager or other secret management mechanism if you
    # intend to keep them within the Job.
    json_operation create_trigger, "CreateTrigger", ::AWS::Glue::CreateTriggerRequest, ::AWS::Glue::CreateTriggerResponse,
      errors: [AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, IdempotentParameterMismatchException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates an Glue usage profile.
    json_operation create_usage_profile, "CreateUsageProfile", ::AWS::Glue::CreateUsageProfileRequest, ::AWS::Glue::CreateUsageProfileResponse,
      errors: [AlreadyExistsException, InternalServiceException, InvalidInputException, OperationNotSupportedException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a new function definition in the Data Catalog.
    json_operation create_user_defined_function, "CreateUserDefinedFunction", ::AWS::Glue::CreateUserDefinedFunctionRequest, ::AWS::Glue::CreateUserDefinedFunctionResponse,
      errors: [AlreadyExistsException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Creates a new workflow.
    json_operation create_workflow, "CreateWorkflow", ::AWS::Glue::CreateWorkflowRequest, ::AWS::Glue::CreateWorkflowResponse,
      errors: [AlreadyExistsException, ConcurrentModificationException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Deletes an asset from Glue Data Catalog.
    json_operation delete_asset, "DeleteAsset", ::AWS::Glue::DeleteAssetRequest, ::AWS::Glue::DeleteAssetResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Deletes a form attachment from an asset in Glue Data Catalog.
    json_operation delete_attachment, "DeleteAttachment", ::AWS::Glue::DeleteAttachmentRequest, ::AWS::Glue::DeleteAttachmentResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Deletes an existing blueprint.
    json_operation delete_blueprint, "DeleteBlueprint", ::AWS::Glue::DeleteBlueprintRequest, ::AWS::Glue::DeleteBlueprintResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Removes the specified catalog from the Glue Data Catalog.
    #
    # After completing this operation, you no longer have access to the
    # databases, tables (and all table versions and partitions that might
    # belong to the tables) and the user-defined functions in the deleted
    # catalog. Glue deletes these "orphaned" resources asynchronously in a
    # timely manner, at the discretion of the service.
    #
    # To ensure the immediate deletion of all related resources before
    # calling the `DeleteCatalog` operation, use `DeleteTableVersion` (or
    # `BatchDeleteTableVersion`), `DeletePartition` (or
    # `BatchDeletePartition`), `DeleteTable` (or `BatchDeleteTable`),
    # `DeleteUserDefinedFunction` and `DeleteDatabase` to delete any
    # resources that belong to the catalog.
    json_operation delete_catalog, "DeleteCatalog", ::AWS::Glue::DeleteCatalogRequest, ::AWS::Glue::DeleteCatalogResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, FederationSourceException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Removes a classifier from the Data Catalog.
    json_operation delete_classifier, "DeleteClassifier", ::AWS::Glue::DeleteClassifierRequest, ::AWS::Glue::DeleteClassifierResponse,
      errors: [EntityNotFoundException, OperationTimeoutException]

    # Delete the partition column statistics of a column.
    #
    # The Identity and Access Management (IAM) permission required for this
    # operation is `DeletePartition`.
    json_operation delete_column_statistics_for_partition, "DeleteColumnStatisticsForPartition", ::AWS::Glue::DeleteColumnStatisticsForPartitionRequest, ::AWS::Glue::DeleteColumnStatisticsForPartitionResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves table statistics of columns.
    #
    # The Identity and Access Management (IAM) permission required for this
    # operation is `DeleteTable`.
    json_operation delete_column_statistics_for_table, "DeleteColumnStatisticsForTable", ::AWS::Glue::DeleteColumnStatisticsForTableRequest, ::AWS::Glue::DeleteColumnStatisticsForTableResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes settings for a column statistics task.
    json_operation delete_column_statistics_task_settings, "DeleteColumnStatisticsTaskSettings", ::AWS::Glue::DeleteColumnStatisticsTaskSettingsRequest, ::AWS::Glue::DeleteColumnStatisticsTaskSettingsResponse,
      errors: [EntityNotFoundException, InvalidInputException, OperationTimeoutException]

    # Deletes a connection from the Data Catalog.
    json_operation delete_connection, "DeleteConnection", ::AWS::Glue::DeleteConnectionRequest, ::AWS::Glue::DeleteConnectionResponse,
      errors: [EntityNotFoundException, OperationTimeoutException]

    # Deletes a custom connection type in Glue.
    #
    # The connection type must exist and be registered before it can be
    # deleted. This operation supports cleanup of connection type resources
    # and helps maintain proper lifecycle management of custom connection
    # types.
    json_operation delete_connection_type, "DeleteConnectionType", ::AWS::Glue::DeleteConnectionTypeRequest, ::AWS::Glue::DeleteConnectionTypeResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ValidationException]

    # Removes a specified crawler from the Glue Data Catalog, unless the
    # crawler state is `RUNNING`.
    json_operation delete_crawler, "DeleteCrawler", ::AWS::Glue::DeleteCrawlerRequest, ::AWS::Glue::DeleteCrawlerResponse,
      errors: [CrawlerRunningException, EntityNotFoundException, OperationTimeoutException, SchedulerTransitioningException]

    # Deletes a custom pattern by specifying its name.
    json_operation delete_custom_entity_type, "DeleteCustomEntityType", ::AWS::Glue::DeleteCustomEntityTypeRequest, ::AWS::Glue::DeleteCustomEntityTypeResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Removes a specified database from a Data Catalog.
    #
    # **Note:**
    #
    # After completing this operation, you no longer have access to the
    # tables (and all table versions and partitions that might belong to the
    # tables) and the user-defined functions in the deleted database. Glue
    # deletes these "orphaned" resources asynchronously in a timely manner,
    # at the discretion of the service.
    #
    # To ensure the immediate deletion of all related resources, before
    # calling `DeleteDatabase`, use `DeleteTableVersion` or
    # `BatchDeleteTableVersion`, `DeletePartition` or
    # `BatchDeletePartition`, `DeleteUserDefinedFunction`, and `DeleteTable`
    # or `BatchDeleteTable`, to delete any resources that belong to the
    # database.
    json_operation delete_database, "DeleteDatabase", ::AWS::Glue::DeleteDatabaseRequest, ::AWS::Glue::DeleteDatabaseResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes a data quality evaluation configuration.
    json_operation delete_data_quality_evaluation_config, "DeleteDataQualityEvaluationConfig", ::AWS::Glue::DeleteDataQualityEvaluationConfigRequest, ::AWS::Glue::DeleteDataQualityEvaluationConfigResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes a data quality ruleset.
    json_operation delete_data_quality_ruleset, "DeleteDataQualityRuleset", ::AWS::Glue::DeleteDataQualityRulesetRequest, ::AWS::Glue::DeleteDataQualityRulesetResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes a specified development endpoint.
    json_operation delete_dev_endpoint, "DeleteDevEndpoint", ::AWS::Glue::DeleteDevEndpointRequest, ::AWS::Glue::DeleteDevEndpointResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes a form type from Glue Data Catalog. A form type cannot be
    # deleted if it is still referenced by an asset type.
    json_operation delete_form_type, "DeleteFormType", ::AWS::Glue::DeleteFormTypeRequest, ::AWS::Glue::DeleteFormTypeResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, ConflictException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Deletes a business glossary from Glue Data Catalog. A glossary cannot
    # be deleted if it still contains glossary terms.
    json_operation delete_glossary, "DeleteGlossary", ::AWS::Glue::DeleteGlossaryRequest, ::AWS::Glue::DeleteGlossaryResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, ConflictException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Deletes a glossary term from Glue Data Catalog.
    json_operation delete_glossary_term, "DeleteGlossaryTerm", ::AWS::Glue::DeleteGlossaryTermRequest, ::AWS::Glue::DeleteGlossaryTermResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, ConflictException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Deletes the existing Glue Identity Center configuration, removing the
    # integration between Glue and Amazon Web Services IAM Identity Center.
    json_operation delete_glue_identity_center_configuration, "DeleteGlueIdentityCenterConfiguration", ::AWS::Glue::DeleteGlueIdentityCenterConfigurationRequest, ::AWS::Glue::DeleteGlueIdentityCenterConfigurationResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes the specified Zero-ETL integration.
    json_operation delete_integration, "DeleteIntegration", ::AWS::Glue::DeleteIntegrationRequest, ::AWS::Glue::DeleteIntegrationResponse,
      errors: [AccessDeniedException, ConflictException, EntityNotFoundException, IntegrationConflictOperationFault, IntegrationNotFoundFault, InternalServerException, InternalServiceException, InvalidInputException, InvalidIntegrationStateFault, InvalidStateException, ValidationException]

    # This API is used for deleting the `ResourceProperty` of the Glue
    # connection (for the source) or Glue database ARN (for the target).
    json_operation delete_integration_resource_property, "DeleteIntegrationResourceProperty", ::AWS::Glue::DeleteIntegrationResourcePropertyRequest, ::AWS::Glue::DeleteIntegrationResourcePropertyResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServerException, InternalServiceException, InvalidInputException, ResourceNotFoundException, ValidationException]

    # Deletes the table properties that have been created for the tables
    # that need to be replicated.
    json_operation delete_integration_table_properties, "DeleteIntegrationTableProperties", ::AWS::Glue::DeleteIntegrationTablePropertiesRequest, ::AWS::Glue::DeleteIntegrationTablePropertiesResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServerException, InternalServiceException, InvalidInputException, ResourceNotFoundException, ValidationException]

    # Deletes a specified job definition. If the job definition is not
    # found, no exception is thrown.
    json_operation delete_job, "DeleteJob", ::AWS::Glue::DeleteJobRequest, ::AWS::Glue::DeleteJobResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes an Glue machine learning transform. Machine learning
    # transforms are a special type of transform that use machine learning
    # to learn the details of the transformation to be performed by learning
    # from examples provided by humans. These transformations are then saved
    # by Glue. If you no longer need a transform, you can delete it by
    # calling `DeleteMLTransforms`. However, any Glue jobs that still
    # reference the deleted transform will no longer succeed.
    json_operation delete_ml_transform, "DeleteMLTransform", ::AWS::Glue::DeleteMLTransformRequest, ::AWS::Glue::DeleteMLTransformResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes a specified partition.
    json_operation delete_partition, "DeletePartition", ::AWS::Glue::DeletePartitionRequest, ::AWS::Glue::DeletePartitionResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes a specified partition index from an existing table.
    json_operation delete_partition_index, "DeletePartitionIndex", ::AWS::Glue::DeletePartitionIndexRequest, ::AWS::Glue::DeletePartitionIndexResponse,
      errors: [ConflictException, EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Delete the entire registry including schema and all of its versions.
    # To get the status of the delete operation, you can call the
    # `GetRegistry` API after the asynchronous call. Deleting a registry
    # will deactivate all online operations for the registry such as the
    # `UpdateRegistry`, `CreateSchema`, `UpdateSchema`, and
    # `RegisterSchemaVersion` APIs.
    json_operation delete_registry, "DeleteRegistry", ::AWS::Glue::DeleteRegistryRequest, ::AWS::Glue::DeleteRegistryResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InvalidInputException]

    # Deletes a specified policy.
    #
    # To restrict who can delete the Data Catalog resource policy, use a
    # `Deny` statement for `glue:DeleteResourcePolicy` in an identity-based
    # policy or a service control policy (SCP), not in the Data Catalog
    # resource policy. This prevents a resource policy from blocking its own
    # removal.
    json_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::Glue::DeleteResourcePolicyRequest, ::AWS::Glue::DeleteResourcePolicyResponse,
      errors: [ConditionCheckFailureException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes the entire schema set, including the schema set and all of its
    # versions. To get the status of the delete operation, you can call
    # `GetSchema` API after the asynchronous call. Deleting a registry will
    # deactivate all online operations for the schema, such as the
    # `GetSchemaByDefinition`, and `RegisterSchemaVersion` APIs.
    json_operation delete_schema, "DeleteSchema", ::AWS::Glue::DeleteSchemaRequest, ::AWS::Glue::DeleteSchemaResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InvalidInputException]

    # Remove versions from the specified schema. A version number or range
    # may be supplied. If the compatibility mode forbids deleting of a
    # version that is necessary, such as BACKWARDS_FULL, an error is
    # returned. Calling the `GetSchemaVersions` API after this call will
    # list the status of the deleted versions.
    #
    # When the range of version numbers contain check pointed version, the
    # API will return a 409 conflict and will not proceed with the deletion.
    # You have to remove the checkpoint first using the
    # `DeleteSchemaCheckpoint` API before using this API.
    #
    # You cannot use the `DeleteSchemaVersions` API to delete the first
    # schema version in the schema set. The first schema version can only be
    # deleted by the `DeleteSchema` API. This operation will also delete the
    # attached `SchemaVersionMetadata` under the schema versions. Hard
    # deletes will be enforced on the database.
    #
    # If the compatibility mode forbids deleting of a version that is
    # necessary, such as BACKWARDS_FULL, an error is returned.
    json_operation delete_schema_versions, "DeleteSchemaVersions", ::AWS::Glue::DeleteSchemaVersionsRequest, ::AWS::Glue::DeleteSchemaVersionsResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InvalidInputException]

    # Deletes a specified security configuration.
    json_operation delete_security_configuration, "DeleteSecurityConfiguration", ::AWS::Glue::DeleteSecurityConfigurationRequest, ::AWS::Glue::DeleteSecurityConfigurationResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes the session.
    json_operation delete_session, "DeleteSession", ::AWS::Glue::DeleteSessionRequest, ::AWS::Glue::DeleteSessionResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, IllegalSessionStateException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Removes a table definition from the Data Catalog.
    #
    # **Note:**
    #
    # After completing this operation, you no longer have access to the
    # table versions and partitions that belong to the deleted table. Glue
    # deletes these "orphaned" resources asynchronously in a timely manner,
    # at the discretion of the service.
    #
    # To ensure the immediate deletion of all related resources, before
    # calling `DeleteTable`, use `DeleteTableVersion` or
    # `BatchDeleteTableVersion`, and `DeletePartition` or
    # `BatchDeletePartition`, to delete any resources that belong to the
    # table.
    json_operation delete_table, "DeleteTable", ::AWS::Glue::DeleteTableRequest, ::AWS::Glue::DeleteTableResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNotReadyException]

    # Deletes an optimizer and all associated metadata for a table. The
    # optimization will no longer be performed on the table.
    json_operation delete_table_optimizer, "DeleteTableOptimizer", ::AWS::Glue::DeleteTableOptimizerRequest, ::AWS::Glue::DeleteTableOptimizerResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Deletes a specified version of a table.
    json_operation delete_table_version, "DeleteTableVersion", ::AWS::Glue::DeleteTableVersionRequest, ::AWS::Glue::DeleteTableVersionResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes a specified trigger. If the trigger is not found, no exception
    # is thrown.
    json_operation delete_trigger, "DeleteTrigger", ::AWS::Glue::DeleteTriggerRequest, ::AWS::Glue::DeleteTriggerResponse,
      errors: [ConcurrentModificationException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes the Glue specified usage profile.
    json_operation delete_usage_profile, "DeleteUsageProfile", ::AWS::Glue::DeleteUsageProfileRequest, ::AWS::Glue::DeleteUsageProfileResponse,
      errors: [InternalServiceException, InvalidInputException, OperationNotSupportedException, OperationTimeoutException]

    # Deletes an existing function definition from the Data Catalog.
    json_operation delete_user_defined_function, "DeleteUserDefinedFunction", ::AWS::Glue::DeleteUserDefinedFunctionRequest, ::AWS::Glue::DeleteUserDefinedFunctionResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Deletes a workflow.
    json_operation delete_workflow, "DeleteWorkflow", ::AWS::Glue::DeleteWorkflowRequest, ::AWS::Glue::DeleteWorkflowResponse,
      errors: [ConcurrentModificationException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # The `DescribeConnectionType` API provides full details of the
    # supported options for a given connection type in Glue. The response
    # includes authentication configuration details that show supported
    # authentication types and properties, and RestConfiguration for custom
    # REST-based connection types registered via `RegisterConnectionType`.
    #
    # See also: `ListConnectionTypes`, `RegisterConnectionType`,
    # `DeleteConnectionType`
    json_operation describe_connection_type, "DescribeConnectionType", ::AWS::Glue::DescribeConnectionTypeRequest, ::AWS::Glue::DescribeConnectionTypeResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, ValidationException]

    # Provides details regarding the entity used with the connection type,
    # with a description of the data model for each field in the selected
    # entity.
    #
    # The response includes all the fields which make up the entity.
    json_operation describe_entity, "DescribeEntity", ::AWS::Glue::DescribeEntityRequest, ::AWS::Glue::DescribeEntityResponse,
      errors: [AccessDeniedException, EntityNotFoundException, FederationSourceException, GlueEncryptionException, InvalidInputException, OperationTimeoutException, ValidationException]

    # Returns a list of inbound integrations for the specified integration.
    json_operation describe_inbound_integrations, "DescribeInboundIntegrations", ::AWS::Glue::DescribeInboundIntegrationsRequest, ::AWS::Glue::DescribeInboundIntegrationsResponse,
      errors: [AccessDeniedException, EntityNotFoundException, IntegrationNotFoundFault, InternalServerException, InternalServiceException, InvalidInputException, OperationNotSupportedException, TargetResourceNotFound, ValidationException]

    # The API is used to retrieve a list of integrations.
    json_operation describe_integrations, "DescribeIntegrations", ::AWS::Glue::DescribeIntegrationsRequest, ::AWS::Glue::DescribeIntegrationsResponse,
      errors: [AccessDeniedException, EntityNotFoundException, IntegrationNotFoundFault, InternalServerException, InternalServiceException, InvalidInputException, ValidationException]

    # Removes the association of one or more glossary terms from an asset in
    # Glue Data Catalog.
    json_operation disassociate_glossary_terms, "DisassociateGlossaryTerms", ::AWS::Glue::DisassociateGlossaryTermsRequest, ::AWS::Glue::DisassociateGlossaryTermsResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Retrieves the metadata for an asset in Glue Data Catalog, including
    # its forms, additional attachments, and associated glossary terms.
    json_operation get_asset, "GetAsset", ::AWS::Glue::GetAssetRequest, ::AWS::Glue::GetAssetResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Retrieves an asset type in Glue Data Catalog by its identifier.
    json_operation get_asset_type, "GetAssetType", ::AWS::Glue::GetAssetTypeRequest, ::AWS::Glue::GetAssetTypeResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Retrieves the details of a blueprint.
    json_operation get_blueprint, "GetBlueprint", ::AWS::Glue::GetBlueprintRequest, ::AWS::Glue::GetBlueprintResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the details of a blueprint run.
    json_operation get_blueprint_run, "GetBlueprintRun", ::AWS::Glue::GetBlueprintRunRequest, ::AWS::Glue::GetBlueprintRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, OperationTimeoutException]

    # Retrieves the details of blueprint runs for a specified blueprint.
    json_operation get_blueprint_runs, "GetBlueprintRuns", ::AWS::Glue::GetBlueprintRunsRequest, ::AWS::Glue::GetBlueprintRunsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # The name of the Catalog to retrieve. This should be all lowercase.
    json_operation get_catalog, "GetCatalog", ::AWS::Glue::GetCatalogRequest, ::AWS::Glue::GetCatalogResponse,
      errors: [AccessDeniedException, EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the catalog discovery mode for the Glue Data Catalog in your
    # account, and any problems with the last change to it.
    json_operation get_catalog_discovery, "GetCatalogDiscovery", ::AWS::Glue::GetCatalogDiscoveryRequest, ::AWS::Glue::GetCatalogDiscoveryResponse,
      errors: [AccessDeniedException, InternalServiceException, ThrottlingException]

    # Retrieves the status of a migration operation.
    json_operation get_catalog_import_status, "GetCatalogImportStatus", ::AWS::Glue::GetCatalogImportStatusRequest, ::AWS::Glue::GetCatalogImportStatusResponse,
      errors: [InternalServiceException, OperationTimeoutException]

    # Retrieves all catalogs defined in a catalog in the Glue Data Catalog.
    # For a Redshift-federated catalog use case, this operation returns the
    # list of catalogs mapped to Redshift databases in the Redshift
    # namespace catalog.
    json_operation get_catalogs, "GetCatalogs", ::AWS::Glue::GetCatalogsRequest, ::AWS::Glue::GetCatalogsResponse,
      errors: [AccessDeniedException, EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieve a classifier by name.
    json_operation get_classifier, "GetClassifier", ::AWS::Glue::GetClassifierRequest, ::AWS::Glue::GetClassifierResponse,
      errors: [EntityNotFoundException, OperationTimeoutException]

    # Lists all classifier objects in the Data Catalog.
    json_operation get_classifiers, "GetClassifiers", ::AWS::Glue::GetClassifiersRequest, ::AWS::Glue::GetClassifiersResponse,
      errors: [OperationTimeoutException]

    # Retrieves partition statistics of columns.
    #
    # The Identity and Access Management (IAM) permission required for this
    # operation is `GetPartition`.
    json_operation get_column_statistics_for_partition, "GetColumnStatisticsForPartition", ::AWS::Glue::GetColumnStatisticsForPartitionRequest, ::AWS::Glue::GetColumnStatisticsForPartitionResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves table statistics of columns.
    #
    # The Identity and Access Management (IAM) permission required for this
    # operation is `GetTable`.
    json_operation get_column_statistics_for_table, "GetColumnStatisticsForTable", ::AWS::Glue::GetColumnStatisticsForTableRequest, ::AWS::Glue::GetColumnStatisticsForTableResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Get the associated metadata/information for a task run, given a task
    # run ID.
    json_operation get_column_statistics_task_run, "GetColumnStatisticsTaskRun", ::AWS::Glue::GetColumnStatisticsTaskRunRequest, ::AWS::Glue::GetColumnStatisticsTaskRunResponse,
      errors: [EntityNotFoundException, InvalidInputException, OperationTimeoutException]

    # Retrieves information about all runs associated with the specified
    # table.
    json_operation get_column_statistics_task_runs, "GetColumnStatisticsTaskRuns", ::AWS::Glue::GetColumnStatisticsTaskRunsRequest, ::AWS::Glue::GetColumnStatisticsTaskRunsResponse,
      errors: [OperationTimeoutException]

    # Gets settings for a column statistics task.
    json_operation get_column_statistics_task_settings, "GetColumnStatisticsTaskSettings", ::AWS::Glue::GetColumnStatisticsTaskSettingsRequest, ::AWS::Glue::GetColumnStatisticsTaskSettingsResponse,
      errors: [EntityNotFoundException, InvalidInputException, OperationTimeoutException]

    # Retrieves a connection definition from the Data Catalog.
    json_operation get_connection, "GetConnection", ::AWS::Glue::GetConnectionRequest, ::AWS::Glue::GetConnectionResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InvalidInputException, OperationTimeoutException]

    # Retrieves a list of connection definitions from the Data Catalog.
    json_operation get_connections, "GetConnections", ::AWS::Glue::GetConnectionsRequest, ::AWS::Glue::GetConnectionsResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InvalidInputException, OperationTimeoutException]

    # Retrieves metadata for a specified crawler.
    json_operation get_crawler, "GetCrawler", ::AWS::Glue::GetCrawlerRequest, ::AWS::Glue::GetCrawlerResponse,
      errors: [EntityNotFoundException, OperationTimeoutException]

    # Retrieves metrics about specified crawlers.
    json_operation get_crawler_metrics, "GetCrawlerMetrics", ::AWS::Glue::GetCrawlerMetricsRequest, ::AWS::Glue::GetCrawlerMetricsResponse,
      errors: [OperationTimeoutException]

    # Retrieves metadata for all crawlers defined in the customer account.
    json_operation get_crawlers, "GetCrawlers", ::AWS::Glue::GetCrawlersRequest, ::AWS::Glue::GetCrawlersResponse,
      errors: [OperationTimeoutException]

    # Retrieves the details of a custom pattern by specifying its name.
    json_operation get_custom_entity_type, "GetCustomEntityType", ::AWS::Glue::GetCustomEntityTypeRequest, ::AWS::Glue::GetCustomEntityTypeResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the URL for the Spark monitoring dashboard for a Glue
    # resource.
    json_operation get_dashboard_url, "GetDashboardUrl", ::AWS::Glue::GetDashboardUrlRequest, ::AWS::Glue::GetDashboardUrlResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationNotSupportedException],
      traits: {response_contains_sensitive: true}

    # Retrieves the definition of a specified database.
    json_operation get_database, "GetDatabase", ::AWS::Glue::GetDatabaseRequest, ::AWS::Glue::GetDatabaseResponse,
      errors: [EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves all databases defined in a given Data Catalog.
    json_operation get_databases, "GetDatabases", ::AWS::Glue::GetDatabasesRequest, ::AWS::Glue::GetDatabasesResponse,
      errors: [EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the security configuration for a specified catalog.
    json_operation get_data_catalog_encryption_settings, "GetDataCatalogEncryptionSettings", ::AWS::Glue::GetDataCatalogEncryptionSettingsRequest, ::AWS::Glue::GetDataCatalogEncryptionSettingsResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the current export configuration for the Glue Data Catalog.
    # The export configuration controls whether catalog metadata is exported
    # to S3 Tables.
    json_operation get_data_catalog_export_configuration, "GetDataCatalogExportConfiguration", ::AWS::Glue::GetDataCatalogExportConfigurationRequest, ::AWS::Glue::GetDataCatalogExportConfigurationResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Transforms a Python script into a directed acyclic graph (DAG).
    json_operation get_dataflow_graph, "GetDataflowGraph", ::AWS::Glue::GetDataflowGraphRequest, ::AWS::Glue::GetDataflowGraphResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves a data quality evaluation configuration.
    json_operation get_data_quality_evaluation_config, "GetDataQualityEvaluationConfig", ::AWS::Glue::GetDataQualityEvaluationConfigRequest, ::AWS::Glue::GetDataQualityEvaluationConfigResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieve the training status of the model along with more information
    # (CompletedOn, StartedOn, FailureReason).
    json_operation get_data_quality_model, "GetDataQualityModel", ::AWS::Glue::GetDataQualityModelRequest, ::AWS::Glue::GetDataQualityModelResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieve a statistic's predictions for a given Profile ID.
    json_operation get_data_quality_model_result, "GetDataQualityModelResult", ::AWS::Glue::GetDataQualityModelResultRequest, ::AWS::Glue::GetDataQualityModelResultResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the result of a data quality rule evaluation.
    json_operation get_data_quality_result, "GetDataQualityResult", ::AWS::Glue::GetDataQualityResultRequest, ::AWS::Glue::GetDataQualityResultResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException],
      traits: {response_contains_sensitive: true}

    # Retrieves the result of a data quality rule evaluation published from
    # any supported data platform.
    json_operation get_data_quality_result_v2, "GetDataQualityResultV2", ::AWS::Glue::GetDataQualityResultV2Request, ::AWS::Glue::GetDataQualityResultV2Response,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException],
      traits: {response_contains_sensitive: true}

    # Gets the specified recommendation run that was used to generate rules.
    json_operation get_data_quality_rule_recommendation_run, "GetDataQualityRuleRecommendationRun", ::AWS::Glue::GetDataQualityRuleRecommendationRunRequest, ::AWS::Glue::GetDataQualityRuleRecommendationRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns an existing ruleset by identifier or name.
    json_operation get_data_quality_ruleset, "GetDataQualityRuleset", ::AWS::Glue::GetDataQualityRulesetRequest, ::AWS::Glue::GetDataQualityRulesetResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves a specific run where a ruleset is evaluated against a data
    # source.
    json_operation get_data_quality_ruleset_evaluation_run, "GetDataQualityRulesetEvaluationRun", ::AWS::Glue::GetDataQualityRulesetEvaluationRunRequest, ::AWS::Glue::GetDataQualityRulesetEvaluationRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves information about a specified development endpoint.
    #
    # **Note:**
    #
    # When you create a development endpoint in a virtual private cloud
    # (VPC), Glue returns only a private IP address, and the public IP
    # address field is not populated. When you create a non-VPC development
    # endpoint, Glue returns only a public IP address.
    json_operation get_dev_endpoint, "GetDevEndpoint", ::AWS::Glue::GetDevEndpointRequest, ::AWS::Glue::GetDevEndpointResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves all the development endpoints in this Amazon Web Services
    # account.
    #
    # **Note:**
    #
    # When you create a development endpoint in a virtual private cloud
    # (VPC), Glue returns only a private IP address and the public IP
    # address field is not populated. When you create a non-VPC development
    # endpoint, Glue returns only a public IP address.
    json_operation get_dev_endpoints, "GetDevEndpoints", ::AWS::Glue::GetDevEndpointsRequest, ::AWS::Glue::GetDevEndpointsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # This API is used to query preview data from a given connection type or
    # from a native Amazon S3 based Glue Data Catalog.
    #
    # Returns records as an array of JSON blobs. Each record is formatted
    # using Jackson JsonNode based on the field type defined by the
    # `DescribeEntity` API.
    #
    # Spark connectors generate schemas according to the same data type
    # mapping as in the `DescribeEntity` API. Spark connectors convert data
    # to the appropriate data types matching the schema when returning rows.
    json_operation get_entity_records, "GetEntityRecords", ::AWS::Glue::GetEntityRecordsRequest, ::AWS::Glue::GetEntityRecordsResponse,
      errors: [AccessDeniedException, EntityNotFoundException, FederationSourceException, GlueEncryptionException, InvalidInputException, OperationTimeoutException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Retrieves a form type in Glue Data Catalog by its identifier.
    json_operation get_form_type, "GetFormType", ::AWS::Glue::GetFormTypeRequest, ::AWS::Glue::GetFormTypeResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Retrieves a business glossary in Glue Data Catalog by its identifier.
    json_operation get_glossary, "GetGlossary", ::AWS::Glue::GetGlossaryRequest, ::AWS::Glue::GetGlossaryResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Retrieves a glossary term in Glue Data Catalog by its identifier.
    json_operation get_glossary_term, "GetGlossaryTerm", ::AWS::Glue::GetGlossaryTermRequest, ::AWS::Glue::GetGlossaryTermResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Retrieves the current Glue Identity Center configuration details,
    # including the associated Identity Center instance and application
    # information.
    json_operation get_glue_identity_center_configuration, "GetGlueIdentityCenterConfiguration", ::AWS::Glue::GetGlueIdentityCenterConfigurationRequest, ::AWS::Glue::GetGlueIdentityCenterConfigurationResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # This API is used for fetching the `ResourceProperty` of the Glue
    # connection (for the source) or Glue database ARN (for the target)
    json_operation get_integration_resource_property, "GetIntegrationResourceProperty", ::AWS::Glue::GetIntegrationResourcePropertyRequest, ::AWS::Glue::GetIntegrationResourcePropertyResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServerException, InternalServiceException, InvalidInputException, ResourceNotFoundException, ValidationException]

    # This API is used to retrieve optional override properties for the
    # tables that need to be replicated. These properties can include
    # properties for filtering and partition for source and target tables.
    json_operation get_integration_table_properties, "GetIntegrationTableProperties", ::AWS::Glue::GetIntegrationTablePropertiesRequest, ::AWS::Glue::GetIntegrationTablePropertiesResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServerException, InternalServiceException, InvalidInputException, ResourceNotFoundException, ValidationException]

    # Retrieves an existing job definition.
    json_operation get_job, "GetJob", ::AWS::Glue::GetJobRequest, ::AWS::Glue::GetJobResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException],
      traits: {response_contains_sensitive: true}

    # Returns information on a job bookmark entry.
    #
    # For more information about enabling and using job bookmarks, see:
    #
    # - [Tracking processed data using job
    #   bookmarks](https://docs.aws.amazon.com/glue/latest/dg/monitor-continuations.html)
    # - [Job parameters used by
    #   Glue](https://docs.aws.amazon.com/glue/latest/dg/aws-glue-programming-etl-glue-arguments.html)
    # - [Job
    #   structure](https://docs.aws.amazon.com/glue/latest/dg/aws-glue-api-jobs-job.html#aws-glue-api-jobs-job-Job)
    json_operation get_job_bookmark, "GetJobBookmark", ::AWS::Glue::GetJobBookmarkRequest, ::AWS::Glue::GetJobBookmarkResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ValidationException]

    # Retrieves the metadata for a given job run. Job run history is
    # accessible for 365 days for your workflow and job run.
    json_operation get_job_run, "GetJobRun", ::AWS::Glue::GetJobRunRequest, ::AWS::Glue::GetJobRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves metadata for all runs of a given job definition.
    #
    # `GetJobRuns` returns the job runs in chronological order, with the
    # newest jobs returned first.
    json_operation get_job_runs, "GetJobRuns", ::AWS::Glue::GetJobRunsRequest, ::AWS::Glue::GetJobRunsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves all current job definitions.
    json_operation get_jobs, "GetJobs", ::AWS::Glue::GetJobsRequest, ::AWS::Glue::GetJobsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException],
      traits: {response_contains_sensitive: true}

    # Retrieves the current status and results of an upgrade analysis.
    json_operation get_job_upgrade_analysis, "GetJobUpgradeAnalysis", ::AWS::Glue::GetJobUpgradeAnalysisRequest, ::AWS::Glue::GetJobUpgradeAnalysisResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationNotSupportedException]

    # Retrieves a lineage node from the Glue Data Catalog, with the nodes
    # immediately upstream and downstream of it. A node represents one
    # dataset or one run in the lineage graph.
    json_operation get_lineage_node, "GetLineageNode", ::AWS::Glue::GetLineageNodeRequest, ::AWS::Glue::GetLineageNodeResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Creates mappings.
    json_operation get_mapping, "GetMapping", ::AWS::Glue::GetMappingRequest, ::AWS::Glue::GetMappingResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Get the associated metadata/information for a task run, given a task
    # run ID.
    json_operation get_materialized_view_refresh_task_run, "GetMaterializedViewRefreshTaskRun", ::AWS::Glue::GetMaterializedViewRefreshTaskRunRequest, ::AWS::Glue::GetMaterializedViewRefreshTaskRunResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InvalidInputException, OperationTimeoutException]

    # Gets details for a specific task run on a machine learning transform.
    # Machine learning task runs are asynchronous tasks that Glue runs on
    # your behalf as part of various machine learning workflows. You can
    # check the stats of any task run by calling `GetMLTaskRun` with the
    # `TaskRunID` and its parent transform's `TransformID`.
    json_operation get_ml_task_run, "GetMLTaskRun", ::AWS::Glue::GetMLTaskRunRequest, ::AWS::Glue::GetMLTaskRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Gets a list of runs for a machine learning transform. Machine learning
    # task runs are asynchronous tasks that Glue runs on your behalf as part
    # of various machine learning workflows. You can get a sortable,
    # filterable list of machine learning task runs by calling
    # `GetMLTaskRuns` with their parent transform's `TransformID` and other
    # optional parameters as documented in this section.
    #
    # This operation returns a list of historic runs and must be paginated.
    json_operation get_ml_task_runs, "GetMLTaskRuns", ::AWS::Glue::GetMLTaskRunsRequest, ::AWS::Glue::GetMLTaskRunsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Gets an Glue machine learning transform artifact and all its
    # corresponding metadata. Machine learning transforms are a special type
    # of transform that use machine learning to learn the details of the
    # transformation to be performed by learning from examples provided by
    # humans. These transformations are then saved by Glue. You can retrieve
    # their metadata by calling `GetMLTransform`.
    json_operation get_ml_transform, "GetMLTransform", ::AWS::Glue::GetMLTransformRequest, ::AWS::Glue::GetMLTransformResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Gets a sortable, filterable list of existing Glue machine learning
    # transforms. Machine learning transforms are a special type of
    # transform that use machine learning to learn the details of the
    # transformation to be performed by learning from examples provided by
    # humans. These transformations are then saved by Glue, and you can
    # retrieve their metadata by calling `GetMLTransforms`.
    json_operation get_ml_transforms, "GetMLTransforms", ::AWS::Glue::GetMLTransformsRequest, ::AWS::Glue::GetMLTransformsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves information about a specified partition.
    json_operation get_partition, "GetPartition", ::AWS::Glue::GetPartitionRequest, ::AWS::Glue::GetPartitionResponse,
      errors: [EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the partition indexes associated with a table.
    json_operation get_partition_indexes, "GetPartitionIndexes", ::AWS::Glue::GetPartitionIndexesRequest, ::AWS::Glue::GetPartitionIndexesResponse,
      errors: [ConflictException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves information about the partitions in a table.
    json_operation get_partitions, "GetPartitions", ::AWS::Glue::GetPartitionsRequest, ::AWS::Glue::GetPartitionsResponse,
      errors: [EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, InvalidStateException, OperationTimeoutException, ResourceNotReadyException]

    # Gets code to perform a specified mapping.
    json_operation get_plan, "GetPlan", ::AWS::Glue::GetPlanRequest, ::AWS::Glue::GetPlanResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Describes the specified registry in detail.
    json_operation get_registry, "GetRegistry", ::AWS::Glue::GetRegistryRequest, ::AWS::Glue::GetRegistryResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Retrieves the resource policies set on individual resources by
    # Resource Access Manager during cross-account permission grants. Also
    # retrieves the Data Catalog resource policy.
    #
    # If you enabled metadata encryption in Data Catalog settings, and you
    # do not have permission on the KMS key, the operation can't return the
    # Data Catalog resource policy.
    json_operation get_resource_policies, "GetResourcePolicies", ::AWS::Glue::GetResourcePoliciesRequest, ::AWS::Glue::GetResourcePoliciesResponse,
      errors: [GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves a specified resource policy.
    json_operation get_resource_policy, "GetResourcePolicy", ::AWS::Glue::GetResourcePolicyRequest, ::AWS::Glue::GetResourcePolicyResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Describes the specified schema in detail.
    json_operation get_schema, "GetSchema", ::AWS::Glue::GetSchemaRequest, ::AWS::Glue::GetSchemaResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Retrieves a schema by the `SchemaDefinition`. The schema definition is
    # sent to the Schema Registry, canonicalized, and hashed. If the hash is
    # matched within the scope of the `SchemaName` or ARN (or the default
    # registry, if none is supplied), that schema’s metadata is returned.
    # Otherwise, a 404 or NotFound error is returned. Schema versions in
    # `Deleted` statuses will not be included in the results.
    json_operation get_schema_by_definition, "GetSchemaByDefinition", ::AWS::Glue::GetSchemaByDefinitionRequest, ::AWS::Glue::GetSchemaByDefinitionResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Get the specified schema by its unique ID assigned when a version of
    # the schema is created or registered. Schema versions in Deleted status
    # will not be included in the results.
    json_operation get_schema_version, "GetSchemaVersion", ::AWS::Glue::GetSchemaVersionRequest, ::AWS::Glue::GetSchemaVersionResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Fetches the schema version difference in the specified difference type
    # between two stored schema versions in the Schema Registry.
    #
    # This API allows you to compare two schema versions between two schema
    # definitions under the same schema.
    json_operation get_schema_versions_diff, "GetSchemaVersionsDiff", ::AWS::Glue::GetSchemaVersionsDiffRequest, ::AWS::Glue::GetSchemaVersionsDiffResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Retrieves a specified security configuration.
    json_operation get_security_configuration, "GetSecurityConfiguration", ::AWS::Glue::GetSecurityConfigurationRequest, ::AWS::Glue::GetSecurityConfigurationResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves a list of all security configurations.
    json_operation get_security_configurations, "GetSecurityConfigurations", ::AWS::Glue::GetSecurityConfigurationsRequest, ::AWS::Glue::GetSecurityConfigurationsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the session.
    json_operation get_session, "GetSession", ::AWS::Glue::GetSessionRequest, ::AWS::Glue::GetSessionResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the Spark Connect endpoint URL and authentication token for an
    # interactive session.
    json_operation get_session_endpoint, "GetSessionEndpoint", ::AWS::Glue::GetSessionEndpointRequest, ::AWS::Glue::GetSessionEndpointResponse,
      errors: [AccessDeniedException, EntityNotFoundException, IllegalSessionStateException, InternalServiceException, InvalidInputException, OperationNotSupportedException, OperationTimeoutException],
      traits: {response_contains_sensitive: true}

    # Retrieves the statement.
    json_operation get_statement, "GetStatement", ::AWS::Glue::GetStatementRequest, ::AWS::Glue::GetStatementResponse,
      errors: [AccessDeniedException, EntityNotFoundException, IllegalSessionStateException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the system logs for a job run.
    json_operation get_system_logs_for_job_run, "GetSystemLogsForJobRun", ::AWS::Glue::GetSystemLogsForJobRunRequest, ::AWS::Glue::GetSystemLogsForJobRunResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the system logs for an interactive session.
    json_operation get_system_logs_for_session, "GetSystemLogsForSession", ::AWS::Glue::GetSystemLogsForSessionRequest, ::AWS::Glue::GetSystemLogsForSessionResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Retrieves the status and configuration of a single Glue system table
    # for the account in the current Region.
    json_operation get_system_table, "GetSystemTable", ::AWS::Glue::GetSystemTableRequest, ::AWS::Glue::GetSystemTableResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, OperationNotSupportedException, OperationTimeoutException]

    # Retrieves the `Table` definition in a Data Catalog for a specified
    # table.
    json_operation get_table, "GetTable", ::AWS::Glue::GetTableRequest, ::AWS::Glue::GetTableResponse,
      errors: [EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNotReadyException]

    # Returns the configuration of all optimizers associated with a
    # specified table.
    json_operation get_table_optimizer, "GetTableOptimizer", ::AWS::Glue::GetTableOptimizerRequest, ::AWS::Glue::GetTableOptimizerResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Retrieves the definitions of some or all of the tables in a given
    # `Database`.
    json_operation get_tables, "GetTables", ::AWS::Glue::GetTablesRequest, ::AWS::Glue::GetTablesResponse,
      errors: [EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves a specified version of a table.
    json_operation get_table_version, "GetTableVersion", ::AWS::Glue::GetTableVersionRequest, ::AWS::Glue::GetTableVersionResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves a list of strings that identify available versions of a
    # specified table.
    json_operation get_table_versions, "GetTableVersions", ::AWS::Glue::GetTableVersionsRequest, ::AWS::Glue::GetTableVersionsResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves a list of tags associated with a resource.
    json_operation get_tags, "GetTags", ::AWS::Glue::GetTagsRequest, ::AWS::Glue::GetTagsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the definition of a trigger.
    json_operation get_trigger, "GetTrigger", ::AWS::Glue::GetTriggerRequest, ::AWS::Glue::GetTriggerResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Gets all the triggers associated with a job.
    json_operation get_triggers, "GetTriggers", ::AWS::Glue::GetTriggersRequest, ::AWS::Glue::GetTriggersResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves partition metadata from the Data Catalog that contains
    # unfiltered metadata.
    #
    # For IAM authorization, the public IAM action associated with this API
    # is `glue:GetPartition`.
    json_operation get_unfiltered_partition_metadata, "GetUnfilteredPartitionMetadata", ::AWS::Glue::GetUnfilteredPartitionMetadataRequest, ::AWS::Glue::GetUnfilteredPartitionMetadataResponse,
      errors: [EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, PermissionTypeMismatchException]

    # Retrieves partition metadata from the Data Catalog that contains
    # unfiltered metadata.
    #
    # For IAM authorization, the public IAM action associated with this API
    # is `glue:GetPartitions`.
    json_operation get_unfiltered_partitions_metadata, "GetUnfilteredPartitionsMetadata", ::AWS::Glue::GetUnfilteredPartitionsMetadataRequest, ::AWS::Glue::GetUnfilteredPartitionsMetadataResponse,
      errors: [EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, PermissionTypeMismatchException]

    # Allows a third-party analytical engine to retrieve unfiltered table
    # metadata from the Data Catalog.
    #
    # For IAM authorization, the public IAM action associated with this API
    # is `glue:GetTable`.
    json_operation get_unfiltered_table_metadata, "GetUnfilteredTableMetadata", ::AWS::Glue::GetUnfilteredTableMetadataRequest, ::AWS::Glue::GetUnfilteredTableMetadataResponse,
      errors: [EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, PermissionTypeMismatchException]

    # Retrieves information about the specified Glue usage profile.
    json_operation get_usage_profile, "GetUsageProfile", ::AWS::Glue::GetUsageProfileRequest, ::AWS::Glue::GetUsageProfileResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationNotSupportedException, OperationTimeoutException]

    # Retrieves a specified function definition from the Data Catalog.
    json_operation get_user_defined_function, "GetUserDefinedFunction", ::AWS::Glue::GetUserDefinedFunctionRequest, ::AWS::Glue::GetUserDefinedFunctionResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves multiple function definitions from the Data Catalog.
    json_operation get_user_defined_functions, "GetUserDefinedFunctions", ::AWS::Glue::GetUserDefinedFunctionsRequest, ::AWS::Glue::GetUserDefinedFunctionsResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves resource metadata for a workflow.
    json_operation get_workflow, "GetWorkflow", ::AWS::Glue::GetWorkflowRequest, ::AWS::Glue::GetWorkflowResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the metadata for a given workflow run. Job run history is
    # accessible for 90 days for your workflow and job run.
    json_operation get_workflow_run, "GetWorkflowRun", ::AWS::Glue::GetWorkflowRunRequest, ::AWS::Glue::GetWorkflowRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves the workflow run properties which were set during the run.
    json_operation get_workflow_run_properties, "GetWorkflowRunProperties", ::AWS::Glue::GetWorkflowRunPropertiesRequest, ::AWS::Glue::GetWorkflowRunPropertiesResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieves metadata for all runs of a given workflow.
    json_operation get_workflow_runs, "GetWorkflowRuns", ::AWS::Glue::GetWorkflowRunsRequest, ::AWS::Glue::GetWorkflowRunsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Imports an existing Amazon Athena Data Catalog to Glue.
    json_operation import_catalog_to_glue, "ImportCatalogToGlue", ::AWS::Glue::ImportCatalogToGlueRequest, ::AWS::Glue::ImportCatalogToGlueResponse,
      errors: [InternalServiceException, OperationTimeoutException]

    # Lists the asset types defined in Glue Data Catalog.
    json_operation list_asset_types, "ListAssetTypes", ::AWS::Glue::ListAssetTypesRequest, ::AWS::Glue::ListAssetTypesResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Lists all the blueprint names in an account.
    json_operation list_blueprints, "ListBlueprints", ::AWS::Glue::ListBlueprintsRequest, ::AWS::Glue::ListBlueprintsResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # List all task runs for a particular account.
    json_operation list_column_statistics_task_runs, "ListColumnStatisticsTaskRuns", ::AWS::Glue::ListColumnStatisticsTaskRunsRequest, ::AWS::Glue::ListColumnStatisticsTaskRunsResponse,
      errors: [OperationTimeoutException]

    # The `ListConnectionTypes` API provides a discovery mechanism to learn
    # available connection types in Glue. The response contains a list of
    # connection types with high-level details of what is supported for each
    # connection type, including both built-in connection types and custom
    # connection types registered via `RegisterConnectionType`. The
    # connection types listed are the set of supported options for the
    # `ConnectionType` value in the `CreateConnection` API.
    #
    # See also: `DescribeConnectionType`, `RegisterConnectionType`,
    # `DeleteConnectionType`
    json_operation list_connection_types, "ListConnectionTypes", ::AWS::Glue::ListConnectionTypesRequest, ::AWS::Glue::ListConnectionTypesResponse,
      errors: [AccessDeniedException, InternalServiceException]

    # Retrieves the names of all crawler resources in this Amazon Web
    # Services account, or the resources with the specified tag. This
    # operation allows you to see which resources are available in your
    # account, and their names.
    #
    # This operation takes the optional `Tags` field, which you can use as a
    # filter on the response so that tagged resources can be retrieved as a
    # group. If you choose to use tags filtering, only resources with the
    # tag are retrieved.
    json_operation list_crawlers, "ListCrawlers", ::AWS::Glue::ListCrawlersRequest, ::AWS::Glue::ListCrawlersResponse,
      errors: [OperationTimeoutException]

    # Returns all the crawls of a specified crawler. Returns only the crawls
    # that have occurred since the launch date of the crawler history
    # feature, and only retains up to 12 months of crawls. Older crawls will
    # not be returned.
    #
    # You may use this API to:
    #
    # - Retrive all the crawls of a specified crawler.
    # - Retrieve all the crawls of a specified crawler within a limited
    #   count.
    # - Retrieve all the crawls of a specified crawler in a specific time
    #   range.
    # - Retrieve all the crawls of a specified crawler with a particular
    #   state, crawl ID, or DPU hour value.
    json_operation list_crawls, "ListCrawls", ::AWS::Glue::ListCrawlsRequest, ::AWS::Glue::ListCrawlsResponse,
      errors: [EntityNotFoundException, InvalidInputException, OperationTimeoutException]

    # Lists all the custom patterns that have been created.
    json_operation list_custom_entity_types, "ListCustomEntityTypes", ::AWS::Glue::ListCustomEntityTypesRequest, ::AWS::Glue::ListCustomEntityTypesResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Lists the data quality evaluation configurations in your account,
    # optionally filtered by level.
    json_operation list_data_quality_evaluation_configs, "ListDataQualityEvaluationConfigs", ::AWS::Glue::ListDataQualityEvaluationConfigsRequest, ::AWS::Glue::ListDataQualityEvaluationConfigsResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns all data quality execution results for your account.
    json_operation list_data_quality_results, "ListDataQualityResults", ::AWS::Glue::ListDataQualityResultsRequest, ::AWS::Glue::ListDataQualityResultsResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns a paginated list of data quality execution results for your
    # account, filtered by the specified criteria. Use the `NextToken`
    # parameter to retrieve additional results.
    json_operation list_data_quality_results_v2, "ListDataQualityResultsV2", ::AWS::Glue::ListDataQualityResultsV2Request, ::AWS::Glue::ListDataQualityResultsV2Response,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Lists the recommendation runs meeting the filter criteria.
    json_operation list_data_quality_rule_recommendation_runs, "ListDataQualityRuleRecommendationRuns", ::AWS::Glue::ListDataQualityRuleRecommendationRunsRequest, ::AWS::Glue::ListDataQualityRuleRecommendationRunsResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Lists all the runs meeting the filter criteria, where a ruleset is
    # evaluated against a data source.
    json_operation list_data_quality_ruleset_evaluation_runs, "ListDataQualityRulesetEvaluationRuns", ::AWS::Glue::ListDataQualityRulesetEvaluationRunsRequest, ::AWS::Glue::ListDataQualityRulesetEvaluationRunsResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns a paginated list of rulesets for the specified list of Glue
    # tables.
    json_operation list_data_quality_rulesets, "ListDataQualityRulesets", ::AWS::Glue::ListDataQualityRulesetsRequest, ::AWS::Glue::ListDataQualityRulesetsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Retrieve annotations for a data quality statistic.
    json_operation list_data_quality_statistic_annotations, "ListDataQualityStatisticAnnotations", ::AWS::Glue::ListDataQualityStatisticAnnotationsRequest, ::AWS::Glue::ListDataQualityStatisticAnnotationsResponse,
      errors: [InternalServiceException, InvalidInputException]

    # Retrieves a list of data quality statistics.
    json_operation list_data_quality_statistics, "ListDataQualityStatistics", ::AWS::Glue::ListDataQualityStatisticsRequest, ::AWS::Glue::ListDataQualityStatisticsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException],
      traits: {response_contains_sensitive: true}

    # Retrieves the names of all `DevEndpoint` resources in this Amazon Web
    # Services account, or the resources with the specified tag. This
    # operation allows you to see which resources are available in your
    # account, and their names.
    #
    # This operation takes the optional `Tags` field, which you can use as a
    # filter on the response so that tagged resources can be retrieved as a
    # group. If you choose to use tags filtering, only resources with the
    # tag are retrieved.
    json_operation list_dev_endpoints, "ListDevEndpoints", ::AWS::Glue::ListDevEndpointsRequest, ::AWS::Glue::ListDevEndpointsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns the available entities supported by the connection type.
    json_operation list_entities, "ListEntities", ::AWS::Glue::ListEntitiesRequest, ::AWS::Glue::ListEntitiesResponse,
      errors: [AccessDeniedException, EntityNotFoundException, FederationSourceException, GlueEncryptionException, InvalidInputException, OperationTimeoutException, ValidationException]

    # Lists the form types defined in Glue Data Catalog.
    json_operation list_form_types, "ListFormTypes", ::AWS::Glue::ListFormTypesRequest, ::AWS::Glue::ListFormTypesResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Lists business glossaries in Glue Data Catalog.
    json_operation list_glossaries, "ListGlossaries", ::AWS::Glue::ListGlossariesRequest, ::AWS::Glue::ListGlossariesResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Lists glossary terms within a business glossary in Glue Data Catalog.
    json_operation list_glossary_terms, "ListGlossaryTerms", ::AWS::Glue::ListGlossaryTermsRequest, ::AWS::Glue::ListGlossaryTermsResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, ThrottlingException]

    # List integration resource properties for a single customer. It
    # supports the filters, maxRecords and markers.
    json_operation list_integration_resource_properties, "ListIntegrationResourceProperties", ::AWS::Glue::ListIntegrationResourcePropertiesRequest, ::AWS::Glue::ListIntegrationResourcePropertiesResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServerException, InternalServiceException, InvalidInputException, ResourceNotFoundException, ValidationException]

    # Lists the integration table properties in your account. This operation
    # supports filtering and pagination.
    json_operation list_integration_table_properties, "ListIntegrationTableProperties", ::AWS::Glue::ListIntegrationTablePropertiesRequest, ::AWS::Glue::ListIntegrationTablePropertiesResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServerException, InternalServiceException, InvalidInputException, ResourceNotFoundException, ValidationException]

    # Lists the items in an iterable form on an asset in Glue Data Catalog.
    # For example, lists the columns of a table asset.
    json_operation list_iterable_forms, "ListIterableForms", ::AWS::Glue::ListIterableFormsRequest, ::AWS::Glue::ListIterableFormsResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Retrieves the names of all job resources in this Amazon Web Services
    # account, or the resources with the specified tag. This operation
    # allows you to see which resources are available in your account, and
    # their names.
    #
    # This operation takes the optional `Tags` field, which you can use as a
    # filter on the response so that tagged resources can be retrieved as a
    # group. If you choose to use tags filtering, only resources with the
    # tag are retrieved.
    json_operation list_jobs, "ListJobs", ::AWS::Glue::ListJobsRequest, ::AWS::Glue::ListJobsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # List all task runs for a particular account.
    json_operation list_materialized_view_refresh_task_runs, "ListMaterializedViewRefreshTaskRuns", ::AWS::Glue::ListMaterializedViewRefreshTaskRunsRequest, ::AWS::Glue::ListMaterializedViewRefreshTaskRunsResponse,
      errors: [AccessDeniedException, InvalidInputException, OperationTimeoutException]

    # Retrieves a sortable, filterable list of existing Glue machine
    # learning transforms in this Amazon Web Services account, or the
    # resources with the specified tag. This operation takes the optional
    # `Tags` field, which you can use as a filter of the responses so that
    # tagged resources can be retrieved as a group. If you choose to use tag
    # filtering, only resources with the tags are retrieved.
    json_operation list_ml_transforms, "ListMLTransforms", ::AWS::Glue::ListMLTransformsRequest, ::AWS::Glue::ListMLTransformsResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Returns a list of registries that you have created, with minimal
    # registry information. Registries in the `Deleting` status will not be
    # included in the results. Empty results will be returned if there are
    # no registries available.
    json_operation list_registries, "ListRegistries", ::AWS::Glue::ListRegistriesRequest, ::AWS::Glue::ListRegistriesResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException]

    # Returns a list of schemas with minimal details. Schemas in Deleting
    # status will not be included in the results. Empty results will be
    # returned if there are no schemas available.
    #
    # When the `RegistryId` is not provided, all the schemas across
    # registries will be part of the API response.
    json_operation list_schemas, "ListSchemas", ::AWS::Glue::ListSchemasRequest, ::AWS::Glue::ListSchemasResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Returns a list of schema versions that you have created, with minimal
    # information. Schema versions in Deleted status will not be included in
    # the results. Empty results will be returned if there are no schema
    # versions available.
    json_operation list_schema_versions, "ListSchemaVersions", ::AWS::Glue::ListSchemaVersionsRequest, ::AWS::Glue::ListSchemaVersionsResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Retrieve a list of sessions.
    json_operation list_sessions, "ListSessions", ::AWS::Glue::ListSessionsRequest, ::AWS::Glue::ListSessionsResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Lists statements for the session.
    json_operation list_statements, "ListStatements", ::AWS::Glue::ListStatementsRequest, ::AWS::Glue::ListStatementsResponse,
      errors: [AccessDeniedException, EntityNotFoundException, IllegalSessionStateException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Lists the history of previous optimizer runs for a specific table.
    json_operation list_table_optimizer_runs, "ListTableOptimizerRuns", ::AWS::Glue::ListTableOptimizerRunsRequest, ::AWS::Glue::ListTableOptimizerRunsResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException, ValidationException]

    # Retrieves the names of all trigger resources in this Amazon Web
    # Services account, or the resources with the specified tag. This
    # operation allows you to see which resources are available in your
    # account, and their names.
    #
    # This operation takes the optional `Tags` field, which you can use as a
    # filter on the response so that tagged resources can be retrieved as a
    # group. If you choose to use tags filtering, only resources with the
    # tag are retrieved.
    json_operation list_triggers, "ListTriggers", ::AWS::Glue::ListTriggersRequest, ::AWS::Glue::ListTriggersResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # List all the Glue usage profiles.
    json_operation list_usage_profiles, "ListUsageProfiles", ::AWS::Glue::ListUsageProfilesRequest, ::AWS::Glue::ListUsageProfilesResponse,
      errors: [InternalServiceException, InvalidInputException, OperationNotSupportedException, OperationTimeoutException]

    # Lists names of workflows created in the account.
    json_operation list_workflows, "ListWorkflows", ::AWS::Glue::ListWorkflowsRequest, ::AWS::Glue::ListWorkflowsResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Modifies a Zero-ETL integration in the caller's account.
    json_operation modify_integration, "ModifyIntegration", ::AWS::Glue::ModifyIntegrationRequest, ::AWS::Glue::ModifyIntegrationResponse,
      errors: [AccessDeniedException, ConflictException, EntityNotFoundException, IntegrationConflictOperationFault, IntegrationNotFoundFault, InternalServerException, InternalServiceException, InvalidInputException, InvalidIntegrationStateFault, InvalidStateException, ValidationException]

    # Publishes a lineage event to the Glue Data Catalog. The event
    # describes a run and the datasets that it reads and writes. Glue uses
    # the event to build the lineage graph that you retrieve with
    # `GetLineageNode`.
    json_operation post_lineage_event, "PostLineageEvent", ::AWS::Glue::PostLineageEventRequest, ::AWS::Glue::PostLineageEventResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidInputException, ResourceNumberLimitExceededException, ThrottlingException]

    # **Note:**
    #
    # This operation is intended for internal use. Do not call it directly.
    #
    # AWS Glue Data Quality uses this operation to publish a data quality
    # result.
    json_operation publish_data_quality_result_v2, "PublishDataQualityResultV2", ::AWS::Glue::PublishDataQualityResultV2Request, ::AWS::Glue::PublishDataQualityResultV2Response,
      errors: [IdempotentParameterMismatchException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException],
      idempotency_token: true

    # Creates or updates an asset in Glue Data Catalog. If the asset already
    # exists, this operation updates it; otherwise, a new asset is created.
    json_operation put_asset, "PutAsset", ::AWS::Glue::PutAssetRequest, ::AWS::Glue::PutAssetResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Attaches a form to an asset or an iterable form item in Glue Data
    # Catalog. If an attachment with the same name already exists, it is
    # overwritten.
    json_operation put_attachment, "PutAttachment", ::AWS::Glue::PutAttachmentRequest, ::AWS::Glue::PutAttachmentResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Turns business context and search on or off for the Glue Data Catalog
    # in your account. Set `Mode` to `OPTED_IN` to turn it on, or to
    # `OPTED_OUT` to turn it off.
    #
    # A call with the mode that is already set has no effect, unless the
    # last change failed. In that case the call runs the change again. If an
    # earlier change is still in progress, the call fails with a
    # `ConflictException`.
    json_operation put_catalog_discovery, "PutCatalogDiscovery", ::AWS::Glue::PutCatalogDiscoveryRequest, ::AWS::Glue::PutCatalogDiscoveryResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Sets the security configuration for a specified catalog. After the
    # configuration has been set, the specified encryption is applied to
    # every catalog write thereafter.
    json_operation put_data_catalog_encryption_settings, "PutDataCatalogEncryptionSettings", ::AWS::Glue::PutDataCatalogEncryptionSettingsRequest, ::AWS::Glue::PutDataCatalogEncryptionSettingsResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Creates or updates the export configuration for the Glue Data Catalog.
    # Use this operation to enable or disable the export of catalog metadata
    # to S3 Tables.
    json_operation put_data_catalog_export_configuration, "PutDataCatalogExportConfiguration", ::AWS::Glue::PutDataCatalogExportConfigurationRequest, ::AWS::Glue::PutDataCatalogExportConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Annotate all datapoints for a Profile.
    json_operation put_data_quality_profile_annotation, "PutDataQualityProfileAnnotation", ::AWS::Glue::PutDataQualityProfileAnnotationRequest, ::AWS::Glue::PutDataQualityProfileAnnotationResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Creates or updates a form type in Glue Data Catalog. A form type
    # defines the schema for structured metadata that can be attached to
    # assets.
    json_operation put_form_type, "PutFormType", ::AWS::Glue::PutFormTypeRequest, ::AWS::Glue::PutFormTypeResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Sets the Data Catalog resource policy for access control.
    json_operation put_resource_policy, "PutResourcePolicy", ::AWS::Glue::PutResourcePolicyRequest, ::AWS::Glue::PutResourcePolicyResponse,
      errors: [ConditionCheckFailureException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Puts the metadata key value pair for a specified schema version ID. A
    # maximum of 10 key value pairs will be allowed per schema version. They
    # can be added over one or more calls.
    json_operation put_schema_version_metadata, "PutSchemaVersionMetadata", ::AWS::Glue::PutSchemaVersionMetadataRequest, ::AWS::Glue::PutSchemaVersionMetadataResponse,
      errors: [AccessDeniedException, AlreadyExistsException, EntityNotFoundException, InvalidInputException, ResourceNumberLimitExceededException]

    # Puts the specified workflow run properties for the given workflow run.
    # If a property already exists for the specified run, then it overrides
    # the value otherwise adds the property to existing properties.
    json_operation put_workflow_run_properties, "PutWorkflowRunProperties", ::AWS::Glue::PutWorkflowRunPropertiesRequest, ::AWS::Glue::PutWorkflowRunPropertiesResponse,
      errors: [AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Queries for the schema version metadata information.
    json_operation query_schema_version_metadata, "QuerySchemaVersionMetadata", ::AWS::Glue::QuerySchemaVersionMetadataRequest, ::AWS::Glue::QuerySchemaVersionMetadataResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InvalidInputException]

    # Registers a custom connection type in Glue based on the configuration
    # provided. This operation enables customers to configure custom
    # connectors for any data source with REST-based APIs, eliminating the
    # need for building custom Lambda connectors.
    #
    # The registered connection type stores details about how requests and
    # responses are interpreted by REST sources, including connection
    # properties, authentication configuration, and REST configuration with
    # entity definitions. Once registered, customers can create connections
    # using this connection type and work with them the same way as natively
    # supported Glue connectors.
    #
    # Supports multiple authentication types including Basic, OAuth2 (Client
    # Credentials, JWT Bearer, Authorization Code), and Custom Auth
    # configurations.
    json_operation register_connection_type, "RegisterConnectionType", ::AWS::Glue::RegisterConnectionTypeRequest, ::AWS::Glue::RegisterConnectionTypeResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException, ValidationException]

    # Adds a new version to the existing schema. Returns an error if new
    # version of schema does not meet the compatibility requirements of the
    # schema set. This API will not create a new schema set and will return
    # a 404 error if the schema set is not already present in the Schema
    # Registry.
    #
    # If this is the first schema definition to be registered in the Schema
    # Registry, this API will store the schema version and return
    # immediately. Otherwise, this call has the potential to run longer than
    # other operations due to compatibility modes. You can call the
    # `GetSchemaVersion` API with the `SchemaVersionId` to check
    # compatibility modes.
    #
    # If the same schema definition is already stored in Schema Registry as
    # a version, the schema ID of the existing schema is returned to the
    # caller.
    json_operation register_schema_version, "RegisterSchemaVersion", ::AWS::Glue::RegisterSchemaVersionRequest, ::AWS::Glue::RegisterSchemaVersionResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ResourceNumberLimitExceededException]

    # Removes a key value pair from the schema version metadata for the
    # specified schema version ID.
    json_operation remove_schema_version_metadata, "RemoveSchemaVersionMetadata", ::AWS::Glue::RemoveSchemaVersionMetadataRequest, ::AWS::Glue::RemoveSchemaVersionMetadataResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InvalidInputException]

    # Resets a bookmark entry.
    #
    # For more information about enabling and using job bookmarks, see:
    #
    # - [Tracking processed data using job
    #   bookmarks](https://docs.aws.amazon.com/glue/latest/dg/monitor-continuations.html)
    # - [Job parameters used by
    #   Glue](https://docs.aws.amazon.com/glue/latest/dg/aws-glue-programming-etl-glue-arguments.html)
    # - [Job
    #   structure](https://docs.aws.amazon.com/glue/latest/dg/aws-glue-api-jobs-job.html#aws-glue-api-jobs-job-Job)
    json_operation reset_job_bookmark, "ResetJobBookmark", ::AWS::Glue::ResetJobBookmarkRequest, ::AWS::Glue::ResetJobBookmarkResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Restarts selected nodes of a previous partially completed workflow run
    # and resumes the workflow run. The selected nodes and all nodes that
    # are downstream from the selected nodes are run.
    json_operation resume_workflow_run, "ResumeWorkflowRun", ::AWS::Glue::ResumeWorkflowRunRequest, ::AWS::Glue::ResumeWorkflowRunResponse,
      errors: [ConcurrentRunsExceededException, EntityNotFoundException, IllegalWorkflowStateException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Executes the statement.
    json_operation run_statement, "RunStatement", ::AWS::Glue::RunStatementRequest, ::AWS::Glue::RunStatementResponse,
      errors: [AccessDeniedException, EntityNotFoundException, IllegalSessionStateException, InternalServiceException, InvalidInputException, OperationNotSupportedException, OperationTimeoutException, ResourceNumberLimitExceededException, SessionBusyException, ValidationException]

    # Searches for assets in Glue Data Catalog using full-text search,
    # filters, and sorting. Returns matching assets with relevance-ranked
    # results.
    json_operation search_assets, "SearchAssets", ::AWS::Glue::SearchAssetsRequest, ::AWS::Glue::SearchAssetsResponse,
      errors: [AccessDeniedException, InternalServiceException, InvalidInputException, ThrottlingException]

    # Searches a set of tables based on properties in the table metadata as
    # well as on the parent database. You can search against text or filter
    # conditions.
    #
    # You can only get tables that you have access to based on the security
    # policies defined in Lake Formation. You need at least a read-only
    # access to the table for it to be returned. If you do not have access
    # to all the columns in the table, these columns will not be searched
    # against when returning the list of tables back to you. If you have
    # access to the columns but not the data in the columns, those columns
    # and the associated metadata for those columns will be included in the
    # search.
    json_operation search_tables, "SearchTables", ::AWS::Glue::SearchTablesRequest, ::AWS::Glue::SearchTablesResponse,
      errors: [InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Starts a new run of the specified blueprint.
    json_operation start_blueprint_run, "StartBlueprintRun", ::AWS::Glue::StartBlueprintRunRequest, ::AWS::Glue::StartBlueprintRunResponse,
      errors: [EntityNotFoundException, IllegalBlueprintStateException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Starts a column statistics task run, for a specified table and
    # columns.
    json_operation start_column_statistics_task_run, "StartColumnStatisticsTaskRun", ::AWS::Glue::StartColumnStatisticsTaskRunRequest, ::AWS::Glue::StartColumnStatisticsTaskRunResponse,
      errors: [AccessDeniedException, ColumnStatisticsTaskRunningException, EntityNotFoundException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Starts a column statistics task run schedule.
    json_operation start_column_statistics_task_run_schedule, "StartColumnStatisticsTaskRunSchedule", ::AWS::Glue::StartColumnStatisticsTaskRunScheduleRequest, ::AWS::Glue::StartColumnStatisticsTaskRunScheduleResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InvalidInputException, OperationTimeoutException]

    # Starts a crawl using the specified crawler, regardless of what is
    # scheduled. If the crawler is already running, returns a
    # [CrawlerRunningException](https://docs.aws.amazon.com/glue/latest/dg/aws-glue-api-exceptions.html#aws-glue-api-exceptions-CrawlerRunningException).
    json_operation start_crawler, "StartCrawler", ::AWS::Glue::StartCrawlerRequest, ::AWS::Glue::StartCrawlerResponse,
      errors: [CrawlerRunningException, EntityNotFoundException, OperationTimeoutException]

    # Changes the schedule state of the specified crawler to `SCHEDULED`,
    # unless the crawler is already running or the schedule state is already
    # `SCHEDULED`.
    json_operation start_crawler_schedule, "StartCrawlerSchedule", ::AWS::Glue::StartCrawlerScheduleRequest, ::AWS::Glue::StartCrawlerScheduleResponse,
      errors: [EntityNotFoundException, NoScheduleException, OperationTimeoutException, SchedulerRunningException, SchedulerTransitioningException]

    # Starts a recommendation run that is used to generate rules when you
    # don't know what rules to write. Glue Data Quality analyzes the data
    # and comes up with recommendations for a potential ruleset. You can
    # then triage the ruleset and modify the generated ruleset to your
    # liking.
    #
    # Recommendation runs are automatically deleted after 90 days.
    json_operation start_data_quality_rule_recommendation_run, "StartDataQualityRuleRecommendationRun", ::AWS::Glue::StartDataQualityRuleRecommendationRunRequest, ::AWS::Glue::StartDataQualityRuleRecommendationRunResponse,
      errors: [ConflictException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Once you have a ruleset definition (either recommended or your own),
    # you call this operation to evaluate the ruleset against a data source
    # (Glue table). The evaluation computes results which you can retrieve
    # with the `GetDataQualityResult` API.
    json_operation start_data_quality_ruleset_evaluation_run, "StartDataQualityRulesetEvaluationRun", ::AWS::Glue::StartDataQualityRulesetEvaluationRunRequest, ::AWS::Glue::StartDataQualityRulesetEvaluationRunResponse,
      errors: [ConflictException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Begins an asynchronous task to export all labeled data for a
    # particular transform. This task is the only label-related API call
    # that is not part of the typical active learning workflow. You
    # typically use `StartExportLabelsTaskRun` when you want to work with
    # all of your existing labels at the same time, such as when you want to
    # remove or change labels that were previously submitted as truth. This
    # API operation accepts the `TransformId` whose labels you want to
    # export and an Amazon Simple Storage Service (Amazon S3) path to export
    # the labels to. The operation returns a `TaskRunId`. You can check on
    # the status of your task run by calling the `GetMLTaskRun` API.
    json_operation start_export_labels_task_run, "StartExportLabelsTaskRun", ::AWS::Glue::StartExportLabelsTaskRunRequest, ::AWS::Glue::StartExportLabelsTaskRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Enables you to provide additional labels (examples of truth) to be
    # used to teach the machine learning transform and improve its quality.
    # This API operation is generally used as part of the active learning
    # workflow that starts with the `StartMLLabelingSetGenerationTaskRun`
    # call and that ultimately results in improving the quality of your
    # machine learning transform.
    #
    # After the `StartMLLabelingSetGenerationTaskRun` finishes, Glue machine
    # learning will have generated a series of questions for humans to
    # answer. (Answering these questions is often called 'labeling' in the
    # machine learning workflows). In the case of the `FindMatches`
    # transform, these questions are of the form, “What is the correct way
    # to group these rows together into groups composed entirely of matching
    # records?” After the labeling process is finished, users upload their
    # answers/labels with a call to `StartImportLabelsTaskRun`. After
    # `StartImportLabelsTaskRun` finishes, all future runs of the machine
    # learning transform use the new and improved labels and perform a
    # higher-quality transformation.
    #
    # By default, `StartMLLabelingSetGenerationTaskRun` continually learns
    # from and combines all labels that you upload unless you set `Replace`
    # to true. If you set `Replace` to true, `StartImportLabelsTaskRun`
    # deletes and forgets all previously uploaded labels and learns only
    # from the exact set that you upload. Replacing labels can be helpful if
    # you realize that you previously uploaded incorrect labels, and you
    # believe that they are having a negative effect on your transform
    # quality.
    #
    # You can check on the status of your task run by calling the
    # `GetMLTaskRun` operation.
    json_operation start_import_labels_task_run, "StartImportLabelsTaskRun", ::AWS::Glue::StartImportLabelsTaskRunRequest, ::AWS::Glue::StartImportLabelsTaskRunResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Starts a job run using a job definition.
    json_operation start_job_run, "StartJobRun", ::AWS::Glue::StartJobRunRequest, ::AWS::Glue::StartJobRunResponse,
      errors: [ConcurrentRunsExceededException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Resumes an analysis that is waiting for upgrade consent.
    json_operation start_job_upgrade_analysis, "StartJobUpgradeAnalysis", ::AWS::Glue::StartJobUpgradeAnalysisRequest, ::AWS::Glue::StartJobUpgradeAnalysisResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationNotSupportedException, ResourceNumberLimitExceededException, ValidationException]

    # Starts a materialized view refresh task run for a specified
    # materialized view.
    json_operation start_materialized_view_refresh_task_run, "StartMaterializedViewRefreshTaskRun", ::AWS::Glue::StartMaterializedViewRefreshTaskRunRequest, ::AWS::Glue::StartMaterializedViewRefreshTaskRunResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InvalidInputException, MaterializedViewRefreshTaskRunningException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Starts a task to estimate the quality of the transform.
    #
    # When you provide label sets as examples of truth, Glue machine
    # learning uses some of those examples to learn from them. The rest of
    # the labels are used as a test to estimate quality.
    #
    # Returns a unique identifier for the run. You can call `GetMLTaskRun`
    # to get more information about the stats of the `EvaluationTaskRun`.
    json_operation start_ml_evaluation_task_run, "StartMLEvaluationTaskRun", ::AWS::Glue::StartMLEvaluationTaskRunRequest, ::AWS::Glue::StartMLEvaluationTaskRunResponse,
      errors: [ConcurrentRunsExceededException, EntityNotFoundException, InternalServiceException, InvalidInputException, MLTransformNotReadyException, OperationTimeoutException]

    # Starts the active learning workflow for your machine learning
    # transform to improve the transform's quality by generating label sets
    # and adding labels.
    #
    # When the `StartMLLabelingSetGenerationTaskRun` finishes, Glue will
    # have generated a "labeling set" or a set of questions for humans to
    # answer.
    #
    # In the case of the `FindMatches` transform, these questions are of the
    # form, “What is the correct way to group these rows together into
    # groups composed entirely of matching records?”
    #
    # After the labeling process is finished, you can upload your labels
    # with a call to `StartImportLabelsTaskRun`. After
    # `StartImportLabelsTaskRun` finishes, all future runs of the machine
    # learning transform will use the new and improved labels and perform a
    # higher-quality transformation.
    #
    # Note: The role used to write the generated labeling set to the
    # `OutputS3Path` is the role associated with the Machine Learning
    # Transform, specified in the `CreateMLTransform` API.
    json_operation start_ml_labeling_set_generation_task_run, "StartMLLabelingSetGenerationTaskRun", ::AWS::Glue::StartMLLabelingSetGenerationTaskRunRequest, ::AWS::Glue::StartMLLabelingSetGenerationTaskRunResponse,
      errors: [ConcurrentRunsExceededException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Starts an existing trigger. See [Triggering
    # Jobs](https://docs.aws.amazon.com/glue/latest/dg/trigger-job.html) for
    # information about how different types of trigger are started.
    json_operation start_trigger, "StartTrigger", ::AWS::Glue::StartTriggerRequest, ::AWS::Glue::StartTriggerResponse,
      errors: [ConcurrentRunsExceededException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Starts a new run of the specified workflow.
    json_operation start_workflow_run, "StartWorkflowRun", ::AWS::Glue::StartWorkflowRunRequest, ::AWS::Glue::StartWorkflowRunResponse,
      errors: [ConcurrentRunsExceededException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Stops a task run for the specified table.
    json_operation stop_column_statistics_task_run, "StopColumnStatisticsTaskRun", ::AWS::Glue::StopColumnStatisticsTaskRunRequest, ::AWS::Glue::StopColumnStatisticsTaskRunResponse,
      errors: [ColumnStatisticsTaskNotRunningException, ColumnStatisticsTaskStoppingException, EntityNotFoundException, OperationTimeoutException]

    # Stops a column statistics task run schedule.
    json_operation stop_column_statistics_task_run_schedule, "StopColumnStatisticsTaskRunSchedule", ::AWS::Glue::StopColumnStatisticsTaskRunScheduleRequest, ::AWS::Glue::StopColumnStatisticsTaskRunScheduleResponse,
      errors: [EntityNotFoundException, InvalidInputException, OperationTimeoutException]

    # If the specified crawler is running, stops the crawl.
    json_operation stop_crawler, "StopCrawler", ::AWS::Glue::StopCrawlerRequest, ::AWS::Glue::StopCrawlerResponse,
      errors: [CrawlerNotRunningException, CrawlerStoppingException, EntityNotFoundException, OperationTimeoutException]

    # Sets the schedule state of the specified crawler to `NOT_SCHEDULED`,
    # but does not stop the crawler if it is already running.
    json_operation stop_crawler_schedule, "StopCrawlerSchedule", ::AWS::Glue::StopCrawlerScheduleRequest, ::AWS::Glue::StopCrawlerScheduleResponse,
      errors: [EntityNotFoundException, OperationTimeoutException, SchedulerNotRunningException, SchedulerTransitioningException]

    # Stops an in-progress upgrade analysis.
    json_operation stop_job_upgrade_analysis, "StopJobUpgradeAnalysis", ::AWS::Glue::StopJobUpgradeAnalysisRequest, ::AWS::Glue::StopJobUpgradeAnalysisResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationNotSupportedException, ThrottlingException]

    # Stops a materialized view refresh task run for a specified
    # materialized view.
    json_operation stop_materialized_view_refresh_task_run, "StopMaterializedViewRefreshTaskRun", ::AWS::Glue::StopMaterializedViewRefreshTaskRunRequest, ::AWS::Glue::StopMaterializedViewRefreshTaskRunResponse,
      errors: [AccessDeniedException, InvalidInputException, MaterializedViewRefreshTaskNotRunningException, MaterializedViewRefreshTaskStoppingException, OperationTimeoutException]

    # Stops the session.
    json_operation stop_session, "StopSession", ::AWS::Glue::StopSessionRequest, ::AWS::Glue::StopSessionResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, IllegalSessionStateException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Stops a specified trigger.
    json_operation stop_trigger, "StopTrigger", ::AWS::Glue::StopTriggerRequest, ::AWS::Glue::StopTriggerResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Stops the execution of the specified workflow run.
    json_operation stop_workflow_run, "StopWorkflowRun", ::AWS::Glue::StopWorkflowRunRequest, ::AWS::Glue::StopWorkflowRunResponse,
      errors: [EntityNotFoundException, IllegalWorkflowStateException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Adds tags to a resource. A tag is a label you can assign to an Amazon
    # Web Services resource. In Glue, you can tag only certain resources.
    # For information about what resources you can tag, see [Amazon Web
    # Services Tags in
    # Glue](https://docs.aws.amazon.com/glue/latest/dg/monitor-tags.html).
    json_operation tag_resource, "TagResource", ::AWS::Glue::TagResourceRequest, ::AWS::Glue::TagResourceResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Tests a connection to a service to validate the service credentials
    # that you provide.
    #
    # You can either provide an existing connection name or a
    # `TestConnectionInput` for testing a non-existing connection input.
    # Providing both at the same time will cause an error.
    #
    # If the action is successful, the service sends back an HTTP 200
    # response.
    json_operation test_connection, "TestConnection", ::AWS::Glue::TestConnectionRequest, ::AWS::Glue::TestConnectionResponse,
      errors: [AccessDeniedException, ConflictException, EntityNotFoundException, FederationSourceException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Removes tags from a resource.
    json_operation untag_resource, "UntagResource", ::AWS::Glue::UntagResourceRequest, ::AWS::Glue::UntagResourceResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates the name and description of an existing asset in Glue Data
    # Catalog. Only the fields that you provide are updated.
    json_operation update_asset, "UpdateAsset", ::AWS::Glue::UpdateAssetRequest, ::AWS::Glue::UpdateAssetResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Updates a registered blueprint.
    json_operation update_blueprint, "UpdateBlueprint", ::AWS::Glue::UpdateBlueprintRequest, ::AWS::Glue::UpdateBlueprintResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, IllegalBlueprintStateException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates an existing catalog's properties in the Glue Data Catalog.
    json_operation update_catalog, "UpdateCatalog", ::AWS::Glue::UpdateCatalogRequest, ::AWS::Glue::UpdateCatalogResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, FederationSourceException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Modifies an existing classifier (a `GrokClassifier`, an
    # `XMLClassifier`, a `JsonClassifier`, or a `CsvClassifier`, depending
    # on which field is present).
    json_operation update_classifier, "UpdateClassifier", ::AWS::Glue::UpdateClassifierRequest, ::AWS::Glue::UpdateClassifierResponse,
      errors: [EntityNotFoundException, InvalidInputException, OperationTimeoutException, VersionMismatchException]

    # Creates or updates partition statistics of columns.
    #
    # The Identity and Access Management (IAM) permission required for this
    # operation is `UpdatePartition`.
    json_operation update_column_statistics_for_partition, "UpdateColumnStatisticsForPartition", ::AWS::Glue::UpdateColumnStatisticsForPartitionRequest, ::AWS::Glue::UpdateColumnStatisticsForPartitionResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Creates or updates table statistics of columns.
    #
    # The Identity and Access Management (IAM) permission required for this
    # operation is `UpdateTable`.
    json_operation update_column_statistics_for_table, "UpdateColumnStatisticsForTable", ::AWS::Glue::UpdateColumnStatisticsForTableRequest, ::AWS::Glue::UpdateColumnStatisticsForTableResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates settings for a column statistics task.
    json_operation update_column_statistics_task_settings, "UpdateColumnStatisticsTaskSettings", ::AWS::Glue::UpdateColumnStatisticsTaskSettingsRequest, ::AWS::Glue::UpdateColumnStatisticsTaskSettingsResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InvalidInputException, OperationTimeoutException, VersionMismatchException]

    # Updates a connection definition in the Data Catalog.
    json_operation update_connection, "UpdateConnection", ::AWS::Glue::UpdateConnectionRequest, ::AWS::Glue::UpdateConnectionResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InvalidInputException, OperationTimeoutException]

    # Updates a crawler. If a crawler is running, you must stop it using
    # `StopCrawler` before updating it.
    json_operation update_crawler, "UpdateCrawler", ::AWS::Glue::UpdateCrawlerRequest, ::AWS::Glue::UpdateCrawlerResponse,
      errors: [CrawlerRunningException, EntityNotFoundException, InvalidInputException, OperationTimeoutException, VersionMismatchException]

    # Updates the schedule of a crawler using a `cron` expression.
    json_operation update_crawler_schedule, "UpdateCrawlerSchedule", ::AWS::Glue::UpdateCrawlerScheduleRequest, ::AWS::Glue::UpdateCrawlerScheduleResponse,
      errors: [EntityNotFoundException, InvalidInputException, OperationTimeoutException, SchedulerTransitioningException, VersionMismatchException]

    # Updates an existing database definition in a Data Catalog.
    json_operation update_database, "UpdateDatabase", ::AWS::Glue::UpdateDatabaseRequest, ::AWS::Glue::UpdateDatabaseResponse,
      errors: [AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates a data quality evaluation configuration. Fields that you don't
    # specify keep their current values.
    json_operation update_data_quality_evaluation_config, "UpdateDataQualityEvaluationConfig", ::AWS::Glue::UpdateDataQualityEvaluationConfigRequest, ::AWS::Glue::UpdateDataQualityEvaluationConfigResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates the specified data quality ruleset.
    json_operation update_data_quality_ruleset, "UpdateDataQualityRuleset", ::AWS::Glue::UpdateDataQualityRulesetRequest, ::AWS::Glue::UpdateDataQualityRulesetResponse,
      errors: [AlreadyExistsException, EntityNotFoundException, IdempotentParameterMismatchException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNumberLimitExceededException]

    # Updates a specified development endpoint.
    json_operation update_dev_endpoint, "UpdateDevEndpoint", ::AWS::Glue::UpdateDevEndpointRequest, ::AWS::Glue::UpdateDevEndpointResponse,
      errors: [EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ValidationException]

    # Updates a business glossary in Glue Data Catalog.
    json_operation update_glossary, "UpdateGlossary", ::AWS::Glue::UpdateGlossaryRequest, ::AWS::Glue::UpdateGlossaryResponse,
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Updates a glossary term in Glue Data Catalog.
    json_operation update_glossary_term, "UpdateGlossaryTerm", ::AWS::Glue::UpdateGlossaryTermRequest, ::AWS::Glue::UpdateGlossaryTermResponse,
      errors: [AccessDeniedException, AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException],
      idempotency_token: true

    # Updates the existing Glue Identity Center configuration, allowing
    # modification of scopes and permissions for the integration.
    json_operation update_glue_identity_center_configuration, "UpdateGlueIdentityCenterConfiguration", ::AWS::Glue::UpdateGlueIdentityCenterConfigurationRequest, ::AWS::Glue::UpdateGlueIdentityCenterConfigurationResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # This API can be used for updating the `ResourceProperty` of the Glue
    # connection (for the source) or Glue database ARN (for the target).
    # These properties can include the role to access the connection or
    # database. Since the same resource can be used across multiple
    # integrations, updating resource properties will impact all the
    # integrations using it.
    json_operation update_integration_resource_property, "UpdateIntegrationResourceProperty", ::AWS::Glue::UpdateIntegrationResourcePropertyRequest, ::AWS::Glue::UpdateIntegrationResourcePropertyResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServerException, InternalServiceException, InvalidInputException, ResourceNotFoundException, ValidationException]

    # This API is used to provide optional override properties for the
    # tables that need to be replicated. These properties can include
    # properties for filtering and partitioning for the source and target
    # tables. To set both source and target properties the same API need to
    # be invoked with the Glue connection ARN as `ResourceArn` with
    # `SourceTableConfig`, and the Glue database ARN as `ResourceArn` with
    # `TargetTableConfig` respectively.
    #
    # The override will be reflected across all the integrations using same
    # `ResourceArn` and source table.
    json_operation update_integration_table_properties, "UpdateIntegrationTableProperties", ::AWS::Glue::UpdateIntegrationTablePropertiesRequest, ::AWS::Glue::UpdateIntegrationTablePropertiesResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServerException, InternalServiceException, InvalidInputException, ResourceNotFoundException, ValidationException]

    # Updates an existing job definition. The previous job definition is
    # completely overwritten by this information.
    json_operation update_job, "UpdateJob", ::AWS::Glue::UpdateJobRequest, ::AWS::Glue::UpdateJobResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Synchronizes a job from the source control repository. This operation
    # takes the job artifacts that are located in the remote repository and
    # updates the Glue internal stores with these artifacts.
    #
    # This API supports optional parameters which take in the repository
    # information.
    json_operation update_job_from_source_control, "UpdateJobFromSourceControl", ::AWS::Glue::UpdateJobFromSourceControlRequest, ::AWS::Glue::UpdateJobFromSourceControlResponse,
      errors: [AccessDeniedException, AlreadyExistsException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ValidationException]

    # Updates an existing machine learning transform. Call this operation to
    # tune the algorithm parameters to achieve better results.
    #
    # After calling this operation, you can call the
    # `StartMLEvaluationTaskRun` operation to assess how well your new
    # parameters achieved your goals (such as improving the quality of your
    # machine learning transform, or making it more cost-effective).
    json_operation update_ml_transform, "UpdateMLTransform", ::AWS::Glue::UpdateMLTransformRequest, ::AWS::Glue::UpdateMLTransformResponse,
      errors: [AccessDeniedException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates a partition.
    json_operation update_partition, "UpdatePartition", ::AWS::Glue::UpdatePartitionRequest, ::AWS::Glue::UpdatePartitionResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates an existing registry which is used to hold a collection of
    # schemas. The updated properties relate to the registry, and do not
    # modify any of the schemas within the registry.
    json_operation update_registry, "UpdateRegistry", ::AWS::Glue::UpdateRegistryRequest, ::AWS::Glue::UpdateRegistryResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Updates the description, compatibility setting, or version checkpoint
    # for a schema set.
    #
    # For updating the compatibility setting, the call will not validate
    # compatibility for the entire set of schema versions with the new
    # compatibility setting. If the value for `Compatibility` is provided,
    # the `VersionNumber` (a checkpoint) is also required. The API will
    # validate the checkpoint version number for consistency.
    #
    # If the value for the `VersionNumber` (checkpoint) is provided,
    # `Compatibility` is optional and this can be used to set/reset a
    # checkpoint for the schema.
    #
    # This update will happen only if the schema is in the AVAILABLE state.
    json_operation update_schema, "UpdateSchema", ::AWS::Glue::UpdateSchemaRequest, ::AWS::Glue::UpdateSchemaResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException]

    # Synchronizes a job to the source control repository. This operation
    # takes the job artifacts from the Glue internal stores and makes a
    # commit to the remote repository that is configured on the job.
    #
    # This API supports optional parameters which take in the repository
    # information.
    json_operation update_source_control_from_job, "UpdateSourceControlFromJob", ::AWS::Glue::UpdateSourceControlFromJobRequest, ::AWS::Glue::UpdateSourceControlFromJobResponse,
      errors: [AccessDeniedException, AlreadyExistsException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException, ValidationException]

    # Updates the status of a single Glue system table for the account in
    # the current Region. Provisioning happens asynchronously; use
    # `GetSystemTable` to retrieve the resulting state of the table.
    json_operation update_system_table, "UpdateSystemTable", ::AWS::Glue::UpdateSystemTableRequest, ::AWS::Glue::UpdateSystemTableResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, InternalServiceException, InvalidInputException, OperationNotSupportedException, OperationTimeoutException, ResourceNumberLimitExceededException, ThrottlingException]

    # Updates a metadata table in the Data Catalog.
    json_operation update_table, "UpdateTable", ::AWS::Glue::UpdateTableRequest, ::AWS::Glue::UpdateTableResponse,
      errors: [AlreadyExistsException, ConcurrentModificationException, EntityNotFoundException, FederationSourceException, FederationSourceRetryableException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException, ResourceNotReadyException, ResourceNumberLimitExceededException]

    # Updates the configuration for an existing table optimizer.
    json_operation update_table_optimizer, "UpdateTableOptimizer", ::AWS::Glue::UpdateTableOptimizerRequest, ::AWS::Glue::UpdateTableOptimizerResponse,
      errors: [AccessDeniedException, ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, ThrottlingException, ValidationException]

    # Updates a trigger definition.
    #
    # Job arguments may be logged. Do not pass plaintext secrets as
    # arguments. Retrieve secrets from a Glue Connection, Amazon Web
    # Services Secrets Manager or other secret management mechanism if you
    # intend to keep them within the Job.
    json_operation update_trigger, "UpdateTrigger", ::AWS::Glue::UpdateTriggerRequest, ::AWS::Glue::UpdateTriggerResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Update an Glue usage profile.
    json_operation update_usage_profile, "UpdateUsageProfile", ::AWS::Glue::UpdateUsageProfileRequest, ::AWS::Glue::UpdateUsageProfileResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationNotSupportedException, OperationTimeoutException]

    # Updates an existing function definition in the Data Catalog.
    json_operation update_user_defined_function, "UpdateUserDefinedFunction", ::AWS::Glue::UpdateUserDefinedFunctionRequest, ::AWS::Glue::UpdateUserDefinedFunctionResponse,
      errors: [EntityNotFoundException, GlueEncryptionException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    # Updates an existing workflow.
    json_operation update_workflow, "UpdateWorkflow", ::AWS::Glue::UpdateWorkflowRequest, ::AWS::Glue::UpdateWorkflowResponse,
      errors: [ConcurrentModificationException, EntityNotFoundException, InternalServiceException, InvalidInputException, OperationTimeoutException]

    def describe_entity_pages(input : DescribeEntityRequest) : ::Iterator(DescribeEntityResponse)
      Paginators::DescribeEntity.new(self, input)
    end

    define_kwargs_overload(:describe_entity_pages, DescribeEntityRequest, ::Iterator(DescribeEntityResponse))

    def describe_entity_each_item(input : DescribeEntityRequest) : ::Iterator(Field)
      describe_entity_pages(input).flat_map do |page|
        page.fields || ::Array(Field?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_entity_each_item, DescribeEntityRequest, ::Iterator(Field))

    def get_blueprint_runs_pages(input : GetBlueprintRunsRequest) : ::Iterator(GetBlueprintRunsResponse)
      Paginators::GetBlueprintRuns.new(self, input)
    end

    define_kwargs_overload(:get_blueprint_runs_pages, GetBlueprintRunsRequest, ::Iterator(GetBlueprintRunsResponse))

    def get_blueprint_runs_each_item(input : GetBlueprintRunsRequest) : ::Iterator(BlueprintRun)
      get_blueprint_runs_pages(input).flat_map do |page|
        page.blueprint_runs || ::Array(BlueprintRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_blueprint_runs_each_item, GetBlueprintRunsRequest, ::Iterator(BlueprintRun))

    def get_classifiers_pages(input : GetClassifiersRequest) : ::Iterator(GetClassifiersResponse)
      Paginators::GetClassifiers.new(self, input)
    end

    define_kwargs_overload(:get_classifiers_pages, GetClassifiersRequest, ::Iterator(GetClassifiersResponse))

    def get_classifiers_each_item(input : GetClassifiersRequest) : ::Iterator(Classifier)
      get_classifiers_pages(input).flat_map do |page|
        page.classifiers || ::Array(Classifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_classifiers_each_item, GetClassifiersRequest, ::Iterator(Classifier))

    def get_column_statistics_task_runs_pages(input : GetColumnStatisticsTaskRunsRequest) : ::Iterator(GetColumnStatisticsTaskRunsResponse)
      Paginators::GetColumnStatisticsTaskRuns.new(self, input)
    end

    define_kwargs_overload(:get_column_statistics_task_runs_pages, GetColumnStatisticsTaskRunsRequest, ::Iterator(GetColumnStatisticsTaskRunsResponse))

    def get_column_statistics_task_runs_each_item(input : GetColumnStatisticsTaskRunsRequest) : ::Iterator(ColumnStatisticsTaskRun)
      get_column_statistics_task_runs_pages(input).flat_map do |page|
        page.column_statistics_task_runs || ::Array(ColumnStatisticsTaskRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_column_statistics_task_runs_each_item, GetColumnStatisticsTaskRunsRequest, ::Iterator(ColumnStatisticsTaskRun))

    def get_connections_pages(input : GetConnectionsRequest) : ::Iterator(GetConnectionsResponse)
      Paginators::GetConnections.new(self, input)
    end

    define_kwargs_overload(:get_connections_pages, GetConnectionsRequest, ::Iterator(GetConnectionsResponse))

    def get_connections_each_item(input : GetConnectionsRequest) : ::Iterator(Connection)
      get_connections_pages(input).flat_map do |page|
        page.connection_list || ::Array(Connection?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_connections_each_item, GetConnectionsRequest, ::Iterator(Connection))

    def get_crawler_metrics_pages(input : GetCrawlerMetricsRequest) : ::Iterator(GetCrawlerMetricsResponse)
      Paginators::GetCrawlerMetrics.new(self, input)
    end

    define_kwargs_overload(:get_crawler_metrics_pages, GetCrawlerMetricsRequest, ::Iterator(GetCrawlerMetricsResponse))

    def get_crawler_metrics_each_item(input : GetCrawlerMetricsRequest) : ::Iterator(CrawlerMetrics)
      get_crawler_metrics_pages(input).flat_map do |page|
        page.crawler_metrics_list || ::Array(CrawlerMetrics?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_crawler_metrics_each_item, GetCrawlerMetricsRequest, ::Iterator(CrawlerMetrics))

    def get_crawlers_pages(input : GetCrawlersRequest) : ::Iterator(GetCrawlersResponse)
      Paginators::GetCrawlers.new(self, input)
    end

    define_kwargs_overload(:get_crawlers_pages, GetCrawlersRequest, ::Iterator(GetCrawlersResponse))

    def get_crawlers_each_item(input : GetCrawlersRequest) : ::Iterator(Crawler)
      get_crawlers_pages(input).flat_map do |page|
        page.crawlers || ::Array(Crawler?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_crawlers_each_item, GetCrawlersRequest, ::Iterator(Crawler))

    def get_databases_pages(input : GetDatabasesRequest) : ::Iterator(GetDatabasesResponse)
      Paginators::GetDatabases.new(self, input)
    end

    define_kwargs_overload(:get_databases_pages, GetDatabasesRequest, ::Iterator(GetDatabasesResponse))

    def get_databases_each_item(input : GetDatabasesRequest) : ::Iterator(Database)
      get_databases_pages(input).flat_map do |page|
        page.database_list || ::Array(Database?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_databases_each_item, GetDatabasesRequest, ::Iterator(Database))

    def get_dev_endpoints_pages(input : GetDevEndpointsRequest) : ::Iterator(GetDevEndpointsResponse)
      Paginators::GetDevEndpoints.new(self, input)
    end

    define_kwargs_overload(:get_dev_endpoints_pages, GetDevEndpointsRequest, ::Iterator(GetDevEndpointsResponse))

    def get_dev_endpoints_each_item(input : GetDevEndpointsRequest) : ::Iterator(DevEndpoint)
      get_dev_endpoints_pages(input).flat_map do |page|
        page.dev_endpoints || ::Array(DevEndpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_dev_endpoints_each_item, GetDevEndpointsRequest, ::Iterator(DevEndpoint))

    def get_job_runs_pages(input : GetJobRunsRequest) : ::Iterator(GetJobRunsResponse)
      Paginators::GetJobRuns.new(self, input)
    end

    define_kwargs_overload(:get_job_runs_pages, GetJobRunsRequest, ::Iterator(GetJobRunsResponse))

    def get_job_runs_each_item(input : GetJobRunsRequest) : ::Iterator(JobRun)
      get_job_runs_pages(input).flat_map do |page|
        page.job_runs || ::Array(JobRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_job_runs_each_item, GetJobRunsRequest, ::Iterator(JobRun))

    def get_jobs_pages(input : GetJobsRequest) : ::Iterator(GetJobsResponse)
      Paginators::GetJobs.new(self, input)
    end

    define_kwargs_overload(:get_jobs_pages, GetJobsRequest, ::Iterator(GetJobsResponse))

    def get_jobs_each_item(input : GetJobsRequest) : ::Iterator(Job)
      get_jobs_pages(input).flat_map do |page|
        page.jobs || ::Array(Job?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_jobs_each_item, GetJobsRequest, ::Iterator(Job))

    def get_ml_task_runs_pages(input : GetMLTaskRunsRequest) : ::Iterator(GetMLTaskRunsResponse)
      Paginators::GetMLTaskRuns.new(self, input)
    end

    define_kwargs_overload(:get_ml_task_runs_pages, GetMLTaskRunsRequest, ::Iterator(GetMLTaskRunsResponse))

    def get_ml_task_runs_each_item(input : GetMLTaskRunsRequest) : ::Iterator(TaskRun)
      get_ml_task_runs_pages(input).flat_map do |page|
        page.task_runs || ::Array(TaskRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ml_task_runs_each_item, GetMLTaskRunsRequest, ::Iterator(TaskRun))

    def get_ml_transforms_pages(input : GetMLTransformsRequest) : ::Iterator(GetMLTransformsResponse)
      Paginators::GetMLTransforms.new(self, input)
    end

    define_kwargs_overload(:get_ml_transforms_pages, GetMLTransformsRequest, ::Iterator(GetMLTransformsResponse))

    def get_ml_transforms_each_item(input : GetMLTransformsRequest) : ::Iterator(MLTransform)
      get_ml_transforms_pages(input).flat_map do |page|
        page.transforms || ::Array(MLTransform?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_ml_transforms_each_item, GetMLTransformsRequest, ::Iterator(MLTransform))

    def get_partition_indexes_pages(input : GetPartitionIndexesRequest) : ::Iterator(GetPartitionIndexesResponse)
      Paginators::GetPartitionIndexes.new(self, input)
    end

    define_kwargs_overload(:get_partition_indexes_pages, GetPartitionIndexesRequest, ::Iterator(GetPartitionIndexesResponse))

    def get_partition_indexes_each_item(input : GetPartitionIndexesRequest) : ::Iterator(PartitionIndexDescriptor)
      get_partition_indexes_pages(input).flat_map do |page|
        page.partition_index_descriptor_list || ::Array(PartitionIndexDescriptor?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_partition_indexes_each_item, GetPartitionIndexesRequest, ::Iterator(PartitionIndexDescriptor))

    def get_partitions_pages(input : GetPartitionsRequest) : ::Iterator(GetPartitionsResponse)
      Paginators::GetPartitions.new(self, input)
    end

    define_kwargs_overload(:get_partitions_pages, GetPartitionsRequest, ::Iterator(GetPartitionsResponse))

    def get_partitions_each_item(input : GetPartitionsRequest) : ::Iterator(Partition)
      get_partitions_pages(input).flat_map do |page|
        page.partitions || ::Array(Partition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_partitions_each_item, GetPartitionsRequest, ::Iterator(Partition))

    def get_resource_policies_pages(input : GetResourcePoliciesRequest) : ::Iterator(GetResourcePoliciesResponse)
      Paginators::GetResourcePolicies.new(self, input)
    end

    define_kwargs_overload(:get_resource_policies_pages, GetResourcePoliciesRequest, ::Iterator(GetResourcePoliciesResponse))

    def get_resource_policies_each_item(input : GetResourcePoliciesRequest) : ::Iterator(GluePolicy)
      get_resource_policies_pages(input).flat_map do |page|
        page.get_resource_policies_response_list || ::Array(GluePolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_policies_each_item, GetResourcePoliciesRequest, ::Iterator(GluePolicy))

    def get_security_configurations_pages(input : GetSecurityConfigurationsRequest) : ::Iterator(GetSecurityConfigurationsResponse)
      Paginators::GetSecurityConfigurations.new(self, input)
    end

    define_kwargs_overload(:get_security_configurations_pages, GetSecurityConfigurationsRequest, ::Iterator(GetSecurityConfigurationsResponse))

    def get_security_configurations_each_item(input : GetSecurityConfigurationsRequest) : ::Iterator(SecurityConfiguration)
      get_security_configurations_pages(input).flat_map do |page|
        page.security_configurations || ::Array(SecurityConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_security_configurations_each_item, GetSecurityConfigurationsRequest, ::Iterator(SecurityConfiguration))

    def get_tables_pages(input : GetTablesRequest) : ::Iterator(GetTablesResponse)
      Paginators::GetTables.new(self, input)
    end

    define_kwargs_overload(:get_tables_pages, GetTablesRequest, ::Iterator(GetTablesResponse))

    def get_tables_each_item(input : GetTablesRequest) : ::Iterator(Table)
      get_tables_pages(input).flat_map do |page|
        page.table_list || ::Array(Table?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_tables_each_item, GetTablesRequest, ::Iterator(Table))

    def get_table_versions_pages(input : GetTableVersionsRequest) : ::Iterator(GetTableVersionsResponse)
      Paginators::GetTableVersions.new(self, input)
    end

    define_kwargs_overload(:get_table_versions_pages, GetTableVersionsRequest, ::Iterator(GetTableVersionsResponse))

    def get_table_versions_each_item(input : GetTableVersionsRequest) : ::Iterator(TableVersion)
      get_table_versions_pages(input).flat_map do |page|
        page.table_versions || ::Array(TableVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_table_versions_each_item, GetTableVersionsRequest, ::Iterator(TableVersion))

    def get_triggers_pages(input : GetTriggersRequest) : ::Iterator(GetTriggersResponse)
      Paginators::GetTriggers.new(self, input)
    end

    define_kwargs_overload(:get_triggers_pages, GetTriggersRequest, ::Iterator(GetTriggersResponse))

    def get_triggers_each_item(input : GetTriggersRequest) : ::Iterator(Trigger)
      get_triggers_pages(input).flat_map do |page|
        page.triggers || ::Array(Trigger?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_triggers_each_item, GetTriggersRequest, ::Iterator(Trigger))

    def get_unfiltered_partitions_metadata_pages(input : GetUnfilteredPartitionsMetadataRequest) : ::Iterator(GetUnfilteredPartitionsMetadataResponse)
      Paginators::GetUnfilteredPartitionsMetadata.new(self, input)
    end

    define_kwargs_overload(:get_unfiltered_partitions_metadata_pages, GetUnfilteredPartitionsMetadataRequest, ::Iterator(GetUnfilteredPartitionsMetadataResponse))

    def get_unfiltered_partitions_metadata_each_item(input : GetUnfilteredPartitionsMetadataRequest) : ::Iterator(UnfilteredPartition)
      get_unfiltered_partitions_metadata_pages(input).flat_map do |page|
        page.unfiltered_partitions || ::Array(UnfilteredPartition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_unfiltered_partitions_metadata_each_item, GetUnfilteredPartitionsMetadataRequest, ::Iterator(UnfilteredPartition))

    def get_user_defined_functions_pages(input : GetUserDefinedFunctionsRequest) : ::Iterator(GetUserDefinedFunctionsResponse)
      Paginators::GetUserDefinedFunctions.new(self, input)
    end

    define_kwargs_overload(:get_user_defined_functions_pages, GetUserDefinedFunctionsRequest, ::Iterator(GetUserDefinedFunctionsResponse))

    def get_user_defined_functions_each_item(input : GetUserDefinedFunctionsRequest) : ::Iterator(UserDefinedFunction)
      get_user_defined_functions_pages(input).flat_map do |page|
        page.user_defined_functions || ::Array(UserDefinedFunction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_user_defined_functions_each_item, GetUserDefinedFunctionsRequest, ::Iterator(UserDefinedFunction))

    def get_workflow_runs_pages(input : GetWorkflowRunsRequest) : ::Iterator(GetWorkflowRunsResponse)
      Paginators::GetWorkflowRuns.new(self, input)
    end

    define_kwargs_overload(:get_workflow_runs_pages, GetWorkflowRunsRequest, ::Iterator(GetWorkflowRunsResponse))

    def get_workflow_runs_each_item(input : GetWorkflowRunsRequest) : ::Iterator(WorkflowRun)
      get_workflow_runs_pages(input).flat_map do |page|
        page.runs || ::Array(WorkflowRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_workflow_runs_each_item, GetWorkflowRunsRequest, ::Iterator(WorkflowRun))

    def list_asset_types_pages(input : ListAssetTypesRequest) : ::Iterator(ListAssetTypesResponse)
      Paginators::ListAssetTypes.new(self, input)
    end

    define_kwargs_overload(:list_asset_types_pages, ListAssetTypesRequest, ::Iterator(ListAssetTypesResponse))

    def list_asset_types_each_item(input : ListAssetTypesRequest) : ::Iterator(AssetTypeItem)
      list_asset_types_pages(input).flat_map do |page|
        page.items || ::Array(AssetTypeItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_asset_types_each_item, ListAssetTypesRequest, ::Iterator(AssetTypeItem))

    def list_blueprints_pages(input : ListBlueprintsRequest) : ::Iterator(ListBlueprintsResponse)
      Paginators::ListBlueprints.new(self, input)
    end

    define_kwargs_overload(:list_blueprints_pages, ListBlueprintsRequest, ::Iterator(ListBlueprintsResponse))

    def list_blueprints_each_item(input : ListBlueprintsRequest) : ::Iterator(::String)
      list_blueprints_pages(input).flat_map do |page|
        page.blueprints || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_blueprints_each_item, ListBlueprintsRequest, ::Iterator(::String))

    def list_column_statistics_task_runs_pages(input : ListColumnStatisticsTaskRunsRequest) : ::Iterator(ListColumnStatisticsTaskRunsResponse)
      Paginators::ListColumnStatisticsTaskRuns.new(self, input)
    end

    define_kwargs_overload(:list_column_statistics_task_runs_pages, ListColumnStatisticsTaskRunsRequest, ::Iterator(ListColumnStatisticsTaskRunsResponse))

    def list_column_statistics_task_runs_each_item(input : ListColumnStatisticsTaskRunsRequest) : ::Iterator(::String)
      list_column_statistics_task_runs_pages(input).flat_map do |page|
        page.column_statistics_task_run_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_column_statistics_task_runs_each_item, ListColumnStatisticsTaskRunsRequest, ::Iterator(::String))

    def list_connection_types_pages(input : ListConnectionTypesRequest) : ::Iterator(ListConnectionTypesResponse)
      Paginators::ListConnectionTypes.new(self, input)
    end

    define_kwargs_overload(:list_connection_types_pages, ListConnectionTypesRequest, ::Iterator(ListConnectionTypesResponse))

    def list_connection_types_each_item(input : ListConnectionTypesRequest) : ::Iterator(ConnectionTypeBrief)
      list_connection_types_pages(input).flat_map do |page|
        page.connection_types || ::Array(ConnectionTypeBrief?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connection_types_each_item, ListConnectionTypesRequest, ::Iterator(ConnectionTypeBrief))

    def list_crawlers_pages(input : ListCrawlersRequest) : ::Iterator(ListCrawlersResponse)
      Paginators::ListCrawlers.new(self, input)
    end

    define_kwargs_overload(:list_crawlers_pages, ListCrawlersRequest, ::Iterator(ListCrawlersResponse))

    def list_crawlers_each_item(input : ListCrawlersRequest) : ::Iterator(::String)
      list_crawlers_pages(input).flat_map do |page|
        page.crawler_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_crawlers_each_item, ListCrawlersRequest, ::Iterator(::String))

    def list_custom_entity_types_pages(input : ListCustomEntityTypesRequest) : ::Iterator(ListCustomEntityTypesResponse)
      Paginators::ListCustomEntityTypes.new(self, input)
    end

    define_kwargs_overload(:list_custom_entity_types_pages, ListCustomEntityTypesRequest, ::Iterator(ListCustomEntityTypesResponse))

    def list_custom_entity_types_each_item(input : ListCustomEntityTypesRequest) : ::Iterator(CustomEntityType)
      list_custom_entity_types_pages(input).flat_map do |page|
        page.custom_entity_types || ::Array(CustomEntityType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_custom_entity_types_each_item, ListCustomEntityTypesRequest, ::Iterator(CustomEntityType))

    def list_data_quality_evaluation_configs_pages(input : ListDataQualityEvaluationConfigsRequest) : ::Iterator(ListDataQualityEvaluationConfigsResponse)
      Paginators::ListDataQualityEvaluationConfigs.new(self, input)
    end

    define_kwargs_overload(:list_data_quality_evaluation_configs_pages, ListDataQualityEvaluationConfigsRequest, ::Iterator(ListDataQualityEvaluationConfigsResponse))

    def list_data_quality_evaluation_configs_each_item(input : ListDataQualityEvaluationConfigsRequest) : ::Iterator(DataQualityEvaluationConfigListDetails)
      list_data_quality_evaluation_configs_pages(input).flat_map do |page|
        page.data_quality_evaluation_configs || ::Array(DataQualityEvaluationConfigListDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_quality_evaluation_configs_each_item, ListDataQualityEvaluationConfigsRequest, ::Iterator(DataQualityEvaluationConfigListDetails))

    def list_data_quality_results_pages(input : ListDataQualityResultsRequest) : ::Iterator(ListDataQualityResultsResponse)
      Paginators::ListDataQualityResults.new(self, input)
    end

    define_kwargs_overload(:list_data_quality_results_pages, ListDataQualityResultsRequest, ::Iterator(ListDataQualityResultsResponse))

    def list_data_quality_results_each_item(input : ListDataQualityResultsRequest) : ::Iterator(DataQualityResultDescription)
      list_data_quality_results_pages(input).flat_map do |page|
        page.results || ::Array(DataQualityResultDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_quality_results_each_item, ListDataQualityResultsRequest, ::Iterator(DataQualityResultDescription))

    def list_data_quality_results_v2_pages(input : ListDataQualityResultsV2Request) : ::Iterator(ListDataQualityResultsV2Response)
      Paginators::ListDataQualityResultsV2.new(self, input)
    end

    define_kwargs_overload(:list_data_quality_results_v2_pages, ListDataQualityResultsV2Request, ::Iterator(ListDataQualityResultsV2Response))

    def list_data_quality_results_v2_each_item(input : ListDataQualityResultsV2Request) : ::Iterator(DataQualityResultsV2Description)
      list_data_quality_results_v2_pages(input).flat_map do |page|
        page.results || ::Array(DataQualityResultsV2Description?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_quality_results_v2_each_item, ListDataQualityResultsV2Request, ::Iterator(DataQualityResultsV2Description))

    def list_data_quality_rule_recommendation_runs_pages(input : ListDataQualityRuleRecommendationRunsRequest) : ::Iterator(ListDataQualityRuleRecommendationRunsResponse)
      Paginators::ListDataQualityRuleRecommendationRuns.new(self, input)
    end

    define_kwargs_overload(:list_data_quality_rule_recommendation_runs_pages, ListDataQualityRuleRecommendationRunsRequest, ::Iterator(ListDataQualityRuleRecommendationRunsResponse))

    def list_data_quality_rule_recommendation_runs_each_item(input : ListDataQualityRuleRecommendationRunsRequest) : ::Iterator(DataQualityRuleRecommendationRunDescription)
      list_data_quality_rule_recommendation_runs_pages(input).flat_map do |page|
        page.runs || ::Array(DataQualityRuleRecommendationRunDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_quality_rule_recommendation_runs_each_item, ListDataQualityRuleRecommendationRunsRequest, ::Iterator(DataQualityRuleRecommendationRunDescription))

    def list_data_quality_ruleset_evaluation_runs_pages(input : ListDataQualityRulesetEvaluationRunsRequest) : ::Iterator(ListDataQualityRulesetEvaluationRunsResponse)
      Paginators::ListDataQualityRulesetEvaluationRuns.new(self, input)
    end

    define_kwargs_overload(:list_data_quality_ruleset_evaluation_runs_pages, ListDataQualityRulesetEvaluationRunsRequest, ::Iterator(ListDataQualityRulesetEvaluationRunsResponse))

    def list_data_quality_ruleset_evaluation_runs_each_item(input : ListDataQualityRulesetEvaluationRunsRequest) : ::Iterator(DataQualityRulesetEvaluationRunDescription)
      list_data_quality_ruleset_evaluation_runs_pages(input).flat_map do |page|
        page.runs || ::Array(DataQualityRulesetEvaluationRunDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_quality_ruleset_evaluation_runs_each_item, ListDataQualityRulesetEvaluationRunsRequest, ::Iterator(DataQualityRulesetEvaluationRunDescription))

    def list_data_quality_rulesets_pages(input : ListDataQualityRulesetsRequest) : ::Iterator(ListDataQualityRulesetsResponse)
      Paginators::ListDataQualityRulesets.new(self, input)
    end

    define_kwargs_overload(:list_data_quality_rulesets_pages, ListDataQualityRulesetsRequest, ::Iterator(ListDataQualityRulesetsResponse))

    def list_data_quality_rulesets_each_item(input : ListDataQualityRulesetsRequest) : ::Iterator(DataQualityRulesetListDetails)
      list_data_quality_rulesets_pages(input).flat_map do |page|
        page.rulesets || ::Array(DataQualityRulesetListDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_quality_rulesets_each_item, ListDataQualityRulesetsRequest, ::Iterator(DataQualityRulesetListDetails))

    def list_dev_endpoints_pages(input : ListDevEndpointsRequest) : ::Iterator(ListDevEndpointsResponse)
      Paginators::ListDevEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_dev_endpoints_pages, ListDevEndpointsRequest, ::Iterator(ListDevEndpointsResponse))

    def list_dev_endpoints_each_item(input : ListDevEndpointsRequest) : ::Iterator(::String)
      list_dev_endpoints_pages(input).flat_map do |page|
        page.dev_endpoint_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dev_endpoints_each_item, ListDevEndpointsRequest, ::Iterator(::String))

    def list_entities_pages(input : ListEntitiesRequest) : ::Iterator(ListEntitiesResponse)
      Paginators::ListEntities.new(self, input)
    end

    define_kwargs_overload(:list_entities_pages, ListEntitiesRequest, ::Iterator(ListEntitiesResponse))

    def list_entities_each_item(input : ListEntitiesRequest) : ::Iterator(Entity)
      list_entities_pages(input).flat_map do |page|
        page.entities || ::Array(Entity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entities_each_item, ListEntitiesRequest, ::Iterator(Entity))

    def list_form_types_pages(input : ListFormTypesRequest) : ::Iterator(ListFormTypesResponse)
      Paginators::ListFormTypes.new(self, input)
    end

    define_kwargs_overload(:list_form_types_pages, ListFormTypesRequest, ::Iterator(ListFormTypesResponse))

    def list_form_types_each_item(input : ListFormTypesRequest) : ::Iterator(FormTypeItem)
      list_form_types_pages(input).flat_map do |page|
        page.items || ::Array(FormTypeItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_form_types_each_item, ListFormTypesRequest, ::Iterator(FormTypeItem))

    def list_glossaries_pages(input : ListGlossariesRequest) : ::Iterator(ListGlossariesResponse)
      Paginators::ListGlossaries.new(self, input)
    end

    define_kwargs_overload(:list_glossaries_pages, ListGlossariesRequest, ::Iterator(ListGlossariesResponse))

    def list_glossaries_each_item(input : ListGlossariesRequest) : ::Iterator(GlossaryItem)
      list_glossaries_pages(input).flat_map do |page|
        page.items || ::Array(GlossaryItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_glossaries_each_item, ListGlossariesRequest, ::Iterator(GlossaryItem))

    def list_glossary_terms_pages(input : ListGlossaryTermsRequest) : ::Iterator(ListGlossaryTermsResponse)
      Paginators::ListGlossaryTerms.new(self, input)
    end

    define_kwargs_overload(:list_glossary_terms_pages, ListGlossaryTermsRequest, ::Iterator(ListGlossaryTermsResponse))

    def list_glossary_terms_each_item(input : ListGlossaryTermsRequest) : ::Iterator(GlossaryTermItem)
      list_glossary_terms_pages(input).flat_map do |page|
        page.items || ::Array(GlossaryTermItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_glossary_terms_each_item, ListGlossaryTermsRequest, ::Iterator(GlossaryTermItem))

    def list_iterable_forms_pages(input : ListIterableFormsRequest) : ::Iterator(ListIterableFormsResponse)
      Paginators::ListIterableForms.new(self, input)
    end

    define_kwargs_overload(:list_iterable_forms_pages, ListIterableFormsRequest, ::Iterator(ListIterableFormsResponse))

    def list_iterable_forms_each_item(input : ListIterableFormsRequest) : ::Iterator(IterableFormListItem)
      list_iterable_forms_pages(input).flat_map do |page|
        page.items || ::Array(IterableFormListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_iterable_forms_each_item, ListIterableFormsRequest, ::Iterator(IterableFormListItem))

    def list_jobs_pages(input : ListJobsRequest) : ::Iterator(ListJobsResponse)
      Paginators::ListJobs.new(self, input)
    end

    define_kwargs_overload(:list_jobs_pages, ListJobsRequest, ::Iterator(ListJobsResponse))

    def list_jobs_each_item(input : ListJobsRequest) : ::Iterator(::String)
      list_jobs_pages(input).flat_map do |page|
        page.job_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_jobs_each_item, ListJobsRequest, ::Iterator(::String))

    def list_materialized_view_refresh_task_runs_pages(input : ListMaterializedViewRefreshTaskRunsRequest) : ::Iterator(ListMaterializedViewRefreshTaskRunsResponse)
      Paginators::ListMaterializedViewRefreshTaskRuns.new(self, input)
    end

    define_kwargs_overload(:list_materialized_view_refresh_task_runs_pages, ListMaterializedViewRefreshTaskRunsRequest, ::Iterator(ListMaterializedViewRefreshTaskRunsResponse))

    def list_materialized_view_refresh_task_runs_each_item(input : ListMaterializedViewRefreshTaskRunsRequest) : ::Iterator(MaterializedViewRefreshTaskRun)
      list_materialized_view_refresh_task_runs_pages(input).flat_map do |page|
        page.materialized_view_refresh_task_runs || ::Array(MaterializedViewRefreshTaskRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_materialized_view_refresh_task_runs_each_item, ListMaterializedViewRefreshTaskRunsRequest, ::Iterator(MaterializedViewRefreshTaskRun))

    def list_ml_transforms_pages(input : ListMLTransformsRequest) : ::Iterator(ListMLTransformsResponse)
      Paginators::ListMLTransforms.new(self, input)
    end

    define_kwargs_overload(:list_ml_transforms_pages, ListMLTransformsRequest, ::Iterator(ListMLTransformsResponse))

    def list_ml_transforms_each_item(input : ListMLTransformsRequest) : ::Iterator(::String)
      list_ml_transforms_pages(input).flat_map do |page|
        page.transform_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ml_transforms_each_item, ListMLTransformsRequest, ::Iterator(::String))

    def list_registries_pages(input : ListRegistriesRequest) : ::Iterator(ListRegistriesResponse)
      Paginators::ListRegistries.new(self, input)
    end

    define_kwargs_overload(:list_registries_pages, ListRegistriesRequest, ::Iterator(ListRegistriesResponse))

    def list_registries_each_item(input : ListRegistriesRequest) : ::Iterator(RegistryListItem)
      list_registries_pages(input).flat_map do |page|
        page.registries || ::Array(RegistryListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_registries_each_item, ListRegistriesRequest, ::Iterator(RegistryListItem))

    def list_schemas_pages(input : ListSchemasRequest) : ::Iterator(ListSchemasResponse)
      Paginators::ListSchemas.new(self, input)
    end

    define_kwargs_overload(:list_schemas_pages, ListSchemasRequest, ::Iterator(ListSchemasResponse))

    def list_schemas_each_item(input : ListSchemasRequest) : ::Iterator(SchemaListItem)
      list_schemas_pages(input).flat_map do |page|
        page.schemas || ::Array(SchemaListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schemas_each_item, ListSchemasRequest, ::Iterator(SchemaListItem))

    def list_schema_versions_pages(input : ListSchemaVersionsRequest) : ::Iterator(ListSchemaVersionsResponse)
      Paginators::ListSchemaVersions.new(self, input)
    end

    define_kwargs_overload(:list_schema_versions_pages, ListSchemaVersionsRequest, ::Iterator(ListSchemaVersionsResponse))

    def list_schema_versions_each_item(input : ListSchemaVersionsRequest) : ::Iterator(SchemaVersionListItem)
      list_schema_versions_pages(input).flat_map do |page|
        page.schemas || ::Array(SchemaVersionListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schema_versions_each_item, ListSchemaVersionsRequest, ::Iterator(SchemaVersionListItem))

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_table_optimizer_runs_pages(input : ListTableOptimizerRunsRequest) : ::Iterator(ListTableOptimizerRunsResponse)
      Paginators::ListTableOptimizerRuns.new(self, input)
    end

    define_kwargs_overload(:list_table_optimizer_runs_pages, ListTableOptimizerRunsRequest, ::Iterator(ListTableOptimizerRunsResponse))

    def list_table_optimizer_runs_each_item(input : ListTableOptimizerRunsRequest) : ::Iterator(TableOptimizerRun)
      list_table_optimizer_runs_pages(input).flat_map do |page|
        page.table_optimizer_runs || ::Array(TableOptimizerRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_table_optimizer_runs_each_item, ListTableOptimizerRunsRequest, ::Iterator(TableOptimizerRun))

    def list_triggers_pages(input : ListTriggersRequest) : ::Iterator(ListTriggersResponse)
      Paginators::ListTriggers.new(self, input)
    end

    define_kwargs_overload(:list_triggers_pages, ListTriggersRequest, ::Iterator(ListTriggersResponse))

    def list_triggers_each_item(input : ListTriggersRequest) : ::Iterator(::String)
      list_triggers_pages(input).flat_map do |page|
        page.trigger_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_triggers_each_item, ListTriggersRequest, ::Iterator(::String))

    def list_usage_profiles_pages(input : ListUsageProfilesRequest) : ::Iterator(ListUsageProfilesResponse)
      Paginators::ListUsageProfiles.new(self, input)
    end

    define_kwargs_overload(:list_usage_profiles_pages, ListUsageProfilesRequest, ::Iterator(ListUsageProfilesResponse))

    def list_usage_profiles_each_item(input : ListUsageProfilesRequest) : ::Iterator(UsageProfileDefinition)
      list_usage_profiles_pages(input).flat_map do |page|
        page.profiles || ::Array(UsageProfileDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_usage_profiles_each_item, ListUsageProfilesRequest, ::Iterator(UsageProfileDefinition))

    def list_workflows_pages(input : ListWorkflowsRequest) : ::Iterator(ListWorkflowsResponse)
      Paginators::ListWorkflows.new(self, input)
    end

    define_kwargs_overload(:list_workflows_pages, ListWorkflowsRequest, ::Iterator(ListWorkflowsResponse))

    def list_workflows_each_item(input : ListWorkflowsRequest) : ::Iterator(::String)
      list_workflows_pages(input).flat_map do |page|
        page.workflows || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workflows_each_item, ListWorkflowsRequest, ::Iterator(::String))

    def search_assets_pages(input : SearchAssetsRequest) : ::Iterator(SearchAssetsResponse)
      Paginators::SearchAssets.new(self, input)
    end

    define_kwargs_overload(:search_assets_pages, SearchAssetsRequest, ::Iterator(SearchAssetsResponse))

    def search_assets_each_item(input : SearchAssetsRequest) : ::Iterator(SearchResultItem)
      search_assets_pages(input).flat_map do |page|
        page.items || ::Array(SearchResultItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_assets_each_item, SearchAssetsRequest, ::Iterator(SearchResultItem))

    def search_tables_pages(input : SearchTablesRequest) : ::Iterator(SearchTablesResponse)
      Paginators::SearchTables.new(self, input)
    end

    define_kwargs_overload(:search_tables_pages, SearchTablesRequest, ::Iterator(SearchTablesResponse))

    def search_tables_each_item(input : SearchTablesRequest) : ::Iterator(Table)
      search_tables_pages(input).flat_map do |page|
        page.table_list || ::Array(Table?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_tables_each_item, SearchTablesRequest, ::Iterator(Table))
    OPERATIONS = {
      {name: :associate_glossary_terms, input: AssociateGlossaryTermsRequest, output: AssociateGlossaryTermsResponse, kind: :request},
      {name: :batch_create_partition, input: BatchCreatePartitionRequest, output: BatchCreatePartitionResponse, kind: :request},
      {name: :batch_delete_connection, input: BatchDeleteConnectionRequest, output: BatchDeleteConnectionResponse, kind: :request},
      {name: :batch_delete_partition, input: BatchDeletePartitionRequest, output: BatchDeletePartitionResponse, kind: :request},
      {name: :batch_delete_table, input: BatchDeleteTableRequest, output: BatchDeleteTableResponse, kind: :request},
      {name: :batch_delete_table_version, input: BatchDeleteTableVersionRequest, output: BatchDeleteTableVersionResponse, kind: :request},
      {name: :batch_get_blueprints, input: BatchGetBlueprintsRequest, output: BatchGetBlueprintsResponse, kind: :request},
      {name: :batch_get_crawlers, input: BatchGetCrawlersRequest, output: BatchGetCrawlersResponse, kind: :request},
      {name: :batch_get_custom_entity_types, input: BatchGetCustomEntityTypesRequest, output: BatchGetCustomEntityTypesResponse, kind: :request},
      {name: :batch_get_data_quality_result, input: BatchGetDataQualityResultRequest, output: BatchGetDataQualityResultResponse, kind: :request},
      {name: :batch_get_data_quality_result_v2, input: BatchGetDataQualityResultV2Request, output: BatchGetDataQualityResultV2Response, kind: :request},
      {name: :batch_get_data_quality_ruleset_evaluation_run, input: BatchGetDataQualityRulesetEvaluationRunRequest, output: BatchGetDataQualityRulesetEvaluationRunResponse, kind: :request},
      {name: :batch_get_dev_endpoints, input: BatchGetDevEndpointsRequest, output: BatchGetDevEndpointsResponse, kind: :request},
      {name: :batch_get_iterable_forms, input: BatchGetIterableFormsRequest, output: BatchGetIterableFormsResponse, kind: :request},
      {name: :batch_get_jobs, input: BatchGetJobsRequest, output: BatchGetJobsResponse, kind: :request},
      {name: :batch_get_partition, input: BatchGetPartitionRequest, output: BatchGetPartitionResponse, kind: :request},
      {name: :batch_get_table_optimizer, input: BatchGetTableOptimizerRequest, output: BatchGetTableOptimizerResponse, kind: :request},
      {name: :batch_get_triggers, input: BatchGetTriggersRequest, output: BatchGetTriggersResponse, kind: :request},
      {name: :batch_get_workflows, input: BatchGetWorkflowsRequest, output: BatchGetWorkflowsResponse, kind: :request},
      {name: :batch_put_data_quality_statistic_annotation, input: BatchPutDataQualityStatisticAnnotationRequest, output: BatchPutDataQualityStatisticAnnotationResponse, kind: :request},
      {name: :batch_stop_job_run, input: BatchStopJobRunRequest, output: BatchStopJobRunResponse, kind: :request},
      {name: :batch_update_partition, input: BatchUpdatePartitionRequest, output: BatchUpdatePartitionResponse, kind: :request},
      {name: :cancel_data_quality_rule_recommendation_run, input: CancelDataQualityRuleRecommendationRunRequest, output: CancelDataQualityRuleRecommendationRunResponse, kind: :request},
      {name: :cancel_data_quality_ruleset_evaluation_run, input: CancelDataQualityRulesetEvaluationRunRequest, output: CancelDataQualityRulesetEvaluationRunResponse, kind: :request},
      {name: :cancel_ml_task_run, input: CancelMLTaskRunRequest, output: CancelMLTaskRunResponse, kind: :request},
      {name: :cancel_statement, input: CancelStatementRequest, output: CancelStatementResponse, kind: :request},
      {name: :check_schema_version_validity, input: CheckSchemaVersionValidityRequest, output: CheckSchemaVersionValidityResponse, kind: :request},
      {name: :create_blueprint, input: CreateBlueprintRequest, output: CreateBlueprintResponse, kind: :request},
      {name: :create_catalog, input: CreateCatalogRequest, output: CreateCatalogResponse, kind: :request},
      {name: :create_classifier, input: CreateClassifierRequest, output: CreateClassifierResponse, kind: :request},
      {name: :create_column_statistics_task_settings, input: CreateColumnStatisticsTaskSettingsRequest, output: CreateColumnStatisticsTaskSettingsResponse, kind: :request},
      {name: :create_connection, input: CreateConnectionRequest, output: CreateConnectionResponse, kind: :request},
      {name: :create_crawler, input: CreateCrawlerRequest, output: CreateCrawlerResponse, kind: :request},
      {name: :create_custom_entity_type, input: CreateCustomEntityTypeRequest, output: CreateCustomEntityTypeResponse, kind: :request},
      {name: :create_database, input: CreateDatabaseRequest, output: CreateDatabaseResponse, kind: :request},
      {name: :create_data_quality_evaluation_config, input: CreateDataQualityEvaluationConfigRequest, output: CreateDataQualityEvaluationConfigResponse, kind: :request},
      {name: :create_data_quality_ruleset, input: CreateDataQualityRulesetRequest, output: CreateDataQualityRulesetResponse, kind: :request},
      {name: :create_dev_endpoint, input: CreateDevEndpointRequest, output: CreateDevEndpointResponse, kind: :request},
      {name: :create_glossary, input: CreateGlossaryRequest, output: CreateGlossaryResponse, kind: :request},
      {name: :create_glossary_term, input: CreateGlossaryTermRequest, output: CreateGlossaryTermResponse, kind: :request},
      {name: :create_glue_identity_center_configuration, input: CreateGlueIdentityCenterConfigurationRequest, output: CreateGlueIdentityCenterConfigurationResponse, kind: :request},
      {name: :create_integration, input: CreateIntegrationRequest, output: CreateIntegrationResponse, kind: :request},
      {name: :create_integration_resource_property, input: CreateIntegrationResourcePropertyRequest, output: CreateIntegrationResourcePropertyResponse, kind: :request},
      {name: :create_integration_table_properties, input: CreateIntegrationTablePropertiesRequest, output: CreateIntegrationTablePropertiesResponse, kind: :request},
      {name: :create_job, input: CreateJobRequest, output: CreateJobResponse, kind: :request},
      {name: :create_ml_transform, input: CreateMLTransformRequest, output: CreateMLTransformResponse, kind: :request},
      {name: :create_partition, input: CreatePartitionRequest, output: CreatePartitionResponse, kind: :request},
      {name: :create_partition_index, input: CreatePartitionIndexRequest, output: CreatePartitionIndexResponse, kind: :request},
      {name: :create_registry, input: CreateRegistryRequest, output: CreateRegistryResponse, kind: :request},
      {name: :create_schema, input: CreateSchemaRequest, output: CreateSchemaResponse, kind: :request},
      {name: :create_script, input: CreateScriptRequest, output: CreateScriptResponse, kind: :request},
      {name: :create_security_configuration, input: CreateSecurityConfigurationRequest, output: CreateSecurityConfigurationResponse, kind: :request},
      {name: :create_session, input: CreateSessionRequest, output: CreateSessionResponse, kind: :request},
      {name: :create_table, input: CreateTableRequest, output: CreateTableResponse, kind: :request},
      {name: :create_table_optimizer, input: CreateTableOptimizerRequest, output: CreateTableOptimizerResponse, kind: :request},
      {name: :create_trigger, input: CreateTriggerRequest, output: CreateTriggerResponse, kind: :request},
      {name: :create_usage_profile, input: CreateUsageProfileRequest, output: CreateUsageProfileResponse, kind: :request},
      {name: :create_user_defined_function, input: CreateUserDefinedFunctionRequest, output: CreateUserDefinedFunctionResponse, kind: :request},
      {name: :create_workflow, input: CreateWorkflowRequest, output: CreateWorkflowResponse, kind: :request},
      {name: :delete_asset, input: DeleteAssetRequest, output: DeleteAssetResponse, kind: :request},
      {name: :delete_attachment, input: DeleteAttachmentRequest, output: DeleteAttachmentResponse, kind: :request},
      {name: :delete_blueprint, input: DeleteBlueprintRequest, output: DeleteBlueprintResponse, kind: :request},
      {name: :delete_catalog, input: DeleteCatalogRequest, output: DeleteCatalogResponse, kind: :request},
      {name: :delete_classifier, input: DeleteClassifierRequest, output: DeleteClassifierResponse, kind: :request},
      {name: :delete_column_statistics_for_partition, input: DeleteColumnStatisticsForPartitionRequest, output: DeleteColumnStatisticsForPartitionResponse, kind: :request},
      {name: :delete_column_statistics_for_table, input: DeleteColumnStatisticsForTableRequest, output: DeleteColumnStatisticsForTableResponse, kind: :request},
      {name: :delete_column_statistics_task_settings, input: DeleteColumnStatisticsTaskSettingsRequest, output: DeleteColumnStatisticsTaskSettingsResponse, kind: :request},
      {name: :delete_connection, input: DeleteConnectionRequest, output: DeleteConnectionResponse, kind: :request},
      {name: :delete_connection_type, input: DeleteConnectionTypeRequest, output: DeleteConnectionTypeResponse, kind: :request},
      {name: :delete_crawler, input: DeleteCrawlerRequest, output: DeleteCrawlerResponse, kind: :request},
      {name: :delete_custom_entity_type, input: DeleteCustomEntityTypeRequest, output: DeleteCustomEntityTypeResponse, kind: :request},
      {name: :delete_database, input: DeleteDatabaseRequest, output: DeleteDatabaseResponse, kind: :request},
      {name: :delete_data_quality_evaluation_config, input: DeleteDataQualityEvaluationConfigRequest, output: DeleteDataQualityEvaluationConfigResponse, kind: :request},
      {name: :delete_data_quality_ruleset, input: DeleteDataQualityRulesetRequest, output: DeleteDataQualityRulesetResponse, kind: :request},
      {name: :delete_dev_endpoint, input: DeleteDevEndpointRequest, output: DeleteDevEndpointResponse, kind: :request},
      {name: :delete_form_type, input: DeleteFormTypeRequest, output: DeleteFormTypeResponse, kind: :request},
      {name: :delete_glossary, input: DeleteGlossaryRequest, output: DeleteGlossaryResponse, kind: :request},
      {name: :delete_glossary_term, input: DeleteGlossaryTermRequest, output: DeleteGlossaryTermResponse, kind: :request},
      {name: :delete_glue_identity_center_configuration, input: DeleteGlueIdentityCenterConfigurationRequest, output: DeleteGlueIdentityCenterConfigurationResponse, kind: :request},
      {name: :delete_integration, input: DeleteIntegrationRequest, output: DeleteIntegrationResponse, kind: :request},
      {name: :delete_integration_resource_property, input: DeleteIntegrationResourcePropertyRequest, output: DeleteIntegrationResourcePropertyResponse, kind: :request},
      {name: :delete_integration_table_properties, input: DeleteIntegrationTablePropertiesRequest, output: DeleteIntegrationTablePropertiesResponse, kind: :request},
      {name: :delete_job, input: DeleteJobRequest, output: DeleteJobResponse, kind: :request},
      {name: :delete_ml_transform, input: DeleteMLTransformRequest, output: DeleteMLTransformResponse, kind: :request},
      {name: :delete_partition, input: DeletePartitionRequest, output: DeletePartitionResponse, kind: :request},
      {name: :delete_partition_index, input: DeletePartitionIndexRequest, output: DeletePartitionIndexResponse, kind: :request},
      {name: :delete_registry, input: DeleteRegistryRequest, output: DeleteRegistryResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_schema, input: DeleteSchemaRequest, output: DeleteSchemaResponse, kind: :request},
      {name: :delete_schema_versions, input: DeleteSchemaVersionsRequest, output: DeleteSchemaVersionsResponse, kind: :request},
      {name: :delete_security_configuration, input: DeleteSecurityConfigurationRequest, output: DeleteSecurityConfigurationResponse, kind: :request},
      {name: :delete_session, input: DeleteSessionRequest, output: DeleteSessionResponse, kind: :request},
      {name: :delete_table, input: DeleteTableRequest, output: DeleteTableResponse, kind: :request},
      {name: :delete_table_optimizer, input: DeleteTableOptimizerRequest, output: DeleteTableOptimizerResponse, kind: :request},
      {name: :delete_table_version, input: DeleteTableVersionRequest, output: DeleteTableVersionResponse, kind: :request},
      {name: :delete_trigger, input: DeleteTriggerRequest, output: DeleteTriggerResponse, kind: :request},
      {name: :delete_usage_profile, input: DeleteUsageProfileRequest, output: DeleteUsageProfileResponse, kind: :request},
      {name: :delete_user_defined_function, input: DeleteUserDefinedFunctionRequest, output: DeleteUserDefinedFunctionResponse, kind: :request},
      {name: :delete_workflow, input: DeleteWorkflowRequest, output: DeleteWorkflowResponse, kind: :request},
      {name: :describe_connection_type, input: DescribeConnectionTypeRequest, output: DescribeConnectionTypeResponse, kind: :request},
      {name: :describe_entity, input: DescribeEntityRequest, output: DescribeEntityResponse, kind: :request},
      {name: :describe_inbound_integrations, input: DescribeInboundIntegrationsRequest, output: DescribeInboundIntegrationsResponse, kind: :request},
      {name: :describe_integrations, input: DescribeIntegrationsRequest, output: DescribeIntegrationsResponse, kind: :request},
      {name: :disassociate_glossary_terms, input: DisassociateGlossaryTermsRequest, output: DisassociateGlossaryTermsResponse, kind: :request},
      {name: :get_asset, input: GetAssetRequest, output: GetAssetResponse, kind: :request},
      {name: :get_asset_type, input: GetAssetTypeRequest, output: GetAssetTypeResponse, kind: :request},
      {name: :get_blueprint, input: GetBlueprintRequest, output: GetBlueprintResponse, kind: :request},
      {name: :get_blueprint_run, input: GetBlueprintRunRequest, output: GetBlueprintRunResponse, kind: :request},
      {name: :get_blueprint_runs, input: GetBlueprintRunsRequest, output: GetBlueprintRunsResponse, kind: :request},
      {name: :get_catalog, input: GetCatalogRequest, output: GetCatalogResponse, kind: :request},
      {name: :get_catalog_discovery, input: GetCatalogDiscoveryRequest, output: GetCatalogDiscoveryResponse, kind: :request},
      {name: :get_catalog_import_status, input: GetCatalogImportStatusRequest, output: GetCatalogImportStatusResponse, kind: :request},
      {name: :get_catalogs, input: GetCatalogsRequest, output: GetCatalogsResponse, kind: :request},
      {name: :get_classifier, input: GetClassifierRequest, output: GetClassifierResponse, kind: :request},
      {name: :get_classifiers, input: GetClassifiersRequest, output: GetClassifiersResponse, kind: :request},
      {name: :get_column_statistics_for_partition, input: GetColumnStatisticsForPartitionRequest, output: GetColumnStatisticsForPartitionResponse, kind: :request},
      {name: :get_column_statistics_for_table, input: GetColumnStatisticsForTableRequest, output: GetColumnStatisticsForTableResponse, kind: :request},
      {name: :get_column_statistics_task_run, input: GetColumnStatisticsTaskRunRequest, output: GetColumnStatisticsTaskRunResponse, kind: :request},
      {name: :get_column_statistics_task_runs, input: GetColumnStatisticsTaskRunsRequest, output: GetColumnStatisticsTaskRunsResponse, kind: :request},
      {name: :get_column_statistics_task_settings, input: GetColumnStatisticsTaskSettingsRequest, output: GetColumnStatisticsTaskSettingsResponse, kind: :request},
      {name: :get_connection, input: GetConnectionRequest, output: GetConnectionResponse, kind: :request},
      {name: :get_connections, input: GetConnectionsRequest, output: GetConnectionsResponse, kind: :request},
      {name: :get_crawler, input: GetCrawlerRequest, output: GetCrawlerResponse, kind: :request},
      {name: :get_crawler_metrics, input: GetCrawlerMetricsRequest, output: GetCrawlerMetricsResponse, kind: :request},
      {name: :get_crawlers, input: GetCrawlersRequest, output: GetCrawlersResponse, kind: :request},
      {name: :get_custom_entity_type, input: GetCustomEntityTypeRequest, output: GetCustomEntityTypeResponse, kind: :request},
      {name: :get_dashboard_url, input: GetDashboardUrlRequest, output: GetDashboardUrlResponse, kind: :request},
      {name: :get_database, input: GetDatabaseRequest, output: GetDatabaseResponse, kind: :request},
      {name: :get_databases, input: GetDatabasesRequest, output: GetDatabasesResponse, kind: :request},
      {name: :get_data_catalog_encryption_settings, input: GetDataCatalogEncryptionSettingsRequest, output: GetDataCatalogEncryptionSettingsResponse, kind: :request},
      {name: :get_data_catalog_export_configuration, input: GetDataCatalogExportConfigurationRequest, output: GetDataCatalogExportConfigurationResponse, kind: :request},
      {name: :get_dataflow_graph, input: GetDataflowGraphRequest, output: GetDataflowGraphResponse, kind: :request},
      {name: :get_data_quality_evaluation_config, input: GetDataQualityEvaluationConfigRequest, output: GetDataQualityEvaluationConfigResponse, kind: :request},
      {name: :get_data_quality_model, input: GetDataQualityModelRequest, output: GetDataQualityModelResponse, kind: :request},
      {name: :get_data_quality_model_result, input: GetDataQualityModelResultRequest, output: GetDataQualityModelResultResponse, kind: :request},
      {name: :get_data_quality_result, input: GetDataQualityResultRequest, output: GetDataQualityResultResponse, kind: :request},
      {name: :get_data_quality_result_v2, input: GetDataQualityResultV2Request, output: GetDataQualityResultV2Response, kind: :request},
      {name: :get_data_quality_rule_recommendation_run, input: GetDataQualityRuleRecommendationRunRequest, output: GetDataQualityRuleRecommendationRunResponse, kind: :request},
      {name: :get_data_quality_ruleset, input: GetDataQualityRulesetRequest, output: GetDataQualityRulesetResponse, kind: :request},
      {name: :get_data_quality_ruleset_evaluation_run, input: GetDataQualityRulesetEvaluationRunRequest, output: GetDataQualityRulesetEvaluationRunResponse, kind: :request},
      {name: :get_dev_endpoint, input: GetDevEndpointRequest, output: GetDevEndpointResponse, kind: :request},
      {name: :get_dev_endpoints, input: GetDevEndpointsRequest, output: GetDevEndpointsResponse, kind: :request},
      {name: :get_entity_records, input: GetEntityRecordsRequest, output: GetEntityRecordsResponse, kind: :request},
      {name: :get_form_type, input: GetFormTypeRequest, output: GetFormTypeResponse, kind: :request},
      {name: :get_glossary, input: GetGlossaryRequest, output: GetGlossaryResponse, kind: :request},
      {name: :get_glossary_term, input: GetGlossaryTermRequest, output: GetGlossaryTermResponse, kind: :request},
      {name: :get_glue_identity_center_configuration, input: GetGlueIdentityCenterConfigurationRequest, output: GetGlueIdentityCenterConfigurationResponse, kind: :request},
      {name: :get_integration_resource_property, input: GetIntegrationResourcePropertyRequest, output: GetIntegrationResourcePropertyResponse, kind: :request},
      {name: :get_integration_table_properties, input: GetIntegrationTablePropertiesRequest, output: GetIntegrationTablePropertiesResponse, kind: :request},
      {name: :get_job, input: GetJobRequest, output: GetJobResponse, kind: :request},
      {name: :get_job_bookmark, input: GetJobBookmarkRequest, output: GetJobBookmarkResponse, kind: :request},
      {name: :get_job_run, input: GetJobRunRequest, output: GetJobRunResponse, kind: :request},
      {name: :get_job_runs, input: GetJobRunsRequest, output: GetJobRunsResponse, kind: :request},
      {name: :get_jobs, input: GetJobsRequest, output: GetJobsResponse, kind: :request},
      {name: :get_job_upgrade_analysis, input: GetJobUpgradeAnalysisRequest, output: GetJobUpgradeAnalysisResponse, kind: :request},
      {name: :get_lineage_node, input: GetLineageNodeRequest, output: GetLineageNodeResponse, kind: :request},
      {name: :get_mapping, input: GetMappingRequest, output: GetMappingResponse, kind: :request},
      {name: :get_materialized_view_refresh_task_run, input: GetMaterializedViewRefreshTaskRunRequest, output: GetMaterializedViewRefreshTaskRunResponse, kind: :request},
      {name: :get_ml_task_run, input: GetMLTaskRunRequest, output: GetMLTaskRunResponse, kind: :request},
      {name: :get_ml_task_runs, input: GetMLTaskRunsRequest, output: GetMLTaskRunsResponse, kind: :request},
      {name: :get_ml_transform, input: GetMLTransformRequest, output: GetMLTransformResponse, kind: :request},
      {name: :get_ml_transforms, input: GetMLTransformsRequest, output: GetMLTransformsResponse, kind: :request},
      {name: :get_partition, input: GetPartitionRequest, output: GetPartitionResponse, kind: :request},
      {name: :get_partition_indexes, input: GetPartitionIndexesRequest, output: GetPartitionIndexesResponse, kind: :request},
      {name: :get_partitions, input: GetPartitionsRequest, output: GetPartitionsResponse, kind: :request},
      {name: :get_plan, input: GetPlanRequest, output: GetPlanResponse, kind: :request},
      {name: :get_registry, input: GetRegistryRequest, output: GetRegistryResponse, kind: :request},
      {name: :get_resource_policies, input: GetResourcePoliciesRequest, output: GetResourcePoliciesResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_schema, input: GetSchemaRequest, output: GetSchemaResponse, kind: :request},
      {name: :get_schema_by_definition, input: GetSchemaByDefinitionRequest, output: GetSchemaByDefinitionResponse, kind: :request},
      {name: :get_schema_version, input: GetSchemaVersionRequest, output: GetSchemaVersionResponse, kind: :request},
      {name: :get_schema_versions_diff, input: GetSchemaVersionsDiffRequest, output: GetSchemaVersionsDiffResponse, kind: :request},
      {name: :get_security_configuration, input: GetSecurityConfigurationRequest, output: GetSecurityConfigurationResponse, kind: :request},
      {name: :get_security_configurations, input: GetSecurityConfigurationsRequest, output: GetSecurityConfigurationsResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :get_session_endpoint, input: GetSessionEndpointRequest, output: GetSessionEndpointResponse, kind: :request},
      {name: :get_statement, input: GetStatementRequest, output: GetStatementResponse, kind: :request},
      {name: :get_system_logs_for_job_run, input: GetSystemLogsForJobRunRequest, output: GetSystemLogsForJobRunResponse, kind: :request},
      {name: :get_system_logs_for_session, input: GetSystemLogsForSessionRequest, output: GetSystemLogsForSessionResponse, kind: :request},
      {name: :get_system_table, input: GetSystemTableRequest, output: GetSystemTableResponse, kind: :request},
      {name: :get_table, input: GetTableRequest, output: GetTableResponse, kind: :request},
      {name: :get_table_optimizer, input: GetTableOptimizerRequest, output: GetTableOptimizerResponse, kind: :request},
      {name: :get_tables, input: GetTablesRequest, output: GetTablesResponse, kind: :request},
      {name: :get_table_version, input: GetTableVersionRequest, output: GetTableVersionResponse, kind: :request},
      {name: :get_table_versions, input: GetTableVersionsRequest, output: GetTableVersionsResponse, kind: :request},
      {name: :get_tags, input: GetTagsRequest, output: GetTagsResponse, kind: :request},
      {name: :get_trigger, input: GetTriggerRequest, output: GetTriggerResponse, kind: :request},
      {name: :get_triggers, input: GetTriggersRequest, output: GetTriggersResponse, kind: :request},
      {name: :get_unfiltered_partition_metadata, input: GetUnfilteredPartitionMetadataRequest, output: GetUnfilteredPartitionMetadataResponse, kind: :request},
      {name: :get_unfiltered_partitions_metadata, input: GetUnfilteredPartitionsMetadataRequest, output: GetUnfilteredPartitionsMetadataResponse, kind: :request},
      {name: :get_unfiltered_table_metadata, input: GetUnfilteredTableMetadataRequest, output: GetUnfilteredTableMetadataResponse, kind: :request},
      {name: :get_usage_profile, input: GetUsageProfileRequest, output: GetUsageProfileResponse, kind: :request},
      {name: :get_user_defined_function, input: GetUserDefinedFunctionRequest, output: GetUserDefinedFunctionResponse, kind: :request},
      {name: :get_user_defined_functions, input: GetUserDefinedFunctionsRequest, output: GetUserDefinedFunctionsResponse, kind: :request},
      {name: :get_workflow, input: GetWorkflowRequest, output: GetWorkflowResponse, kind: :request},
      {name: :get_workflow_run, input: GetWorkflowRunRequest, output: GetWorkflowRunResponse, kind: :request},
      {name: :get_workflow_run_properties, input: GetWorkflowRunPropertiesRequest, output: GetWorkflowRunPropertiesResponse, kind: :request},
      {name: :get_workflow_runs, input: GetWorkflowRunsRequest, output: GetWorkflowRunsResponse, kind: :request},
      {name: :import_catalog_to_glue, input: ImportCatalogToGlueRequest, output: ImportCatalogToGlueResponse, kind: :request},
      {name: :list_asset_types, input: ListAssetTypesRequest, output: ListAssetTypesResponse, kind: :request},
      {name: :list_blueprints, input: ListBlueprintsRequest, output: ListBlueprintsResponse, kind: :request},
      {name: :list_column_statistics_task_runs, input: ListColumnStatisticsTaskRunsRequest, output: ListColumnStatisticsTaskRunsResponse, kind: :request},
      {name: :list_connection_types, input: ListConnectionTypesRequest, output: ListConnectionTypesResponse, kind: :request},
      {name: :list_crawlers, input: ListCrawlersRequest, output: ListCrawlersResponse, kind: :request},
      {name: :list_crawls, input: ListCrawlsRequest, output: ListCrawlsResponse, kind: :request},
      {name: :list_custom_entity_types, input: ListCustomEntityTypesRequest, output: ListCustomEntityTypesResponse, kind: :request},
      {name: :list_data_quality_evaluation_configs, input: ListDataQualityEvaluationConfigsRequest, output: ListDataQualityEvaluationConfigsResponse, kind: :request},
      {name: :list_data_quality_results, input: ListDataQualityResultsRequest, output: ListDataQualityResultsResponse, kind: :request},
      {name: :list_data_quality_results_v2, input: ListDataQualityResultsV2Request, output: ListDataQualityResultsV2Response, kind: :request},
      {name: :list_data_quality_rule_recommendation_runs, input: ListDataQualityRuleRecommendationRunsRequest, output: ListDataQualityRuleRecommendationRunsResponse, kind: :request},
      {name: :list_data_quality_ruleset_evaluation_runs, input: ListDataQualityRulesetEvaluationRunsRequest, output: ListDataQualityRulesetEvaluationRunsResponse, kind: :request},
      {name: :list_data_quality_rulesets, input: ListDataQualityRulesetsRequest, output: ListDataQualityRulesetsResponse, kind: :request},
      {name: :list_data_quality_statistic_annotations, input: ListDataQualityStatisticAnnotationsRequest, output: ListDataQualityStatisticAnnotationsResponse, kind: :request},
      {name: :list_data_quality_statistics, input: ListDataQualityStatisticsRequest, output: ListDataQualityStatisticsResponse, kind: :request},
      {name: :list_dev_endpoints, input: ListDevEndpointsRequest, output: ListDevEndpointsResponse, kind: :request},
      {name: :list_entities, input: ListEntitiesRequest, output: ListEntitiesResponse, kind: :request},
      {name: :list_form_types, input: ListFormTypesRequest, output: ListFormTypesResponse, kind: :request},
      {name: :list_glossaries, input: ListGlossariesRequest, output: ListGlossariesResponse, kind: :request},
      {name: :list_glossary_terms, input: ListGlossaryTermsRequest, output: ListGlossaryTermsResponse, kind: :request},
      {name: :list_integration_resource_properties, input: ListIntegrationResourcePropertiesRequest, output: ListIntegrationResourcePropertiesResponse, kind: :request},
      {name: :list_integration_table_properties, input: ListIntegrationTablePropertiesRequest, output: ListIntegrationTablePropertiesResponse, kind: :request},
      {name: :list_iterable_forms, input: ListIterableFormsRequest, output: ListIterableFormsResponse, kind: :request},
      {name: :list_jobs, input: ListJobsRequest, output: ListJobsResponse, kind: :request},
      {name: :list_materialized_view_refresh_task_runs, input: ListMaterializedViewRefreshTaskRunsRequest, output: ListMaterializedViewRefreshTaskRunsResponse, kind: :request},
      {name: :list_ml_transforms, input: ListMLTransformsRequest, output: ListMLTransformsResponse, kind: :request},
      {name: :list_registries, input: ListRegistriesRequest, output: ListRegistriesResponse, kind: :request},
      {name: :list_schemas, input: ListSchemasRequest, output: ListSchemasResponse, kind: :request},
      {name: :list_schema_versions, input: ListSchemaVersionsRequest, output: ListSchemaVersionsResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :list_statements, input: ListStatementsRequest, output: ListStatementsResponse, kind: :request},
      {name: :list_table_optimizer_runs, input: ListTableOptimizerRunsRequest, output: ListTableOptimizerRunsResponse, kind: :request},
      {name: :list_triggers, input: ListTriggersRequest, output: ListTriggersResponse, kind: :request},
      {name: :list_usage_profiles, input: ListUsageProfilesRequest, output: ListUsageProfilesResponse, kind: :request},
      {name: :list_workflows, input: ListWorkflowsRequest, output: ListWorkflowsResponse, kind: :request},
      {name: :modify_integration, input: ModifyIntegrationRequest, output: ModifyIntegrationResponse, kind: :request},
      {name: :post_lineage_event, input: PostLineageEventRequest, output: PostLineageEventResponse, kind: :request},
      {name: :publish_data_quality_result_v2, input: PublishDataQualityResultV2Request, output: PublishDataQualityResultV2Response, kind: :request},
      {name: :put_asset, input: PutAssetRequest, output: PutAssetResponse, kind: :request},
      {name: :put_attachment, input: PutAttachmentRequest, output: PutAttachmentResponse, kind: :request},
      {name: :put_catalog_discovery, input: PutCatalogDiscoveryRequest, output: PutCatalogDiscoveryResponse, kind: :request},
      {name: :put_data_catalog_encryption_settings, input: PutDataCatalogEncryptionSettingsRequest, output: PutDataCatalogEncryptionSettingsResponse, kind: :request},
      {name: :put_data_catalog_export_configuration, input: PutDataCatalogExportConfigurationRequest, output: PutDataCatalogExportConfigurationResponse, kind: :request},
      {name: :put_data_quality_profile_annotation, input: PutDataQualityProfileAnnotationRequest, output: PutDataQualityProfileAnnotationResponse, kind: :request},
      {name: :put_form_type, input: PutFormTypeRequest, output: PutFormTypeResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :put_schema_version_metadata, input: PutSchemaVersionMetadataRequest, output: PutSchemaVersionMetadataResponse, kind: :request},
      {name: :put_workflow_run_properties, input: PutWorkflowRunPropertiesRequest, output: PutWorkflowRunPropertiesResponse, kind: :request},
      {name: :query_schema_version_metadata, input: QuerySchemaVersionMetadataRequest, output: QuerySchemaVersionMetadataResponse, kind: :request},
      {name: :register_connection_type, input: RegisterConnectionTypeRequest, output: RegisterConnectionTypeResponse, kind: :request},
      {name: :register_schema_version, input: RegisterSchemaVersionRequest, output: RegisterSchemaVersionResponse, kind: :request},
      {name: :remove_schema_version_metadata, input: RemoveSchemaVersionMetadataRequest, output: RemoveSchemaVersionMetadataResponse, kind: :request},
      {name: :reset_job_bookmark, input: ResetJobBookmarkRequest, output: ResetJobBookmarkResponse, kind: :request},
      {name: :resume_workflow_run, input: ResumeWorkflowRunRequest, output: ResumeWorkflowRunResponse, kind: :request},
      {name: :run_statement, input: RunStatementRequest, output: RunStatementResponse, kind: :request},
      {name: :search_assets, input: SearchAssetsRequest, output: SearchAssetsResponse, kind: :request},
      {name: :search_tables, input: SearchTablesRequest, output: SearchTablesResponse, kind: :request},
      {name: :start_blueprint_run, input: StartBlueprintRunRequest, output: StartBlueprintRunResponse, kind: :request},
      {name: :start_column_statistics_task_run, input: StartColumnStatisticsTaskRunRequest, output: StartColumnStatisticsTaskRunResponse, kind: :request},
      {name: :start_column_statistics_task_run_schedule, input: StartColumnStatisticsTaskRunScheduleRequest, output: StartColumnStatisticsTaskRunScheduleResponse, kind: :request},
      {name: :start_crawler, input: StartCrawlerRequest, output: StartCrawlerResponse, kind: :request},
      {name: :start_crawler_schedule, input: StartCrawlerScheduleRequest, output: StartCrawlerScheduleResponse, kind: :request},
      {name: :start_data_quality_rule_recommendation_run, input: StartDataQualityRuleRecommendationRunRequest, output: StartDataQualityRuleRecommendationRunResponse, kind: :request},
      {name: :start_data_quality_ruleset_evaluation_run, input: StartDataQualityRulesetEvaluationRunRequest, output: StartDataQualityRulesetEvaluationRunResponse, kind: :request},
      {name: :start_export_labels_task_run, input: StartExportLabelsTaskRunRequest, output: StartExportLabelsTaskRunResponse, kind: :request},
      {name: :start_import_labels_task_run, input: StartImportLabelsTaskRunRequest, output: StartImportLabelsTaskRunResponse, kind: :request},
      {name: :start_job_run, input: StartJobRunRequest, output: StartJobRunResponse, kind: :request},
      {name: :start_job_upgrade_analysis, input: StartJobUpgradeAnalysisRequest, output: StartJobUpgradeAnalysisResponse, kind: :request},
      {name: :start_materialized_view_refresh_task_run, input: StartMaterializedViewRefreshTaskRunRequest, output: StartMaterializedViewRefreshTaskRunResponse, kind: :request},
      {name: :start_ml_evaluation_task_run, input: StartMLEvaluationTaskRunRequest, output: StartMLEvaluationTaskRunResponse, kind: :request},
      {name: :start_ml_labeling_set_generation_task_run, input: StartMLLabelingSetGenerationTaskRunRequest, output: StartMLLabelingSetGenerationTaskRunResponse, kind: :request},
      {name: :start_trigger, input: StartTriggerRequest, output: StartTriggerResponse, kind: :request},
      {name: :start_workflow_run, input: StartWorkflowRunRequest, output: StartWorkflowRunResponse, kind: :request},
      {name: :stop_column_statistics_task_run, input: StopColumnStatisticsTaskRunRequest, output: StopColumnStatisticsTaskRunResponse, kind: :request},
      {name: :stop_column_statistics_task_run_schedule, input: StopColumnStatisticsTaskRunScheduleRequest, output: StopColumnStatisticsTaskRunScheduleResponse, kind: :request},
      {name: :stop_crawler, input: StopCrawlerRequest, output: StopCrawlerResponse, kind: :request},
      {name: :stop_crawler_schedule, input: StopCrawlerScheduleRequest, output: StopCrawlerScheduleResponse, kind: :request},
      {name: :stop_job_upgrade_analysis, input: StopJobUpgradeAnalysisRequest, output: StopJobUpgradeAnalysisResponse, kind: :request},
      {name: :stop_materialized_view_refresh_task_run, input: StopMaterializedViewRefreshTaskRunRequest, output: StopMaterializedViewRefreshTaskRunResponse, kind: :request},
      {name: :stop_session, input: StopSessionRequest, output: StopSessionResponse, kind: :request},
      {name: :stop_trigger, input: StopTriggerRequest, output: StopTriggerResponse, kind: :request},
      {name: :stop_workflow_run, input: StopWorkflowRunRequest, output: StopWorkflowRunResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :test_connection, input: TestConnectionRequest, output: TestConnectionResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_asset, input: UpdateAssetRequest, output: UpdateAssetResponse, kind: :request},
      {name: :update_blueprint, input: UpdateBlueprintRequest, output: UpdateBlueprintResponse, kind: :request},
      {name: :update_catalog, input: UpdateCatalogRequest, output: UpdateCatalogResponse, kind: :request},
      {name: :update_classifier, input: UpdateClassifierRequest, output: UpdateClassifierResponse, kind: :request},
      {name: :update_column_statistics_for_partition, input: UpdateColumnStatisticsForPartitionRequest, output: UpdateColumnStatisticsForPartitionResponse, kind: :request},
      {name: :update_column_statistics_for_table, input: UpdateColumnStatisticsForTableRequest, output: UpdateColumnStatisticsForTableResponse, kind: :request},
      {name: :update_column_statistics_task_settings, input: UpdateColumnStatisticsTaskSettingsRequest, output: UpdateColumnStatisticsTaskSettingsResponse, kind: :request},
      {name: :update_connection, input: UpdateConnectionRequest, output: UpdateConnectionResponse, kind: :request},
      {name: :update_crawler, input: UpdateCrawlerRequest, output: UpdateCrawlerResponse, kind: :request},
      {name: :update_crawler_schedule, input: UpdateCrawlerScheduleRequest, output: UpdateCrawlerScheduleResponse, kind: :request},
      {name: :update_database, input: UpdateDatabaseRequest, output: UpdateDatabaseResponse, kind: :request},
      {name: :update_data_quality_evaluation_config, input: UpdateDataQualityEvaluationConfigRequest, output: UpdateDataQualityEvaluationConfigResponse, kind: :request},
      {name: :update_data_quality_ruleset, input: UpdateDataQualityRulesetRequest, output: UpdateDataQualityRulesetResponse, kind: :request},
      {name: :update_dev_endpoint, input: UpdateDevEndpointRequest, output: UpdateDevEndpointResponse, kind: :request},
      {name: :update_glossary, input: UpdateGlossaryRequest, output: UpdateGlossaryResponse, kind: :request},
      {name: :update_glossary_term, input: UpdateGlossaryTermRequest, output: UpdateGlossaryTermResponse, kind: :request},
      {name: :update_glue_identity_center_configuration, input: UpdateGlueIdentityCenterConfigurationRequest, output: UpdateGlueIdentityCenterConfigurationResponse, kind: :request},
      {name: :update_integration_resource_property, input: UpdateIntegrationResourcePropertyRequest, output: UpdateIntegrationResourcePropertyResponse, kind: :request},
      {name: :update_integration_table_properties, input: UpdateIntegrationTablePropertiesRequest, output: UpdateIntegrationTablePropertiesResponse, kind: :request},
      {name: :update_job, input: UpdateJobRequest, output: UpdateJobResponse, kind: :request},
      {name: :update_job_from_source_control, input: UpdateJobFromSourceControlRequest, output: UpdateJobFromSourceControlResponse, kind: :request},
      {name: :update_ml_transform, input: UpdateMLTransformRequest, output: UpdateMLTransformResponse, kind: :request},
      {name: :update_partition, input: UpdatePartitionRequest, output: UpdatePartitionResponse, kind: :request},
      {name: :update_registry, input: UpdateRegistryRequest, output: UpdateRegistryResponse, kind: :request},
      {name: :update_schema, input: UpdateSchemaRequest, output: UpdateSchemaResponse, kind: :request},
      {name: :update_source_control_from_job, input: UpdateSourceControlFromJobRequest, output: UpdateSourceControlFromJobResponse, kind: :request},
      {name: :update_system_table, input: UpdateSystemTableRequest, output: UpdateSystemTableResponse, kind: :request},
      {name: :update_table, input: UpdateTableRequest, output: UpdateTableResponse, kind: :request},
      {name: :update_table_optimizer, input: UpdateTableOptimizerRequest, output: UpdateTableOptimizerResponse, kind: :request},
      {name: :update_trigger, input: UpdateTriggerRequest, output: UpdateTriggerResponse, kind: :request},
      {name: :update_usage_profile, input: UpdateUsageProfileRequest, output: UpdateUsageProfileResponse, kind: :request},
      {name: :update_user_defined_function, input: UpdateUserDefinedFunctionRequest, output: UpdateUserDefinedFunctionResponse, kind: :request},
      {name: :update_workflow, input: UpdateWorkflowRequest, output: UpdateWorkflowResponse, kind: :request},
    }
  end
end
