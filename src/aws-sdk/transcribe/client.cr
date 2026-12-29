require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Transcribe
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("Transcribe", "transcribe", config, sdk_id: "Transcribe")
    end

    # Creates a new Call Analytics category.
    #
    # All categories are automatically applied to your Call Analytics
    # transcriptions. Note that in order to apply categories to your
    # transcriptions, you must create them before submitting your
    # transcription request, as categories cannot be applied retroactively.
    #
    # When creating a new category, you can use the `InputType` parameter to
    # label the category as a `POST_CALL` or a `REAL_TIME` category.
    # `POST_CALL` categories can only be applied to post-call transcriptions
    # and `REAL_TIME` categories can only be applied to real-time
    # transcriptions. If you do not include `InputType`, your category is
    # created as a `POST_CALL` category by default.
    #
    # Call Analytics categories are composed of rules. For each category,
    # you must create between 1 and 20 rules. Rules can include these
    # parameters: , , , and .
    #
    # To update an existing category, see .
    #
    # To learn more about Call Analytics categories, see [Creating
    # categories for post-call
    # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html)
    # and [Creating categories for real-time
    # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-stream.html).
    cbor_operation create_call_analytics_category, "CreateCallAnalyticsCategory", ::AWS::Transcribe::CreateCallAnalyticsCategoryRequest, ::AWS::Transcribe::CreateCallAnalyticsCategoryResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException]

    # Creates a new custom language model.
    #
    # When creating a new custom language model, you must specify:
    #
    # - If you want a Wideband (audio sample rates over 16,000 Hz) or
    #   Narrowband (audio sample rates under 16,000 Hz) base model
    # - The location of your training and tuning files (this must be an
    #   Amazon S3 URI)
    # - The language of your model
    # - A unique name for your model
    cbor_operation create_language_model, "CreateLanguageModel", ::AWS::Transcribe::CreateLanguageModelRequest, ::AWS::Transcribe::CreateLanguageModelResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException]

    # Creates a new custom medical vocabulary.
    #
    # Before creating a new custom medical vocabulary, you must first upload
    # a text file that contains your vocabulary table into an Amazon S3
    # bucket. Note that this differs from , where you can include a list of
    # terms within your request using the `Phrases` flag;
    # `CreateMedicalVocabulary` does not support the `Phrases` flag and only
    # accepts vocabularies in table format.
    #
    # Each language has a character set that contains all allowed characters
    # for that specific language. If you use unsupported characters, your
    # custom vocabulary request fails. Refer to [Character Sets for Custom
    # Vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html)
    # to get the character set for your language.
    #
    # For more information, see [Custom
    # vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html).
    cbor_operation create_medical_vocabulary, "CreateMedicalVocabulary", ::AWS::Transcribe::CreateMedicalVocabularyRequest, ::AWS::Transcribe::CreateMedicalVocabularyResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException]

    # Creates a new custom vocabulary.
    #
    # When creating a new custom vocabulary, you can either upload a text
    # file that contains your new entries, phrases, and terms into an Amazon
    # S3 bucket and include the URI in your request. Or you can include a
    # list of terms directly in your request using the `Phrases` flag.
    #
    # Each language has a character set that contains all allowed characters
    # for that specific language. If you use unsupported characters, your
    # custom vocabulary request fails. Refer to [Character Sets for Custom
    # Vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html)
    # to get the character set for your language.
    #
    # For more information, see [Custom
    # vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html).
    cbor_operation create_vocabulary, "CreateVocabulary", ::AWS::Transcribe::CreateVocabularyRequest, ::AWS::Transcribe::CreateVocabularyResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException]

    # Creates a new custom vocabulary filter.
    #
    # You can use custom vocabulary filters to mask, delete, or flag
    # specific words from your transcript. Custom vocabulary filters are
    # commonly used to mask profanity in transcripts.
    #
    # Each language has a character set that contains all allowed characters
    # for that specific language. If you use unsupported characters, your
    # custom vocabulary filter request fails. Refer to [Character Sets for
    # Custom
    # Vocabularies](https://docs.aws.amazon.com/transcribe/latest/dg/charsets.html)
    # to get the character set for your language.
    #
    # For more information, see [Vocabulary
    # filtering](https://docs.aws.amazon.com/transcribe/latest/dg/vocabulary-filtering.html).
    cbor_operation create_vocabulary_filter, "CreateVocabularyFilter", ::AWS::Transcribe::CreateVocabularyFilterRequest, ::AWS::Transcribe::CreateVocabularyFilterResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException]

    # Deletes a Call Analytics category. To use this operation, specify the
    # name of the category you want to delete using `CategoryName`. Category
    # names are case sensitive.
    cbor_operation delete_call_analytics_category, "DeleteCallAnalyticsCategory", ::AWS::Transcribe::DeleteCallAnalyticsCategoryRequest, ::AWS::Transcribe::DeleteCallAnalyticsCategoryResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Deletes a Call Analytics job. To use this operation, specify the name
    # of the job you want to delete using `CallAnalyticsJobName`. Job names
    # are case sensitive.
    cbor_operation delete_call_analytics_job, "DeleteCallAnalyticsJob", ::AWS::Transcribe::DeleteCallAnalyticsJobRequest, ::AWS::Transcribe::DeleteCallAnalyticsJobResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Deletes a custom language model. To use this operation, specify the
    # name of the language model you want to delete using `ModelName`.
    # custom language model names are case sensitive.
    cbor_operation delete_language_model, "DeleteLanguageModel", ::AWS::Transcribe::DeleteLanguageModelRequest, nil, return_type: Nil,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Deletes a Medical Scribe job. To use this operation, specify the name
    # of the job you want to delete using `MedicalScribeJobName`. Job names
    # are case sensitive.
    cbor_operation delete_medical_scribe_job, "DeleteMedicalScribeJob", ::AWS::Transcribe::DeleteMedicalScribeJobRequest, nil, return_type: Nil,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Deletes a medical transcription job. To use this operation, specify
    # the name of the job you want to delete using
    # `MedicalTranscriptionJobName`. Job names are case sensitive.
    cbor_operation delete_medical_transcription_job, "DeleteMedicalTranscriptionJob", ::AWS::Transcribe::DeleteMedicalTranscriptionJobRequest, nil, return_type: Nil,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Deletes a custom medical vocabulary. To use this operation, specify
    # the name of the custom vocabulary you want to delete using
    # `VocabularyName`. Custom vocabulary names are case sensitive.
    cbor_operation delete_medical_vocabulary, "DeleteMedicalVocabulary", ::AWS::Transcribe::DeleteMedicalVocabularyRequest, nil, return_type: Nil,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Deletes a transcription job. To use this operation, specify the name
    # of the job you want to delete using `TranscriptionJobName`. Job names
    # are case sensitive.
    cbor_operation delete_transcription_job, "DeleteTranscriptionJob", ::AWS::Transcribe::DeleteTranscriptionJobRequest, nil, return_type: Nil,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Deletes a custom vocabulary. To use this operation, specify the name
    # of the custom vocabulary you want to delete using `VocabularyName`.
    # Custom vocabulary names are case sensitive.
    cbor_operation delete_vocabulary, "DeleteVocabulary", ::AWS::Transcribe::DeleteVocabularyRequest, nil, return_type: Nil,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Deletes a custom vocabulary filter. To use this operation, specify the
    # name of the custom vocabulary filter you want to delete using
    # `VocabularyFilterName`. Custom vocabulary filter names are case
    # sensitive.
    cbor_operation delete_vocabulary_filter, "DeleteVocabularyFilter", ::AWS::Transcribe::DeleteVocabularyFilterRequest, nil, return_type: Nil,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides information about the specified custom language model.
    #
    # This operation also shows if the base language model that you used to
    # create your custom language model has been updated. If Amazon
    # Transcribe has updated the base model, you can create a new custom
    # language model using the updated base model.
    #
    # If you tried to create a new custom language model and the request
    # wasn't successful, you can use `DescribeLanguageModel` to help
    # identify the reason for this failure.
    cbor_operation describe_language_model, "DescribeLanguageModel", ::AWS::Transcribe::DescribeLanguageModelRequest, ::AWS::Transcribe::DescribeLanguageModelResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides information about the specified Call Analytics category.
    #
    # To get a list of your Call Analytics categories, use the operation.
    cbor_operation get_call_analytics_category, "GetCallAnalyticsCategory", ::AWS::Transcribe::GetCallAnalyticsCategoryRequest, ::AWS::Transcribe::GetCallAnalyticsCategoryResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides information about the specified Call Analytics job.
    #
    # To view the job's status, refer to `CallAnalyticsJobStatus`. If the
    # status is `COMPLETED`, the job is finished. You can find your
    # completed transcript at the URI specified in `TranscriptFileUri`. If
    # the status is `FAILED`, `FailureReason` provides details on why your
    # transcription job failed.
    #
    # If you enabled personally identifiable information (PII) redaction,
    # the redacted transcript appears at the location specified in
    # `RedactedTranscriptFileUri`.
    #
    # If you chose to redact the audio in your media file, you can find your
    # redacted media file at the location specified in
    # `RedactedMediaFileUri`.
    #
    # To get a list of your Call Analytics jobs, use the operation.
    cbor_operation get_call_analytics_job, "GetCallAnalyticsJob", ::AWS::Transcribe::GetCallAnalyticsJobRequest, ::AWS::Transcribe::GetCallAnalyticsJobResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides information about the specified Medical Scribe job.
    #
    # To view the status of the specified medical transcription job, check
    # the `MedicalScribeJobStatus` field. If the status is `COMPLETED`, the
    # job is finished. You can find the results at the location specified in
    # `MedicalScribeOutput`. If the status is `FAILED`, `FailureReason`
    # provides details on why your Medical Scribe job failed.
    #
    # To get a list of your Medical Scribe jobs, use the operation.
    cbor_operation get_medical_scribe_job, "GetMedicalScribeJob", ::AWS::Transcribe::GetMedicalScribeJobRequest, ::AWS::Transcribe::GetMedicalScribeJobResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides information about the specified medical transcription job.
    #
    # To view the status of the specified medical transcription job, check
    # the `TranscriptionJobStatus` field. If the status is `COMPLETED`, the
    # job is finished. You can find the results at the location specified in
    # `TranscriptFileUri`. If the status is `FAILED`, `FailureReason`
    # provides details on why your transcription job failed.
    #
    # To get a list of your medical transcription jobs, use the operation.
    cbor_operation get_medical_transcription_job, "GetMedicalTranscriptionJob", ::AWS::Transcribe::GetMedicalTranscriptionJobRequest, ::AWS::Transcribe::GetMedicalTranscriptionJobResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides information about the specified custom medical vocabulary.
    #
    # To view the status of the specified custom medical vocabulary, check
    # the `VocabularyState` field. If the status is `READY`, your custom
    # vocabulary is available to use. If the status is `FAILED`,
    # `FailureReason` provides details on why your vocabulary failed.
    #
    # To get a list of your custom medical vocabularies, use the operation.
    cbor_operation get_medical_vocabulary, "GetMedicalVocabulary", ::AWS::Transcribe::GetMedicalVocabularyRequest, ::AWS::Transcribe::GetMedicalVocabularyResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides information about the specified transcription job.
    #
    # To view the status of the specified transcription job, check the
    # `TranscriptionJobStatus` field. If the status is `COMPLETED`, the job
    # is finished. You can find the results at the location specified in
    # `TranscriptFileUri`. If the status is `FAILED`, `FailureReason`
    # provides details on why your transcription job failed.
    #
    # If you enabled content redaction, the redacted transcript can be found
    # at the location specified in `RedactedTranscriptFileUri`.
    #
    # To get a list of your transcription jobs, use the operation.
    cbor_operation get_transcription_job, "GetTranscriptionJob", ::AWS::Transcribe::GetTranscriptionJobRequest, ::AWS::Transcribe::GetTranscriptionJobResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides information about the specified custom vocabulary.
    #
    # To view the status of the specified custom vocabulary, check the
    # `VocabularyState` field. If the status is `READY`, your custom
    # vocabulary is available to use. If the status is `FAILED`,
    # `FailureReason` provides details on why your custom vocabulary failed.
    #
    # To get a list of your custom vocabularies, use the operation.
    cbor_operation get_vocabulary, "GetVocabulary", ::AWS::Transcribe::GetVocabularyRequest, ::AWS::Transcribe::GetVocabularyResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides information about the specified custom vocabulary filter.
    #
    # To get a list of your custom vocabulary filters, use the operation.
    cbor_operation get_vocabulary_filter, "GetVocabularyFilter", ::AWS::Transcribe::GetVocabularyFilterRequest, ::AWS::Transcribe::GetVocabularyFilterResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides a list of Call Analytics categories, including all rules that
    # make up each category.
    #
    # To get detailed information about a specific Call Analytics category,
    # use the operation.
    cbor_operation list_call_analytics_categories, "ListCallAnalyticsCategories", ::AWS::Transcribe::ListCallAnalyticsCategoriesRequest, ::AWS::Transcribe::ListCallAnalyticsCategoriesResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Provides a list of Call Analytics jobs that match the specified
    # criteria. If no criteria are specified, all Call Analytics jobs are
    # returned.
    #
    # To get detailed information about a specific Call Analytics job, use
    # the operation.
    cbor_operation list_call_analytics_jobs, "ListCallAnalyticsJobs", ::AWS::Transcribe::ListCallAnalyticsJobsRequest, ::AWS::Transcribe::ListCallAnalyticsJobsResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Provides a list of custom language models that match the specified
    # criteria. If no criteria are specified, all custom language models are
    # returned.
    #
    # To get detailed information about a specific custom language model,
    # use the operation.
    cbor_operation list_language_models, "ListLanguageModels", ::AWS::Transcribe::ListLanguageModelsRequest, ::AWS::Transcribe::ListLanguageModelsResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Provides a list of Medical Scribe jobs that match the specified
    # criteria. If no criteria are specified, all Medical Scribe jobs are
    # returned.
    #
    # To get detailed information about a specific Medical Scribe job, use
    # the operation.
    cbor_operation list_medical_scribe_jobs, "ListMedicalScribeJobs", ::AWS::Transcribe::ListMedicalScribeJobsRequest, ::AWS::Transcribe::ListMedicalScribeJobsResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Provides a list of medical transcription jobs that match the specified
    # criteria. If no criteria are specified, all medical transcription jobs
    # are returned.
    #
    # To get detailed information about a specific medical transcription
    # job, use the operation.
    cbor_operation list_medical_transcription_jobs, "ListMedicalTranscriptionJobs", ::AWS::Transcribe::ListMedicalTranscriptionJobsRequest, ::AWS::Transcribe::ListMedicalTranscriptionJobsResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Provides a list of custom medical vocabularies that match the
    # specified criteria. If no criteria are specified, all custom medical
    # vocabularies are returned.
    #
    # To get detailed information about a specific custom medical
    # vocabulary, use the operation.
    cbor_operation list_medical_vocabularies, "ListMedicalVocabularies", ::AWS::Transcribe::ListMedicalVocabulariesRequest, ::AWS::Transcribe::ListMedicalVocabulariesResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Lists all tags associated with the specified transcription job,
    # vocabulary, model, or resource.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Transcribe::ListTagsForResourceRequest, ::AWS::Transcribe::ListTagsForResourceResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException, NotFoundException]

    # Provides a list of transcription jobs that match the specified
    # criteria. If no criteria are specified, all transcription jobs are
    # returned.
    #
    # To get detailed information about a specific transcription job, use
    # the operation.
    cbor_operation list_transcription_jobs, "ListTranscriptionJobs", ::AWS::Transcribe::ListTranscriptionJobsRequest, ::AWS::Transcribe::ListTranscriptionJobsResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Provides a list of custom vocabularies that match the specified
    # criteria. If no criteria are specified, all custom vocabularies are
    # returned.
    #
    # To get detailed information about a specific custom vocabulary, use
    # the operation.
    cbor_operation list_vocabularies, "ListVocabularies", ::AWS::Transcribe::ListVocabulariesRequest, ::AWS::Transcribe::ListVocabulariesResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Provides a list of custom vocabulary filters that match the specified
    # criteria. If no criteria are specified, all custom vocabularies are
    # returned.
    #
    # To get detailed information about a specific custom vocabulary filter,
    # use the operation.
    cbor_operation list_vocabulary_filters, "ListVocabularyFilters", ::AWS::Transcribe::ListVocabularyFiltersRequest, ::AWS::Transcribe::ListVocabularyFiltersResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Transcribes the audio from a customer service call and applies any
    # additional Request Parameters you choose to include in your request.
    #
    # In addition to many standard transcription features, Call Analytics
    # provides you with call characteristics, call summarization, speaker
    # sentiment, and optional redaction of your text transcript and your
    # audio file. You can also apply custom categories to flag specified
    # conditions. To learn more about these features and insights, refer to
    # [Analyzing call center audio with Call
    # Analytics](https://docs.aws.amazon.com/transcribe/latest/dg/call-analytics.html).
    #
    # If you want to apply categories to your Call Analytics job, you must
    # create them before submitting your job request. Categories cannot be
    # retroactively applied to a job. To create a new category, use the
    # operation. To learn more about Call Analytics categories, see
    # [Creating categories for post-call
    # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-batch.html)
    # and [Creating categories for real-time
    # transcriptions](https://docs.aws.amazon.com/transcribe/latest/dg/tca-categories-stream.html).
    #
    # To make a `StartCallAnalyticsJob` request, you must first upload your
    # media file into an Amazon S3 bucket; you can then specify the Amazon
    # S3 location of the file using the `Media` parameter.
    #
    # Job queuing is available for Call Analytics jobs. If you pass a
    # `DataAccessRoleArn` in your request and you exceed your Concurrent Job
    # Limit, your job will automatically be added to a queue to be processed
    # once your concurrent job count is below the limit.
    #
    # You must include the following parameters in your
    # `StartCallAnalyticsJob` request:
    #
    # - `region`: The Amazon Web Services Region where you are making your
    #   request. For a list of Amazon Web Services Regions supported with
    #   Amazon Transcribe, refer to [Amazon Transcribe endpoints and
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/transcribe.html).
    # - `CallAnalyticsJobName`: A custom name that you create for your
    #   transcription job that's unique within your Amazon Web Services
    #   account.
    # - `Media` (`MediaFileUri` or `RedactedMediaFileUri`): The Amazon S3
    #   location of your media file.
    #
    # **Note:**
    #
    # With Call Analytics, you can redact the audio contained in your media
    # file by including `RedactedMediaFileUri`, instead of `MediaFileUri`,
    # to specify the location of your input audio. If you choose to redact
    # your audio, you can find your redacted media at the location specified
    # in the `RedactedMediaFileUri` field of your response.
    cbor_operation start_call_analytics_job, "StartCallAnalyticsJob", ::AWS::Transcribe::StartCallAnalyticsJobRequest, ::AWS::Transcribe::StartCallAnalyticsJobResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException]

    # Transcribes patient-clinician conversations and generates clinical
    # notes.
    #
    # Amazon Web Services HealthScribe automatically provides rich
    # conversation transcripts, identifies speaker roles, classifies
    # dialogues, extracts medical terms, and generates preliminary clinical
    # notes. To learn more about these features, refer to [Amazon Web
    # Services
    # HealthScribe](https://docs.aws.amazon.com/transcribe/latest/dg/health-scribe.html).
    #
    # To make a `StartMedicalScribeJob` request, you must first upload your
    # media file into an Amazon S3 bucket; you can then specify the Amazon
    # S3 location of the file using the `Media` parameter.
    #
    # You must include the following parameters in your
    # `StartMedicalTranscriptionJob` request:
    #
    # - `DataAccessRoleArn`: The ARN of an IAM role with the these minimum
    #   permissions: read permission on input file Amazon S3 bucket
    #   specified in `Media`, write permission on the Amazon S3 bucket
    #   specified in `OutputBucketName`, and full permissions on the KMS key
    #   specified in `OutputEncryptionKMSKeyId` (if set). The role should
    #   also allow `transcribe.amazonaws.com` to assume it.
    # - `Media` (`MediaFileUri`): The Amazon S3 location of your media file.
    # - `MedicalScribeJobName`: A custom name you create for your
    #   MedicalScribe job that is unique within your Amazon Web Services
    #   account.
    # - `OutputBucketName`: The Amazon S3 bucket where you want your output
    #   files stored.
    # - `Settings`: A `MedicalScribeSettings` object that must set exactly
    #   one of `ShowSpeakerLabels` or `ChannelIdentification` to true. If
    #   `ShowSpeakerLabels` is true, `MaxSpeakerLabels` must also be set.
    # - `ChannelDefinitions`: A `MedicalScribeChannelDefinitions` array
    #   should be set if and only if the `ChannelIdentification` value of
    #   `Settings` is set to true.
    cbor_operation start_medical_scribe_job, "StartMedicalScribeJob", ::AWS::Transcribe::StartMedicalScribeJobRequest, ::AWS::Transcribe::StartMedicalScribeJobResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException]

    # Transcribes the audio from a medical dictation or conversation and
    # applies any additional Request Parameters you choose to include in
    # your request.
    #
    # In addition to many standard transcription features, Amazon Transcribe
    # Medical provides you with a robust medical vocabulary and, optionally,
    # content identification, which adds flags to personal health
    # information (PHI). To learn more about these features, refer to [How
    # Amazon Transcribe Medical
    # works](https://docs.aws.amazon.com/transcribe/latest/dg/how-it-works-med.html).
    #
    # To make a `StartMedicalTranscriptionJob` request, you must first
    # upload your media file into an Amazon S3 bucket; you can then specify
    # the Amazon S3 location of the file using the `Media` parameter.
    #
    # You must include the following parameters in your
    # `StartMedicalTranscriptionJob` request:
    #
    # - `region`: The Amazon Web Services Region where you are making your
    #   request. For a list of Amazon Web Services Regions supported with
    #   Amazon Transcribe, refer to [Amazon Transcribe endpoints and
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/transcribe.html).
    # - `MedicalTranscriptionJobName`: A custom name you create for your
    #   transcription job that is unique within your Amazon Web Services
    #   account.
    # - `Media` (`MediaFileUri`): The Amazon S3 location of your media file.
    # - `LanguageCode`: This must be `en-US`.
    # - `OutputBucketName`: The Amazon S3 bucket where you want your
    #   transcript stored. If you want your output stored in a sub-folder of
    #   this bucket, you must also include `OutputKey`.
    # - `Specialty`: This must be `PRIMARYCARE`.
    # - `Type`: Choose whether your audio is a conversation or a dictation.
    cbor_operation start_medical_transcription_job, "StartMedicalTranscriptionJob", ::AWS::Transcribe::StartMedicalTranscriptionJobRequest, ::AWS::Transcribe::StartMedicalTranscriptionJobResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException]

    # Transcribes the audio from a media file and applies any additional
    # Request Parameters you choose to include in your request.
    #
    # To make a `StartTranscriptionJob` request, you must first upload your
    # media file into an Amazon S3 bucket; you can then specify the Amazon
    # S3 location of the file using the `Media` parameter.
    #
    # You must include the following parameters in your
    # `StartTranscriptionJob` request:
    #
    # - `region`: The Amazon Web Services Region where you are making your
    #   request. For a list of Amazon Web Services Regions supported with
    #   Amazon Transcribe, refer to [Amazon Transcribe endpoints and
    #   quotas](https://docs.aws.amazon.com/general/latest/gr/transcribe.html).
    # - `TranscriptionJobName`: A custom name you create for your
    #   transcription job that is unique within your Amazon Web Services
    #   account.
    # - `Media` (`MediaFileUri`): The Amazon S3 location of your media file.
    # - One of `LanguageCode`, `IdentifyLanguage`, or
    #   `IdentifyMultipleLanguages`: If you know the language of your media
    #   file, specify it using the `LanguageCode` parameter; you can find
    #   all valid language codes in the [Supported
    #   languages](https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html)
    #   table. If you do not know the languages spoken in your media, use
    #   either `IdentifyLanguage` or `IdentifyMultipleLanguages` and let
    #   Amazon Transcribe identify the languages for you.
    cbor_operation start_transcription_job, "StartTranscriptionJob", ::AWS::Transcribe::StartTranscriptionJobRequest, ::AWS::Transcribe::StartTranscriptionJobResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException]

    # Adds one or more custom tags, each in the form of a key:value pair, to
    # the specified resource.
    #
    # To learn more about using tags with Amazon Transcribe, refer to
    # [Tagging
    # resources](https://docs.aws.amazon.com/transcribe/latest/dg/tagging.html).
    cbor_operation tag_resource, "TagResource", ::AWS::Transcribe::TagResourceRequest, ::AWS::Transcribe::TagResourceResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    # Transcribes a media file and returns the transcript in the same
    # response. There is no job to start and no status to poll.
    #
    # Use `TranscribeAudio` when you already have a complete media file and
    # want the transcript right away. For large files, long audio, or bulk
    # processing, use .
    #
    # You must include the following parameters in your `TranscribeAudio`
    # request:
    #
    # - `Media`: Your audio, either as inline bytes (`MediaBytes`) or as the
    #   Amazon S3 location of a media file (`MediaFileUri`).
    # - One of `Language` or `LanguageDetectionMode`: Specify the language
    #   of your audio, or have Amazon Transcribe identify it.
    #
    # Your audio must be between 0.5 seconds and 1 hour long. Supported
    # formats are WAV, MP3, FLAC, M4A, MP4, Ogg, WebM, and AMR.
    #
    # If you send your audio in the request (`MediaBytes`), the file can be
    # up to 25 MB. If you provide an Amazon S3 location (`MediaFileUri`),
    # the file can be up to 500 MB.
    #
    # Amazon Transcribe always turns on smart formatting, also known as
    # inverse text normalization (ITN). It writes numbers, dates, currency,
    # and similar items in their usual written form. For example, "one
    # hundred" becomes "100". You can't turn smart formatting off.
    #
    # By default, Amazon Transcribe returns the transcript in
    # `TranscriptResponse`. If you include `OutputConfiguration`, Amazon
    # Transcribe writes the transcript to the Amazon S3 location you specify
    # instead, and the response contains only that location.
    cbor_operation transcribe_audio, "TranscribeAudio", ::AWS::Transcribe::TranscribeAudioRequest, ::AWS::Transcribe::TranscribeAudioResponse,
      errors: [BadRequestException, InternalFailureException, LimitExceededException]

    # Removes the specified tags from the specified Amazon Transcribe
    # resource.
    #
    # If you include `UntagResource` in your request, you must also include
    # `ResourceArn` and `TagKeys`.
    cbor_operation untag_resource, "UntagResource", ::AWS::Transcribe::UntagResourceRequest, ::AWS::Transcribe::UntagResourceResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    # Updates the specified Call Analytics category with new rules. Note
    # that the `UpdateCallAnalyticsCategory` operation overwrites all
    # existing rules contained in the specified category. You cannot append
    # additional rules onto an existing category.
    #
    # To create a new category, see .
    cbor_operation update_call_analytics_category, "UpdateCallAnalyticsCategory", ::AWS::Transcribe::UpdateCallAnalyticsCategoryRequest, ::AWS::Transcribe::UpdateCallAnalyticsCategoryResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    # Updates the encryption configuration for an existing custom language
    # model. You can use this operation to change the KMS key used to
    # encrypt your model artifacts. The model artifacts are re-encrypted in
    # place. No model training is required.
    #
    # Your custom language model must not be in the `IN_PROGRESS` state when
    # you call this operation. You cannot submit another update while a
    # previous update is in progress. Use to check the current state of your
    # model.
    #
    # Your custom language model remains available for transcription jobs
    # while the update is being processed.
    cbor_operation update_language_model, "UpdateLanguageModel", ::AWS::Transcribe::UpdateLanguageModelRequest, ::AWS::Transcribe::UpdateLanguageModelResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    # Updates an existing custom medical vocabulary with new values. This
    # operation overwrites all existing information with your new values;
    # you cannot append new terms onto an existing custom vocabulary.
    cbor_operation update_medical_vocabulary, "UpdateMedicalVocabulary", ::AWS::Transcribe::UpdateMedicalVocabularyRequest, ::AWS::Transcribe::UpdateMedicalVocabularyResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    # Updates an existing custom vocabulary with new values. This operation
    # overwrites all existing information with your new values; you cannot
    # append new terms onto an existing custom vocabulary.
    #
    # Your custom vocabulary must be in a terminal state (`READY` or
    # `FAILED`) before you can update it. You must include either `Phrases`
    # or `VocabularyFileUri` in your request.
    cbor_operation update_vocabulary, "UpdateVocabulary", ::AWS::Transcribe::UpdateVocabularyRequest, ::AWS::Transcribe::UpdateVocabularyResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    # Updates an existing custom vocabulary filter with a new list of words.
    # The new list you provide overwrites all previous entries; you cannot
    # append new terms onto an existing custom vocabulary filter.
    #
    # You must include either `Words` or `VocabularyFilterFileUri` in your
    # request.
    cbor_operation update_vocabulary_filter, "UpdateVocabularyFilter", ::AWS::Transcribe::UpdateVocabularyFilterRequest, ::AWS::Transcribe::UpdateVocabularyFilterResponse,
      errors: [BadRequestException, ConflictException, InternalFailureException, LimitExceededException, NotFoundException]

    def list_call_analytics_categories_pages(input : ListCallAnalyticsCategoriesRequest) : ::Iterator(ListCallAnalyticsCategoriesResponse)
      Paginators::ListCallAnalyticsCategories.new(self, input)
    end

    define_kwargs_overload(:list_call_analytics_categories_pages, ListCallAnalyticsCategoriesRequest, ::Iterator(ListCallAnalyticsCategoriesResponse))

    def list_call_analytics_categories_each_item(input : ListCallAnalyticsCategoriesRequest) : ::Iterator(CategoryProperties)
      list_call_analytics_categories_pages(input).flat_map do |page|
        page.categories || ::Array(CategoryProperties?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_call_analytics_categories_each_item, ListCallAnalyticsCategoriesRequest, ::Iterator(CategoryProperties))

    def list_call_analytics_jobs_pages(input : ListCallAnalyticsJobsRequest) : ::Iterator(ListCallAnalyticsJobsResponse)
      Paginators::ListCallAnalyticsJobs.new(self, input)
    end

    define_kwargs_overload(:list_call_analytics_jobs_pages, ListCallAnalyticsJobsRequest, ::Iterator(ListCallAnalyticsJobsResponse))

    def list_call_analytics_jobs_each_item(input : ListCallAnalyticsJobsRequest) : ::Iterator(CallAnalyticsJobSummary)
      list_call_analytics_jobs_pages(input).flat_map do |page|
        page.call_analytics_job_summaries || ::Array(CallAnalyticsJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_call_analytics_jobs_each_item, ListCallAnalyticsJobsRequest, ::Iterator(CallAnalyticsJobSummary))

    def list_language_models_pages(input : ListLanguageModelsRequest) : ::Iterator(ListLanguageModelsResponse)
      Paginators::ListLanguageModels.new(self, input)
    end

    define_kwargs_overload(:list_language_models_pages, ListLanguageModelsRequest, ::Iterator(ListLanguageModelsResponse))

    def list_language_models_each_item(input : ListLanguageModelsRequest) : ::Iterator(LanguageModel)
      list_language_models_pages(input).flat_map do |page|
        page.models || ::Array(LanguageModel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_language_models_each_item, ListLanguageModelsRequest, ::Iterator(LanguageModel))

    def list_medical_scribe_jobs_pages(input : ListMedicalScribeJobsRequest) : ::Iterator(ListMedicalScribeJobsResponse)
      Paginators::ListMedicalScribeJobs.new(self, input)
    end

    define_kwargs_overload(:list_medical_scribe_jobs_pages, ListMedicalScribeJobsRequest, ::Iterator(ListMedicalScribeJobsResponse))

    def list_medical_scribe_jobs_each_item(input : ListMedicalScribeJobsRequest) : ::Iterator(MedicalScribeJobSummary)
      list_medical_scribe_jobs_pages(input).flat_map do |page|
        page.medical_scribe_job_summaries || ::Array(MedicalScribeJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_medical_scribe_jobs_each_item, ListMedicalScribeJobsRequest, ::Iterator(MedicalScribeJobSummary))

    def list_medical_transcription_jobs_pages(input : ListMedicalTranscriptionJobsRequest) : ::Iterator(ListMedicalTranscriptionJobsResponse)
      Paginators::ListMedicalTranscriptionJobs.new(self, input)
    end

    define_kwargs_overload(:list_medical_transcription_jobs_pages, ListMedicalTranscriptionJobsRequest, ::Iterator(ListMedicalTranscriptionJobsResponse))

    def list_medical_transcription_jobs_each_item(input : ListMedicalTranscriptionJobsRequest) : ::Iterator(MedicalTranscriptionJobSummary)
      list_medical_transcription_jobs_pages(input).flat_map do |page|
        page.medical_transcription_job_summaries || ::Array(MedicalTranscriptionJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_medical_transcription_jobs_each_item, ListMedicalTranscriptionJobsRequest, ::Iterator(MedicalTranscriptionJobSummary))

    def list_medical_vocabularies_pages(input : ListMedicalVocabulariesRequest) : ::Iterator(ListMedicalVocabulariesResponse)
      Paginators::ListMedicalVocabularies.new(self, input)
    end

    define_kwargs_overload(:list_medical_vocabularies_pages, ListMedicalVocabulariesRequest, ::Iterator(ListMedicalVocabulariesResponse))

    def list_medical_vocabularies_each_item(input : ListMedicalVocabulariesRequest) : ::Iterator(VocabularyInfo)
      list_medical_vocabularies_pages(input).flat_map do |page|
        page.vocabularies || ::Array(VocabularyInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_medical_vocabularies_each_item, ListMedicalVocabulariesRequest, ::Iterator(VocabularyInfo))

    def list_transcription_jobs_pages(input : ListTranscriptionJobsRequest) : ::Iterator(ListTranscriptionJobsResponse)
      Paginators::ListTranscriptionJobs.new(self, input)
    end

    define_kwargs_overload(:list_transcription_jobs_pages, ListTranscriptionJobsRequest, ::Iterator(ListTranscriptionJobsResponse))

    def list_transcription_jobs_each_item(input : ListTranscriptionJobsRequest) : ::Iterator(TranscriptionJobSummary)
      list_transcription_jobs_pages(input).flat_map do |page|
        page.transcription_job_summaries || ::Array(TranscriptionJobSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_transcription_jobs_each_item, ListTranscriptionJobsRequest, ::Iterator(TranscriptionJobSummary))

    def list_vocabularies_pages(input : ListVocabulariesRequest) : ::Iterator(ListVocabulariesResponse)
      Paginators::ListVocabularies.new(self, input)
    end

    define_kwargs_overload(:list_vocabularies_pages, ListVocabulariesRequest, ::Iterator(ListVocabulariesResponse))

    def list_vocabularies_each_item(input : ListVocabulariesRequest) : ::Iterator(VocabularyInfo)
      list_vocabularies_pages(input).flat_map do |page|
        page.vocabularies || ::Array(VocabularyInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vocabularies_each_item, ListVocabulariesRequest, ::Iterator(VocabularyInfo))

    def list_vocabulary_filters_pages(input : ListVocabularyFiltersRequest) : ::Iterator(ListVocabularyFiltersResponse)
      Paginators::ListVocabularyFilters.new(self, input)
    end

    define_kwargs_overload(:list_vocabulary_filters_pages, ListVocabularyFiltersRequest, ::Iterator(ListVocabularyFiltersResponse))

    def list_vocabulary_filters_each_item(input : ListVocabularyFiltersRequest) : ::Iterator(VocabularyFilterInfo)
      list_vocabulary_filters_pages(input).flat_map do |page|
        page.vocabulary_filters || ::Array(VocabularyFilterInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vocabulary_filters_each_item, ListVocabularyFiltersRequest, ::Iterator(VocabularyFilterInfo))

    def wait_until_language_model_completed(input : DescribeLanguageModelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeLanguageModelResponse
      AWS::Waiters.poll(
        waiter_name: "LanguageModelCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 120.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeLanguageModelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_language_model(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.language_model).try(&.model_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.language_model).try(&.model_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(DescribeLanguageModelResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_language_model_completed, DescribeLanguageModelRequest, DescribeLanguageModelResponse)

    def wait_until_call_analytics_job_completed(input : GetCallAnalyticsJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetCallAnalyticsJobResponse
      AWS::Waiters.poll(
        waiter_name: "CallAnalyticsJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetCallAnalyticsJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_call_analytics_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.call_analytics_job).try(&.call_analytics_job_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.call_analytics_job).try(&.call_analytics_job_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetCallAnalyticsJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_call_analytics_job_completed, GetCallAnalyticsJobRequest, GetCallAnalyticsJobResponse)

    def wait_until_medical_scribe_job_completed(input : GetMedicalScribeJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetMedicalScribeJobResponse
      AWS::Waiters.poll(
        waiter_name: "MedicalScribeJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetMedicalScribeJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_medical_scribe_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.medical_scribe_job).try(&.medical_scribe_job_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.medical_scribe_job).try(&.medical_scribe_job_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetMedicalScribeJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_medical_scribe_job_completed, GetMedicalScribeJobRequest, GetMedicalScribeJobResponse)

    def wait_until_medical_transcription_job_completed(input : GetMedicalTranscriptionJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetMedicalTranscriptionJobResponse
      AWS::Waiters.poll(
        waiter_name: "MedicalTranscriptionJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetMedicalTranscriptionJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_medical_transcription_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.medical_transcription_job).try(&.transcription_job_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.medical_transcription_job).try(&.transcription_job_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetMedicalTranscriptionJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_medical_transcription_job_completed, GetMedicalTranscriptionJobRequest, GetMedicalTranscriptionJobResponse)

    def wait_until_medical_vocabulary_ready(input : GetMedicalVocabularyRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetMedicalVocabularyResponse
      AWS::Waiters.poll(
        waiter_name: "MedicalVocabularyReady",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetMedicalVocabularyResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_medical_vocabulary(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.vocabulary_state).try { |__v| __v.to_s == "READY" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.vocabulary_state).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetMedicalVocabularyResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_medical_vocabulary_ready, GetMedicalVocabularyRequest, GetMedicalVocabularyResponse)

    def wait_until_transcription_job_completed(input : GetTranscriptionJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetTranscriptionJobResponse
      AWS::Waiters.poll(
        waiter_name: "TranscriptionJobCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetTranscriptionJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_transcription_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.transcription_job).try(&.transcription_job_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.transcription_job).try(&.transcription_job_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetTranscriptionJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_transcription_job_completed, GetTranscriptionJobRequest, GetTranscriptionJobResponse)

    def wait_until_vocabulary_ready(input : GetVocabularyRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetVocabularyResponse
      AWS::Waiters.poll(
        waiter_name: "VocabularyReady",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 10.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetVocabularyResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_vocabulary(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.vocabulary_state).try { |__v| __v.to_s == "READY" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.vocabulary_state).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetVocabularyResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_vocabulary_ready, GetVocabularyRequest, GetVocabularyResponse)
    OPERATIONS = {
      {name: :create_call_analytics_category, input: CreateCallAnalyticsCategoryRequest, output: CreateCallAnalyticsCategoryResponse, kind: :request},
      {name: :create_language_model, input: CreateLanguageModelRequest, output: CreateLanguageModelResponse, kind: :request},
      {name: :create_medical_vocabulary, input: CreateMedicalVocabularyRequest, output: CreateMedicalVocabularyResponse, kind: :request},
      {name: :create_vocabulary, input: CreateVocabularyRequest, output: CreateVocabularyResponse, kind: :request},
      {name: :create_vocabulary_filter, input: CreateVocabularyFilterRequest, output: CreateVocabularyFilterResponse, kind: :request},
      {name: :delete_call_analytics_category, input: DeleteCallAnalyticsCategoryRequest, output: DeleteCallAnalyticsCategoryResponse, kind: :request},
      {name: :delete_call_analytics_job, input: DeleteCallAnalyticsJobRequest, output: DeleteCallAnalyticsJobResponse, kind: :request},
      {name: :delete_language_model, input: DeleteLanguageModelRequest, output: Nil, kind: :request},
      {name: :delete_medical_scribe_job, input: DeleteMedicalScribeJobRequest, output: Nil, kind: :request},
      {name: :delete_medical_transcription_job, input: DeleteMedicalTranscriptionJobRequest, output: Nil, kind: :request},
      {name: :delete_medical_vocabulary, input: DeleteMedicalVocabularyRequest, output: Nil, kind: :request},
      {name: :delete_transcription_job, input: DeleteTranscriptionJobRequest, output: Nil, kind: :request},
      {name: :delete_vocabulary, input: DeleteVocabularyRequest, output: Nil, kind: :request},
      {name: :delete_vocabulary_filter, input: DeleteVocabularyFilterRequest, output: Nil, kind: :request},
      {name: :describe_language_model, input: DescribeLanguageModelRequest, output: DescribeLanguageModelResponse, kind: :request},
      {name: :get_call_analytics_category, input: GetCallAnalyticsCategoryRequest, output: GetCallAnalyticsCategoryResponse, kind: :request},
      {name: :get_call_analytics_job, input: GetCallAnalyticsJobRequest, output: GetCallAnalyticsJobResponse, kind: :request},
      {name: :get_medical_scribe_job, input: GetMedicalScribeJobRequest, output: GetMedicalScribeJobResponse, kind: :request},
      {name: :get_medical_transcription_job, input: GetMedicalTranscriptionJobRequest, output: GetMedicalTranscriptionJobResponse, kind: :request},
      {name: :get_medical_vocabulary, input: GetMedicalVocabularyRequest, output: GetMedicalVocabularyResponse, kind: :request},
      {name: :get_transcription_job, input: GetTranscriptionJobRequest, output: GetTranscriptionJobResponse, kind: :request},
      {name: :get_vocabulary, input: GetVocabularyRequest, output: GetVocabularyResponse, kind: :request},
      {name: :get_vocabulary_filter, input: GetVocabularyFilterRequest, output: GetVocabularyFilterResponse, kind: :request},
      {name: :list_call_analytics_categories, input: ListCallAnalyticsCategoriesRequest, output: ListCallAnalyticsCategoriesResponse, kind: :request},
      {name: :list_call_analytics_jobs, input: ListCallAnalyticsJobsRequest, output: ListCallAnalyticsJobsResponse, kind: :request},
      {name: :list_language_models, input: ListLanguageModelsRequest, output: ListLanguageModelsResponse, kind: :request},
      {name: :list_medical_scribe_jobs, input: ListMedicalScribeJobsRequest, output: ListMedicalScribeJobsResponse, kind: :request},
      {name: :list_medical_transcription_jobs, input: ListMedicalTranscriptionJobsRequest, output: ListMedicalTranscriptionJobsResponse, kind: :request},
      {name: :list_medical_vocabularies, input: ListMedicalVocabulariesRequest, output: ListMedicalVocabulariesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_transcription_jobs, input: ListTranscriptionJobsRequest, output: ListTranscriptionJobsResponse, kind: :request},
      {name: :list_vocabularies, input: ListVocabulariesRequest, output: ListVocabulariesResponse, kind: :request},
      {name: :list_vocabulary_filters, input: ListVocabularyFiltersRequest, output: ListVocabularyFiltersResponse, kind: :request},
      {name: :start_call_analytics_job, input: StartCallAnalyticsJobRequest, output: StartCallAnalyticsJobResponse, kind: :request},
      {name: :start_medical_scribe_job, input: StartMedicalScribeJobRequest, output: StartMedicalScribeJobResponse, kind: :request},
      {name: :start_medical_transcription_job, input: StartMedicalTranscriptionJobRequest, output: StartMedicalTranscriptionJobResponse, kind: :request},
      {name: :start_transcription_job, input: StartTranscriptionJobRequest, output: StartTranscriptionJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :transcribe_audio, input: TranscribeAudioRequest, output: TranscribeAudioResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_call_analytics_category, input: UpdateCallAnalyticsCategoryRequest, output: UpdateCallAnalyticsCategoryResponse, kind: :request},
      {name: :update_language_model, input: UpdateLanguageModelRequest, output: UpdateLanguageModelResponse, kind: :request},
      {name: :update_medical_vocabulary, input: UpdateMedicalVocabularyRequest, output: UpdateMedicalVocabularyResponse, kind: :request},
      {name: :update_vocabulary, input: UpdateVocabularyRequest, output: UpdateVocabularyResponse, kind: :request},
      {name: :update_vocabulary_filter, input: UpdateVocabularyFilterRequest, output: UpdateVocabularyFilterResponse, kind: :request},
    }
  end
end
