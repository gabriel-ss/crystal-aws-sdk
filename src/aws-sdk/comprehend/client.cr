require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Comprehend
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("Comprehend_20171127", "comprehend", config, sdk_id: "Comprehend")
    end

    # Determines the dominant language of the input text for a batch of
    # documents. For a list of languages that Amazon Comprehend can detect,
    # see [Amazon Comprehend Supported
    # Languages](https://docs.aws.amazon.com/comprehend/latest/dg/how-languages.html).
    cbor_operation batch_detect_dominant_language, "BatchDetectDominantLanguage", ::AWS::Comprehend::BatchDetectDominantLanguageRequest, ::AWS::Comprehend::BatchDetectDominantLanguageResponse,
      errors: [BatchSizeLimitExceededException, InternalServerException, InvalidRequestException, TextSizeLimitExceededException],
      traits: {response_contains_sensitive: true}

    # Inspects the text of a batch of documents for named entities and
    # returns information about them. For more information about named
    # entities, see
    # [Entities](https://docs.aws.amazon.com/comprehend/latest/dg/how-entities.html)
    # in the Comprehend Developer Guide.
    cbor_operation batch_detect_entities, "BatchDetectEntities", ::AWS::Comprehend::BatchDetectEntitiesRequest, ::AWS::Comprehend::BatchDetectEntitiesResponse,
      errors: [BatchSizeLimitExceededException, InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException],
      traits: {response_contains_sensitive: true}

    # Detects the key noun phrases found in a batch of documents.
    cbor_operation batch_detect_key_phrases, "BatchDetectKeyPhrases", ::AWS::Comprehend::BatchDetectKeyPhrasesRequest, ::AWS::Comprehend::BatchDetectKeyPhrasesResponse,
      errors: [BatchSizeLimitExceededException, InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException],
      traits: {response_contains_sensitive: true}

    # Inspects a batch of documents and returns an inference of the
    # prevailing sentiment, `POSITIVE`, `NEUTRAL`, `MIXED`, or `NEGATIVE`,
    # in each one.
    cbor_operation batch_detect_sentiment, "BatchDetectSentiment", ::AWS::Comprehend::BatchDetectSentimentRequest, ::AWS::Comprehend::BatchDetectSentimentResponse,
      errors: [BatchSizeLimitExceededException, InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException],
      traits: {response_contains_sensitive: true}

    # Inspects the text of a batch of documents for the syntax and part of
    # speech of the words in the document and returns information about
    # them. For more information, see
    # [Syntax](https://docs.aws.amazon.com/comprehend/latest/dg/how-syntax.html)
    # in the Comprehend Developer Guide.
    cbor_operation batch_detect_syntax, "BatchDetectSyntax", ::AWS::Comprehend::BatchDetectSyntaxRequest, ::AWS::Comprehend::BatchDetectSyntaxResponse,
      errors: [BatchSizeLimitExceededException, InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException],
      traits: {response_contains_sensitive: true}

    # Inspects a batch of documents and returns a sentiment analysis for
    # each entity identified in the documents.
    #
    # For more information about targeted sentiment, see [Targeted
    # sentiment](https://docs.aws.amazon.com/comprehend/latest/dg/how-targeted-sentiment.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation batch_detect_targeted_sentiment, "BatchDetectTargetedSentiment", ::AWS::Comprehend::BatchDetectTargetedSentimentRequest, ::AWS::Comprehend::BatchDetectTargetedSentimentResponse,
      errors: [BatchSizeLimitExceededException, InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException],
      traits: {response_contains_sensitive: true}

    # Creates a classification request to analyze a single document in
    # real-time. `ClassifyDocument` supports the following model types:
    #
    # - Custom classifier - a custom model that you have created and
    #   trained. For input, you can provide plain text, a single-page
    #   document (PDF, Word, or image), or Amazon Textract API output. For
    #   more information, see [Custom
    #   classification](https://docs.aws.amazon.com/comprehend/latest/dg/how-document-classification.html)
    #   in the *Amazon Comprehend Developer Guide*.
    # - Prompt safety classifier - Amazon Comprehend provides a pre-trained
    #   model for classifying input prompts for generative AI applications.
    #   For input, you provide English plain text input. For prompt safety
    #   classification, the response includes only the `Classes` field. For
    #   more information about prompt safety classifiers, see [Prompt safety
    #   classification](https://docs.aws.amazon.com/comprehend/latest/dg/trust-safety.html#prompt-classification)
    #   in the *Amazon Comprehend Developer Guide*.
    #
    # If the system detects errors while processing a page in the input
    # document, the API response includes an `Errors` field that describes
    # the errors.
    #
    # If the system detects a document-level error in your input document,
    # the API returns an `InvalidRequestException` error response. For
    # details about this exception, see [Errors in semi-structured
    # documents](https://docs.aws.amazon.com/comprehend/latest/dg/idp-inputs-sync-err.html)
    # in the Comprehend Developer Guide.
    cbor_operation classify_document, "ClassifyDocument", ::AWS::Comprehend::ClassifyDocumentRequest, ::AWS::Comprehend::ClassifyDocumentResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceUnavailableException, TextSizeLimitExceededException],
      traits: {response_contains_sensitive: true}

    # Analyzes input text for the presence of personally identifiable
    # information (PII) and returns the labels of identified PII entity
    # types such as name, address, bank account number, or phone number.
    cbor_operation contains_pii_entities, "ContainsPiiEntities", ::AWS::Comprehend::ContainsPiiEntitiesRequest, ::AWS::Comprehend::ContainsPiiEntitiesResponse,
      errors: [InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException]

    # Creates a dataset to upload training or test data for a model
    # associated with a flywheel. For more information about datasets, see
    # [Flywheel
    # overview](https://docs.aws.amazon.com/comprehend/latest/dg/flywheels-about.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation create_dataset, "CreateDataset", ::AWS::Comprehend::CreateDatasetRequest, ::AWS::Comprehend::CreateDatasetResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceInUseException, ResourceLimitExceededException, ResourceNotFoundException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Creates a new document classifier that you can use to categorize
    # documents. To create a classifier, you provide a set of training
    # documents that are labeled with the categories that you want to use.
    # For more information, see [Training classifier
    # models](https://docs.aws.amazon.com/comprehend/latest/dg/training-classifier-model.html)
    # in the Comprehend Developer Guide.
    cbor_operation create_document_classifier, "CreateDocumentClassifier", ::AWS::Comprehend::CreateDocumentClassifierRequest, ::AWS::Comprehend::CreateDocumentClassifierResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, ResourceLimitExceededException, TooManyRequestsException, TooManyTagsException, UnsupportedLanguageException],
      idempotency_token: true

    # Creates a model-specific endpoint for synchronous inference for a
    # previously trained custom model For information about endpoints, see
    # [Managing
    # endpoints](https://docs.aws.amazon.com/comprehend/latest/dg/manage-endpoints.html).
    cbor_operation create_endpoint, "CreateEndpoint", ::AWS::Comprehend::CreateEndpointRequest, ::AWS::Comprehend::CreateEndpointResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceInUseException, ResourceLimitExceededException, ResourceNotFoundException, ResourceUnavailableException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Creates an entity recognizer using submitted files. After your
    # `CreateEntityRecognizer` request is submitted, you can check job
    # status using the `DescribeEntityRecognizer` API.
    cbor_operation create_entity_recognizer, "CreateEntityRecognizer", ::AWS::Comprehend::CreateEntityRecognizerRequest, ::AWS::Comprehend::CreateEntityRecognizerResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, ResourceLimitExceededException, TooManyRequestsException, TooManyTagsException, UnsupportedLanguageException],
      idempotency_token: true

    # A flywheel is an Amazon Web Services resource that orchestrates the
    # ongoing training of a model for custom classification or custom entity
    # recognition. You can create a flywheel to start with an existing
    # trained model, or Comprehend can create and train a new model.
    #
    # When you create the flywheel, Comprehend creates a data lake in your
    # account. The data lake holds the training data and test data for all
    # versions of the model.
    #
    # To use a flywheel with an existing trained model, you specify the
    # active model version. Comprehend copies the model's training data and
    # test data into the flywheel's data lake.
    #
    # To use the flywheel with a new model, you need to provide a dataset
    # for training data (and optional test data) when you create the
    # flywheel.
    #
    # For more information about flywheels, see [Flywheel
    # overview](https://docs.aws.amazon.com/comprehend/latest/dg/flywheels-about.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation create_flywheel, "CreateFlywheel", ::AWS::Comprehend::CreateFlywheelRequest, ::AWS::Comprehend::CreateFlywheelResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, ResourceLimitExceededException, ResourceNotFoundException, ResourceUnavailableException, TooManyRequestsException, TooManyTagsException, UnsupportedLanguageException],
      idempotency_token: true

    # Deletes a previously created document classifier
    #
    # Only those classifiers that are in terminated states (IN_ERROR,
    # TRAINED) will be deleted. If an active inference job is using the
    # model, a `ResourceInUseException` will be returned.
    #
    # This is an asynchronous action that puts the classifier into a
    # DELETING state, and it is then removed by a background job. Once
    # removed, the classifier disappears from your account and is no longer
    # available for use.
    cbor_operation delete_document_classifier, "DeleteDocumentClassifier", ::AWS::Comprehend::DeleteDocumentClassifierRequest, ::AWS::Comprehend::DeleteDocumentClassifierResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ResourceUnavailableException, TooManyRequestsException]

    # Deletes a model-specific endpoint for a previously-trained custom
    # model. All endpoints must be deleted in order for the model to be
    # deleted. For information about endpoints, see [Managing
    # endpoints](https://docs.aws.amazon.com/comprehend/latest/dg/manage-endpoints.html).
    cbor_operation delete_endpoint, "DeleteEndpoint", ::AWS::Comprehend::DeleteEndpointRequest, ::AWS::Comprehend::DeleteEndpointResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes an entity recognizer.
    #
    # Only those recognizers that are in terminated states (IN_ERROR,
    # TRAINED) will be deleted. If an active inference job is using the
    # model, a `ResourceInUseException` will be returned.
    #
    # This is an asynchronous action that puts the recognizer into a
    # DELETING state, and it is then removed by a background job. Once
    # removed, the recognizer disappears from your account and is no longer
    # available for use.
    cbor_operation delete_entity_recognizer, "DeleteEntityRecognizer", ::AWS::Comprehend::DeleteEntityRecognizerRequest, ::AWS::Comprehend::DeleteEntityRecognizerResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ResourceUnavailableException, TooManyRequestsException]

    # Deletes a flywheel. When you delete the flywheel, Amazon Comprehend
    # does not delete the data lake or the model associated with the
    # flywheel.
    #
    # For more information about flywheels, see [Flywheel
    # overview](https://docs.aws.amazon.com/comprehend/latest/dg/flywheels-about.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation delete_flywheel, "DeleteFlywheel", ::AWS::Comprehend::DeleteFlywheelRequest, ::AWS::Comprehend::DeleteFlywheelResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, ResourceUnavailableException, TooManyRequestsException]

    # Deletes a resource-based policy that is attached to a custom model.
    cbor_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::Comprehend::DeleteResourcePolicyRequest, ::AWS::Comprehend::DeleteResourcePolicyResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Returns information about the dataset that you specify. For more
    # information about datasets, see [Flywheel
    # overview](https://docs.aws.amazon.com/comprehend/latest/dg/flywheels-about.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation describe_dataset, "DescribeDataset", ::AWS::Comprehend::DescribeDatasetRequest, ::AWS::Comprehend::DescribeDatasetResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Gets the properties associated with a document classification job. Use
    # this operation to get the status of a classification job.
    cbor_operation describe_document_classification_job, "DescribeDocumentClassificationJob", ::AWS::Comprehend::DescribeDocumentClassificationJobRequest, ::AWS::Comprehend::DescribeDocumentClassificationJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException, TooManyRequestsException]

    # Gets the properties associated with a document classifier.
    cbor_operation describe_document_classifier, "DescribeDocumentClassifier", ::AWS::Comprehend::DescribeDocumentClassifierRequest, ::AWS::Comprehend::DescribeDocumentClassifierResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Gets the properties associated with a dominant language detection job.
    # Use this operation to get the status of a detection job.
    cbor_operation describe_dominant_language_detection_job, "DescribeDominantLanguageDetectionJob", ::AWS::Comprehend::DescribeDominantLanguageDetectionJobRequest, ::AWS::Comprehend::DescribeDominantLanguageDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException, TooManyRequestsException]

    # Gets the properties associated with a specific endpoint. Use this
    # operation to get the status of an endpoint. For information about
    # endpoints, see [Managing
    # endpoints](https://docs.aws.amazon.com/comprehend/latest/dg/manage-endpoints.html).
    cbor_operation describe_endpoint, "DescribeEndpoint", ::AWS::Comprehend::DescribeEndpointRequest, ::AWS::Comprehend::DescribeEndpointResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Gets the properties associated with an entities detection job. Use
    # this operation to get the status of a detection job.
    cbor_operation describe_entities_detection_job, "DescribeEntitiesDetectionJob", ::AWS::Comprehend::DescribeEntitiesDetectionJobRequest, ::AWS::Comprehend::DescribeEntitiesDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException, TooManyRequestsException]

    # Provides details about an entity recognizer including status, S3
    # buckets containing training data, recognizer metadata, metrics, and so
    # on.
    cbor_operation describe_entity_recognizer, "DescribeEntityRecognizer", ::AWS::Comprehend::DescribeEntityRecognizerRequest, ::AWS::Comprehend::DescribeEntityRecognizerResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Gets the status and details of an events detection job.
    cbor_operation describe_events_detection_job, "DescribeEventsDetectionJob", ::AWS::Comprehend::DescribeEventsDetectionJobRequest, ::AWS::Comprehend::DescribeEventsDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException, TooManyRequestsException]

    # Provides configuration information about the flywheel. For more
    # information about flywheels, see [Flywheel
    # overview](https://docs.aws.amazon.com/comprehend/latest/dg/flywheels-about.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation describe_flywheel, "DescribeFlywheel", ::AWS::Comprehend::DescribeFlywheelRequest, ::AWS::Comprehend::DescribeFlywheelResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Retrieve the configuration properties of a flywheel iteration. For
    # more information about flywheels, see [Flywheel
    # overview](https://docs.aws.amazon.com/comprehend/latest/dg/flywheels-about.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation describe_flywheel_iteration, "DescribeFlywheelIteration", ::AWS::Comprehend::DescribeFlywheelIterationRequest, ::AWS::Comprehend::DescribeFlywheelIterationResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Gets the properties associated with a key phrases detection job. Use
    # this operation to get the status of a detection job.
    cbor_operation describe_key_phrases_detection_job, "DescribeKeyPhrasesDetectionJob", ::AWS::Comprehend::DescribeKeyPhrasesDetectionJobRequest, ::AWS::Comprehend::DescribeKeyPhrasesDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException, TooManyRequestsException]

    # Gets the properties associated with a PII entities detection job. For
    # example, you can use this operation to get the job status.
    cbor_operation describe_pii_entities_detection_job, "DescribePiiEntitiesDetectionJob", ::AWS::Comprehend::DescribePiiEntitiesDetectionJobRequest, ::AWS::Comprehend::DescribePiiEntitiesDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException, TooManyRequestsException]

    # Gets the details of a resource-based policy that is attached to a
    # custom model, including the JSON body of the policy.
    cbor_operation describe_resource_policy, "DescribeResourcePolicy", ::AWS::Comprehend::DescribeResourcePolicyRequest, ::AWS::Comprehend::DescribeResourcePolicyResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Gets the properties associated with a sentiment detection job. Use
    # this operation to get the status of a detection job.
    cbor_operation describe_sentiment_detection_job, "DescribeSentimentDetectionJob", ::AWS::Comprehend::DescribeSentimentDetectionJobRequest, ::AWS::Comprehend::DescribeSentimentDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException, TooManyRequestsException]

    # Gets the properties associated with a targeted sentiment detection
    # job. Use this operation to get the status of the job.
    cbor_operation describe_targeted_sentiment_detection_job, "DescribeTargetedSentimentDetectionJob", ::AWS::Comprehend::DescribeTargetedSentimentDetectionJobRequest, ::AWS::Comprehend::DescribeTargetedSentimentDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException, TooManyRequestsException]

    # Gets the properties associated with a topic detection job. Use this
    # operation to get the status of a detection job.
    cbor_operation describe_topics_detection_job, "DescribeTopicsDetectionJob", ::AWS::Comprehend::DescribeTopicsDetectionJobRequest, ::AWS::Comprehend::DescribeTopicsDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException, TooManyRequestsException]

    # Determines the dominant language of the input text. For a list of
    # languages that Amazon Comprehend can detect, see [Amazon Comprehend
    # Supported
    # Languages](https://docs.aws.amazon.com/comprehend/latest/dg/how-languages.html).
    cbor_operation detect_dominant_language, "DetectDominantLanguage", ::AWS::Comprehend::DetectDominantLanguageRequest, ::AWS::Comprehend::DetectDominantLanguageResponse,
      errors: [InternalServerException, InvalidRequestException, TextSizeLimitExceededException],
      traits: {response_contains_sensitive: true}

    # Detects named entities in input text when you use the pre-trained
    # model. Detects custom entities if you have a custom entity recognition
    # model.
    #
    # When detecting named entities using the pre-trained model, use plain
    # text as the input. For more information about named entities, see
    # [Entities](https://docs.aws.amazon.com/comprehend/latest/dg/how-entities.html)
    # in the Comprehend Developer Guide.
    #
    # When you use a custom entity recognition model, you can input plain
    # text or you can upload a single-page input document (text, PDF, Word,
    # or image).
    #
    # If the system detects errors while processing a page in the input
    # document, the API response includes an entry in `Errors` for each
    # error.
    #
    # If the system detects a document-level error in your input document,
    # the API returns an `InvalidRequestException` error response. For
    # details about this exception, see [Errors in semi-structured
    # documents](https://docs.aws.amazon.com/comprehend/latest/dg/idp-inputs-sync-err.html)
    # in the Comprehend Developer Guide.
    cbor_operation detect_entities, "DetectEntities", ::AWS::Comprehend::DetectEntitiesRequest, ::AWS::Comprehend::DetectEntitiesResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceUnavailableException, TextSizeLimitExceededException, UnsupportedLanguageException],
      traits: {response_contains_sensitive: true}

    # Detects the key noun phrases found in the text.
    cbor_operation detect_key_phrases, "DetectKeyPhrases", ::AWS::Comprehend::DetectKeyPhrasesRequest, ::AWS::Comprehend::DetectKeyPhrasesResponse,
      errors: [InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException],
      traits: {response_contains_sensitive: true}

    # Inspects the input text for entities that contain personally
    # identifiable information (PII) and returns information about them.
    cbor_operation detect_pii_entities, "DetectPiiEntities", ::AWS::Comprehend::DetectPiiEntitiesRequest, ::AWS::Comprehend::DetectPiiEntitiesResponse,
      errors: [InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException]

    # Inspects text and returns an inference of the prevailing sentiment
    # (`POSITIVE`, `NEUTRAL`, `MIXED`, or `NEGATIVE`).
    cbor_operation detect_sentiment, "DetectSentiment", ::AWS::Comprehend::DetectSentimentRequest, ::AWS::Comprehend::DetectSentimentResponse,
      errors: [InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException],
      traits: {response_contains_sensitive: true}

    # Inspects text for syntax and the part of speech of words in the
    # document. For more information, see
    # [Syntax](https://docs.aws.amazon.com/comprehend/latest/dg/how-syntax.html)
    # in the Comprehend Developer Guide.
    cbor_operation detect_syntax, "DetectSyntax", ::AWS::Comprehend::DetectSyntaxRequest, ::AWS::Comprehend::DetectSyntaxResponse,
      errors: [InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException],
      traits: {response_contains_sensitive: true}

    # Inspects the input text and returns a sentiment analysis for each
    # entity identified in the text.
    #
    # For more information about targeted sentiment, see [Targeted
    # sentiment](https://docs.aws.amazon.com/comprehend/latest/dg/how-targeted-sentiment.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation detect_targeted_sentiment, "DetectTargetedSentiment", ::AWS::Comprehend::DetectTargetedSentimentRequest, ::AWS::Comprehend::DetectTargetedSentimentResponse,
      errors: [InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException],
      traits: {response_contains_sensitive: true}

    # Performs toxicity analysis on the list of text strings that you
    # provide as input. The API response contains a results list that
    # matches the size of the input list. For more information about
    # toxicity detection, see [Toxicity
    # detection](https://docs.aws.amazon.com/comprehend/latest/dg/toxicity-detection.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation detect_toxic_content, "DetectToxicContent", ::AWS::Comprehend::DetectToxicContentRequest, ::AWS::Comprehend::DetectToxicContentResponse,
      errors: [InternalServerException, InvalidRequestException, TextSizeLimitExceededException, UnsupportedLanguageException]

    # Creates a new custom model that replicates a source custom model that
    # you import. The source model can be in your Amazon Web Services
    # account or another one.
    #
    # If the source model is in another Amazon Web Services account, then it
    # must have a resource-based policy that authorizes you to import it.
    #
    # The source model must be in the same Amazon Web Services Region that
    # you're using when you import. You can't import a model that's in a
    # different Region.
    cbor_operation import_model, "ImportModel", ::AWS::Comprehend::ImportModelRequest, ::AWS::Comprehend::ImportModelResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, ResourceLimitExceededException, ResourceNotFoundException, ResourceUnavailableException, TooManyRequestsException, TooManyTagsException]

    # List the datasets that you have configured in this Region. For more
    # information about datasets, see [Flywheel
    # overview](https://docs.aws.amazon.com/comprehend/latest/dg/flywheels-about.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation list_datasets, "ListDatasets", ::AWS::Comprehend::ListDatasetsRequest, ::AWS::Comprehend::ListDatasetsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Gets a list of the documentation classification jobs that you have
    # submitted.
    cbor_operation list_document_classification_jobs, "ListDocumentClassificationJobs", ::AWS::Comprehend::ListDocumentClassificationJobsRequest, ::AWS::Comprehend::ListDocumentClassificationJobsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Gets a list of the document classifiers that you have created.
    cbor_operation list_document_classifiers, "ListDocumentClassifiers", ::AWS::Comprehend::ListDocumentClassifiersRequest, ::AWS::Comprehend::ListDocumentClassifiersResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Gets a list of summaries of the document classifiers that you have
    # created
    cbor_operation list_document_classifier_summaries, "ListDocumentClassifierSummaries", ::AWS::Comprehend::ListDocumentClassifierSummariesRequest, ::AWS::Comprehend::ListDocumentClassifierSummariesResponse,
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Gets a list of the dominant language detection jobs that you have
    # submitted.
    cbor_operation list_dominant_language_detection_jobs, "ListDominantLanguageDetectionJobs", ::AWS::Comprehend::ListDominantLanguageDetectionJobsRequest, ::AWS::Comprehend::ListDominantLanguageDetectionJobsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Gets a list of all existing endpoints that you've created. For
    # information about endpoints, see [Managing
    # endpoints](https://docs.aws.amazon.com/comprehend/latest/dg/manage-endpoints.html).
    cbor_operation list_endpoints, "ListEndpoints", ::AWS::Comprehend::ListEndpointsRequest, ::AWS::Comprehend::ListEndpointsResponse,
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Gets a list of the entity detection jobs that you have submitted.
    cbor_operation list_entities_detection_jobs, "ListEntitiesDetectionJobs", ::AWS::Comprehend::ListEntitiesDetectionJobsRequest, ::AWS::Comprehend::ListEntitiesDetectionJobsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Gets a list of the properties of all entity recognizers that you
    # created, including recognizers currently in training. Allows you to
    # filter the list of recognizers based on criteria such as status and
    # submission time. This call returns up to 500 entity recognizers in the
    # list, with a default number of 100 recognizers in the list.
    #
    # The results of this list are not in any particular order. Please get
    # the list and sort locally if needed.
    cbor_operation list_entity_recognizers, "ListEntityRecognizers", ::AWS::Comprehend::ListEntityRecognizersRequest, ::AWS::Comprehend::ListEntityRecognizersResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Gets a list of summaries for the entity recognizers that you have
    # created.
    cbor_operation list_entity_recognizer_summaries, "ListEntityRecognizerSummaries", ::AWS::Comprehend::ListEntityRecognizerSummariesRequest, ::AWS::Comprehend::ListEntityRecognizerSummariesResponse,
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Gets a list of the events detection jobs that you have submitted.
    cbor_operation list_events_detection_jobs, "ListEventsDetectionJobs", ::AWS::Comprehend::ListEventsDetectionJobsRequest, ::AWS::Comprehend::ListEventsDetectionJobsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Information about the history of a flywheel iteration. For more
    # information about flywheels, see [Flywheel
    # overview](https://docs.aws.amazon.com/comprehend/latest/dg/flywheels-about.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation list_flywheel_iteration_history, "ListFlywheelIterationHistory", ::AWS::Comprehend::ListFlywheelIterationHistoryRequest, ::AWS::Comprehend::ListFlywheelIterationHistoryResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Gets a list of the flywheels that you have created.
    cbor_operation list_flywheels, "ListFlywheels", ::AWS::Comprehend::ListFlywheelsRequest, ::AWS::Comprehend::ListFlywheelsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Get a list of key phrase detection jobs that you have submitted.
    cbor_operation list_key_phrases_detection_jobs, "ListKeyPhrasesDetectionJobs", ::AWS::Comprehend::ListKeyPhrasesDetectionJobsRequest, ::AWS::Comprehend::ListKeyPhrasesDetectionJobsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Gets a list of the PII entity detection jobs that you have submitted.
    cbor_operation list_pii_entities_detection_jobs, "ListPiiEntitiesDetectionJobs", ::AWS::Comprehend::ListPiiEntitiesDetectionJobsRequest, ::AWS::Comprehend::ListPiiEntitiesDetectionJobsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Gets a list of sentiment detection jobs that you have submitted.
    cbor_operation list_sentiment_detection_jobs, "ListSentimentDetectionJobs", ::AWS::Comprehend::ListSentimentDetectionJobsRequest, ::AWS::Comprehend::ListSentimentDetectionJobsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Lists all tags associated with a given Amazon Comprehend resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Comprehend::ListTagsForResourceRequest, ::AWS::Comprehend::ListTagsForResourceResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Gets a list of targeted sentiment detection jobs that you have
    # submitted.
    cbor_operation list_targeted_sentiment_detection_jobs, "ListTargetedSentimentDetectionJobs", ::AWS::Comprehend::ListTargetedSentimentDetectionJobsRequest, ::AWS::Comprehend::ListTargetedSentimentDetectionJobsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Gets a list of the topic detection jobs that you have submitted.
    cbor_operation list_topics_detection_jobs, "ListTopicsDetectionJobs", ::AWS::Comprehend::ListTopicsDetectionJobsRequest, ::AWS::Comprehend::ListTopicsDetectionJobsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Attaches a resource-based policy to a custom model. You can use this
    # policy to authorize an entity in another Amazon Web Services account
    # to import the custom model, which replicates it in Amazon Comprehend
    # in their account.
    cbor_operation put_resource_policy, "PutResourcePolicy", ::AWS::Comprehend::PutResourcePolicyRequest, ::AWS::Comprehend::PutResourcePolicyResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Starts an asynchronous document classification job using a custom
    # classification model. Use the `DescribeDocumentClassificationJob`
    # operation to track the progress of the job.
    cbor_operation start_document_classification_job, "StartDocumentClassificationJob", ::AWS::Comprehend::StartDocumentClassificationJobRequest, ::AWS::Comprehend::StartDocumentClassificationJobResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, ResourceNotFoundException, ResourceUnavailableException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Starts an asynchronous dominant language detection job for a
    # collection of documents. Use the operation to track the status of a
    # job.
    cbor_operation start_dominant_language_detection_job, "StartDominantLanguageDetectionJob", ::AWS::Comprehend::StartDominantLanguageDetectionJobRequest, ::AWS::Comprehend::StartDominantLanguageDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Starts an asynchronous entity detection job for a collection of
    # documents. Use the operation to track the status of a job.
    #
    # This API can be used for either standard entity detection or custom
    # entity recognition. In order to be used for custom entity recognition,
    # the optional `EntityRecognizerArn` must be used in order to provide
    # access to the recognizer being used to detect the custom entity.
    cbor_operation start_entities_detection_job, "StartEntitiesDetectionJob", ::AWS::Comprehend::StartEntitiesDetectionJobRequest, ::AWS::Comprehend::StartEntitiesDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, ResourceNotFoundException, ResourceUnavailableException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Starts an asynchronous event detection job for a collection of
    # documents.
    cbor_operation start_events_detection_job, "StartEventsDetectionJob", ::AWS::Comprehend::StartEventsDetectionJobRequest, ::AWS::Comprehend::StartEventsDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Start the flywheel iteration.This operation uses any new datasets to
    # train a new model version. For more information about flywheels, see
    # [Flywheel
    # overview](https://docs.aws.amazon.com/comprehend/latest/dg/flywheels-about.html)
    # in the *Amazon Comprehend Developer Guide*.
    cbor_operation start_flywheel_iteration, "StartFlywheelIteration", ::AWS::Comprehend::StartFlywheelIterationRequest, ::AWS::Comprehend::StartFlywheelIterationResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, TooManyRequestsException]

    # Starts an asynchronous key phrase detection job for a collection of
    # documents. Use the operation to track the status of a job.
    cbor_operation start_key_phrases_detection_job, "StartKeyPhrasesDetectionJob", ::AWS::Comprehend::StartKeyPhrasesDetectionJobRequest, ::AWS::Comprehend::StartKeyPhrasesDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Starts an asynchronous PII entity detection job for a collection of
    # documents.
    cbor_operation start_pii_entities_detection_job, "StartPiiEntitiesDetectionJob", ::AWS::Comprehend::StartPiiEntitiesDetectionJobRequest, ::AWS::Comprehend::StartPiiEntitiesDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Starts an asynchronous sentiment detection job for a collection of
    # documents. Use the operation to track the status of a job.
    cbor_operation start_sentiment_detection_job, "StartSentimentDetectionJob", ::AWS::Comprehend::StartSentimentDetectionJobRequest, ::AWS::Comprehend::StartSentimentDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Starts an asynchronous targeted sentiment detection job for a
    # collection of documents. Use the
    # `DescribeTargetedSentimentDetectionJob` operation to track the status
    # of a job.
    cbor_operation start_targeted_sentiment_detection_job, "StartTargetedSentimentDetectionJob", ::AWS::Comprehend::StartTargetedSentimentDetectionJobRequest, ::AWS::Comprehend::StartTargetedSentimentDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Starts an asynchronous topic detection job. Use the
    # `DescribeTopicDetectionJob` operation to track the status of a job.
    cbor_operation start_topics_detection_job, "StartTopicsDetectionJob", ::AWS::Comprehend::StartTopicsDetectionJobRequest, ::AWS::Comprehend::StartTopicsDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceInUseException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Stops a dominant language detection job in progress.
    #
    # If the job state is `IN_PROGRESS` the job is marked for termination
    # and put into the `STOP_REQUESTED` state. If the job completes before
    # it can be stopped, it is put into the `COMPLETED` state; otherwise the
    # job is stopped and put into the `STOPPED` state.
    #
    # If the job is in the `COMPLETED` or `FAILED` state when you call the
    # `StopDominantLanguageDetectionJob` operation, the operation returns a
    # 400 Internal Request Exception.
    #
    # When a job is stopped, any documents already processed are written to
    # the output location.
    cbor_operation stop_dominant_language_detection_job, "StopDominantLanguageDetectionJob", ::AWS::Comprehend::StopDominantLanguageDetectionJobRequest, ::AWS::Comprehend::StopDominantLanguageDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException]

    # Stops an entities detection job in progress.
    #
    # If the job state is `IN_PROGRESS` the job is marked for termination
    # and put into the `STOP_REQUESTED` state. If the job completes before
    # it can be stopped, it is put into the `COMPLETED` state; otherwise the
    # job is stopped and put into the `STOPPED` state.
    #
    # If the job is in the `COMPLETED` or `FAILED` state when you call the
    # `StopDominantLanguageDetectionJob` operation, the operation returns a
    # 400 Internal Request Exception.
    #
    # When a job is stopped, any documents already processed are written to
    # the output location.
    cbor_operation stop_entities_detection_job, "StopEntitiesDetectionJob", ::AWS::Comprehend::StopEntitiesDetectionJobRequest, ::AWS::Comprehend::StopEntitiesDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException]

    # Stops an events detection job in progress.
    cbor_operation stop_events_detection_job, "StopEventsDetectionJob", ::AWS::Comprehend::StopEventsDetectionJobRequest, ::AWS::Comprehend::StopEventsDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException]

    # Stops a key phrases detection job in progress.
    #
    # If the job state is `IN_PROGRESS` the job is marked for termination
    # and put into the `STOP_REQUESTED` state. If the job completes before
    # it can be stopped, it is put into the `COMPLETED` state; otherwise the
    # job is stopped and put into the `STOPPED` state.
    #
    # If the job is in the `COMPLETED` or `FAILED` state when you call the
    # `StopDominantLanguageDetectionJob` operation, the operation returns a
    # 400 Internal Request Exception.
    #
    # When a job is stopped, any documents already processed are written to
    # the output location.
    cbor_operation stop_key_phrases_detection_job, "StopKeyPhrasesDetectionJob", ::AWS::Comprehend::StopKeyPhrasesDetectionJobRequest, ::AWS::Comprehend::StopKeyPhrasesDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException]

    # Stops a PII entities detection job in progress.
    cbor_operation stop_pii_entities_detection_job, "StopPiiEntitiesDetectionJob", ::AWS::Comprehend::StopPiiEntitiesDetectionJobRequest, ::AWS::Comprehend::StopPiiEntitiesDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException]

    # Stops a sentiment detection job in progress.
    #
    # If the job state is `IN_PROGRESS`, the job is marked for termination
    # and put into the `STOP_REQUESTED` state. If the job completes before
    # it can be stopped, it is put into the `COMPLETED` state; otherwise the
    # job is be stopped and put into the `STOPPED` state.
    #
    # If the job is in the `COMPLETED` or `FAILED` state when you call the
    # `StopDominantLanguageDetectionJob` operation, the operation returns a
    # 400 Internal Request Exception.
    #
    # When a job is stopped, any documents already processed are written to
    # the output location.
    cbor_operation stop_sentiment_detection_job, "StopSentimentDetectionJob", ::AWS::Comprehend::StopSentimentDetectionJobRequest, ::AWS::Comprehend::StopSentimentDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException]

    # Stops a targeted sentiment detection job in progress.
    #
    # If the job state is `IN_PROGRESS`, the job is marked for termination
    # and put into the `STOP_REQUESTED` state. If the job completes before
    # it can be stopped, it is put into the `COMPLETED` state; otherwise the
    # job is be stopped and put into the `STOPPED` state.
    #
    # If the job is in the `COMPLETED` or `FAILED` state when you call the
    # `StopDominantLanguageDetectionJob` operation, the operation returns a
    # 400 Internal Request Exception.
    #
    # When a job is stopped, any documents already processed are written to
    # the output location.
    cbor_operation stop_targeted_sentiment_detection_job, "StopTargetedSentimentDetectionJob", ::AWS::Comprehend::StopTargetedSentimentDetectionJobRequest, ::AWS::Comprehend::StopTargetedSentimentDetectionJobResponse,
      errors: [InternalServerException, InvalidRequestException, JobNotFoundException]

    # Stops a document classifier training job while in progress.
    #
    # If the training job state is `TRAINING`, the job is marked for
    # termination and put into the `STOP_REQUESTED` state. If the training
    # job completes before it can be stopped, it is put into the `TRAINED`;
    # otherwise the training job is stopped and put into the `STOPPED` state
    # and the service sends back an HTTP 200 response with an empty HTTP
    # body.
    cbor_operation stop_training_document_classifier, "StopTrainingDocumentClassifier", ::AWS::Comprehend::StopTrainingDocumentClassifierRequest, ::AWS::Comprehend::StopTrainingDocumentClassifierResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Stops an entity recognizer training job while in progress.
    #
    # If the training job state is `TRAINING`, the job is marked for
    # termination and put into the `STOP_REQUESTED` state. If the training
    # job completes before it can be stopped, it is put into the `TRAINED`;
    # otherwise the training job is stopped and putted into the `STOPPED`
    # state and the service sends back an HTTP 200 response with an empty
    # HTTP body.
    cbor_operation stop_training_entity_recognizer, "StopTrainingEntityRecognizer", ::AWS::Comprehend::StopTrainingEntityRecognizerRequest, ::AWS::Comprehend::StopTrainingEntityRecognizerResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Associates a specific tag with an Amazon Comprehend resource. A tag is
    # a key-value pair that adds as a metadata to a resource used by Amazon
    # Comprehend. For example, a tag with "Sales" as the key might be added
    # to a resource to indicate its use by the sales department.
    cbor_operation tag_resource, "TagResource", ::AWS::Comprehend::TagResourceRequest, ::AWS::Comprehend::TagResourceResponse,
      errors: [ConcurrentModificationException, InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyTagsException]

    # Removes a specific tag associated with an Amazon Comprehend resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::Comprehend::UntagResourceRequest, ::AWS::Comprehend::UntagResourceResponse,
      errors: [ConcurrentModificationException, InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyTagKeysException]

    # Updates information about the specified endpoint. For information
    # about endpoints, see [Managing
    # endpoints](https://docs.aws.amazon.com/comprehend/latest/dg/manage-endpoints.html).
    cbor_operation update_endpoint, "UpdateEndpoint", ::AWS::Comprehend::UpdateEndpointRequest, ::AWS::Comprehend::UpdateEndpointResponse,
      errors: [InternalServerException, InvalidRequestException, ResourceInUseException, ResourceLimitExceededException, ResourceNotFoundException, ResourceUnavailableException, TooManyRequestsException]

    # Update the configuration information for an existing flywheel.
    cbor_operation update_flywheel, "UpdateFlywheel", ::AWS::Comprehend::UpdateFlywheelRequest, ::AWS::Comprehend::UpdateFlywheelResponse,
      errors: [InternalServerException, InvalidRequestException, KmsKeyValidationException, ResourceNotFoundException, TooManyRequestsException]

    def list_datasets_pages(input : ListDatasetsRequest) : ::Iterator(ListDatasetsResponse)
      Paginators::ListDatasets.new(self, input)
    end

    define_kwargs_overload(:list_datasets_pages, ListDatasetsRequest, ::Iterator(ListDatasetsResponse))

    def list_datasets_each_item(input : ListDatasetsRequest) : ::Iterator(DatasetProperties)
      list_datasets_pages(input).flat_map do |page|
        page.dataset_properties_list || ::Array(DatasetProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_datasets_each_item, ListDatasetsRequest, ::Iterator(DatasetProperties))

    def list_document_classification_jobs_pages(input : ListDocumentClassificationJobsRequest) : ::Iterator(ListDocumentClassificationJobsResponse)
      Paginators::ListDocumentClassificationJobs.new(self, input)
    end

    define_kwargs_overload(:list_document_classification_jobs_pages, ListDocumentClassificationJobsRequest, ::Iterator(ListDocumentClassificationJobsResponse))

    def list_document_classification_jobs_each_item(input : ListDocumentClassificationJobsRequest) : ::Iterator(DocumentClassificationJobProperties)
      list_document_classification_jobs_pages(input).flat_map do |page|
        page.document_classification_job_properties_list || ::Array(DocumentClassificationJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_document_classification_jobs_each_item, ListDocumentClassificationJobsRequest, ::Iterator(DocumentClassificationJobProperties))

    def list_document_classifiers_pages(input : ListDocumentClassifiersRequest) : ::Iterator(ListDocumentClassifiersResponse)
      Paginators::ListDocumentClassifiers.new(self, input)
    end

    define_kwargs_overload(:list_document_classifiers_pages, ListDocumentClassifiersRequest, ::Iterator(ListDocumentClassifiersResponse))

    def list_document_classifiers_each_item(input : ListDocumentClassifiersRequest) : ::Iterator(DocumentClassifierProperties)
      list_document_classifiers_pages(input).flat_map do |page|
        page.document_classifier_properties_list || ::Array(DocumentClassifierProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_document_classifiers_each_item, ListDocumentClassifiersRequest, ::Iterator(DocumentClassifierProperties))

    def list_document_classifier_summaries_pages(input : ListDocumentClassifierSummariesRequest) : ::Iterator(ListDocumentClassifierSummariesResponse)
      Paginators::ListDocumentClassifierSummaries.new(self, input)
    end

    define_kwargs_overload(:list_document_classifier_summaries_pages, ListDocumentClassifierSummariesRequest, ::Iterator(ListDocumentClassifierSummariesResponse))

    def list_document_classifier_summaries_each_item(input : ListDocumentClassifierSummariesRequest) : ::Iterator(DocumentClassifierSummary)
      list_document_classifier_summaries_pages(input).flat_map do |page|
        page.document_classifier_summaries_list || ::Array(DocumentClassifierSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_document_classifier_summaries_each_item, ListDocumentClassifierSummariesRequest, ::Iterator(DocumentClassifierSummary))

    def list_dominant_language_detection_jobs_pages(input : ListDominantLanguageDetectionJobsRequest) : ::Iterator(ListDominantLanguageDetectionJobsResponse)
      Paginators::ListDominantLanguageDetectionJobs.new(self, input)
    end

    define_kwargs_overload(:list_dominant_language_detection_jobs_pages, ListDominantLanguageDetectionJobsRequest, ::Iterator(ListDominantLanguageDetectionJobsResponse))

    def list_dominant_language_detection_jobs_each_item(input : ListDominantLanguageDetectionJobsRequest) : ::Iterator(DominantLanguageDetectionJobProperties)
      list_dominant_language_detection_jobs_pages(input).flat_map do |page|
        page.dominant_language_detection_job_properties_list || ::Array(DominantLanguageDetectionJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dominant_language_detection_jobs_each_item, ListDominantLanguageDetectionJobsRequest, ::Iterator(DominantLanguageDetectionJobProperties))

    def list_endpoints_pages(input : ListEndpointsRequest) : ::Iterator(ListEndpointsResponse)
      Paginators::ListEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_endpoints_pages, ListEndpointsRequest, ::Iterator(ListEndpointsResponse))

    def list_endpoints_each_item(input : ListEndpointsRequest) : ::Iterator(EndpointProperties)
      list_endpoints_pages(input).flat_map do |page|
        page.endpoint_properties_list || ::Array(EndpointProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_endpoints_each_item, ListEndpointsRequest, ::Iterator(EndpointProperties))

    def list_entities_detection_jobs_pages(input : ListEntitiesDetectionJobsRequest) : ::Iterator(ListEntitiesDetectionJobsResponse)
      Paginators::ListEntitiesDetectionJobs.new(self, input)
    end

    define_kwargs_overload(:list_entities_detection_jobs_pages, ListEntitiesDetectionJobsRequest, ::Iterator(ListEntitiesDetectionJobsResponse))

    def list_entities_detection_jobs_each_item(input : ListEntitiesDetectionJobsRequest) : ::Iterator(EntitiesDetectionJobProperties)
      list_entities_detection_jobs_pages(input).flat_map do |page|
        page.entities_detection_job_properties_list || ::Array(EntitiesDetectionJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entities_detection_jobs_each_item, ListEntitiesDetectionJobsRequest, ::Iterator(EntitiesDetectionJobProperties))

    def list_entity_recognizers_pages(input : ListEntityRecognizersRequest) : ::Iterator(ListEntityRecognizersResponse)
      Paginators::ListEntityRecognizers.new(self, input)
    end

    define_kwargs_overload(:list_entity_recognizers_pages, ListEntityRecognizersRequest, ::Iterator(ListEntityRecognizersResponse))

    def list_entity_recognizers_each_item(input : ListEntityRecognizersRequest) : ::Iterator(EntityRecognizerProperties)
      list_entity_recognizers_pages(input).flat_map do |page|
        page.entity_recognizer_properties_list || ::Array(EntityRecognizerProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entity_recognizers_each_item, ListEntityRecognizersRequest, ::Iterator(EntityRecognizerProperties))

    def list_entity_recognizer_summaries_pages(input : ListEntityRecognizerSummariesRequest) : ::Iterator(ListEntityRecognizerSummariesResponse)
      Paginators::ListEntityRecognizerSummaries.new(self, input)
    end

    define_kwargs_overload(:list_entity_recognizer_summaries_pages, ListEntityRecognizerSummariesRequest, ::Iterator(ListEntityRecognizerSummariesResponse))

    def list_entity_recognizer_summaries_each_item(input : ListEntityRecognizerSummariesRequest) : ::Iterator(EntityRecognizerSummary)
      list_entity_recognizer_summaries_pages(input).flat_map do |page|
        page.entity_recognizer_summaries_list || ::Array(EntityRecognizerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entity_recognizer_summaries_each_item, ListEntityRecognizerSummariesRequest, ::Iterator(EntityRecognizerSummary))

    def list_events_detection_jobs_pages(input : ListEventsDetectionJobsRequest) : ::Iterator(ListEventsDetectionJobsResponse)
      Paginators::ListEventsDetectionJobs.new(self, input)
    end

    define_kwargs_overload(:list_events_detection_jobs_pages, ListEventsDetectionJobsRequest, ::Iterator(ListEventsDetectionJobsResponse))

    def list_events_detection_jobs_each_item(input : ListEventsDetectionJobsRequest) : ::Iterator(EventsDetectionJobProperties)
      list_events_detection_jobs_pages(input).flat_map do |page|
        page.events_detection_job_properties_list || ::Array(EventsDetectionJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_events_detection_jobs_each_item, ListEventsDetectionJobsRequest, ::Iterator(EventsDetectionJobProperties))

    def list_flywheel_iteration_history_pages(input : ListFlywheelIterationHistoryRequest) : ::Iterator(ListFlywheelIterationHistoryResponse)
      Paginators::ListFlywheelIterationHistory.new(self, input)
    end

    define_kwargs_overload(:list_flywheel_iteration_history_pages, ListFlywheelIterationHistoryRequest, ::Iterator(ListFlywheelIterationHistoryResponse))

    def list_flywheel_iteration_history_each_item(input : ListFlywheelIterationHistoryRequest) : ::Iterator(FlywheelIterationProperties)
      list_flywheel_iteration_history_pages(input).flat_map do |page|
        page.flywheel_iteration_properties_list || ::Array(FlywheelIterationProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flywheel_iteration_history_each_item, ListFlywheelIterationHistoryRequest, ::Iterator(FlywheelIterationProperties))

    def list_flywheels_pages(input : ListFlywheelsRequest) : ::Iterator(ListFlywheelsResponse)
      Paginators::ListFlywheels.new(self, input)
    end

    define_kwargs_overload(:list_flywheels_pages, ListFlywheelsRequest, ::Iterator(ListFlywheelsResponse))

    def list_flywheels_each_item(input : ListFlywheelsRequest) : ::Iterator(FlywheelSummary)
      list_flywheels_pages(input).flat_map do |page|
        page.flywheel_summary_list || ::Array(FlywheelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_flywheels_each_item, ListFlywheelsRequest, ::Iterator(FlywheelSummary))

    def list_key_phrases_detection_jobs_pages(input : ListKeyPhrasesDetectionJobsRequest) : ::Iterator(ListKeyPhrasesDetectionJobsResponse)
      Paginators::ListKeyPhrasesDetectionJobs.new(self, input)
    end

    define_kwargs_overload(:list_key_phrases_detection_jobs_pages, ListKeyPhrasesDetectionJobsRequest, ::Iterator(ListKeyPhrasesDetectionJobsResponse))

    def list_key_phrases_detection_jobs_each_item(input : ListKeyPhrasesDetectionJobsRequest) : ::Iterator(KeyPhrasesDetectionJobProperties)
      list_key_phrases_detection_jobs_pages(input).flat_map do |page|
        page.key_phrases_detection_job_properties_list || ::Array(KeyPhrasesDetectionJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_key_phrases_detection_jobs_each_item, ListKeyPhrasesDetectionJobsRequest, ::Iterator(KeyPhrasesDetectionJobProperties))

    def list_pii_entities_detection_jobs_pages(input : ListPiiEntitiesDetectionJobsRequest) : ::Iterator(ListPiiEntitiesDetectionJobsResponse)
      Paginators::ListPiiEntitiesDetectionJobs.new(self, input)
    end

    define_kwargs_overload(:list_pii_entities_detection_jobs_pages, ListPiiEntitiesDetectionJobsRequest, ::Iterator(ListPiiEntitiesDetectionJobsResponse))

    def list_pii_entities_detection_jobs_each_item(input : ListPiiEntitiesDetectionJobsRequest) : ::Iterator(PiiEntitiesDetectionJobProperties)
      list_pii_entities_detection_jobs_pages(input).flat_map do |page|
        page.pii_entities_detection_job_properties_list || ::Array(PiiEntitiesDetectionJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pii_entities_detection_jobs_each_item, ListPiiEntitiesDetectionJobsRequest, ::Iterator(PiiEntitiesDetectionJobProperties))

    def list_sentiment_detection_jobs_pages(input : ListSentimentDetectionJobsRequest) : ::Iterator(ListSentimentDetectionJobsResponse)
      Paginators::ListSentimentDetectionJobs.new(self, input)
    end

    define_kwargs_overload(:list_sentiment_detection_jobs_pages, ListSentimentDetectionJobsRequest, ::Iterator(ListSentimentDetectionJobsResponse))

    def list_sentiment_detection_jobs_each_item(input : ListSentimentDetectionJobsRequest) : ::Iterator(SentimentDetectionJobProperties)
      list_sentiment_detection_jobs_pages(input).flat_map do |page|
        page.sentiment_detection_job_properties_list || ::Array(SentimentDetectionJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sentiment_detection_jobs_each_item, ListSentimentDetectionJobsRequest, ::Iterator(SentimentDetectionJobProperties))

    def list_targeted_sentiment_detection_jobs_pages(input : ListTargetedSentimentDetectionJobsRequest) : ::Iterator(ListTargetedSentimentDetectionJobsResponse)
      Paginators::ListTargetedSentimentDetectionJobs.new(self, input)
    end

    define_kwargs_overload(:list_targeted_sentiment_detection_jobs_pages, ListTargetedSentimentDetectionJobsRequest, ::Iterator(ListTargetedSentimentDetectionJobsResponse))

    def list_targeted_sentiment_detection_jobs_each_item(input : ListTargetedSentimentDetectionJobsRequest) : ::Iterator(TargetedSentimentDetectionJobProperties)
      list_targeted_sentiment_detection_jobs_pages(input).flat_map do |page|
        page.targeted_sentiment_detection_job_properties_list || ::Array(TargetedSentimentDetectionJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_targeted_sentiment_detection_jobs_each_item, ListTargetedSentimentDetectionJobsRequest, ::Iterator(TargetedSentimentDetectionJobProperties))

    def list_topics_detection_jobs_pages(input : ListTopicsDetectionJobsRequest) : ::Iterator(ListTopicsDetectionJobsResponse)
      Paginators::ListTopicsDetectionJobs.new(self, input)
    end

    define_kwargs_overload(:list_topics_detection_jobs_pages, ListTopicsDetectionJobsRequest, ::Iterator(ListTopicsDetectionJobsResponse))

    def list_topics_detection_jobs_each_item(input : ListTopicsDetectionJobsRequest) : ::Iterator(TopicsDetectionJobProperties)
      list_topics_detection_jobs_pages(input).flat_map do |page|
        page.topics_detection_job_properties_list || ::Array(TopicsDetectionJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_topics_detection_jobs_each_item, ListTopicsDetectionJobsRequest, ::Iterator(TopicsDetectionJobProperties))
    OPERATIONS = {
      {name: :batch_detect_dominant_language, input: BatchDetectDominantLanguageRequest, output: BatchDetectDominantLanguageResponse, kind: :request},
      {name: :batch_detect_entities, input: BatchDetectEntitiesRequest, output: BatchDetectEntitiesResponse, kind: :request},
      {name: :batch_detect_key_phrases, input: BatchDetectKeyPhrasesRequest, output: BatchDetectKeyPhrasesResponse, kind: :request},
      {name: :batch_detect_sentiment, input: BatchDetectSentimentRequest, output: BatchDetectSentimentResponse, kind: :request},
      {name: :batch_detect_syntax, input: BatchDetectSyntaxRequest, output: BatchDetectSyntaxResponse, kind: :request},
      {name: :batch_detect_targeted_sentiment, input: BatchDetectTargetedSentimentRequest, output: BatchDetectTargetedSentimentResponse, kind: :request},
      {name: :classify_document, input: ClassifyDocumentRequest, output: ClassifyDocumentResponse, kind: :request},
      {name: :contains_pii_entities, input: ContainsPiiEntitiesRequest, output: ContainsPiiEntitiesResponse, kind: :request},
      {name: :create_dataset, input: CreateDatasetRequest, output: CreateDatasetResponse, kind: :request},
      {name: :create_document_classifier, input: CreateDocumentClassifierRequest, output: CreateDocumentClassifierResponse, kind: :request},
      {name: :create_endpoint, input: CreateEndpointRequest, output: CreateEndpointResponse, kind: :request},
      {name: :create_entity_recognizer, input: CreateEntityRecognizerRequest, output: CreateEntityRecognizerResponse, kind: :request},
      {name: :create_flywheel, input: CreateFlywheelRequest, output: CreateFlywheelResponse, kind: :request},
      {name: :delete_document_classifier, input: DeleteDocumentClassifierRequest, output: DeleteDocumentClassifierResponse, kind: :request},
      {name: :delete_endpoint, input: DeleteEndpointRequest, output: DeleteEndpointResponse, kind: :request},
      {name: :delete_entity_recognizer, input: DeleteEntityRecognizerRequest, output: DeleteEntityRecognizerResponse, kind: :request},
      {name: :delete_flywheel, input: DeleteFlywheelRequest, output: DeleteFlywheelResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :describe_dataset, input: DescribeDatasetRequest, output: DescribeDatasetResponse, kind: :request},
      {name: :describe_document_classification_job, input: DescribeDocumentClassificationJobRequest, output: DescribeDocumentClassificationJobResponse, kind: :request},
      {name: :describe_document_classifier, input: DescribeDocumentClassifierRequest, output: DescribeDocumentClassifierResponse, kind: :request},
      {name: :describe_dominant_language_detection_job, input: DescribeDominantLanguageDetectionJobRequest, output: DescribeDominantLanguageDetectionJobResponse, kind: :request},
      {name: :describe_endpoint, input: DescribeEndpointRequest, output: DescribeEndpointResponse, kind: :request},
      {name: :describe_entities_detection_job, input: DescribeEntitiesDetectionJobRequest, output: DescribeEntitiesDetectionJobResponse, kind: :request},
      {name: :describe_entity_recognizer, input: DescribeEntityRecognizerRequest, output: DescribeEntityRecognizerResponse, kind: :request},
      {name: :describe_events_detection_job, input: DescribeEventsDetectionJobRequest, output: DescribeEventsDetectionJobResponse, kind: :request},
      {name: :describe_flywheel, input: DescribeFlywheelRequest, output: DescribeFlywheelResponse, kind: :request},
      {name: :describe_flywheel_iteration, input: DescribeFlywheelIterationRequest, output: DescribeFlywheelIterationResponse, kind: :request},
      {name: :describe_key_phrases_detection_job, input: DescribeKeyPhrasesDetectionJobRequest, output: DescribeKeyPhrasesDetectionJobResponse, kind: :request},
      {name: :describe_pii_entities_detection_job, input: DescribePiiEntitiesDetectionJobRequest, output: DescribePiiEntitiesDetectionJobResponse, kind: :request},
      {name: :describe_resource_policy, input: DescribeResourcePolicyRequest, output: DescribeResourcePolicyResponse, kind: :request},
      {name: :describe_sentiment_detection_job, input: DescribeSentimentDetectionJobRequest, output: DescribeSentimentDetectionJobResponse, kind: :request},
      {name: :describe_targeted_sentiment_detection_job, input: DescribeTargetedSentimentDetectionJobRequest, output: DescribeTargetedSentimentDetectionJobResponse, kind: :request},
      {name: :describe_topics_detection_job, input: DescribeTopicsDetectionJobRequest, output: DescribeTopicsDetectionJobResponse, kind: :request},
      {name: :detect_dominant_language, input: DetectDominantLanguageRequest, output: DetectDominantLanguageResponse, kind: :request},
      {name: :detect_entities, input: DetectEntitiesRequest, output: DetectEntitiesResponse, kind: :request},
      {name: :detect_key_phrases, input: DetectKeyPhrasesRequest, output: DetectKeyPhrasesResponse, kind: :request},
      {name: :detect_pii_entities, input: DetectPiiEntitiesRequest, output: DetectPiiEntitiesResponse, kind: :request},
      {name: :detect_sentiment, input: DetectSentimentRequest, output: DetectSentimentResponse, kind: :request},
      {name: :detect_syntax, input: DetectSyntaxRequest, output: DetectSyntaxResponse, kind: :request},
      {name: :detect_targeted_sentiment, input: DetectTargetedSentimentRequest, output: DetectTargetedSentimentResponse, kind: :request},
      {name: :detect_toxic_content, input: DetectToxicContentRequest, output: DetectToxicContentResponse, kind: :request},
      {name: :import_model, input: ImportModelRequest, output: ImportModelResponse, kind: :request},
      {name: :list_datasets, input: ListDatasetsRequest, output: ListDatasetsResponse, kind: :request},
      {name: :list_document_classification_jobs, input: ListDocumentClassificationJobsRequest, output: ListDocumentClassificationJobsResponse, kind: :request},
      {name: :list_document_classifiers, input: ListDocumentClassifiersRequest, output: ListDocumentClassifiersResponse, kind: :request},
      {name: :list_document_classifier_summaries, input: ListDocumentClassifierSummariesRequest, output: ListDocumentClassifierSummariesResponse, kind: :request},
      {name: :list_dominant_language_detection_jobs, input: ListDominantLanguageDetectionJobsRequest, output: ListDominantLanguageDetectionJobsResponse, kind: :request},
      {name: :list_endpoints, input: ListEndpointsRequest, output: ListEndpointsResponse, kind: :request},
      {name: :list_entities_detection_jobs, input: ListEntitiesDetectionJobsRequest, output: ListEntitiesDetectionJobsResponse, kind: :request},
      {name: :list_entity_recognizers, input: ListEntityRecognizersRequest, output: ListEntityRecognizersResponse, kind: :request},
      {name: :list_entity_recognizer_summaries, input: ListEntityRecognizerSummariesRequest, output: ListEntityRecognizerSummariesResponse, kind: :request},
      {name: :list_events_detection_jobs, input: ListEventsDetectionJobsRequest, output: ListEventsDetectionJobsResponse, kind: :request},
      {name: :list_flywheel_iteration_history, input: ListFlywheelIterationHistoryRequest, output: ListFlywheelIterationHistoryResponse, kind: :request},
      {name: :list_flywheels, input: ListFlywheelsRequest, output: ListFlywheelsResponse, kind: :request},
      {name: :list_key_phrases_detection_jobs, input: ListKeyPhrasesDetectionJobsRequest, output: ListKeyPhrasesDetectionJobsResponse, kind: :request},
      {name: :list_pii_entities_detection_jobs, input: ListPiiEntitiesDetectionJobsRequest, output: ListPiiEntitiesDetectionJobsResponse, kind: :request},
      {name: :list_sentiment_detection_jobs, input: ListSentimentDetectionJobsRequest, output: ListSentimentDetectionJobsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_targeted_sentiment_detection_jobs, input: ListTargetedSentimentDetectionJobsRequest, output: ListTargetedSentimentDetectionJobsResponse, kind: :request},
      {name: :list_topics_detection_jobs, input: ListTopicsDetectionJobsRequest, output: ListTopicsDetectionJobsResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :start_document_classification_job, input: StartDocumentClassificationJobRequest, output: StartDocumentClassificationJobResponse, kind: :request},
      {name: :start_dominant_language_detection_job, input: StartDominantLanguageDetectionJobRequest, output: StartDominantLanguageDetectionJobResponse, kind: :request},
      {name: :start_entities_detection_job, input: StartEntitiesDetectionJobRequest, output: StartEntitiesDetectionJobResponse, kind: :request},
      {name: :start_events_detection_job, input: StartEventsDetectionJobRequest, output: StartEventsDetectionJobResponse, kind: :request},
      {name: :start_flywheel_iteration, input: StartFlywheelIterationRequest, output: StartFlywheelIterationResponse, kind: :request},
      {name: :start_key_phrases_detection_job, input: StartKeyPhrasesDetectionJobRequest, output: StartKeyPhrasesDetectionJobResponse, kind: :request},
      {name: :start_pii_entities_detection_job, input: StartPiiEntitiesDetectionJobRequest, output: StartPiiEntitiesDetectionJobResponse, kind: :request},
      {name: :start_sentiment_detection_job, input: StartSentimentDetectionJobRequest, output: StartSentimentDetectionJobResponse, kind: :request},
      {name: :start_targeted_sentiment_detection_job, input: StartTargetedSentimentDetectionJobRequest, output: StartTargetedSentimentDetectionJobResponse, kind: :request},
      {name: :start_topics_detection_job, input: StartTopicsDetectionJobRequest, output: StartTopicsDetectionJobResponse, kind: :request},
      {name: :stop_dominant_language_detection_job, input: StopDominantLanguageDetectionJobRequest, output: StopDominantLanguageDetectionJobResponse, kind: :request},
      {name: :stop_entities_detection_job, input: StopEntitiesDetectionJobRequest, output: StopEntitiesDetectionJobResponse, kind: :request},
      {name: :stop_events_detection_job, input: StopEventsDetectionJobRequest, output: StopEventsDetectionJobResponse, kind: :request},
      {name: :stop_key_phrases_detection_job, input: StopKeyPhrasesDetectionJobRequest, output: StopKeyPhrasesDetectionJobResponse, kind: :request},
      {name: :stop_pii_entities_detection_job, input: StopPiiEntitiesDetectionJobRequest, output: StopPiiEntitiesDetectionJobResponse, kind: :request},
      {name: :stop_sentiment_detection_job, input: StopSentimentDetectionJobRequest, output: StopSentimentDetectionJobResponse, kind: :request},
      {name: :stop_targeted_sentiment_detection_job, input: StopTargetedSentimentDetectionJobRequest, output: StopTargetedSentimentDetectionJobResponse, kind: :request},
      {name: :stop_training_document_classifier, input: StopTrainingDocumentClassifierRequest, output: StopTrainingDocumentClassifierResponse, kind: :request},
      {name: :stop_training_entity_recognizer, input: StopTrainingEntityRecognizerRequest, output: StopTrainingEntityRecognizerResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_endpoint, input: UpdateEndpointRequest, output: UpdateEndpointResponse, kind: :request},
      {name: :update_flywheel, input: UpdateFlywheelRequest, output: UpdateFlywheelResponse, kind: :request},
    }
  end
end
