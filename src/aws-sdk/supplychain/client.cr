require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SupplyChain
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("scn", config, sdk_id: "SupplyChain")
    end

    private RETRYABLE_ERRORS_GETDATAINTEGRATIONEVENT            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATAINTEGRATIONEVENT           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATAINTEGRATIONFLOWEXECUTION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATAINTEGRATIONFLOWEXECUTION   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATAINTEGRATIONEVENTS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATAINTEGRATIONEVENTS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATAINTEGRATIONFLOWEXECUTIONS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATAINTEGRATIONFLOWEXECUTIONS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDDATAINTEGRATIONEVENT           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDDATAINTEGRATIONEVENT          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEBILLOFMATERIALSIMPORTJOB     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEBILLOFMATERIALSIMPORTJOB    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETBILLOFMATERIALSIMPORTJOB        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETBILLOFMATERIALSIMPORTJOB       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATAINTEGRATIONFLOW             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATAINTEGRATIONFLOW            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDATAINTEGRATIONFLOW          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEDATAINTEGRATIONFLOW         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDATAINTEGRATIONFLOW          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDATAINTEGRATIONFLOW         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDATAINTEGRATIONFLOW          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDATAINTEGRATIONFLOW         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATAINTEGRATIONFLOWS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATAINTEGRATIONFLOWS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATALAKEDATASET                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATALAKEDATASET                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDATALAKEDATASET              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEDATALAKEDATASET             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDATALAKEDATASET              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDATALAKEDATASET             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDATALAKEDATASET              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDATALAKEDATASET             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATALAKEDATASETS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATALAKEDATASETS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATALAKENAMESPACE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATALAKENAMESPACE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEDATALAKENAMESPACE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEDATALAKENAMESPACE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDATALAKENAMESPACE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDATALAKENAMESPACE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDATALAKENAMESPACE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDATALAKENAMESPACE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDATALAKENAMESPACES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATALAKENAMESPACES            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEINSTANCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEINSTANCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETINSTANCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETINSTANCE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEINSTANCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEINSTANCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEINSTANCE                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEINSTANCE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINSTANCES                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINSTANCES                     = ::Set(::String){"ThrottlingException"}
    # Enables you to programmatically view an Amazon Web Services Supply
    # Chain Data Integration Event. Developers can view the eventType,
    # eventGroupId, eventTimestamp, datasetTarget, datasetLoadExecution.
    rest_operation get_data_integration_event, "GetDataIntegrationEvent", ::AWS::SupplyChain::GetDataIntegrationEventRequest, ::AWS::SupplyChain::GetDataIntegrationEventResponse, "GET", "/api-data/data-integration/instance/{instanceId}/data-integration-events/{eventId}", path_shape: "GetDataIntegrationEventRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATAINTEGRATIONEVENT, throttling_error_codes: THROTTLING_ERRORS_GETDATAINTEGRATIONEVENT}

    # Get the flow execution.
    rest_operation get_data_integration_flow_execution, "GetDataIntegrationFlowExecution", ::AWS::SupplyChain::GetDataIntegrationFlowExecutionRequest, ::AWS::SupplyChain::GetDataIntegrationFlowExecutionResponse, "GET", "/api-data/data-integration/instance/{instanceId}/data-integration-flows/{flowName}/executions/{executionId}", path_shape: "GetDataIntegrationFlowExecutionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATAINTEGRATIONFLOWEXECUTION, throttling_error_codes: THROTTLING_ERRORS_GETDATAINTEGRATIONFLOWEXECUTION}

    # Enables you to programmatically list all data integration events for
    # the provided Amazon Web Services Supply Chain instance.
    rest_operation list_data_integration_events, "ListDataIntegrationEvents", ::AWS::SupplyChain::ListDataIntegrationEventsRequest, ::AWS::SupplyChain::ListDataIntegrationEventsResponse, "GET", "/api-data/data-integration/instance/{instanceId}/data-integration-events", path_shape: "ListDataIntegrationEventsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATAINTEGRATIONEVENTS, throttling_error_codes: THROTTLING_ERRORS_LISTDATAINTEGRATIONEVENTS}

    # List flow executions.
    rest_operation list_data_integration_flow_executions, "ListDataIntegrationFlowExecutions", ::AWS::SupplyChain::ListDataIntegrationFlowExecutionsRequest, ::AWS::SupplyChain::ListDataIntegrationFlowExecutionsResponse, "GET", "/api-data/data-integration/instance/{instanceId}/data-integration-flows/{flowName}/executions", path_shape: "ListDataIntegrationFlowExecutionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATAINTEGRATIONFLOWEXECUTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTDATAINTEGRATIONFLOWEXECUTIONS}

    # List all the tags for an Amazon Web ServicesSupply Chain resource. You
    # can list all the tags added to a resource. By listing the tags,
    # developers can view the tag level information on a resource and
    # perform actions such as, deleting a resource associated with a
    # particular tag.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SupplyChain::ListTagsForResourceRequest, ::AWS::SupplyChain::ListTagsForResourceResponse, "GET", "/api/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Send the data payload for the event with real-time data for analysis
    # or monitoring. The real-time data events are stored in an Amazon Web
    # Services service before being processed and stored in data lake.
    rest_operation send_data_integration_event, "SendDataIntegrationEvent", ::AWS::SupplyChain::SendDataIntegrationEventRequest, ::AWS::SupplyChain::SendDataIntegrationEventResponse, "POST", "/api-data/data-integration/instance/{instanceId}/data-integration-events", path_shape: "SendDataIntegrationEventRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDDATAINTEGRATIONEVENT, throttling_error_codes: THROTTLING_ERRORS_SENDDATAINTEGRATIONEVENT},
      idempotency_token: true

    # You can create tags during or after creating a resource such as
    # instance, data flow, or dataset in AWS Supply chain. During the data
    # ingestion process, you can add tags such as dev, test, or prod to data
    # flows created during the data ingestion process in the AWS Supply
    # Chain datasets. You can use these tags to identify a group of
    # resources or a single resource used by the developer.
    rest_operation tag_resource, "TagResource", ::AWS::SupplyChain::TagResourceRequest, ::AWS::SupplyChain::TagResourceResponse, "POST", "/api/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # You can delete tags for an Amazon Web Services Supply chain resource
    # such as instance, data flow, or dataset in AWS Supply Chain. During
    # the data ingestion process, you can delete tags such as dev, test, or
    # prod to data flows created during the data ingestion process in the
    # AWS Supply Chain datasets.
    rest_operation untag_resource, "UntagResource", ::AWS::SupplyChain::UntagResourceRequest, ::AWS::SupplyChain::UntagResourceResponse, "DELETE", "/api/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # CreateBillOfMaterialsImportJob creates an import job for the Product
    # Bill Of Materials (BOM) entity. For information on the product_bom
    # entity, see the AWS Supply Chain User Guide.
    #
    # The CSV file must be located in an Amazon S3 location accessible to
    # AWS Supply Chain. It is recommended to use the same Amazon S3 bucket
    # created during your AWS Supply Chain instance creation.
    rest_operation create_bill_of_materials_import_job, "CreateBillOfMaterialsImportJob", ::AWS::SupplyChain::CreateBillOfMaterialsImportJobRequest, ::AWS::SupplyChain::CreateBillOfMaterialsImportJobResponse, "POST", "/api/configuration/instances/{instanceId}/bill-of-materials-import-jobs", path_shape: "CreateBillOfMaterialsImportJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException, ResourceNotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEBILLOFMATERIALSIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_CREATEBILLOFMATERIALSIMPORTJOB},
      idempotency_token: true

    # Get status and details of a BillOfMaterialsImportJob.
    rest_operation get_bill_of_materials_import_job, "GetBillOfMaterialsImportJob", ::AWS::SupplyChain::GetBillOfMaterialsImportJobRequest, ::AWS::SupplyChain::GetBillOfMaterialsImportJobResponse, "GET", "/api/configuration/instances/{instanceId}/bill-of-materials-import-jobs/{jobId}", path_shape: "GetBillOfMaterialsImportJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBILLOFMATERIALSIMPORTJOB, throttling_error_codes: THROTTLING_ERRORS_GETBILLOFMATERIALSIMPORTJOB}

    # Enables you to programmatically view a specific data pipeline for the
    # provided Amazon Web Services Supply Chain instance and
    # DataIntegrationFlow name.
    rest_operation get_data_integration_flow, "GetDataIntegrationFlow", ::AWS::SupplyChain::GetDataIntegrationFlowRequest, ::AWS::SupplyChain::GetDataIntegrationFlowResponse, "GET", "/api/data-integration/instance/{instanceId}/data-integration-flows/{name}", path_shape: "GetDataIntegrationFlowRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETDATAINTEGRATIONFLOW, throttling_error_codes: THROTTLING_ERRORS_GETDATAINTEGRATIONFLOW}

    # Enables you to programmatically update an existing data pipeline to
    # ingest data from the source systems such as, Amazon S3 buckets, to a
    # predefined Amazon Web Services Supply Chain dataset (product,
    # inbound_order) or a temporary dataset along with the data
    # transformation query provided with the API.
    rest_operation update_data_integration_flow, "UpdateDataIntegrationFlow", ::AWS::SupplyChain::UpdateDataIntegrationFlowRequest, ::AWS::SupplyChain::UpdateDataIntegrationFlowResponse, "PATCH", "/api/data-integration/instance/{instanceId}/data-integration-flows/{name}", path_shape: "UpdateDataIntegrationFlowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEDATAINTEGRATIONFLOW, throttling_error_codes: THROTTLING_ERRORS_UPDATEDATAINTEGRATIONFLOW}

    # Enable you to programmatically delete an existing data pipeline for
    # the provided Amazon Web Services Supply Chain instance and
    # DataIntegrationFlow name.
    rest_operation delete_data_integration_flow, "DeleteDataIntegrationFlow", ::AWS::SupplyChain::DeleteDataIntegrationFlowRequest, ::AWS::SupplyChain::DeleteDataIntegrationFlowResponse, "DELETE", "/api/data-integration/instance/{instanceId}/data-integration-flows/{name}", path_shape: "DeleteDataIntegrationFlowRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ConflictException, ServiceQuotaExceededException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDATAINTEGRATIONFLOW, throttling_error_codes: THROTTLING_ERRORS_DELETEDATAINTEGRATIONFLOW}

    # Enables you to programmatically create a data pipeline to ingest data
    # from source systems such as Amazon S3 buckets, to a predefined Amazon
    # Web Services Supply Chain dataset (product, inbound_order) or a
    # temporary dataset along with the data transformation query provided
    # with the API.
    rest_operation create_data_integration_flow, "CreateDataIntegrationFlow", ::AWS::SupplyChain::CreateDataIntegrationFlowRequest, ::AWS::SupplyChain::CreateDataIntegrationFlowResponse, "PUT", "/api/data-integration/instance/{instanceId}/data-integration-flows/{name}", path_shape: "CreateDataIntegrationFlowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException, ResourceNotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDATAINTEGRATIONFLOW, throttling_error_codes: THROTTLING_ERRORS_CREATEDATAINTEGRATIONFLOW}

    # Enables you to programmatically list all data pipelines for the
    # provided Amazon Web Services Supply Chain instance.
    rest_operation list_data_integration_flows, "ListDataIntegrationFlows", ::AWS::SupplyChain::ListDataIntegrationFlowsRequest, ::AWS::SupplyChain::ListDataIntegrationFlowsResponse, "GET", "/api/data-integration/instance/{instanceId}/data-integration-flows", path_shape: "ListDataIntegrationFlowsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTDATAINTEGRATIONFLOWS, throttling_error_codes: THROTTLING_ERRORS_LISTDATAINTEGRATIONFLOWS}

    # Enables you to programmatically view an Amazon Web Services Supply
    # Chain data lake dataset. Developers can view the data lake dataset
    # information such as namespace, schema, and so on for a given instance
    # ID, namespace, and dataset name.
    rest_operation get_data_lake_dataset, "GetDataLakeDataset", ::AWS::SupplyChain::GetDataLakeDatasetRequest, ::AWS::SupplyChain::GetDataLakeDatasetResponse, "GET", "/api/datalake/instance/{instanceId}/namespaces/{namespace}/datasets/{name}", path_shape: "GetDataLakeDatasetRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATALAKEDATASET, throttling_error_codes: THROTTLING_ERRORS_GETDATALAKEDATASET}

    # Enables you to programmatically update an Amazon Web Services Supply
    # Chain data lake dataset. Developers can update the description of a
    # data lake dataset for a given instance ID, namespace, and dataset
    # name.
    rest_operation update_data_lake_dataset, "UpdateDataLakeDataset", ::AWS::SupplyChain::UpdateDataLakeDatasetRequest, ::AWS::SupplyChain::UpdateDataLakeDatasetResponse, "PATCH", "/api/datalake/instance/{instanceId}/namespaces/{namespace}/datasets/{name}", path_shape: "UpdateDataLakeDatasetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDATALAKEDATASET, throttling_error_codes: THROTTLING_ERRORS_UPDATEDATALAKEDATASET}

    # Enables you to programmatically delete an Amazon Web Services Supply
    # Chain data lake dataset. Developers can delete the existing datasets
    # for a given instance ID, namespace, and instance name.
    rest_operation delete_data_lake_dataset, "DeleteDataLakeDataset", ::AWS::SupplyChain::DeleteDataLakeDatasetRequest, ::AWS::SupplyChain::DeleteDataLakeDatasetResponse, "DELETE", "/api/datalake/instance/{instanceId}/namespaces/{namespace}/datasets/{name}", path_shape: "DeleteDataLakeDatasetRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDATALAKEDATASET, throttling_error_codes: THROTTLING_ERRORS_DELETEDATALAKEDATASET}

    # Enables you to programmatically create an Amazon Web Services Supply
    # Chain data lake dataset. Developers can create the datasets using
    # their pre-defined or custom schema for a given instance ID, namespace,
    # and dataset name.
    rest_operation create_data_lake_dataset, "CreateDataLakeDataset", ::AWS::SupplyChain::CreateDataLakeDatasetRequest, ::AWS::SupplyChain::CreateDataLakeDatasetResponse, "PUT", "/api/datalake/instance/{instanceId}/namespaces/{namespace}/datasets/{name}", path_shape: "CreateDataLakeDatasetRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDATALAKEDATASET, throttling_error_codes: THROTTLING_ERRORS_CREATEDATALAKEDATASET}

    # Enables you to programmatically view the list of Amazon Web Services
    # Supply Chain data lake datasets. Developers can view the datasets and
    # the corresponding information such as namespace, schema, and so on for
    # a given instance ID and namespace.
    rest_operation list_data_lake_datasets, "ListDataLakeDatasets", ::AWS::SupplyChain::ListDataLakeDatasetsRequest, ::AWS::SupplyChain::ListDataLakeDatasetsResponse, "GET", "/api/datalake/instance/{instanceId}/namespaces/{namespace}/datasets", path_shape: "ListDataLakeDatasetsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATALAKEDATASETS, throttling_error_codes: THROTTLING_ERRORS_LISTDATALAKEDATASETS}

    # Enables you to programmatically view an Amazon Web Services Supply
    # Chain data lake namespace. Developers can view the data lake namespace
    # information such as description for a given instance ID and namespace
    # name.
    rest_operation get_data_lake_namespace, "GetDataLakeNamespace", ::AWS::SupplyChain::GetDataLakeNamespaceRequest, ::AWS::SupplyChain::GetDataLakeNamespaceResponse, "GET", "/api/datalake/instance/{instanceId}/namespaces/{name}", path_shape: "GetDataLakeNamespaceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATALAKENAMESPACE, throttling_error_codes: THROTTLING_ERRORS_GETDATALAKENAMESPACE}

    # Enables you to programmatically update an Amazon Web Services Supply
    # Chain data lake namespace. Developers can update the description of a
    # data lake namespace for a given instance ID and namespace name.
    rest_operation update_data_lake_namespace, "UpdateDataLakeNamespace", ::AWS::SupplyChain::UpdateDataLakeNamespaceRequest, ::AWS::SupplyChain::UpdateDataLakeNamespaceResponse, "PATCH", "/api/datalake/instance/{instanceId}/namespaces/{name}", path_shape: "UpdateDataLakeNamespaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEDATALAKENAMESPACE, throttling_error_codes: THROTTLING_ERRORS_UPDATEDATALAKENAMESPACE}

    # Enables you to programmatically delete an Amazon Web Services Supply
    # Chain data lake namespace and its underling datasets. Developers can
    # delete the existing namespaces for a given instance ID and namespace
    # name.
    rest_operation delete_data_lake_namespace, "DeleteDataLakeNamespace", ::AWS::SupplyChain::DeleteDataLakeNamespaceRequest, ::AWS::SupplyChain::DeleteDataLakeNamespaceResponse, "DELETE", "/api/datalake/instance/{instanceId}/namespaces/{name}", path_shape: "DeleteDataLakeNamespaceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDATALAKENAMESPACE, throttling_error_codes: THROTTLING_ERRORS_DELETEDATALAKENAMESPACE}

    # Enables you to programmatically create an Amazon Web Services Supply
    # Chain data lake namespace. Developers can create the namespaces for a
    # given instance ID.
    rest_operation create_data_lake_namespace, "CreateDataLakeNamespace", ::AWS::SupplyChain::CreateDataLakeNamespaceRequest, ::AWS::SupplyChain::CreateDataLakeNamespaceResponse, "PUT", "/api/datalake/instance/{instanceId}/namespaces/{name}", path_shape: "CreateDataLakeNamespaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException, ResourceNotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDATALAKENAMESPACE, throttling_error_codes: THROTTLING_ERRORS_CREATEDATALAKENAMESPACE}

    # Enables you to programmatically view the list of Amazon Web Services
    # Supply Chain data lake namespaces. Developers can view the namespaces
    # and the corresponding information such as description for a given
    # instance ID. Note that this API only return custom namespaces,
    # instance pre-defined namespaces are not included.
    rest_operation list_data_lake_namespaces, "ListDataLakeNamespaces", ::AWS::SupplyChain::ListDataLakeNamespacesRequest, ::AWS::SupplyChain::ListDataLakeNamespacesResponse, "GET", "/api/datalake/instance/{instanceId}/namespaces", path_shape: "ListDataLakeNamespacesRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATALAKENAMESPACES, throttling_error_codes: THROTTLING_ERRORS_LISTDATALAKENAMESPACES}

    # Enables you to programmatically create an Amazon Web Services Supply
    # Chain instance by applying KMS keys and relevant information
    # associated with the API without using the Amazon Web Services console.
    #
    # This is an asynchronous operation. Upon receiving a CreateInstance
    # request, Amazon Web Services Supply Chain immediately returns the
    # instance resource, instance ID, and the initializing state while
    # simultaneously creating all required Amazon Web Services resources for
    # an instance creation. You can use GetInstance to check the status of
    # the instance. If the instance results in an unhealthy state, you need
    # to check the error message, delete the current instance, and recreate
    # a new one based on the mitigation from the error message.
    rest_operation create_instance, "CreateInstance", ::AWS::SupplyChain::CreateInstanceRequest, ::AWS::SupplyChain::CreateInstanceResponse, "POST", "/api/instance",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException, ResourceNotFoundException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEINSTANCE, throttling_error_codes: THROTTLING_ERRORS_CREATEINSTANCE},
      idempotency_token: true

    # Enables you to programmatically retrieve the information related to an
    # Amazon Web Services Supply Chain instance ID.
    rest_operation get_instance, "GetInstance", ::AWS::SupplyChain::GetInstanceRequest, ::AWS::SupplyChain::GetInstanceResponse, "GET", "/api/instance/{instanceId}", path_shape: "GetInstanceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINSTANCE, throttling_error_codes: THROTTLING_ERRORS_GETINSTANCE}

    # Enables you to programmatically update an Amazon Web Services Supply
    # Chain instance description by providing all the relevant information
    # such as account ID, instance ID and so on without using the AWS
    # console.
    rest_operation update_instance, "UpdateInstance", ::AWS::SupplyChain::UpdateInstanceRequest, ::AWS::SupplyChain::UpdateInstanceResponse, "PATCH", "/api/instance/{instanceId}", path_shape: "UpdateInstanceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEINSTANCE, throttling_error_codes: THROTTLING_ERRORS_UPDATEINSTANCE}

    # Enables you to programmatically delete an Amazon Web Services Supply
    # Chain instance by deleting the KMS keys and relevant information
    # associated with the API without using the Amazon Web Services console.
    #
    # This is an asynchronous operation. Upon receiving a DeleteInstance
    # request, Amazon Web Services Supply Chain immediately returns a
    # response with the instance resource, delete state while cleaning up
    # all Amazon Web Services resources created during the instance creation
    # process. You can use the GetInstance action to check the instance
    # status.
    rest_operation delete_instance, "DeleteInstance", ::AWS::SupplyChain::DeleteInstanceRequest, ::AWS::SupplyChain::DeleteInstanceResponse, "DELETE", "/api/instance/{instanceId}", path_shape: "DeleteInstanceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException, ConflictException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINSTANCE, throttling_error_codes: THROTTLING_ERRORS_DELETEINSTANCE}

    # List all Amazon Web Services Supply Chain instances for a specific
    # account. Enables you to programmatically list all Amazon Web Services
    # Supply Chain instances based on their account ID, instance name, and
    # state of the instance (active or delete).
    rest_operation list_instances, "ListInstances", ::AWS::SupplyChain::ListInstancesRequest, ::AWS::SupplyChain::ListInstancesResponse, "GET", "/api/instance",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINSTANCES, throttling_error_codes: THROTTLING_ERRORS_LISTINSTANCES}

    def list_data_integration_events_pages(input : ListDataIntegrationEventsRequest) : ::Iterator(ListDataIntegrationEventsResponse)
      Paginators::ListDataIntegrationEvents.new(self, input)
    end

    define_kwargs_overload(:list_data_integration_events_pages, ListDataIntegrationEventsRequest, ::Iterator(ListDataIntegrationEventsResponse))

    def list_data_integration_events_each_item(input : ListDataIntegrationEventsRequest) : ::Iterator(DataIntegrationEvent)
      list_data_integration_events_pages(input).flat_map do |page|
        page.events || ::Array(DataIntegrationEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_integration_events_each_item, ListDataIntegrationEventsRequest, ::Iterator(DataIntegrationEvent))

    def list_data_integration_flow_executions_pages(input : ListDataIntegrationFlowExecutionsRequest) : ::Iterator(ListDataIntegrationFlowExecutionsResponse)
      Paginators::ListDataIntegrationFlowExecutions.new(self, input)
    end

    define_kwargs_overload(:list_data_integration_flow_executions_pages, ListDataIntegrationFlowExecutionsRequest, ::Iterator(ListDataIntegrationFlowExecutionsResponse))

    def list_data_integration_flow_executions_each_item(input : ListDataIntegrationFlowExecutionsRequest) : ::Iterator(DataIntegrationFlowExecution)
      list_data_integration_flow_executions_pages(input).flat_map do |page|
        page.flow_executions || ::Array(DataIntegrationFlowExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_integration_flow_executions_each_item, ListDataIntegrationFlowExecutionsRequest, ::Iterator(DataIntegrationFlowExecution))

    def list_data_integration_flows_pages(input : ListDataIntegrationFlowsRequest) : ::Iterator(ListDataIntegrationFlowsResponse)
      Paginators::ListDataIntegrationFlows.new(self, input)
    end

    define_kwargs_overload(:list_data_integration_flows_pages, ListDataIntegrationFlowsRequest, ::Iterator(ListDataIntegrationFlowsResponse))

    def list_data_integration_flows_each_item(input : ListDataIntegrationFlowsRequest) : ::Iterator(DataIntegrationFlow)
      list_data_integration_flows_pages(input).flat_map do |page|
        page.flows || ::Array(DataIntegrationFlow?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_integration_flows_each_item, ListDataIntegrationFlowsRequest, ::Iterator(DataIntegrationFlow))

    def list_data_lake_datasets_pages(input : ListDataLakeDatasetsRequest) : ::Iterator(ListDataLakeDatasetsResponse)
      Paginators::ListDataLakeDatasets.new(self, input)
    end

    define_kwargs_overload(:list_data_lake_datasets_pages, ListDataLakeDatasetsRequest, ::Iterator(ListDataLakeDatasetsResponse))

    def list_data_lake_datasets_each_item(input : ListDataLakeDatasetsRequest) : ::Iterator(DataLakeDataset)
      list_data_lake_datasets_pages(input).flat_map do |page|
        page.datasets || ::Array(DataLakeDataset?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_lake_datasets_each_item, ListDataLakeDatasetsRequest, ::Iterator(DataLakeDataset))

    def list_data_lake_namespaces_pages(input : ListDataLakeNamespacesRequest) : ::Iterator(ListDataLakeNamespacesResponse)
      Paginators::ListDataLakeNamespaces.new(self, input)
    end

    define_kwargs_overload(:list_data_lake_namespaces_pages, ListDataLakeNamespacesRequest, ::Iterator(ListDataLakeNamespacesResponse))

    def list_data_lake_namespaces_each_item(input : ListDataLakeNamespacesRequest) : ::Iterator(DataLakeNamespace)
      list_data_lake_namespaces_pages(input).flat_map do |page|
        page.namespaces || ::Array(DataLakeNamespace?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_lake_namespaces_each_item, ListDataLakeNamespacesRequest, ::Iterator(DataLakeNamespace))

    def list_instances_pages(input : ListInstancesRequest) : ::Iterator(ListInstancesResponse)
      Paginators::ListInstances.new(self, input)
    end

    define_kwargs_overload(:list_instances_pages, ListInstancesRequest, ::Iterator(ListInstancesResponse))

    def list_instances_each_item(input : ListInstancesRequest) : ::Iterator(Instance)
      list_instances_pages(input).flat_map do |page|
        page.instances || ::Array(Instance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_instances_each_item, ListInstancesRequest, ::Iterator(Instance))
    OPERATIONS = {
      {name: :get_data_integration_event, input: GetDataIntegrationEventRequest, output: GetDataIntegrationEventResponse, kind: :request},
      {name: :get_data_integration_flow_execution, input: GetDataIntegrationFlowExecutionRequest, output: GetDataIntegrationFlowExecutionResponse, kind: :request},
      {name: :list_data_integration_events, input: ListDataIntegrationEventsRequest, output: ListDataIntegrationEventsResponse, kind: :request},
      {name: :list_data_integration_flow_executions, input: ListDataIntegrationFlowExecutionsRequest, output: ListDataIntegrationFlowExecutionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :send_data_integration_event, input: SendDataIntegrationEventRequest, output: SendDataIntegrationEventResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_bill_of_materials_import_job, input: CreateBillOfMaterialsImportJobRequest, output: CreateBillOfMaterialsImportJobResponse, kind: :request},
      {name: :get_bill_of_materials_import_job, input: GetBillOfMaterialsImportJobRequest, output: GetBillOfMaterialsImportJobResponse, kind: :request},
      {name: :get_data_integration_flow, input: GetDataIntegrationFlowRequest, output: GetDataIntegrationFlowResponse, kind: :request},
      {name: :update_data_integration_flow, input: UpdateDataIntegrationFlowRequest, output: UpdateDataIntegrationFlowResponse, kind: :request},
      {name: :delete_data_integration_flow, input: DeleteDataIntegrationFlowRequest, output: DeleteDataIntegrationFlowResponse, kind: :request},
      {name: :create_data_integration_flow, input: CreateDataIntegrationFlowRequest, output: CreateDataIntegrationFlowResponse, kind: :request},
      {name: :list_data_integration_flows, input: ListDataIntegrationFlowsRequest, output: ListDataIntegrationFlowsResponse, kind: :request},
      {name: :get_data_lake_dataset, input: GetDataLakeDatasetRequest, output: GetDataLakeDatasetResponse, kind: :request},
      {name: :update_data_lake_dataset, input: UpdateDataLakeDatasetRequest, output: UpdateDataLakeDatasetResponse, kind: :request},
      {name: :delete_data_lake_dataset, input: DeleteDataLakeDatasetRequest, output: DeleteDataLakeDatasetResponse, kind: :request},
      {name: :create_data_lake_dataset, input: CreateDataLakeDatasetRequest, output: CreateDataLakeDatasetResponse, kind: :request},
      {name: :list_data_lake_datasets, input: ListDataLakeDatasetsRequest, output: ListDataLakeDatasetsResponse, kind: :request},
      {name: :get_data_lake_namespace, input: GetDataLakeNamespaceRequest, output: GetDataLakeNamespaceResponse, kind: :request},
      {name: :update_data_lake_namespace, input: UpdateDataLakeNamespaceRequest, output: UpdateDataLakeNamespaceResponse, kind: :request},
      {name: :delete_data_lake_namespace, input: DeleteDataLakeNamespaceRequest, output: DeleteDataLakeNamespaceResponse, kind: :request},
      {name: :create_data_lake_namespace, input: CreateDataLakeNamespaceRequest, output: CreateDataLakeNamespaceResponse, kind: :request},
      {name: :list_data_lake_namespaces, input: ListDataLakeNamespacesRequest, output: ListDataLakeNamespacesResponse, kind: :request},
      {name: :create_instance, input: CreateInstanceRequest, output: CreateInstanceResponse, kind: :request},
      {name: :get_instance, input: GetInstanceRequest, output: GetInstanceResponse, kind: :request},
      {name: :update_instance, input: UpdateInstanceRequest, output: UpdateInstanceResponse, kind: :request},
      {name: :delete_instance, input: DeleteInstanceRequest, output: DeleteInstanceResponse, kind: :request},
      {name: :list_instances, input: ListInstancesRequest, output: ListInstancesResponse, kind: :request},
    }
  end
end
