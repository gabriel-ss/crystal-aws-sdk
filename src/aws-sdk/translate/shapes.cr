require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Translate
  # The custom terminology applied to the input text by Amazon Translate for
  # the translated text response. This is optional in the response and will
  # only be present if you specified terminology input in the request.
  # Currently, only one terminology can be applied per TranslateText
  # request.
  class AppliedTerminology
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the custom terminology applied to the input text by Amazon
    # Translate for the translated text response.
    member name : ::String, "Name"

    # The specific terms of the custom terminology applied to the input text
    # by Amazon Translate for the translated text response. A maximum of 250
    # terms will be returned, and the specific terms applied will be the
    # first 250 terms in the source text.
    member terms : ::Array(AWS::Translate::Term), "Terms"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Translate::Brevity, Brevity,
    {On, "ON", ""},
  )

  struct ConcurrentModificationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Another modification is being made. That modification must complete
  # before you can make your change.
  class ConcurrentModificationException < ServiceError
    cbor_error ConcurrentModificationExceptionPayload, message: message
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was a conflict processing the request. Try your request again.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  class CreateParallelDataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A custom name for the parallel data resource in Amazon Translate. You
    # must assign a name that is unique in the account and region.
    member name : ::String, "Name", required: true

    # A custom description for the parallel data resource in Amazon
    # Translate.
    member description : ::String, "Description"

    # **Required.**
    # Specifies the format and S3 location of the parallel data input file.
    member parallel_data_config : AWS::Translate::ParallelDataConfig, "ParallelDataConfig", required: true

    member encryption_key : AWS::Translate::EncryptionKey, "EncryptionKey"

    # **Required.**
    # A unique identifier for the request. This token is automatically
    # generated when you use Amazon Translate through an AWS SDK.
    member client_token : ::String, "ClientToken", required: true

    # Tags to be associated with this resource. A tag is a key-value pair
    # that adds metadata to a resource. Each tag key for the resource must
    # be unique. For more information, see [Tagging your
    # resources](https://docs.aws.amazon.com/translate/latest/dg/tagging.html).
    member tags : ::Array(AWS::Translate::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateParallelDataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The custom name that you assigned to the parallel data resource.
    member name : ::String, "Name"

    # The status of the parallel data resource. When the resource is ready
    # for you to use, the status is `ACTIVE`.
    member status : (AWS::Translate::ParallelDataStatus | ::String), "Status", converter: AWS::Translate::Converters::ParallelDataStatus

    define_shape_methods
  end

  class DeleteParallelDataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the parallel data resource that is being deleted.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteParallelDataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the parallel data resource that is being deleted.
    member name : ::String, "Name"

    # The status of the parallel data deletion.
    member status : (AWS::Translate::ParallelDataStatus | ::String), "Status", converter: AWS::Translate::Converters::ParallelDataStatus

    define_shape_methods
  end

  class DeleteTerminologyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom terminology being deleted.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DescribeTextTranslationJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Translate generated for the job. The
    # StartTextTranslationJob operation returns this identifier in its
    # response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeTextTranslationJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with an asynchronous
    # batch translation job.
    member text_translation_job_properties : AWS::Translate::TextTranslationJobProperties, "TextTranslationJobProperties"

    define_shape_methods
  end

  struct DetectedLanguageLowConfidenceExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # The language code of the auto-detected language from Amazon
    # Comprehend.
    member detected_language_code : ::String, "DetectedLanguageCode"

    define_shape_methods
  end

  # The confidence that Amazon Comprehend accurately detected the source
  # language is low. If a low confidence level is acceptable for your
  # application, you can use the language in the exception to call Amazon
  # Translate again. For more information, see the
  # [DetectDominantLanguage](https://docs.aws.amazon.com/comprehend/latest/dg/API_DetectDominantLanguage.html)
  # operation in the *Amazon Comprehend Developer Guide*.
  class DetectedLanguageLowConfidenceException < ServiceError
    cbor_error DetectedLanguageLowConfidenceExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Translate::Directionality, Directionality,
    {Uni, "UNI", ""},
    {Multi, "MULTI", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Translate::DisplayLanguageCode, DisplayLanguageCode,
    {De, "de", ""},
    {En, "en", ""},
    {Es, "es", ""},
    {Fr, "fr", ""},
    {It, "it", ""},
    {Ja, "ja", ""},
    {Ko, "ko", ""},
    {Pt, "pt", ""},
    {Zh, "zh", ""},
    {ZhTw, "zh-TW", ""},
  )

  # The content and content type of a document.
  class Document
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The `Content`field type is Binary large object (blob). This object
    # contains the document content converted into base64-encoded binary
    # data. If you use one of the AWS SDKs, the SDK performs the
    # Base64-encoding on this field before sending the request.
    member content : ::Bytes, "Content", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # Describes the format of the document. You can specify one of the
    # following:
    #
    # - `text/html` - The input data consists of HTML content. Amazon
    #   Translate translates only the text in the HTML element.
    # - `text/plain` - The input data consists of unformatted text. Amazon
    #   Translate translates every character in the content.
    # - `application/vnd.openxmlformats-officedocument.wordprocessingml.document`
    #   - The input data consists of a Word document (.docx).
    member content_type : ::String, "ContentType", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ">"
    end
  end

  # The encryption key used to encrypt this object.
  class EncryptionKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of encryption key used by Amazon Translate to encrypt this
    # object.
    member type_ : (AWS::Translate::EncryptionKeyType | ::String), "Type", converter: AWS::Translate::Converters::EncryptionKeyType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the encryption key being used to
    # encrypt this object.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Translate::EncryptionKeyType, EncryptionKeyType,
    {Kms, "KMS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Translate::Formality, Formality,
    {Formal, "FORMAL", ""},
    {Informal, "INFORMAL", ""},
  )

  class GetParallelDataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the parallel data resource that is being retrieved.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class GetParallelDataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties of the parallel data resource that is being retrieved.
    member parallel_data_properties : AWS::Translate::ParallelDataProperties, "ParallelDataProperties"

    # The Amazon S3 location of the most recent parallel data input file
    # that was successfully imported into Amazon Translate. The location is
    # returned as a presigned URL that has a 30-minute expiration.
    #
    # **Important:**
    #
    # Amazon Translate doesn't scan all input files for the risk of CSV
    # injection attacks.
    #
    # CSV injection occurs when a .csv or .tsv file is altered so that a
    # record contains malicious code. The record begins with a special
    # character, such as =, +, -, or @. When the file is opened in a
    # spreadsheet program, the program might interpret the record as a
    # formula and run the code within it.
    #
    # Before you download an input file from Amazon S3, ensure that you
    # recognize the file and trust its creator.
    member data_location : AWS::Translate::ParallelDataDataLocation, "DataLocation"

    # The Amazon S3 location of a file that provides any errors or warnings
    # that were produced by your input file. This file was created when
    # Amazon Translate attempted to create a parallel data resource. The
    # location is returned as a presigned URL to that has a 30-minute
    # expiration.
    member auxiliary_data_location : AWS::Translate::ParallelDataDataLocation, "AuxiliaryDataLocation"

    # The Amazon S3 location of a file that provides any errors or warnings
    # that were produced by your input file. This file was created when
    # Amazon Translate attempted to update a parallel data resource. The
    # location is returned as a presigned URL to that has a 30-minute
    # expiration.
    member latest_update_attempt_auxiliary_data_location : AWS::Translate::ParallelDataDataLocation, "LatestUpdateAttemptAuxiliaryDataLocation"

    define_shape_methods
  end

  class GetTerminologyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom terminology being retrieved.
    member name : ::String, "Name", required: true

    # The data format of the custom terminology being retrieved.
    #
    # If you don't specify this parameter, Amazon Translate returns a file
    # with the same format as the file that was imported to create the
    # terminology.
    #
    # If you specify this parameter when you retrieve a multi-directional
    # terminology resource, you must specify the same format as the input
    # file that was imported to create it. Otherwise, Amazon Translate
    # throws an error.
    member terminology_data_format : (AWS::Translate::TerminologyDataFormat | ::String), "TerminologyDataFormat", converter: AWS::Translate::Converters::TerminologyDataFormat

    define_shape_methods
  end

  class GetTerminologyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties of the custom terminology being retrieved.
    member terminology_properties : AWS::Translate::TerminologyProperties, "TerminologyProperties"

    # The Amazon S3 location of the most recent custom terminology input
    # file that was successfully imported into Amazon Translate. The
    # location is returned as a presigned URL that has a 30-minute
    # expiration.
    #
    # **Important:**
    #
    # Amazon Translate doesn't scan all input files for the risk of CSV
    # injection attacks.
    #
    # CSV injection occurs when a .csv or .tsv file is altered so that a
    # record contains malicious code. The record begins with a special
    # character, such as =, +, -, or @. When the file is opened in a
    # spreadsheet program, the program might interpret the record as a
    # formula and run the code within it.
    #
    # Before you download an input file from Amazon S3, ensure that you
    # recognize the file and trust its creator.
    member terminology_data_location : AWS::Translate::TerminologyDataLocation, "TerminologyDataLocation"

    # The Amazon S3 location of a file that provides any errors or warnings
    # that were produced by your input file. This file was created when
    # Amazon Translate attempted to create a terminology resource. The
    # location is returned as a presigned URL to that has a 30-minute
    # expiration.
    member auxiliary_data_location : AWS::Translate::TerminologyDataLocation, "AuxiliaryDataLocation"

    define_shape_methods
  end

  class ImportTerminologyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the custom terminology being imported.
    member name : ::String, "Name", required: true

    # **Required.**
    # The merge strategy of the custom terminology being imported.
    # Currently, only the OVERWRITE merge strategy is supported. In this
    # case, the imported terminology will overwrite an existing terminology
    # of the same name.
    member merge_strategy : (AWS::Translate::MergeStrategy | ::String), "MergeStrategy", converter: AWS::Translate::Converters::MergeStrategy, required: true

    # The description of the custom terminology being imported.
    member description : ::String, "Description"

    # **Required.**
    # The terminology data for the custom terminology being imported.
    member terminology_data : AWS::Translate::TerminologyData, "TerminologyData", required: true

    # The encryption key for the custom terminology being imported.
    member encryption_key : AWS::Translate::EncryptionKey, "EncryptionKey"

    # Tags to be associated with this resource. A tag is a key-value pair
    # that adds metadata to a resource. Each tag key for the resource must
    # be unique. For more information, see [Tagging your
    # resources](https://docs.aws.amazon.com/translate/latest/dg/tagging.html).
    member tags : ::Array(AWS::Translate::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", merge_strategy="
      @merge_strategy.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", terminology_data="
      io << "[REDACTED]"
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class ImportTerminologyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties of the custom terminology being imported.
    member terminology_properties : AWS::Translate::TerminologyProperties, "TerminologyProperties"

    # The Amazon S3 location of a file that provides any errors or warnings
    # that were produced by your input file. This file was created when
    # Amazon Translate attempted to create a terminology resource. The
    # location is returned as a presigned URL to that has a 30 minute
    # expiration.
    member auxiliary_data_location : AWS::Translate::TerminologyDataLocation, "AuxiliaryDataLocation"

    define_shape_methods
  end

  # The input configuration properties for requesting a batch translation
  # job.
  class InputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The URI of the AWS S3 folder that contains the input files. Amazon
    # Translate translates all the files in the folder and all its
    # sub-folders. The folder must be in the same Region as the API endpoint
    # you are calling.
    member s3_uri : ::String, "S3Uri", required: true

    # **Required.**
    # Describes the format of the data that you submit to Amazon Translate
    # as input. You can specify one of the following multipurpose internet
    # mail extension (MIME) types:
    #
    # - `text/html`: The input data consists of one or more HTML files.
    #   Amazon Translate translates only the text that resides in the `html`
    #   element in each file.
    # - `text/plain`: The input data consists of one or more unformatted
    #   text files. Amazon Translate translates every character in this type
    #   of input.
    # - `application/vnd.openxmlformats-officedocument.wordprocessingml.document`:
    #   The input data consists of one or more Word documents (.docx).
    # - `application/vnd.openxmlformats-officedocument.presentationml.presentation`:
    #   The input data consists of one or more PowerPoint Presentation files
    #   (.pptx).
    # - `application/vnd.openxmlformats-officedocument.spreadsheetml.sheet`:
    #   The input data consists of one or more Excel Workbook files (.xlsx).
    # - `application/x-xliff+xml`: The input data consists of one or more
    #   XML Localization Interchange File Format (XLIFF) files (.xlf).
    #   Amazon Translate supports only XLIFF version 1.2.
    #
    # **Important:**
    #
    # If you structure your input data as HTML, ensure that you set this
    # parameter to `text/html`. By doing so, you cut costs by limiting the
    # translation to the contents of the `html` element in each file.
    # Otherwise, if you set this parameter to `text/plain`, your costs will
    # cover the translation of every character.
    member content_type : ::String, "ContentType", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal server error occurred. Retry your request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  struct InvalidFilterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The filter specified for the operation is not valid. Specify a different
  # filter.
  class InvalidFilterException < ServiceError
    cbor_error InvalidFilterExceptionPayload, message: message
  end

  struct InvalidParameterValueExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The value of the parameter is not valid. Review the value of the
  # parameter you are using to correct it, and then retry your operation.
  class InvalidParameterValueException < ServiceError
    cbor_error InvalidParameterValueExceptionPayload, message: message
  end

  struct InvalidRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request that you made is not valid. Check your request to determine
  # why it's not valid and then retry the request.
  class InvalidRequestException < ServiceError
    cbor_error InvalidRequestExceptionPayload, message: message
  end

  # The number of documents successfully and unsuccessfully processed during
  # a translation job.
  class JobDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of documents successfully processed during a translation
    # job.
    member translated_documents_count : ::Int32, "TranslatedDocumentsCount"

    # The number of documents that could not be processed during a
    # translation job.
    member documents_with_errors_count : ::Int32, "DocumentsWithErrorsCount"

    # The number of documents used as input in a translation job.
    member input_documents_count : ::Int32, "InputDocumentsCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Translate::JobStatus, JobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithError, "COMPLETED_WITH_ERROR", ""},
    {Failed, "FAILED", ""},
    {StopRequested, "STOP_REQUESTED", ""},
    {Stopped, "STOPPED", ""},
  )

  # A supported language.
  class Language
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Language name of the supported language.
    member language_name : ::String, "LanguageName", required: true

    # **Required.**
    # Language code for the supported language.
    member language_code : ::String, "LanguageCode", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified limit has been exceeded. Review your request and retry it
  # with a quantity below the stated limit.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListLanguagesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code for the language to use to display the language
    # names in the response. The language code is `en` by default.
    member display_language_code : (AWS::Translate::DisplayLanguageCode | ::String), "DisplayLanguageCode", converter: AWS::Translate::Converters::DisplayLanguageCode

    # Include the NextToken value to fetch the next group of supported
    # languages.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListLanguagesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of supported languages.
    member languages : ::Array(AWS::Translate::Language), "Languages"

    # The language code passed in with the request.
    member display_language_code : (AWS::Translate::DisplayLanguageCode | ::String), "DisplayLanguageCode", converter: AWS::Translate::Converters::DisplayLanguageCode

    # If the response does not include all remaining results, use the
    # NextToken in the next request to fetch the next group of supported
    # languages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListParallelDataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string that specifies the next page of results to return in a
    # paginated response.
    member next_token : ::String, "NextToken"

    # The maximum number of parallel data resources returned for each
    # request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListParallelDataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties of the parallel data resources returned by this
    # request.
    member parallel_data_properties_list : ::Array(AWS::Translate::ParallelDataProperties), "ParallelDataPropertiesList"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the given Amazon Translate resource
    # you are querying.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Tags associated with the Amazon Translate resource being queried. A
    # tag is a key-value pair that adds as a metadata to a resource used by
    # Amazon Translate. For example, a tag with "Sales" as the key might be
    # added to a resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Translate::Tag), "Tags"

    define_shape_methods
  end

  class ListTerminologiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If the result of the request to ListTerminologies was truncated,
    # include the NextToken to fetch the next group of custom terminologies.
    member next_token : ::String, "NextToken"

    # The maximum number of custom terminologies returned per list request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTerminologiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The properties list of the custom terminologies returned on the list
    # request.
    member terminology_properties_list : ::Array(AWS::Translate::TerminologyProperties), "TerminologyPropertiesList"

    # If the response to the ListTerminologies was truncated, the NextToken
    # fetches the next group of custom terminologies.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTextTranslationJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The parameters that specify which batch translation jobs to retrieve.
    # Filters include job name, job status, and submission time. You can
    # only set one filter at a time.
    member filter : AWS::Translate::TextTranslationJobFilter, "Filter"

    # The token to request the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default
    # value is 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTextTranslationJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member text_translation_job_properties_list : ::Array(AWS::Translate::TextTranslationJobProperties), "TextTranslationJobPropertiesList"

    # The token to use to retrieve the next page of results. This value is
    # `null` when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Translate::MergeStrategy, MergeStrategy,
    {Overwrite, "OVERWRITE", ""},
  )

  # The output configuration properties for a batch translation job.
  class OutputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The URI of the S3 folder that contains a translation job's output
    # file. The folder must be in the same Region as the API endpoint that
    # you are calling.
    member s3_uri : ::String, "S3Uri", required: true

    member encryption_key : AWS::Translate::EncryptionKey, "EncryptionKey"

    define_shape_methods
  end

  # Specifies the format and S3 location of the parallel data input file.
  class ParallelDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The URI of the Amazon S3 folder that contains the parallel data input
    # file. The folder must be in the same Region as the API endpoint you
    # are calling.
    member s3_uri : ::String, "S3Uri"

    # The format of the parallel data input file.
    member format : (AWS::Translate::ParallelDataFormat | ::String), "Format", converter: AWS::Translate::Converters::ParallelDataFormat

    define_shape_methods
  end

  # The location of the most recent parallel data input file that was
  # successfully imported into Amazon Translate.
  class ParallelDataDataLocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Describes the repository that contains the parallel data input file.
    member repository_type : ::String, "RepositoryType", required: true

    # **Required.**
    # The Amazon S3 location of the parallel data input file. The location
    # is returned as a presigned URL to that has a 30-minute expiration.
    #
    # **Important:**
    #
    # Amazon Translate doesn't scan all input files for the risk of CSV
    # injection attacks.
    #
    # CSV injection occurs when a .csv or .tsv file is altered so that a
    # record contains malicious code. The record begins with a special
    # character, such as =, +, -, or @. When the file is opened in a
    # spreadsheet program, the program might interpret the record as a
    # formula and run the code within it.
    #
    # Before you download an input file from Amazon S3, ensure that you
    # recognize the file and trust its creator.
    member location : ::String, "Location", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Translate::ParallelDataFormat, ParallelDataFormat,
    {Tsv, "TSV", ""},
    {Csv, "CSV", ""},
    {Tmx, "TMX", ""},
  )

  # The properties of a parallel data resource.
  class ParallelDataProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The custom name assigned to the parallel data resource.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the parallel data resource.
    member arn : ::String, "Arn"

    # The description assigned to the parallel data resource.
    member description : ::String, "Description"

    # The status of the parallel data resource. When the parallel data is
    # ready for you to use, the status is `ACTIVE`.
    member status : (AWS::Translate::ParallelDataStatus | ::String), "Status", converter: AWS::Translate::Converters::ParallelDataStatus

    # The source language of the translations in the parallel data file.
    member source_language_code : ::String, "SourceLanguageCode"

    # The language codes for the target languages available in the parallel
    # data file. All possible target languages are returned as an array.
    member target_language_codes : ::Array(::String), "TargetLanguageCodes"

    # Specifies the format and S3 location of the parallel data input file.
    member parallel_data_config : AWS::Translate::ParallelDataConfig, "ParallelDataConfig"

    # Additional information from Amazon Translate about the parallel data
    # resource.
    member message : ::String, "Message"

    # The number of UTF-8 characters that Amazon Translate imported from the
    # parallel data input file. This number includes only the characters in
    # your translation examples. It does not include characters that are
    # used to format your file. For example, if you provided a Translation
    # Memory Exchange (.tmx) file, this number does not include the tags.
    member imported_data_size : ::Int64, "ImportedDataSize"

    # The number of records successfully imported from the parallel data
    # input file.
    member imported_record_count : ::Int64, "ImportedRecordCount"

    # The number of records unsuccessfully imported from the parallel data
    # input file.
    member failed_record_count : ::Int64, "FailedRecordCount"

    # The number of items in the input file that Amazon Translate skipped
    # when you created or updated the parallel data resource. For example,
    # Amazon Translate skips empty records, empty target texts, and empty
    # lines.
    member skipped_record_count : ::Int64, "SkippedRecordCount"

    member encryption_key : AWS::Translate::EncryptionKey, "EncryptionKey"

    # The time at which the parallel data resource was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the parallel data resource was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the most recent update attempt for the parallel data
    # resource.
    member latest_update_attempt_status : (AWS::Translate::ParallelDataStatus | ::String), "LatestUpdateAttemptStatus", converter: AWS::Translate::Converters::ParallelDataStatus

    # The time that the most recent update was attempted.
    member latest_update_attempt_at : ::Time, "LatestUpdateAttemptAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Translate::ParallelDataStatus, ParallelDataStatus,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Translate::Profanity, Profanity,
    {Mask, "MASK", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource you are looking for has not been found. Review the resource
  # you're looking for and see if a different resource will accomplish your
  # needs before retrying the revised request.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  struct ServiceUnavailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Amazon Translate service is temporarily unavailable. Wait a bit and
  # then retry your request.
  class ServiceUnavailableException < ServiceError
    cbor_error ServiceUnavailableExceptionPayload, message: message
  end

  class StartTextTranslationJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the batch translation job to be performed.
    member job_name : ::String, "JobName"

    # **Required.**
    # Specifies the format and location of the input documents for the
    # translation job.
    member input_data_config : AWS::Translate::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies the S3 folder to which your job output will be saved.
    member output_data_config : AWS::Translate::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an AWS Identity Access and
    # Management (IAM) role that grants Amazon Translate read access to your
    # input data. For more information, see [Identity and access
    # management](https://docs.aws.amazon.com/translate/latest/dg/identity-and-access-management.html).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # **Required.**
    # The language code of the input language. Specify the language if all
    # input documents share the same language. If you don't know the
    # language of the source files, or your input documents contains
    # different source languages, select `auto`. Amazon Translate auto
    # detects the source language for each input document. For a list of
    # supported language codes, see [Supported
    # languages](https://docs.aws.amazon.com/translate/latest/dg/what-is-languages.html).
    member source_language_code : ::String, "SourceLanguageCode", required: true

    # **Required.**
    # The target languages of the translation job. Enter up to 10 language
    # codes. Each input file is translated into each target language.
    #
    # Each language code is 2 or 5 characters long. For a list of language
    # codes, see [Supported
    # languages](https://docs.aws.amazon.com/translate/latest/dg/what-is-languages.html).
    member target_language_codes : ::Array(::String), "TargetLanguageCodes", required: true

    # The name of a custom terminology resource to add to the translation
    # job. This resource lists examples source terms and the desired
    # translation for each term.
    #
    # This parameter accepts only one custom terminology resource.
    #
    # If you specify multiple target languages for the job, translate uses
    # the designated terminology for each requested target language that has
    # an entry for the source term in the terminology file.
    #
    # For a list of available custom terminology resources, use the
    # ListTerminologies operation.
    #
    # For more information, see [Custom
    # terminology](https://docs.aws.amazon.com/translate/latest/dg/how-custom-terminology.html).
    member terminology_names : ::Array(::String), "TerminologyNames"

    # The name of a parallel data resource to add to the translation job.
    # This resource consists of examples that show how you want segments of
    # text to be translated. If you specify multiple target languages for
    # the job, the parallel data file must include translations for all the
    # target languages.
    #
    # When you add parallel data to a translation job, you create an *Active
    # Custom Translation* job.
    #
    # This parameter accepts only one parallel data resource.
    #
    # **Note:**
    #
    # Active Custom Translation jobs are priced at a higher rate than other
    # jobs that don't use parallel data. For more information, see [Amazon
    # Translate pricing](http://aws.amazon.com/translate/pricing/).
    #
    # For a list of available parallel data resources, use the
    # ListParallelData operation.
    #
    # For more information, see [Customizing your translations with parallel
    # data](https://docs.aws.amazon.com/translate/latest/dg/customizing-translations-parallel-data.html).
    member parallel_data_names : ::Array(::String), "ParallelDataNames"

    # **Required.**
    # A unique identifier for the request. This token is generated for you
    # when using the Amazon Translate SDK.
    member client_token : ::String, "ClientToken", required: true

    # Settings to configure your translation output. You can configure the
    # following options:
    #
    # - Brevity: not supported.
    # - Formality: sets the formality level of the output text.
    # - Profanity: masks profane words and phrases in your translation
    #   output.
    member settings : AWS::Translate::TranslationSettings, "Settings"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartTextTranslationJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of a job, use
    # this ID with the DescribeTextTranslationJob operation.
    member job_id : ::String, "JobId"

    # The status of the job. Possible values include:
    #
    # - `SUBMITTED` - The job has been received and is queued for
    #   processing.
    # - `IN_PROGRESS` - Amazon Translate is processing the job.
    # - `COMPLETED` - The job was successfully completed and the output is
    #   available.
    # - `COMPLETED_WITH_ERROR` - The job was completed with errors. The
    #   errors can be analyzed in the job's output.
    # - `FAILED` - The job did not complete. To get details, use the
    #   DescribeTextTranslationJob operation.
    # - `STOP_REQUESTED` - The user who started the job has requested that
    #   it be stopped.
    # - `STOPPED` - The job has been stopped.
    member job_status : (AWS::Translate::JobStatus | ::String), "JobStatus", converter: AWS::Translate::Converters::JobStatus

    define_shape_methods
  end

  class StopTextTranslationJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The job ID of the job to be stopped.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopTextTranslationJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The job ID of the stopped batch translation job.
    member job_id : ::String, "JobId"

    # The status of the designated job. Upon successful completion, the
    # job's status will be `STOPPED`.
    member job_status : (AWS::Translate::JobStatus | ::String), "JobStatus", converter: AWS::Translate::Converters::JobStatus

    define_shape_methods
  end

  # A key-value pair that adds as a metadata to a resource used by Amazon
  # Translate.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The initial part of a key-value pair that forms a tag associated with
    # a given resource.
    member key : ::String, "Key", required: true

    # **Required.**
    # The second part of a key-value pair that forms a tag associated with a
    # given resource.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the given Amazon Translate resource
    # to which you want to associate the tags.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Tags being associated with a specific Amazon Translate resource. There
    # can be a maximum of 50 tags (both existing and pending) associated
    # with a specific resource.
    member tags : ::Array(AWS::Translate::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The term being translated by the custom terminology.
  class Term
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The source text of the term being translated by the custom
    # terminology.
    member source_text : ::String, "SourceText"

    # The target text of the term being translated by the custom
    # terminology.
    member target_text : ::String, "TargetText"

    define_shape_methods
  end

  # The data associated with the custom terminology. For information about
  # the custom terminology file, see [Creating a Custom
  # Terminology](https://docs.aws.amazon.com/translate/latest/dg/creating-custom-terminology.html).
  class TerminologyData
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The file containing the custom terminology data. Your version of the
    # AWS SDK performs a Base64-encoding on this field before sending a
    # request to the AWS service. Users of the SDK should not perform
    # Base64-encoding themselves.
    member file : ::Bytes, "File", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The data format of the custom terminology.
    member format : (AWS::Translate::TerminologyDataFormat | ::String), "Format", converter: AWS::Translate::Converters::TerminologyDataFormat, required: true

    # The directionality of your terminology resource indicates whether it
    # has one source language (uni-directional) or multiple
    # (multi-directional).
    #
    # UNI
    #
    # The terminology resource has one source language (for example, the
    # first column in a CSV file), and all of its other languages are target
    # languages.
    #
    # MULTI
    #
    # Any language in the terminology resource can be the source language or
    # a target language. A single multi-directional terminology resource can
    # be used for jobs that translate different language pairs. For example,
    # if the terminology contains English and Spanish terms, it can be used
    # for jobs that translate English to Spanish and Spanish to English.
    #
    # When you create a custom terminology resource without specifying the
    # directionality, it behaves as uni-directional terminology, although
    # this parameter will have a null value.
    member directionality : (AWS::Translate::Directionality | ::String), "Directionality", converter: AWS::Translate::Converters::Directionality

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " file="
      io << "[REDACTED]"
      io << ", format="
      @format.inspect(io)
      io << ", directionality="
      @directionality.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Translate::TerminologyDataFormat, TerminologyDataFormat,
    {Csv, "CSV", ""},
    {Tmx, "TMX", ""},
    {Tsv, "TSV", ""},
  )

  # The location of the custom terminology data.
  class TerminologyDataLocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The repository type for the custom terminology data.
    member repository_type : ::String, "RepositoryType", required: true

    # **Required.**
    # The Amazon S3 location of the most recent custom terminology input
    # file that was successfully imported into Amazon Translate. The
    # location is returned as a presigned URL that has a 30-minute
    # expiration .
    #
    # **Important:**
    #
    # Amazon Translate doesn't scan all input files for the risk of CSV
    # injection attacks.
    #
    # CSV injection occurs when a .csv or .tsv file is altered so that a
    # record contains malicious code. The record begins with a special
    # character, such as =, +, -, or @. When the file is opened in a
    # spreadsheet program, the program might interpret the record as a
    # formula and run the code within it.
    #
    # Before you download an input file from Amazon S3, ensure that you
    # recognize the file and trust its creator.
    member location : ::String, "Location", required: true

    define_shape_methods
  end

  # The properties of the custom terminology.
  class TerminologyProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the custom terminology.
    member name : ::String, "Name"

    # The description of the custom terminology properties.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the custom terminology.
    member arn : ::String, "Arn"

    # The language code for the source text of the translation request for
    # which the custom terminology is being used.
    member source_language_code : ::String, "SourceLanguageCode"

    # The language codes for the target languages available with the custom
    # terminology resource. All possible target languages are returned in
    # array.
    member target_language_codes : ::Array(::String), "TargetLanguageCodes"

    # The encryption key for the custom terminology.
    member encryption_key : AWS::Translate::EncryptionKey, "EncryptionKey"

    # The size of the file used when importing a custom terminology.
    member size_bytes : ::Int32, "SizeBytes"

    # The number of terms included in the custom terminology.
    member term_count : ::Int32, "TermCount"

    # The time at which the custom terminology was created, based on the
    # timestamp.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the custom terminology was last update, based on the
    # timestamp.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The directionality of your terminology resource indicates whether it
    # has one source language (uni-directional) or multiple
    # (multi-directional).
    #
    # UNI
    #
    # The terminology resource has one source language (the first column in
    # a CSV file), and all of its other languages are target languages.
    #
    # MULTI
    #
    # Any language in the terminology resource can be the source language.
    member directionality : (AWS::Translate::Directionality | ::String), "Directionality", converter: AWS::Translate::Converters::Directionality

    # Additional information from Amazon Translate about the terminology
    # resource.
    member message : ::String, "Message"

    # The number of terms in the input file that Amazon Translate skipped
    # when you created or updated the terminology resource.
    member skipped_term_count : ::Int32, "SkippedTermCount"

    # The format of the custom terminology input file.
    member format : (AWS::Translate::TerminologyDataFormat | ::String), "Format", converter: AWS::Translate::Converters::TerminologyDataFormat

    define_shape_methods
  end

  struct TextSizeLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The size of the text you submitted exceeds the size limit. Reduce the
  # size of the text or use a smaller document and then retry your request.
  class TextSizeLimitExceededException < ServiceError
    cbor_error TextSizeLimitExceededExceptionPayload, message: message
  end

  # Provides information for filtering a list of translation jobs. For more
  # information, see ListTextTranslationJobs.
  class TextTranslationJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the list of jobs by name.
    member job_name : ::String, "JobName"

    # Filters the list of jobs based by job status.
    member job_status : (AWS::Translate::JobStatus | ::String), "JobStatus", converter: AWS::Translate::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing and returns only the jobs submitted before the
    # specified time. Jobs are returned in ascending order, oldest to
    # newest.
    member submitted_before_time : ::Time, "SubmittedBeforeTime", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing and returns only the jobs submitted after the specified
    # time. Jobs are returned in descending order, newest to oldest.
    member submitted_after_time : ::Time, "SubmittedAfterTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about a translation job.
  class TextTranslationJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the translation job.
    member job_id : ::String, "JobId"

    # The user-defined name of the translation job.
    member job_name : ::String, "JobName"

    # The status of the translation job.
    member job_status : (AWS::Translate::JobStatus | ::String), "JobStatus", converter: AWS::Translate::Converters::JobStatus

    # The number of documents successfully and unsuccessfully processed
    # during the translation job.
    member job_details : AWS::Translate::JobDetails, "JobDetails"

    # The language code of the language of the source text. The language
    # must be a language supported by Amazon Translate.
    member source_language_code : ::String, "SourceLanguageCode"

    # The language code of the language of the target text. The language
    # must be a language supported by Amazon Translate.
    member target_language_codes : ::Array(::String), "TargetLanguageCodes"

    # A list containing the names of the terminologies applied to a
    # translation job. Only one terminology can be applied per
    # StartTextTranslationJob request at this time.
    member terminology_names : ::Array(::String), "TerminologyNames"

    # A list containing the names of the parallel data resources applied to
    # the translation job.
    member parallel_data_names : ::Array(::String), "ParallelDataNames"

    # An explanation of any errors that may have occurred during the
    # translation job.
    member message : ::String, "Message"

    # The time at which the translation job was submitted.
    member submitted_time : ::Time, "SubmittedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the translation job ended.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The input configuration properties that were specified when the job
    # was requested.
    member input_data_config : AWS::Translate::InputDataConfig, "InputDataConfig"

    # The output configuration properties that were specified when the job
    # was requested.
    member output_data_config : AWS::Translate::OutputDataConfig, "OutputDataConfig"

    # The Amazon Resource Name (ARN) of an AWS Identity Access and
    # Management (IAM) role that granted Amazon Translate read access to the
    # job's input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Settings that modify the translation output.
    member settings : AWS::Translate::TranslationSettings, "Settings"

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have made too many requests within a short period of time. Wait for
  # a short time and then try your request again.
  class TooManyRequestsException < ServiceError
    cbor_error TooManyRequestsExceptionPayload, message: message
  end

  struct TooManyTagsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  # You have added too many tags to this resource. The maximum is 50 tags.
  class TooManyTagsException < ServiceError
    cbor_error TooManyTagsExceptionPayload, message: message
  end

  class TranslateDocumentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The content and content type for the document to be translated. The
    # document size must not exceed 100 KB.
    member document : AWS::Translate::Document, "Document", required: true

    # The name of a terminology list file to add to the translation job.
    # This file provides source terms and the desired translation for each
    # term. A terminology list can contain a maximum of 256 terms. You can
    # use one custom terminology resource in your translation request.
    #
    # Use the ListTerminologies operation to get the available terminology
    # lists.
    #
    # For more information about custom terminology lists, see [Custom
    # terminology](https://docs.aws.amazon.com/translate/latest/dg/how-custom-terminology.html).
    member terminology_names : ::Array(::String), "TerminologyNames"

    # **Required.**
    # The language code for the language of the source text. For a list of
    # supported language codes, see [Supported
    # languages](https://docs.aws.amazon.com/translate/latest/dg/what-is-languages.html).
    #
    # To have Amazon Translate determine the source language of your text,
    # you can specify `auto` in the `SourceLanguageCode` field. If you
    # specify `auto`, Amazon Translate will call [Amazon
    # Comprehend](https://docs.aws.amazon.com/comprehend/latest/dg/comprehend-general.html)
    # to determine the source language.
    #
    # **Note:**
    #
    # If you specify `auto`, you must send the `TranslateDocument` request
    # in a region that supports Amazon Comprehend. Otherwise, the request
    # returns an error indicating that autodetect is not supported.
    member source_language_code : ::String, "SourceLanguageCode", required: true

    # **Required.**
    # The language code requested for the translated document. For a list of
    # supported language codes, see [Supported
    # languages](https://docs.aws.amazon.com/translate/latest/dg/what-is-languages.html).
    member target_language_code : ::String, "TargetLanguageCode", required: true

    # Settings to configure your translation output. You can configure the
    # following options:
    #
    # - Brevity: not supported.
    # - Formality: sets the formality level of the output text.
    # - Profanity: masks profane words and phrases in your translation
    #   output.
    member settings : AWS::Translate::TranslationSettings, "Settings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document="
      io << "[REDACTED]"
      io << ", terminology_names="
      @terminology_names.inspect(io)
      io << ", source_language_code="
      @source_language_code.inspect(io)
      io << ", target_language_code="
      @target_language_code.inspect(io)
      io << ", settings="
      @settings.inspect(io)
      io << ">"
    end
  end

  class TranslateDocumentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The document containing the translated content. The document format
    # matches the source document format.
    member translated_document : AWS::Translate::TranslatedDocument, "TranslatedDocument", required: true

    # **Required.**
    # The language code of the source document.
    member source_language_code : ::String, "SourceLanguageCode", required: true

    # **Required.**
    # The language code of the translated document.
    member target_language_code : ::String, "TargetLanguageCode", required: true

    # The names of the custom terminologies applied to the input text by
    # Amazon Translate to produce the translated text document.
    member applied_terminologies : ::Array(AWS::Translate::AppliedTerminology), "AppliedTerminologies"

    member applied_settings : AWS::Translate::TranslationSettings, "AppliedSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " translated_document="
      io << "[REDACTED]"
      io << ", source_language_code="
      @source_language_code.inspect(io)
      io << ", target_language_code="
      @target_language_code.inspect(io)
      io << ", applied_terminologies="
      @applied_terminologies.inspect(io)
      io << ", applied_settings="
      @applied_settings.inspect(io)
      io << ">"
    end
  end

  class TranslateTextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The text to translate. The text string can be a maximum of 10,000
    # bytes long. Depending on your character set, this may be fewer than
    # 10,000 characters.
    member text : ::String, "Text", required: true

    # The name of a terminology list file to add to the translation job.
    # This file provides source terms and the desired translation for each
    # term. A terminology list can contain a maximum of 256 terms. You can
    # use one custom terminology resource in your translation request.
    #
    # Use the ListTerminologies operation to get the available terminology
    # lists.
    #
    # For more information about custom terminology lists, see [Custom
    # terminology](https://docs.aws.amazon.com/translate/latest/dg/how-custom-terminology.html).
    member terminology_names : ::Array(::String), "TerminologyNames"

    # **Required.**
    # The language code for the language of the source text. For a list of
    # language codes, see [Supported
    # languages](https://docs.aws.amazon.com/translate/latest/dg/what-is-languages.html).
    #
    # To have Amazon Translate determine the source language of your text,
    # you can specify `auto` in the `SourceLanguageCode` field. If you
    # specify `auto`, Amazon Translate will call [Amazon
    # Comprehend](https://docs.aws.amazon.com/comprehend/latest/dg/comprehend-general.html)
    # to determine the source language.
    #
    # **Note:**
    #
    # If you specify `auto`, you must send the `TranslateText` request in a
    # region that supports Amazon Comprehend. Otherwise, the request returns
    # an error indicating that autodetect is not supported.
    member source_language_code : ::String, "SourceLanguageCode", required: true

    # **Required.**
    # The language code requested for the language of the target text. For a
    # list of language codes, see [Supported
    # languages](https://docs.aws.amazon.com/translate/latest/dg/what-is-languages.html).
    member target_language_code : ::String, "TargetLanguageCode", required: true

    # Settings to configure your translation output. You can configure the
    # following options:
    #
    # - Brevity: reduces the length of the translated output for most
    #   translations.
    # - Formality: sets the formality level of the output text.
    # - Profanity: masks profane words and phrases in your translation
    #   output.
    member settings : AWS::Translate::TranslationSettings, "Settings"

    define_shape_methods
  end

  class TranslateTextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The translated text.
    member translated_text : ::String, "TranslatedText", required: true

    # **Required.**
    # The language code for the language of the source text.
    member source_language_code : ::String, "SourceLanguageCode", required: true

    # **Required.**
    # The language code for the language of the target text.
    member target_language_code : ::String, "TargetLanguageCode", required: true

    # The names of the custom terminologies applied to the input text by
    # Amazon Translate for the translated text response.
    member applied_terminologies : ::Array(AWS::Translate::AppliedTerminology), "AppliedTerminologies"

    # Optional settings that modify the translation output.
    member applied_settings : AWS::Translate::TranslationSettings, "AppliedSettings"

    define_shape_methods
  end

  # The translated content.
  class TranslatedDocument
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The document containing the translated content.
    member content : ::Bytes, "Content", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Settings to configure your translation output. You can configure the
  # following options:
  #
  # - Brevity: reduces the length of the translation output for most
  #   translations. Available for `TranslateText` only.
  # - Formality: sets the formality level of the translation output.
  # - Profanity: masks profane words and phrases in the translation output.
  class TranslationSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # You can specify the desired level of formality for translations to
    # supported target languages. The formality setting controls the level
    # of formal language usage (also known as
    # [register](https://en.wikipedia.org/wiki/Register_(sociolinguistics)))
    # in the translation output. You can set the value to informal or
    # formal. If you don't specify a value for formality, or if the target
    # language doesn't support formality, the translation will ignore the
    # formality setting.
    #
    # If you specify multiple target languages for the job, translate
    # ignores the formality setting for any unsupported target language.
    #
    # For a list of target languages that support formality, see [Supported
    # languages](https://docs.aws.amazon.com/translate/latest/dg/customizing-translations-formality.html#customizing-translations-formality-languages)
    # in the Amazon Translate Developer Guide.
    member formality : (AWS::Translate::Formality | ::String), "Formality", converter: AWS::Translate::Converters::Formality

    # You can enable the profanity setting if you want to mask profane words
    # and phrases in your translation output.
    #
    # To mask profane words and phrases, Amazon Translate replaces them with
    # the grawlix string “?$#@$“. This 5-character sequence is used for
    # each profane word or phrase, regardless of the length or number of
    # words.
    #
    # Amazon Translate doesn't detect profanity in all of its supported
    # languages. For languages that don't support profanity detection, see
    # [Unsupported
    # languages](https://docs.aws.amazon.com/translate/latest/dg/customizing-translations-profanity.html#customizing-translations-profanity-languages)
    # in the Amazon Translate Developer Guide.
    #
    # If you specify multiple target languages for the job, all the target
    # languages must support profanity masking. If any of the target
    # languages don't support profanity masking, the translation job won't
    # mask profanity for any target language.
    member profanity : (AWS::Translate::Profanity | ::String), "Profanity", converter: AWS::Translate::Converters::Profanity

    # When you turn on brevity, Amazon Translate reduces the length of the
    # translation output for most translations (when compared with the same
    # translation with brevity turned off). By default, brevity is turned
    # off.
    #
    # If you turn on brevity for a translation request with an unsupported
    # language pair, the translation proceeds with the brevity setting
    # turned off.
    #
    # For the language pairs that brevity supports, see [Using
    # brevity](https://docs.aws.amazon.com/translate/latest/dg/customizing-translations-brevity)
    # in the Amazon Translate Developer Guide.
    member brevity : (AWS::Translate::Brevity | ::String), "Brevity", converter: AWS::Translate::Converters::Brevity

    define_shape_methods
  end

  struct UnsupportedDisplayLanguageCodeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # Language code passed in with the request.
    member display_language_code : ::String, "DisplayLanguageCode"

    define_shape_methods
  end

  # Requested display language code is not supported.
  class UnsupportedDisplayLanguageCodeException < ServiceError
    cbor_error UnsupportedDisplayLanguageCodeExceptionPayload, message: message
  end

  struct UnsupportedLanguagePairExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    # The language code for the language of the input text.
    member source_language_code : ::String, "SourceLanguageCode"

    # The language code for the language of the translated text.
    member target_language_code : ::String, "TargetLanguageCode"

    define_shape_methods
  end

  # Amazon Translate does not support translation from the language of the
  # source text into the requested target language. For more information,
  # see [Supported
  # languages](https://docs.aws.amazon.com/translate/latest/dg/what-is-languages.html).
  class UnsupportedLanguagePairException < ServiceError
    cbor_error UnsupportedLanguagePairExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the given Amazon Translate resource
    # from which you want to remove the tags.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The initial part of a key-value pair that forms a tag being removed
    # from a given resource. Keys must be unique and cannot be duplicated
    # for a particular resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateParallelDataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the parallel data resource being updated.
    member name : ::String, "Name", required: true

    # A custom description for the parallel data resource in Amazon
    # Translate.
    member description : ::String, "Description"

    # **Required.**
    # Specifies the format and S3 location of the parallel data input file.
    member parallel_data_config : AWS::Translate::ParallelDataConfig, "ParallelDataConfig", required: true

    # **Required.**
    # A unique identifier for the request. This token is automatically
    # generated when you use Amazon Translate through an AWS SDK.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateParallelDataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the parallel data resource being updated.
    member name : ::String, "Name"

    # The status of the parallel data resource that you are attempting to
    # update. Your update request is accepted only if this status is either
    # `ACTIVE` or `FAILED`.
    member status : (AWS::Translate::ParallelDataStatus | ::String), "Status", converter: AWS::Translate::Converters::ParallelDataStatus

    # The status of the parallel data update attempt. When the updated
    # parallel data resource is ready for you to use, the status is
    # `ACTIVE`.
    member latest_update_attempt_status : (AWS::Translate::ParallelDataStatus | ::String), "LatestUpdateAttemptStatus", converter: AWS::Translate::Converters::ParallelDataStatus

    # The time that the most recent update was attempted.
    member latest_update_attempt_at : ::Time, "LatestUpdateAttemptAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end
end
