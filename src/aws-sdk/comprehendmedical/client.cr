require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::ComprehendMedical
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("ComprehendMedical_20181030", "comprehendmedical", config, sdk_id: "ComprehendMedical")
    end

    # Gets the properties associated with a medical entities detection job.
    # Use this operation to get the status of a detection job.
    cbor_operation describe_entities_detection_v2_job, "DescribeEntitiesDetectionV2Job", ::AWS::ComprehendMedical::DescribeEntitiesDetectionV2JobRequest, ::AWS::ComprehendMedical::DescribeEntitiesDetectionV2JobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Gets the properties associated with an InferICD10CM job. Use this
    # operation to get the status of an inference job.
    cbor_operation describe_icd10_cm_inference_job, "DescribeICD10CMInferenceJob", ::AWS::ComprehendMedical::DescribeICD10CMInferenceJobRequest, ::AWS::ComprehendMedical::DescribeICD10CMInferenceJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Gets the properties associated with a protected health information
    # (PHI) detection job. Use this operation to get the status of a
    # detection job.
    cbor_operation describe_phi_detection_job, "DescribePHIDetectionJob", ::AWS::ComprehendMedical::DescribePHIDetectionJobRequest, ::AWS::ComprehendMedical::DescribePHIDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Gets the properties associated with an InferRxNorm job. Use this
    # operation to get the status of an inference job.
    cbor_operation describe_rx_norm_inference_job, "DescribeRxNormInferenceJob", ::AWS::ComprehendMedical::DescribeRxNormInferenceJobRequest, ::AWS::ComprehendMedical::DescribeRxNormInferenceJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Gets the properties associated with an InferSNOMEDCT job. Use this
    # operation to get the status of an inference job.
    cbor_operation describe_snomedct_inference_job, "DescribeSNOMEDCTInferenceJob", ::AWS::ComprehendMedical::DescribeSNOMEDCTInferenceJobRequest, ::AWS::ComprehendMedical::DescribeSNOMEDCTInferenceJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # **Deprecated.** This operation is deprecated, use DetectEntitiesV2
    # instead.
    #
    # The `DetectEntities` operation is deprecated. You should use the
    # DetectEntitiesV2 operation instead.
    #
    # Inspects the clinical text for a variety of medical entities and
    # returns specific information about them such as entity category,
    # location, and confidence score on that information.
    @[Deprecated("This operation is deprecated, use DetectEntitiesV2 instead.")]
    cbor_operation detect_entities, "DetectEntities", ::AWS::ComprehendMedical::DetectEntitiesRequest, ::AWS::ComprehendMedical::DetectEntitiesResponse,
      errors: [InternalServerException, InvalidEncodingException, InvalidRequestException, ServiceUnavailableException, TextSizeLimitExceededException, TooManyRequestsException]

    # Inspects the clinical text for a variety of medical entities and
    # returns specific information about them such as entity category,
    # location, and confidence score on that information. Amazon Comprehend
    # Medical only detects medical entities in English language texts.
    #
    # The `DetectEntitiesV2` operation replaces the DetectEntities
    # operation. This new action uses a different model for determining the
    # entities in your medical text and changes the way that some entities
    # are returned in the output. You should use the `DetectEntitiesV2`
    # operation in all new applications.
    #
    # The `DetectEntitiesV2` operation returns the `Acuity` and `Direction`
    # entities as attributes instead of types.
    cbor_operation detect_entities_v2, "DetectEntitiesV2", ::AWS::ComprehendMedical::DetectEntitiesV2Request, ::AWS::ComprehendMedical::DetectEntitiesV2Response,
      errors: [InternalServerException, InvalidEncodingException, InvalidRequestException, ServiceUnavailableException, TextSizeLimitExceededException, TooManyRequestsException]

    # Inspects the clinical text for protected health information (PHI)
    # entities and returns the entity category, location, and confidence
    # score for each entity. Amazon Comprehend Medical only detects entities
    # in English language texts.
    cbor_operation detect_phi, "DetectPHI", ::AWS::ComprehendMedical::DetectPHIRequest, ::AWS::ComprehendMedical::DetectPHIResponse,
      errors: [InternalServerException, InvalidEncodingException, InvalidRequestException, ServiceUnavailableException, TextSizeLimitExceededException, TooManyRequestsException]

    # InferICD10CM detects medical conditions as entities listed in a
    # patient record and links those entities to normalized concept
    # identifiers in the ICD-10-CM knowledge base from the Centers for
    # Disease Control. Amazon Comprehend Medical only detects medical
    # entities in English language texts.
    cbor_operation infer_icd10_cm, "InferICD10CM", ::AWS::ComprehendMedical::InferICD10CMRequest, ::AWS::ComprehendMedical::InferICD10CMResponse,
      errors: [InternalServerException, InvalidEncodingException, InvalidRequestException, ServiceUnavailableException, TextSizeLimitExceededException, TooManyRequestsException]

    # InferRxNorm detects medications as entities listed in a patient record
    # and links to the normalized concept identifiers in the RxNorm database
    # from the National Library of Medicine. Amazon Comprehend Medical only
    # detects medical entities in English language texts.
    cbor_operation infer_rx_norm, "InferRxNorm", ::AWS::ComprehendMedical::InferRxNormRequest, ::AWS::ComprehendMedical::InferRxNormResponse,
      errors: [InternalServerException, InvalidEncodingException, InvalidRequestException, ServiceUnavailableException, TextSizeLimitExceededException, TooManyRequestsException]

    # InferSNOMEDCT detects possible medical concepts as entities and links
    # them to codes from the Systematized Nomenclature of Medicine, Clinical
    # Terms (SNOMED-CT) ontology
    cbor_operation infer_snomedct, "InferSNOMEDCT", ::AWS::ComprehendMedical::InferSNOMEDCTRequest, ::AWS::ComprehendMedical::InferSNOMEDCTResponse,
      errors: [InternalServerException, InvalidEncodingException, InvalidRequestException, ServiceUnavailableException, TextSizeLimitExceededException, TooManyRequestsException]

    # Gets a list of medical entity detection jobs that you have submitted.
    cbor_operation list_entities_detection_v2_jobs, "ListEntitiesDetectionV2Jobs", ::AWS::ComprehendMedical::ListEntitiesDetectionV2JobsRequest, ::AWS::ComprehendMedical::ListEntitiesDetectionV2JobsResponse,
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException, ValidationException]

    # Gets a list of InferICD10CM jobs that you have submitted.
    cbor_operation list_icd10_cm_inference_jobs, "ListICD10CMInferenceJobs", ::AWS::ComprehendMedical::ListICD10CMInferenceJobsRequest, ::AWS::ComprehendMedical::ListICD10CMInferenceJobsResponse,
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException, ValidationException]

    # Gets a list of protected health information (PHI) detection jobs you
    # have submitted.
    cbor_operation list_phi_detection_jobs, "ListPHIDetectionJobs", ::AWS::ComprehendMedical::ListPHIDetectionJobsRequest, ::AWS::ComprehendMedical::ListPHIDetectionJobsResponse,
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException, ValidationException]

    # Gets a list of InferRxNorm jobs that you have submitted.
    cbor_operation list_rx_norm_inference_jobs, "ListRxNormInferenceJobs", ::AWS::ComprehendMedical::ListRxNormInferenceJobsRequest, ::AWS::ComprehendMedical::ListRxNormInferenceJobsResponse,
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException, ValidationException]

    # Gets a list of InferSNOMEDCT jobs a user has submitted.
    cbor_operation list_snomedct_inference_jobs, "ListSNOMEDCTInferenceJobs", ::AWS::ComprehendMedical::ListSNOMEDCTInferenceJobsRequest, ::AWS::ComprehendMedical::ListSNOMEDCTInferenceJobsResponse,
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException, ValidationException]

    # Starts an asynchronous medical entity detection job for a collection
    # of documents. Use the `DescribeEntitiesDetectionV2Job` operation to
    # track the status of a job.
    cbor_operation start_entities_detection_v2_job, "StartEntitiesDetectionV2Job", ::AWS::ComprehendMedical::StartEntitiesDetectionV2JobRequest, ::AWS::ComprehendMedical::StartEntitiesDetectionV2JobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Starts an asynchronous job to detect medical conditions and link them
    # to the ICD-10-CM ontology. Use the `DescribeICD10CMInferenceJob`
    # operation to track the status of a job.
    cbor_operation start_icd10_cm_inference_job, "StartICD10CMInferenceJob", ::AWS::ComprehendMedical::StartICD10CMInferenceJobRequest, ::AWS::ComprehendMedical::StartICD10CMInferenceJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Starts an asynchronous job to detect protected health information
    # (PHI). Use the `DescribePHIDetectionJob` operation to track the status
    # of a job.
    cbor_operation start_phi_detection_job, "StartPHIDetectionJob", ::AWS::ComprehendMedical::StartPHIDetectionJobRequest, ::AWS::ComprehendMedical::StartPHIDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Starts an asynchronous job to detect medication entities and link them
    # to the RxNorm ontology. Use the `DescribeRxNormInferenceJob` operation
    # to track the status of a job.
    cbor_operation start_rx_norm_inference_job, "StartRxNormInferenceJob", ::AWS::ComprehendMedical::StartRxNormInferenceJobRequest, ::AWS::ComprehendMedical::StartRxNormInferenceJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Starts an asynchronous job to detect medical concepts and link them to
    # the SNOMED-CT ontology. Use the DescribeSNOMEDCTInferenceJob operation
    # to track the status of a job.
    cbor_operation start_snomedct_inference_job, "StartSNOMEDCTInferenceJob", ::AWS::ComprehendMedical::StartSNOMEDCTInferenceJobRequest, ::AWS::ComprehendMedical::StartSNOMEDCTInferenceJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException],
      idempotency_token: true

    # Stops a medical entities detection job in progress.
    cbor_operation stop_entities_detection_v2_job, "StopEntitiesDetectionV2Job", ::AWS::ComprehendMedical::StopEntitiesDetectionV2JobRequest, ::AWS::ComprehendMedical::StopEntitiesDetectionV2JobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Stops an InferICD10CM inference job in progress.
    cbor_operation stop_icd10_cm_inference_job, "StopICD10CMInferenceJob", ::AWS::ComprehendMedical::StopICD10CMInferenceJobRequest, ::AWS::ComprehendMedical::StopICD10CMInferenceJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Stops a protected health information (PHI) detection job in progress.
    cbor_operation stop_phi_detection_job, "StopPHIDetectionJob", ::AWS::ComprehendMedical::StopPHIDetectionJobRequest, ::AWS::ComprehendMedical::StopPHIDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Stops an InferRxNorm inference job in progress.
    cbor_operation stop_rx_norm_inference_job, "StopRxNormInferenceJob", ::AWS::ComprehendMedical::StopRxNormInferenceJobRequest, ::AWS::ComprehendMedical::StopRxNormInferenceJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Stops an InferSNOMEDCT inference job in progress.
    cbor_operation stop_snomedct_inference_job, "StopSNOMEDCTInferenceJob", ::AWS::ComprehendMedical::StopSNOMEDCTInferenceJobRequest, ::AWS::ComprehendMedical::StopSNOMEDCTInferenceJobResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    OPERATIONS = {
      {name: :describe_entities_detection_v2_job, input: DescribeEntitiesDetectionV2JobRequest, output: DescribeEntitiesDetectionV2JobResponse, kind: :request},
      {name: :describe_icd10_cm_inference_job, input: DescribeICD10CMInferenceJobRequest, output: DescribeICD10CMInferenceJobResponse, kind: :request},
      {name: :describe_phi_detection_job, input: DescribePHIDetectionJobRequest, output: DescribePHIDetectionJobResponse, kind: :request},
      {name: :describe_rx_norm_inference_job, input: DescribeRxNormInferenceJobRequest, output: DescribeRxNormInferenceJobResponse, kind: :request},
      {name: :describe_snomedct_inference_job, input: DescribeSNOMEDCTInferenceJobRequest, output: DescribeSNOMEDCTInferenceJobResponse, kind: :request},
      {name: :detect_entities, input: DetectEntitiesRequest, output: DetectEntitiesResponse, kind: :request},
      {name: :detect_entities_v2, input: DetectEntitiesV2Request, output: DetectEntitiesV2Response, kind: :request},
      {name: :detect_phi, input: DetectPHIRequest, output: DetectPHIResponse, kind: :request},
      {name: :infer_icd10_cm, input: InferICD10CMRequest, output: InferICD10CMResponse, kind: :request},
      {name: :infer_rx_norm, input: InferRxNormRequest, output: InferRxNormResponse, kind: :request},
      {name: :infer_snomedct, input: InferSNOMEDCTRequest, output: InferSNOMEDCTResponse, kind: :request},
      {name: :list_entities_detection_v2_jobs, input: ListEntitiesDetectionV2JobsRequest, output: ListEntitiesDetectionV2JobsResponse, kind: :request},
      {name: :list_icd10_cm_inference_jobs, input: ListICD10CMInferenceJobsRequest, output: ListICD10CMInferenceJobsResponse, kind: :request},
      {name: :list_phi_detection_jobs, input: ListPHIDetectionJobsRequest, output: ListPHIDetectionJobsResponse, kind: :request},
      {name: :list_rx_norm_inference_jobs, input: ListRxNormInferenceJobsRequest, output: ListRxNormInferenceJobsResponse, kind: :request},
      {name: :list_snomedct_inference_jobs, input: ListSNOMEDCTInferenceJobsRequest, output: ListSNOMEDCTInferenceJobsResponse, kind: :request},
      {name: :start_entities_detection_v2_job, input: StartEntitiesDetectionV2JobRequest, output: StartEntitiesDetectionV2JobResponse, kind: :request},
      {name: :start_icd10_cm_inference_job, input: StartICD10CMInferenceJobRequest, output: StartICD10CMInferenceJobResponse, kind: :request},
      {name: :start_phi_detection_job, input: StartPHIDetectionJobRequest, output: StartPHIDetectionJobResponse, kind: :request},
      {name: :start_rx_norm_inference_job, input: StartRxNormInferenceJobRequest, output: StartRxNormInferenceJobResponse, kind: :request},
      {name: :start_snomedct_inference_job, input: StartSNOMEDCTInferenceJobRequest, output: StartSNOMEDCTInferenceJobResponse, kind: :request},
      {name: :stop_entities_detection_v2_job, input: StopEntitiesDetectionV2JobRequest, output: StopEntitiesDetectionV2JobResponse, kind: :request},
      {name: :stop_icd10_cm_inference_job, input: StopICD10CMInferenceJobRequest, output: StopICD10CMInferenceJobResponse, kind: :request},
      {name: :stop_phi_detection_job, input: StopPHIDetectionJobRequest, output: StopPHIDetectionJobResponse, kind: :request},
      {name: :stop_rx_norm_inference_job, input: StopRxNormInferenceJobRequest, output: StopRxNormInferenceJobResponse, kind: :request},
      {name: :stop_snomedct_inference_job, input: StopSNOMEDCTInferenceJobRequest, output: StopSNOMEDCTInferenceJobResponse, kind: :request},
    }
  end
end
