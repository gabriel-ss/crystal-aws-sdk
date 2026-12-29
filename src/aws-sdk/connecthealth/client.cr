require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ConnectHealth
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("health-agent", config, sdk_id: "ConnectHealth")
    end

    private RETRYABLE_ERRORS_ACTIVATESUBSCRIPTION              = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_CREATEDATASET                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDATASET                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESUBSCRIPTION                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DEACTIVATESUBSCRIPTION            = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETEDATASET                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDATASET                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDATASET                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDATASET                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMEDICALCODINGJOB               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMEDICALCODINGJOB              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMEDICALSCRIBELISTENINGSESSION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMEDICALSCRIBELISTENINGSESSION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPATIENTINSIGHTSJOB             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETPATIENTINSIGHTSJOB            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUBSCRIPTION                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTDATASETS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDATASETS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUBSCRIPTIONS                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_STARTMEDICALCODINGJOB             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTMEDICALCODINGJOB            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTPATIENTINSIGHTSJOB           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTPATIENTINSIGHTSJOB          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SUBMITFEEDBACK                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SUBMITFEEDBACK                   = ::Set(::String){"ThrottlingException"}
    # Activates a Subscription to enable billing for a user.
    rest_operation activate_subscription, "ActivateSubscription", ::AWS::ConnectHealth::ActivateSubscriptionRequest, ::AWS::ConnectHealth::ActivateSubscriptionResponse, "POST", "/domains/{domainId}/subscriptions/{subscriptionId}/activate", path_shape: "ActivateSubscriptionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACTIVATESUBSCRIPTION}

    # Creates a Dataset in a Domain and starts building it. A new dataset
    # has the status CREATING. When it's ready to use, its status changes to
    # ACTIVE, or to CREATE_FAILED if it fails to build. To check the status,
    # call GetDataset.
    #
    # This operation is idempotent: if you retry a request with the same
    # clientToken, it returns the dataset that the first request created.
    #
    # For a medical coding dataset, Amazon Connect Health uses the coded
    # examples that are in the s3InputPath when you create the dataset, and
    # writes evaluation scores to the s3OutputPath. Later changes to the
    # s3InputPath don't change the dataset. To use this operation, you must
    # have s3:GetObject and s3:ListBucket permissions for the input location
    # and s3:PutObject permission for the output location, and kms:Decrypt
    # and kms:GenerateDataKey permissions if you encrypt the locations with
    # an AWS KMS key.
    #
    # Datasets are in preview release and are subject to change.
    rest_operation create_dataset, "CreateDataset", ::AWS::ConnectHealth::CreateDatasetRequest, ::AWS::ConnectHealth::CreateDatasetResponse, "POST", "/domains/{domainId}/datasets", path_shape: "CreateDatasetInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDATASET, throttling_error_codes: THROTTLING_ERRORS_CREATEDATASET},
      idempotency_token: true

    # Creates a new Domain for managing HealthAgent resources.
    rest_operation create_domain, "CreateDomain", ::AWS::ConnectHealth::CreateDomainRequest, ::AWS::ConnectHealth::CreateDomainResponse, "POST", "/domain",
      body: input.to_json, content_type: "application/json",
      errors: [ServiceQuotaExceededException]

    # Creates a new Subscription within a Domain for billing and user
    # management.
    rest_operation create_subscription, "CreateSubscription", ::AWS::ConnectHealth::CreateSubscriptionRequest, ::AWS::ConnectHealth::CreateSubscriptionResponse, "POST", "/domains/{domainId}/subscriptions", path_shape: "CreateSubscriptionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESUBSCRIPTION}

    # Deactivates a Subscription to stop billing for a user.
    rest_operation deactivate_subscription, "DeactivateSubscription", ::AWS::ConnectHealth::DeactivateSubscriptionRequest, ::AWS::ConnectHealth::DeactivateSubscriptionResponse, "POST", "/domains/{domainId}/subscriptions/{subscriptionId}/deactivate", path_shape: "DeactivateSubscriptionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEACTIVATESUBSCRIPTION}

    # Starts deleting a Dataset and the resources that Amazon Connect Health
    # built for it. You can delete a dataset whose status is ACTIVE,
    # CREATE_FAILED, or DELETE_FAILED. The dataset moves to DELETING, and
    # then to DELETED. If the delete fails, the dataset moves to
    # DELETE_FAILED, and you can call DeleteDataset again.
    #
    # Medical coding jobs that already use the dataset finish. Amazon
    # Connect Health rejects new requests that specify the dataset.
    #
    # Datasets are in preview release and are subject to change.
    rest_operation delete_dataset, "DeleteDataset", ::AWS::ConnectHealth::DeleteDatasetRequest, ::AWS::ConnectHealth::DeleteDatasetResponse, "DELETE", "/domains/{domainId}/datasets/{datasetId}", path_shape: "DeleteDatasetInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDATASET, throttling_error_codes: THROTTLING_ERRORS_DELETEDATASET}

    # Deletes a Domain and all associated resources.
    rest_operation delete_domain, "DeleteDomain", ::AWS::ConnectHealth::DeleteDomainRequest, ::AWS::ConnectHealth::DeleteDomainResponse, "DELETE", "/domain/{domainId}", path_shape: "DeleteDomainInput",
      errors: [ResourceNotFoundException]

    # Retrieves information about a Dataset, including its status and, after
    # it is built, its results. A dataset whose status is DELETED returns
    # ResourceNotFoundException.
    #
    # Datasets are in preview release and are subject to change.
    rest_operation get_dataset, "GetDataset", ::AWS::ConnectHealth::GetDatasetRequest, ::AWS::ConnectHealth::GetDatasetResponse, "GET", "/domains/{domainId}/datasets/{datasetId}", path_shape: "GetDatasetInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDATASET, throttling_error_codes: THROTTLING_ERRORS_GETDATASET}

    # Retrieves information about a Domain.
    rest_operation get_domain, "GetDomain", ::AWS::ConnectHealth::GetDomainRequest, ::AWS::ConnectHealth::GetDomainResponse, "GET", "/domain/{domainId}", path_shape: "GetDomainInput",
      errors: [ResourceNotFoundException]

    # Retrieves information about a medical coding job, including its status
    # and, when it succeeds, the location of its results.
    #
    # Medical coding jobs are in preview release and are subject to change.
    rest_operation get_medical_coding_job, "GetMedicalCodingJob", ::AWS::ConnectHealth::GetMedicalCodingJobRequest, ::AWS::ConnectHealth::GetMedicalCodingJobResponse, "GET", "/domain/{domainId}/medical-coding-job/{jobId}", path_shape: "GetMedicalCodingJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETMEDICALCODINGJOB, throttling_error_codes: THROTTLING_ERRORS_GETMEDICALCODINGJOB},
      host_prefix: "runtime."

    # Retrieves details about an existing Medical Scribe listening session
    rest_operation get_medical_scribe_listening_session, "GetMedicalScribeListeningSession", ::AWS::ConnectHealth::GetMedicalScribeListeningSessionRequest, ::AWS::ConnectHealth::GetMedicalScribeListeningSessionResponse, "GET", "/medical-scribe-stream/domain/{domainId}/subscription/{subscriptionId}/session/{sessionId}", path_shape: "GetMedicalScribeListeningSessionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMEDICALSCRIBELISTENINGSESSION, throttling_error_codes: THROTTLING_ERRORS_GETMEDICALSCRIBELISTENINGSESSION},
      host_prefix: "streaming."

    # Get details of a started patient insights job.
    rest_operation get_patient_insights_job, "GetPatientInsightsJob", ::AWS::ConnectHealth::GetPatientInsightsJobRequest, ::AWS::ConnectHealth::GetPatientInsightsJobResponse, "GET", "/domain/{domainId}/patient-insights-job/{jobId}", path_shape: "GetPatientInsightsJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPATIENTINSIGHTSJOB, throttling_error_codes: THROTTLING_ERRORS_GETPATIENTINSIGHTSJOB},
      host_prefix: "runtime."

    # Retrieves information about a Subscription.
    rest_operation get_subscription, "GetSubscription", ::AWS::ConnectHealth::GetSubscriptionRequest, ::AWS::ConnectHealth::GetSubscriptionResponse, "GET", "/domains/{domainId}/subscriptions/{subscriptionId}", path_shape: "GetSubscriptionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSUBSCRIPTION}

    # Lists the Datasets in a Domain. You can list only the datasets of one
    # type. The operation doesn't return datasets whose status is DELETED,
    # and the order of the results isn't specified. We recommend using
    # pagination to ensure that the operation returns quickly and
    # successfully.
    #
    # Datasets are in preview release and are subject to change.
    rest_operation list_datasets, "ListDatasets", ::AWS::ConnectHealth::ListDatasetsRequest, ::AWS::ConnectHealth::ListDatasetsResponse, "GET", "/domains/{domainId}/datasets", path_shape: "ListDatasetsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDATASETS, throttling_error_codes: THROTTLING_ERRORS_LISTDATASETS}

    # Lists Domains for a given account.
    rest_operation list_domains, "ListDomains", ::AWS::ConnectHealth::ListDomainsRequest, ::AWS::ConnectHealth::ListDomainsResponse, "GET", "/domain"

    # Lists all Subscriptions within a Domain.
    rest_operation list_subscriptions, "ListSubscriptions", ::AWS::ConnectHealth::ListSubscriptionsRequest, ::AWS::ConnectHealth::ListSubscriptionsResponse, "GET", "/domains/{domainId}/subscriptions", path_shape: "ListSubscriptionsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSUBSCRIPTIONS}

    # Lists the tags associated with the specified resource
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ConnectHealth::ListTagsForResourceRequest, ::AWS::ConnectHealth::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput"

    # Starts an asynchronous job that generates medical codes (ICD-10 and
    # CPT) for clinical text. Call GetMedicalCodingJob to check the status
    # of the job. When the job succeeds, Amazon Connect Health writes the
    # results to the output Amazon S3 location.
    #
    # To tailor the codes to your organization, specify an ACTIVE medical
    # coding dataset in the Domain. If you don't specify a dataset, the job
    # uses the general medical coding knowledge base.
    #
    # Medical coding jobs are in preview release and are subject to change.
    rest_operation start_medical_coding_job, "StartMedicalCodingJob", ::AWS::ConnectHealth::StartMedicalCodingJobRequest, ::AWS::ConnectHealth::StartMedicalCodingJobResponse, "POST", "/domain/{domainId}/medical-coding-job", path_shape: "StartMedicalCodingJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTMEDICALCODINGJOB, throttling_error_codes: THROTTLING_ERRORS_STARTMEDICALCODINGJOB},
      host_prefix: "runtime.",
      idempotency_token: true

    # Starts a new patient insights job.
    rest_operation start_patient_insights_job, "StartPatientInsightsJob", ::AWS::ConnectHealth::StartPatientInsightsJobRequest, ::AWS::ConnectHealth::StartPatientInsightsJobResponse, "POST", "/domain/{domainId}/patient-insights-job", path_shape: "StartPatientInsightsJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTPATIENTINSIGHTSJOB, throttling_error_codes: THROTTLING_ERRORS_STARTPATIENTINSIGHTSJOB},
      host_prefix: "runtime.",
      idempotency_token: true

    # Submits feedback on a clinical document or a set of medical codes that
    # Amazon Connect Health generated.
    rest_operation submit_feedback, "SubmitFeedback", ::AWS::ConnectHealth::SubmitFeedbackRequest, ::AWS::ConnectHealth::SubmitFeedbackResponse, "POST", "/domain/{domainId}/feedback", path_shape: "SubmitFeedbackRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SUBMITFEEDBACK, throttling_error_codes: THROTTLING_ERRORS_SUBMITFEEDBACK},
      host_prefix: "runtime.",
      idempotency_token: true

    # Associates the specified tags with the specified resource
    rest_operation tag_resource, "TagResource", ::AWS::ConnectHealth::TagResourceRequest, nil, "POST", "/tags/{resourceArn}", return_type: Nil, path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json"

    # Removes the specified tags from the specified resource
    rest_operation untag_resource, "UntagResource", ::AWS::ConnectHealth::UntagResourceRequest, nil, "DELETE", "/tags/{resourceArn}", return_type: Nil, path_shape: "UntagResourceInput"

    def list_datasets_pages(input : ListDatasetsRequest) : ::Iterator(ListDatasetsResponse)
      Paginators::ListDatasets.new(self, input)
    end

    define_kwargs_overload(:list_datasets_pages, ListDatasetsRequest, ::Iterator(ListDatasetsResponse))

    def list_datasets_each_item(input : ListDatasetsRequest) : ::Iterator(DatasetSummary)
      list_datasets_pages(input).flat_map do |page|
        page.items || ::Array(DatasetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_datasets_each_item, ListDatasetsRequest, ::Iterator(DatasetSummary))

    def list_domains_pages(input : ListDomainsRequest) : ::Iterator(ListDomainsResponse)
      Paginators::ListDomains.new(self, input)
    end

    define_kwargs_overload(:list_domains_pages, ListDomainsRequest, ::Iterator(ListDomainsResponse))

    def list_domains_each_item(input : ListDomainsRequest) : ::Iterator(DomainSummary)
      list_domains_pages(input).flat_map do |page|
        page.domains || ::Array(DomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domains_each_item, ListDomainsRequest, ::Iterator(DomainSummary))

    def list_subscriptions_pages(input : ListSubscriptionsRequest) : ::Iterator(ListSubscriptionsResponse)
      Paginators::ListSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_subscriptions_pages, ListSubscriptionsRequest, ::Iterator(ListSubscriptionsResponse))

    def list_subscriptions_each_item(input : ListSubscriptionsRequest) : ::Iterator(SubscriptionDescription)
      list_subscriptions_pages(input).flat_map do |page|
        page.subscriptions || ::Array(SubscriptionDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscriptions_each_item, ListSubscriptionsRequest, ::Iterator(SubscriptionDescription))
    OPERATIONS = {
      {name: :activate_subscription, input: ActivateSubscriptionRequest, output: ActivateSubscriptionResponse, kind: :request},
      {name: :create_dataset, input: CreateDatasetRequest, output: CreateDatasetResponse, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :create_subscription, input: CreateSubscriptionRequest, output: CreateSubscriptionResponse, kind: :request},
      {name: :deactivate_subscription, input: DeactivateSubscriptionRequest, output: DeactivateSubscriptionResponse, kind: :request},
      {name: :delete_dataset, input: DeleteDatasetRequest, output: DeleteDatasetResponse, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: DeleteDomainResponse, kind: :request},
      {name: :get_dataset, input: GetDatasetRequest, output: GetDatasetResponse, kind: :request},
      {name: :get_domain, input: GetDomainRequest, output: GetDomainResponse, kind: :request},
      {name: :get_medical_coding_job, input: GetMedicalCodingJobRequest, output: GetMedicalCodingJobResponse, kind: :request},
      {name: :get_medical_scribe_listening_session, input: GetMedicalScribeListeningSessionRequest, output: GetMedicalScribeListeningSessionResponse, kind: :request},
      {name: :get_patient_insights_job, input: GetPatientInsightsJobRequest, output: GetPatientInsightsJobResponse, kind: :request},
      {name: :get_subscription, input: GetSubscriptionRequest, output: GetSubscriptionResponse, kind: :request},
      {name: :list_datasets, input: ListDatasetsRequest, output: ListDatasetsResponse, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: ListDomainsResponse, kind: :request},
      {name: :list_subscriptions, input: ListSubscriptionsRequest, output: ListSubscriptionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_medical_coding_job, input: StartMedicalCodingJobRequest, output: StartMedicalCodingJobResponse, kind: :request},
      {name: :start_patient_insights_job, input: StartPatientInsightsJobRequest, output: StartPatientInsightsJobResponse, kind: :request},
      {name: :submit_feedback, input: SubmitFeedbackRequest, output: SubmitFeedbackResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
    }
  end
end
