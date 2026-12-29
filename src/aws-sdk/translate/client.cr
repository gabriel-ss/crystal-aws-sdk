require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Translate
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWSShineFrontendService_20170701", "translate", config, sdk_id: "Translate")
    end

    # Creates a parallel data resource in Amazon Translate by importing an
    # input file from Amazon S3. Parallel data files contain examples that
    # show how you want segments of text to be translated. By adding
    # parallel data, you can influence the style, tone, and word choice in
    # your translation output.
    cbor_operation create_parallel_data, "CreateParallelData", ::AWS::Translate::CreateParallelDataRequest, ::AWS::Translate::CreateParallelDataResponse,
      errors: [ConcurrentModificationException, ConflictException, InternalServerException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, TooManyRequestsException, TooManyTagsException],
      idempotency_token: true

    # Deletes a parallel data resource in Amazon Translate.
    cbor_operation delete_parallel_data, "DeleteParallelData", ::AWS::Translate::DeleteParallelDataRequest, ::AWS::Translate::DeleteParallelDataResponse,
      errors: [ConcurrentModificationException, InternalServerException, ResourceNotFoundException, TooManyRequestsException]

    # A synchronous action that deletes a custom terminology.
    cbor_operation delete_terminology, "DeleteTerminology", ::AWS::Translate::DeleteTerminologyRequest, nil, return_type: Nil,
      errors: [InternalServerException, InvalidParameterValueException, ResourceNotFoundException, TooManyRequestsException]

    # Gets the properties associated with an asynchronous batch translation
    # job including name, ID, status, source and target languages,
    # input/output S3 buckets, and so on.
    cbor_operation describe_text_translation_job, "DescribeTextTranslationJob", ::AWS::Translate::DescribeTextTranslationJobRequest, ::AWS::Translate::DescribeTextTranslationJobResponse,
      errors: [InternalServerException, ResourceNotFoundException, TooManyRequestsException]

    # Provides information about a parallel data resource.
    cbor_operation get_parallel_data, "GetParallelData", ::AWS::Translate::GetParallelDataRequest, ::AWS::Translate::GetParallelDataResponse,
      errors: [InternalServerException, InvalidParameterValueException, ResourceNotFoundException, TooManyRequestsException]

    # Retrieves a custom terminology.
    cbor_operation get_terminology, "GetTerminology", ::AWS::Translate::GetTerminologyRequest, ::AWS::Translate::GetTerminologyResponse,
      errors: [InternalServerException, InvalidParameterValueException, ResourceNotFoundException, TooManyRequestsException]

    # Creates or updates a custom terminology, depending on whether one
    # already exists for the given terminology name. Importing a terminology
    # with the same name as an existing one will merge the terminologies
    # based on the chosen merge strategy. The only supported merge strategy
    # is OVERWRITE, where the imported terminology overwrites the existing
    # terminology of the same name.
    #
    # If you import a terminology that overwrites an existing one, the new
    # terminology takes up to 10 minutes to fully propagate. After that,
    # translations have access to the new terminology.
    cbor_operation import_terminology, "ImportTerminology", ::AWS::Translate::ImportTerminologyRequest, ::AWS::Translate::ImportTerminologyResponse,
      errors: [ConcurrentModificationException, InternalServerException, InvalidParameterValueException, LimitExceededException, TooManyRequestsException, TooManyTagsException]

    # Provides a list of languages (RFC-5646 codes and names) that Amazon
    # Translate supports.
    cbor_operation list_languages, "ListLanguages", ::AWS::Translate::ListLanguagesRequest, ::AWS::Translate::ListLanguagesResponse,
      errors: [InternalServerException, InvalidParameterValueException, TooManyRequestsException, UnsupportedDisplayLanguageCodeException]

    # Provides a list of your parallel data resources in Amazon Translate.
    cbor_operation list_parallel_data, "ListParallelData", ::AWS::Translate::ListParallelDataRequest, ::AWS::Translate::ListParallelDataResponse,
      errors: [InternalServerException, InvalidParameterValueException, TooManyRequestsException]

    # Lists all tags associated with a given Amazon Translate resource. For
    # more information, see [Tagging your
    # resources](https://docs.aws.amazon.com/translate/latest/dg/tagging.html).
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Translate::ListTagsForResourceRequest, ::AWS::Translate::ListTagsForResourceResponse,
      errors: [InternalServerException, InvalidParameterValueException, ResourceNotFoundException]

    # Provides a list of custom terminologies associated with your account.
    cbor_operation list_terminologies, "ListTerminologies", ::AWS::Translate::ListTerminologiesRequest, ::AWS::Translate::ListTerminologiesResponse,
      errors: [InternalServerException, InvalidParameterValueException, TooManyRequestsException]

    # Gets a list of the batch translation jobs that you have submitted.
    cbor_operation list_text_translation_jobs, "ListTextTranslationJobs", ::AWS::Translate::ListTextTranslationJobsRequest, ::AWS::Translate::ListTextTranslationJobsResponse,
      errors: [InternalServerException, InvalidFilterException, InvalidRequestException, TooManyRequestsException]

    # Starts an asynchronous batch translation job. Use batch translation
    # jobs to translate large volumes of text across multiple documents at
    # once. For batch translation, you can input documents with different
    # source languages (specify `auto` as the source language). You can
    # specify one or more target languages. Batch translation translates
    # each input document into each of the target languages. For more
    # information, see [Asynchronous batch
    # processing](https://docs.aws.amazon.com/translate/latest/dg/async.html).
    #
    # Batch translation jobs can be described with the
    # DescribeTextTranslationJob operation, listed with the
    # ListTextTranslationJobs operation, and stopped with the
    # StopTextTranslationJob operation.
    cbor_operation start_text_translation_job, "StartTextTranslationJob", ::AWS::Translate::StartTextTranslationJobRequest, ::AWS::Translate::StartTextTranslationJobResponse,
      errors: [InternalServerException, InvalidParameterValueException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException, UnsupportedLanguagePairException],
      idempotency_token: true

    # Stops an asynchronous batch translation job that is in progress.
    #
    # If the job's state is `IN_PROGRESS`, the job will be marked for
    # termination and put into the `STOP_REQUESTED` state. If the job
    # completes before it can be stopped, it is put into the `COMPLETED`
    # state. Otherwise, the job is put into the `STOPPED` state.
    #
    # Asynchronous batch translation jobs are started with the
    # StartTextTranslationJob operation. You can use the
    # DescribeTextTranslationJob or ListTextTranslationJobs operations to
    # get a batch translation job's `JobId`.
    cbor_operation stop_text_translation_job, "StopTextTranslationJob", ::AWS::Translate::StopTextTranslationJobRequest, ::AWS::Translate::StopTextTranslationJobResponse,
      errors: [InternalServerException, ResourceNotFoundException, TooManyRequestsException]

    # Associates a specific tag with a resource. A tag is a key-value pair
    # that adds as a metadata to a resource. For more information, see
    # [Tagging your
    # resources](https://docs.aws.amazon.com/translate/latest/dg/tagging.html).
    cbor_operation tag_resource, "TagResource", ::AWS::Translate::TagResourceRequest, ::AWS::Translate::TagResourceResponse,
      errors: [ConcurrentModificationException, InternalServerException, InvalidParameterValueException, ResourceNotFoundException, TooManyTagsException]

    # Translates the input document from the source language to the target
    # language. This synchronous operation supports text, HTML, or Word
    # documents as the input document.
    #
    # `TranslateDocument` supports translations from English to any
    # supported language, and from any supported language to English.
    # Therefore, specify either the source language code or the target
    # language code as “en” (English).
    #
    # If you set the `Formality` parameter, the request will fail if the
    # target language does not support formality. For a list of target
    # languages that support formality, see [Setting
    # formality](https://docs.aws.amazon.com/translate/latest/dg/customizing-translations-formality.html).
    cbor_operation translate_document, "TranslateDocument", ::AWS::Translate::TranslateDocumentRequest, ::AWS::Translate::TranslateDocumentResponse,
      errors: [InternalServerException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, ServiceUnavailableException, TooManyRequestsException, UnsupportedLanguagePairException],
      traits: {response_contains_sensitive: true}

    # Translates input text from the source language to the target language.
    # For a list of available languages and language codes, see [Supported
    # languages](https://docs.aws.amazon.com/translate/latest/dg/what-is-languages.html).
    cbor_operation translate_text, "TranslateText", ::AWS::Translate::TranslateTextRequest, ::AWS::Translate::TranslateTextResponse,
      errors: [DetectedLanguageLowConfidenceException, InternalServerException, InvalidRequestException, ResourceNotFoundException, ServiceUnavailableException, TextSizeLimitExceededException, TooManyRequestsException, UnsupportedLanguagePairException]

    # Removes a specific tag associated with an Amazon Translate resource.
    # For more information, see [Tagging your
    # resources](https://docs.aws.amazon.com/translate/latest/dg/tagging.html).
    cbor_operation untag_resource, "UntagResource", ::AWS::Translate::UntagResourceRequest, ::AWS::Translate::UntagResourceResponse,
      errors: [ConcurrentModificationException, InternalServerException, InvalidParameterValueException, ResourceNotFoundException]

    # Updates a previously created parallel data resource by importing a new
    # input file from Amazon S3.
    cbor_operation update_parallel_data, "UpdateParallelData", ::AWS::Translate::UpdateParallelDataRequest, ::AWS::Translate::UpdateParallelDataResponse,
      errors: [ConcurrentModificationException, ConflictException, InternalServerException, InvalidParameterValueException, InvalidRequestException, LimitExceededException, ResourceNotFoundException, TooManyRequestsException],
      idempotency_token: true

    def list_languages_pages(input : ListLanguagesRequest) : ::Iterator(ListLanguagesResponse)
      Paginators::ListLanguages.new(self, input)
    end

    define_kwargs_overload(:list_languages_pages, ListLanguagesRequest, ::Iterator(ListLanguagesResponse))

    def list_languages_each_item(input : ListLanguagesRequest) : ::Iterator(Language)
      list_languages_pages(input).flat_map do |page|
        page.languages || ::Array(Language?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_languages_each_item, ListLanguagesRequest, ::Iterator(Language))

    def list_parallel_data_pages(input : ListParallelDataRequest) : ::Iterator(ListParallelDataResponse)
      Paginators::ListParallelData.new(self, input)
    end

    define_kwargs_overload(:list_parallel_data_pages, ListParallelDataRequest, ::Iterator(ListParallelDataResponse))

    def list_parallel_data_each_item(input : ListParallelDataRequest) : ::Iterator(ParallelDataProperties)
      list_parallel_data_pages(input).flat_map do |page|
        page.parallel_data_properties_list || ::Array(ParallelDataProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_parallel_data_each_item, ListParallelDataRequest, ::Iterator(ParallelDataProperties))

    def list_terminologies_pages(input : ListTerminologiesRequest) : ::Iterator(ListTerminologiesResponse)
      Paginators::ListTerminologies.new(self, input)
    end

    define_kwargs_overload(:list_terminologies_pages, ListTerminologiesRequest, ::Iterator(ListTerminologiesResponse))

    def list_terminologies_each_item(input : ListTerminologiesRequest) : ::Iterator(TerminologyProperties)
      list_terminologies_pages(input).flat_map do |page|
        page.terminology_properties_list || ::Array(TerminologyProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_terminologies_each_item, ListTerminologiesRequest, ::Iterator(TerminologyProperties))

    def list_text_translation_jobs_pages(input : ListTextTranslationJobsRequest) : ::Iterator(ListTextTranslationJobsResponse)
      Paginators::ListTextTranslationJobs.new(self, input)
    end

    define_kwargs_overload(:list_text_translation_jobs_pages, ListTextTranslationJobsRequest, ::Iterator(ListTextTranslationJobsResponse))

    def list_text_translation_jobs_each_item(input : ListTextTranslationJobsRequest) : ::Iterator(TextTranslationJobProperties)
      list_text_translation_jobs_pages(input).flat_map do |page|
        page.text_translation_job_properties_list || ::Array(TextTranslationJobProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_text_translation_jobs_each_item, ListTextTranslationJobsRequest, ::Iterator(TextTranslationJobProperties))
    OPERATIONS = {
      {name: :create_parallel_data, input: CreateParallelDataRequest, output: CreateParallelDataResponse, kind: :request},
      {name: :delete_parallel_data, input: DeleteParallelDataRequest, output: DeleteParallelDataResponse, kind: :request},
      {name: :delete_terminology, input: DeleteTerminologyRequest, output: Nil, kind: :request},
      {name: :describe_text_translation_job, input: DescribeTextTranslationJobRequest, output: DescribeTextTranslationJobResponse, kind: :request},
      {name: :get_parallel_data, input: GetParallelDataRequest, output: GetParallelDataResponse, kind: :request},
      {name: :get_terminology, input: GetTerminologyRequest, output: GetTerminologyResponse, kind: :request},
      {name: :import_terminology, input: ImportTerminologyRequest, output: ImportTerminologyResponse, kind: :request},
      {name: :list_languages, input: ListLanguagesRequest, output: ListLanguagesResponse, kind: :request},
      {name: :list_parallel_data, input: ListParallelDataRequest, output: ListParallelDataResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_terminologies, input: ListTerminologiesRequest, output: ListTerminologiesResponse, kind: :request},
      {name: :list_text_translation_jobs, input: ListTextTranslationJobsRequest, output: ListTextTranslationJobsResponse, kind: :request},
      {name: :start_text_translation_job, input: StartTextTranslationJobRequest, output: StartTextTranslationJobResponse, kind: :request},
      {name: :stop_text_translation_job, input: StopTextTranslationJobRequest, output: StopTextTranslationJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :translate_document, input: TranslateDocumentRequest, output: TranslateDocumentResponse, kind: :request},
      {name: :translate_text, input: TranslateTextRequest, output: TranslateTextResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_parallel_data, input: UpdateParallelDataRequest, output: UpdateParallelDataResponse, kind: :request},
    }
  end
end
