require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Comprehend
  ::AWS::Core.define_aws_enum(::AWS::Comprehend::AugmentedManifestsDocumentTypeFormat, AugmentedManifestsDocumentTypeFormat,
    {PlainTextDocument, "PLAIN_TEXT_DOCUMENT", ""},
    {SemiStructuredDocument, "SEMI_STRUCTURED_DOCUMENT", ""},
  )

  # An augmented manifest file that provides training data for your custom
  # model. An augmented manifest file is a labeled dataset that is produced
  # by Amazon SageMaker Ground Truth.
  class AugmentedManifestsListItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 location of the augmented manifest file.
    member s3_uri : ::String, "S3Uri", required: true

    # **Required.**
    # The JSON attribute that contains the annotations for your training
    # documents. The number of attribute names that you specify depends on
    # whether your augmented manifest file is the output of a single
    # labeling job or a chained labeling job.
    #
    # If your file is the output of a single labeling job, specify the
    # LabelAttributeName key that was used when the job was created in
    # Ground Truth.
    #
    # If your file is the output of a chained labeling job, specify the
    # LabelAttributeName key for one or more jobs in the chain. Each
    # LabelAttributeName key provides the annotations from an individual
    # job.
    member attribute_names : ::Array(::String), "AttributeNames", required: true

    # The purpose of the data you've provided in the augmented manifest. You
    # can either train or test this data. If you don't specify, the default
    # is train.
    #
    # TRAIN - all of the documents in the manifest will be used for
    # training. If no test documents are provided, Amazon Comprehend will
    # automatically reserve a portion of the training documents for testing.
    #
    # TEST - all of the documents in the manifest will be used for testing.
    member split : (AWS::Comprehend::Split | ::String), "Split", converter: AWS::Comprehend::Converters::Split

    # The S3 prefix to the annotation files that are referred in the
    # augmented manifest file.
    member annotation_data_s3_uri : ::String, "AnnotationDataS3Uri"

    # The S3 prefix to the source files (PDFs) that are referred to in the
    # augmented manifest file.
    member source_documents_s3_uri : ::String, "SourceDocumentsS3Uri"

    # The type of augmented manifest. PlainTextDocument or
    # SemiStructuredDocument. If you don't specify, the default is
    # PlainTextDocument.
    #
    # - `PLAIN_TEXT_DOCUMENT` A document type that represents any unicode
    #   text that is encoded in UTF-8.
    # - `SEMI_STRUCTURED_DOCUMENT` A document type with positional and
    #   structural context, like a PDF. For training with Amazon Comprehend,
    #   only PDFs are supported. For inference, Amazon Comprehend support
    #   PDFs, DOCX and TXT.
    member document_type : (AWS::Comprehend::AugmentedManifestsDocumentTypeFormat | ::String), "DocumentType", converter: AWS::Comprehend::Converters::AugmentedManifestsDocumentTypeFormat

    define_shape_methods
  end

  # The result of calling the operation. The operation returns one object
  # for each document that is successfully processed by the operation.
  class BatchDetectDominantLanguageItemResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The zero-based index of the document in the input list.
    member index : ::Int32, "Index"

    # One or more DominantLanguage objects describing the dominant languages
    # in the document.
    member languages : ::Array(AWS::Comprehend::DominantLanguage), "Languages"

    define_shape_methods
  end

  class BatchDetectDominantLanguageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list containing the UTF-8 encoded text of the input documents. The
    # list can contain a maximum of 25 documents. Each document should
    # contain at least 20 characters. The maximum size of each document is 5
    # KB.
    member text_list : ::Array(::String), "TextList", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchDetectDominantLanguageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of objects containing the results of the operation. The results
    # are sorted in ascending order by the `Index` field and match the order
    # of the documents in the input list. If all of the documents contain an
    # error, the `ResultList` is empty.
    member result_list : ::Array(AWS::Comprehend::BatchDetectDominantLanguageItemResult), "ResultList", required: true

    # **Required.**
    # A list containing one object for each document that contained an
    # error. The results are sorted in ascending order by the `Index` field
    # and match the order of the documents in the input list. If there are
    # no errors in the batch, the `ErrorList` is empty.
    member error_list : ::Array(AWS::Comprehend::BatchItemError), "ErrorList", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result_list="
      io << "[REDACTED]"
      io << ", error_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The result of calling the operation. The operation returns one object
  # for each document that is successfully processed by the operation.
  class BatchDetectEntitiesItemResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The zero-based index of the document in the input list.
    member index : ::Int32, "Index"

    # One or more Entity objects, one for each entity detected in the
    # document.
    member entities : ::Array(AWS::Comprehend::Entity), "Entities"

    define_shape_methods
  end

  class BatchDetectEntitiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list containing the UTF-8 encoded text of the input documents. The
    # list can contain a maximum of 25 documents. The maximum size of each
    # document is 5 KB.
    member text_list : ::Array(::String), "TextList", required: true

    # **Required.**
    # The language of the input documents. You can specify any of the
    # primary languages supported by Amazon Comprehend. All documents must
    # be in the same language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_list="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ">"
    end
  end

  class BatchDetectEntitiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of objects containing the results of the operation. The results
    # are sorted in ascending order by the `Index` field and match the order
    # of the documents in the input list. If all of the documents contain an
    # error, the `ResultList` is empty.
    member result_list : ::Array(AWS::Comprehend::BatchDetectEntitiesItemResult), "ResultList", required: true

    # **Required.**
    # A list containing one object for each document that contained an
    # error. The results are sorted in ascending order by the `Index` field
    # and match the order of the documents in the input list. If there are
    # no errors in the batch, the `ErrorList` is empty.
    member error_list : ::Array(AWS::Comprehend::BatchItemError), "ErrorList", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result_list="
      io << "[REDACTED]"
      io << ", error_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The result of calling the operation. The operation returns one object
  # for each document that is successfully processed by the operation.
  class BatchDetectKeyPhrasesItemResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The zero-based index of the document in the input list.
    member index : ::Int32, "Index"

    # One or more KeyPhrase objects, one for each key phrase detected in the
    # document.
    member key_phrases : ::Array(AWS::Comprehend::KeyPhrase), "KeyPhrases"

    define_shape_methods
  end

  class BatchDetectKeyPhrasesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list containing the UTF-8 encoded text of the input documents. The
    # list can contain a maximum of 25 documents. The maximum size of each
    # document is 5 KB.
    member text_list : ::Array(::String), "TextList", required: true

    # **Required.**
    # The language of the input documents. You can specify any of the
    # primary languages supported by Amazon Comprehend. All documents must
    # be in the same language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_list="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ">"
    end
  end

  class BatchDetectKeyPhrasesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of objects containing the results of the operation. The results
    # are sorted in ascending order by the `Index` field and match the order
    # of the documents in the input list. If all of the documents contain an
    # error, the `ResultList` is empty.
    member result_list : ::Array(AWS::Comprehend::BatchDetectKeyPhrasesItemResult), "ResultList", required: true

    # **Required.**
    # A list containing one object for each document that contained an
    # error. The results are sorted in ascending order by the `Index` field
    # and match the order of the documents in the input list. If there are
    # no errors in the batch, the `ErrorList` is empty.
    member error_list : ::Array(AWS::Comprehend::BatchItemError), "ErrorList", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result_list="
      io << "[REDACTED]"
      io << ", error_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The result of calling the operation. The operation returns one object
  # for each document that is successfully processed by the operation.
  class BatchDetectSentimentItemResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The zero-based index of the document in the input list.
    member index : ::Int32, "Index"

    # The sentiment detected in the document.
    member sentiment : (AWS::Comprehend::SentimentType | ::String), "Sentiment", converter: AWS::Comprehend::Converters::SentimentType

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # its sentiment detection.
    member sentiment_score : AWS::Comprehend::SentimentScore, "SentimentScore"

    define_shape_methods
  end

  class BatchDetectSentimentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list containing the UTF-8 encoded text of the input documents. The
    # list can contain a maximum of 25 documents. The maximum size of each
    # document is 5 KB.
    member text_list : ::Array(::String), "TextList", required: true

    # **Required.**
    # The language of the input documents. You can specify any of the
    # primary languages supported by Amazon Comprehend. All documents must
    # be in the same language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_list="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ">"
    end
  end

  class BatchDetectSentimentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of objects containing the results of the operation. The results
    # are sorted in ascending order by the `Index` field and match the order
    # of the documents in the input list. If all of the documents contain an
    # error, the `ResultList` is empty.
    member result_list : ::Array(AWS::Comprehend::BatchDetectSentimentItemResult), "ResultList", required: true

    # **Required.**
    # A list containing one object for each document that contained an
    # error. The results are sorted in ascending order by the `Index` field
    # and match the order of the documents in the input list. If there are
    # no errors in the batch, the `ErrorList` is empty.
    member error_list : ::Array(AWS::Comprehend::BatchItemError), "ErrorList", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result_list="
      io << "[REDACTED]"
      io << ", error_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The result of calling the operation. The operation returns one object
  # that is successfully processed by the operation.
  class BatchDetectSyntaxItemResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The zero-based index of the document in the input list.
    member index : ::Int32, "Index"

    # The syntax tokens for the words in the document, one token for each
    # word.
    member syntax_tokens : ::Array(AWS::Comprehend::SyntaxToken), "SyntaxTokens"

    define_shape_methods
  end

  class BatchDetectSyntaxRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list containing the UTF-8 encoded text of the input documents. The
    # list can contain a maximum of 25 documents. The maximum size for each
    # document is 5 KB.
    member text_list : ::Array(::String), "TextList", required: true

    # **Required.**
    # The language of the input documents. You can specify any of the
    # following languages supported by Amazon Comprehend: German ("de"),
    # English ("en"), Spanish ("es"), French ("fr"), Italian ("it"), or
    # Portuguese ("pt"). All documents must be in the same language.
    member language_code : (AWS::Comprehend::SyntaxLanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::SyntaxLanguageCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_list="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ">"
    end
  end

  class BatchDetectSyntaxResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of objects containing the results of the operation. The results
    # are sorted in ascending order by the `Index` field and match the order
    # of the documents in the input list. If all of the documents contain an
    # error, the `ResultList` is empty.
    member result_list : ::Array(AWS::Comprehend::BatchDetectSyntaxItemResult), "ResultList", required: true

    # **Required.**
    # A list containing one object for each document that contained an
    # error. The results are sorted in ascending order by the `Index` field
    # and match the order of the documents in the input list. If there are
    # no errors in the batch, the `ErrorList` is empty.
    member error_list : ::Array(AWS::Comprehend::BatchItemError), "ErrorList", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result_list="
      io << "[REDACTED]"
      io << ", error_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Analysis results for one of the documents in the batch.
  class BatchDetectTargetedSentimentItemResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The zero-based index of this result in the input list.
    member index : ::Int32, "Index"

    # An array of targeted sentiment entities.
    member entities : ::Array(AWS::Comprehend::TargetedSentimentEntity), "Entities"

    define_shape_methods
  end

  class BatchDetectTargetedSentimentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list containing the UTF-8 encoded text of the input documents. The
    # list can contain a maximum of 25 documents. The maximum size of each
    # document is 5 KB.
    member text_list : ::Array(::String), "TextList", required: true

    # **Required.**
    # The language of the input documents. Currently, English is the only
    # supported language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_list="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ">"
    end
  end

  class BatchDetectTargetedSentimentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of objects containing the results of the operation. The results
    # are sorted in ascending order by the `Index` field and match the order
    # of the documents in the input list. If all of the documents contain an
    # error, the `ResultList` is empty.
    member result_list : ::Array(AWS::Comprehend::BatchDetectTargetedSentimentItemResult), "ResultList", required: true

    # **Required.**
    # List of errors that the operation can return.
    member error_list : ::Array(AWS::Comprehend::BatchItemError), "ErrorList", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " result_list="
      io << "[REDACTED]"
      io << ", error_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes an error that occurred while processing a document in a batch.
  # The operation returns on `BatchItemError` object for each document that
  # contained an error.
  class BatchItemError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The zero-based index of the document in the input list.
    member index : ::Int32, "Index"

    # The numeric error code of the error.
    member error_code : ::String, "ErrorCode"

    # A text description of the error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  struct BatchSizeLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of documents in the request exceeds the limit of 25. Try your
  # request again with fewer documents.
  class BatchSizeLimitExceededException < ServiceError
    cbor_error BatchSizeLimitExceededExceptionPayload, message: message
  end

  # Information about each word or line of text in the input document.
  #
  # For additional information, see
  # [Block](https://docs.aws.amazon.com/textract/latest/dg/API_Block.html)
  # in the Amazon Textract API reference.
  class Block
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique identifier for the block.
    member id : ::String, "Id"

    # The block represents a line of text or one word of text.
    #
    # - WORD - A word that's detected on a document page. A word is one or
    #   more ISO basic Latin script characters that aren't separated by
    #   spaces.
    # - LINE - A string of tab-delimited, contiguous words that are detected
    #   on a document page
    member block_type : (AWS::Comprehend::BlockType | ::String), "BlockType", converter: AWS::Comprehend::Converters::BlockType

    # The word or line of text extracted from the block.
    member text : ::String, "Text"

    # Page number where the block appears.
    member page : ::Int32, "Page"

    # Co-ordinates of the rectangle or polygon that contains the text.
    member geometry : AWS::Comprehend::Geometry, "Geometry"

    # A list of child blocks of the current block. For example, a LINE
    # object has child blocks for each WORD block that's part of the line of
    # text.
    member relationships : ::Array(AWS::Comprehend::RelationshipsListItem), "Relationships"

    define_shape_methods
  end

  # A reference to a block.
  class BlockReference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique identifier for the block.
    member block_id : ::String, "BlockId"

    # Offset of the start of the block within its parent block.
    member begin_offset : ::Int32, "BeginOffset"

    # Offset of the end of the block within its parent block.
    member end_offset : ::Int32, "EndOffset"

    # List of child blocks within this block.
    member child_blocks : ::Array(AWS::Comprehend::ChildBlock), "ChildBlocks"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::BlockType, BlockType,
    {Line, "LINE", ""},
    {Word, "WORD", ""},
  )

  # The bounding box around the detected page or around an element on a
  # document page. The left (x-coordinate) and top (y-coordinate) are
  # coordinates that represent the top and left sides of the bounding box.
  # Note that the upper-left corner of the image is the origin (0,0).
  #
  # For additional information, see
  # [BoundingBox](https://docs.aws.amazon.com/textract/latest/dg/API_BoundingBox.html)
  # in the Amazon Textract API reference.
  class BoundingBox
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The height of the bounding box as a ratio of the overall document page
    # height.
    member height : ::Float32, "Height", converter: AWS::JSON::Float32Converter

    # The left coordinate of the bounding box as a ratio of overall document
    # page width.
    member left : ::Float32, "Left", converter: AWS::JSON::Float32Converter

    # The top coordinate of the bounding box as a ratio of overall document
    # page height.
    member top : ::Float32, "Top", converter: AWS::JSON::Float32Converter

    # The width of the bounding box as a ratio of the overall document page
    # width.
    member width : ::Float32, "Width", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Nested block contained within a block.
  class ChildBlock
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique identifier for the child block.
    member child_block_id : ::String, "ChildBlockId"

    # Offset of the start of the child block within its parent block.
    member begin_offset : ::Int32, "BeginOffset"

    # Offset of the end of the child block within its parent block.
    member end_offset : ::Int32, "EndOffset"

    define_shape_methods
  end

  # Describes the result metrics for the test data associated with an
  # documentation classifier.
  class ClassifierEvaluationMetrics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The fraction of the labels that were correct recognized. It is
    # computed by dividing the number of labels in the test documents that
    # were correctly recognized by the total number of labels in the test
    # documents.
    member accuracy : ::Float64, "Accuracy", converter: AWS::JSON::Float64Converter

    # A measure of the usefulness of the classifier results in the test
    # data. High precision means that the classifier returned substantially
    # more relevant results than irrelevant ones.
    member precision : ::Float64, "Precision", converter: AWS::JSON::Float64Converter

    # A measure of how complete the classifier results are for the test
    # data. High recall means that the classifier returned most of the
    # relevant results.
    member recall : ::Float64, "Recall", converter: AWS::JSON::Float64Converter

    # A measure of how accurate the classifier results are for the test
    # data. It is derived from the `Precision` and `Recall` values. The
    # `F1Score` is the harmonic average of the two scores. The highest score
    # is 1, and the worst score is 0.
    member f1_score : ::Float64, "F1Score", converter: AWS::JSON::Float64Converter

    # A measure of the usefulness of the recognizer results in the test
    # data. High precision means that the recognizer returned substantially
    # more relevant results than irrelevant ones. Unlike the Precision
    # metric which comes from averaging the precision of all available
    # labels, this is based on the overall score of all precision scores
    # added together.
    member micro_precision : ::Float64, "MicroPrecision", converter: AWS::JSON::Float64Converter

    # A measure of how complete the classifier results are for the test
    # data. High recall means that the classifier returned most of the
    # relevant results. Specifically, this indicates how many of the correct
    # categories in the text that the model can predict. It is a percentage
    # of correct categories in the text that can found. Instead of averaging
    # the recall scores of all labels (as with Recall), micro Recall is
    # based on the overall score of all recall scores added together.
    member micro_recall : ::Float64, "MicroRecall", converter: AWS::JSON::Float64Converter

    # A measure of how accurate the classifier results are for the test
    # data. It is a combination of the `Micro Precision` and `Micro Recall`
    # values. The `Micro F1Score` is the harmonic mean of the two scores.
    # The highest score is 1, and the worst score is 0.
    member micro_f1_score : ::Float64, "MicroF1Score", converter: AWS::JSON::Float64Converter

    # Indicates the fraction of labels that are incorrectly predicted. Also
    # seen as the fraction of wrong labels compared to the total number of
    # labels. Scores closer to zero are better.
    member hamming_loss : ::Float64, "HammingLoss", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Provides information about a document classifier.
  class ClassifierMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of labels in the input data.
    member number_of_labels : ::Int32, "NumberOfLabels"

    # The number of documents in the input data that were used to train the
    # classifier. Typically this is 80 to 90 percent of the input documents.
    member number_of_trained_documents : ::Int32, "NumberOfTrainedDocuments"

    # The number of documents in the input data that were used to test the
    # classifier. Typically this is 10 to 20 percent of the input documents,
    # up to 10,000 documents.
    member number_of_test_documents : ::Int32, "NumberOfTestDocuments"

    # Describes the result metrics for the test data associated with an
    # documentation classifier.
    member evaluation_metrics : AWS::Comprehend::ClassifierEvaluationMetrics, "EvaluationMetrics"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " number_of_labels="
      io << "[REDACTED]"
      io << ", number_of_trained_documents="
      io << "[REDACTED]"
      io << ", number_of_test_documents="
      io << "[REDACTED]"
      io << ", evaluation_metrics="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ClassifyDocumentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The document text to be analyzed. If you enter text using this
    # parameter, do not use the `Bytes` parameter.
    member text : ::String, "Text"

    # **Required.**
    # The Amazon Resource Number (ARN) of the endpoint.
    #
    # For prompt safety classification, Amazon Comprehend provides the
    # endpoint ARN. For more information about prompt safety classifiers,
    # see [Prompt safety
    # classification](https://docs.aws.amazon.com/comprehend/latest/dg/trust-safety.html#prompt-classification)
    # in the *Amazon Comprehend Developer Guide*
    #
    # For custom classification, you create an endpoint for your custom
    # model. For more information, see [Using Amazon Comprehend
    # endpoints](https://docs.aws.amazon.com/comprehend/latest/dg/using-endpoints.html).
    member endpoint_arn : ::String, "EndpointArn", required: true

    # Use the `Bytes` parameter to input a text, PDF, Word or image file.
    #
    # When you classify a document using a custom model, you can also use
    # the `Bytes` parameter to input an Amazon Textract `DetectDocumentText`
    # or `AnalyzeDocument` output file.
    #
    # To classify a document using the prompt safety classifier, use the
    # `Text` parameter for input.
    #
    # Provide the input document as a sequence of base64-encoded bytes. If
    # your code uses an Amazon Web Services SDK to classify documents, the
    # SDK may encode the document file bytes for you.
    #
    # The maximum length of this field depends on the input document type.
    # For details, see [Inputs for real-time custom
    # analysis](https://docs.aws.amazon.com/comprehend/latest/dg/idp-inputs-sync.html)
    # in the Comprehend Developer Guide.
    #
    # If you use the `Bytes` parameter, do not use the `Text` parameter.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    # Provides configuration parameters to override the default actions for
    # extracting text from PDF documents and image files.
    member document_reader_config : AWS::Comprehend::DocumentReaderConfig, "DocumentReaderConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", endpoint_arn="
      @endpoint_arn.inspect(io)
      io << ", bytes="
      @bytes.inspect(io)
      io << ", document_reader_config="
      @document_reader_config.inspect(io)
      io << ">"
    end
  end

  class ClassifyDocumentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The classes used by the document being analyzed. These are used for
    # models trained in multi-class mode. Individual classes are mutually
    # exclusive and each document is expected to have only a single class
    # assigned to it. For example, an animal can be a dog or a cat, but not
    # both at the same time.
    #
    # For prompt safety classification, the response includes only two
    # classes (SAFE_PROMPT and UNSAFE_PROMPT), along with a confidence score
    # for each class. The value range of the score is zero to one, where one
    # is the highest confidence.
    member classes : ::Array(AWS::Comprehend::DocumentClass), "Classes"

    # The labels used in the document being analyzed. These are used for
    # multi-label trained models. Individual labels represent different
    # categories that are related in some manner and are not mutually
    # exclusive. For example, a movie can be just an action movie, or it can
    # be an action movie, a science fiction movie, and a comedy, all at the
    # same time.
    member labels : ::Array(AWS::Comprehend::DocumentLabel), "Labels"

    # Extraction information about the document. This field is present in
    # the response only if your request includes the `Byte` parameter.
    member document_metadata : AWS::Comprehend::DocumentMetadata, "DocumentMetadata"

    # The document type for each page in the input document. This field is
    # present in the response only if your request includes the `Byte`
    # parameter.
    member document_type : ::Array(AWS::Comprehend::DocumentTypeListItem), "DocumentType"

    # Page-level errors that the system detected while processing the input
    # document. The field is empty if the system encountered no errors.
    member errors : ::Array(AWS::Comprehend::ErrorsListItem), "Errors"

    # Warnings detected while processing the input document. The response
    # includes a warning if there is a mismatch between the input document
    # type and the model type associated with the endpoint that you
    # specified. The response can also include warnings for individual pages
    # that have a mismatch.
    #
    # The field is empty if the system generated no warnings.
    member warnings : ::Array(AWS::Comprehend::WarningsListItem), "Warnings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " classes="
      io << "[REDACTED]"
      io << ", labels="
      io << "[REDACTED]"
      io << ", document_metadata="
      io << "[REDACTED]"
      io << ", document_type="
      io << "[REDACTED]"
      io << ", errors="
      io << "[REDACTED]"
      io << ", warnings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ConcurrentModificationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Concurrent modification of the tags associated with an Amazon Comprehend
  # resource is not supported.
  class ConcurrentModificationException < ServiceError
    cbor_error ConcurrentModificationExceptionPayload, message: message
  end

  class ContainsPiiEntitiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A UTF-8 text string. The maximum string size is 100 KB.
    member text : ::String, "Text", required: true

    # **Required.**
    # The language of the input documents.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    define_shape_methods
  end

  class ContainsPiiEntitiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The labels used in the document being analyzed. Individual labels
    # represent personally identifiable information (PII) entity types.
    member labels : ::Array(AWS::Comprehend::EntityLabel), "Labels"

    define_shape_methods
  end

  class CreateDatasetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the flywheel of the flywheel to
    # receive the data.
    member flywheel_arn : ::String, "FlywheelArn", required: true

    # **Required.**
    # Name of the dataset.
    member dataset_name : ::String, "DatasetName", required: true

    # The dataset type. You can specify that the data in a dataset is for
    # training the model or for testing the model.
    member dataset_type : (AWS::Comprehend::DatasetType | ::String), "DatasetType", converter: AWS::Comprehend::Converters::DatasetType

    # Description of the dataset.
    member description : ::String, "Description"

    # **Required.**
    # Information about the input data configuration. The type of input data
    # varies based on the format of the input and whether the data is for a
    # classifier model or an entity recognition model.
    member input_data_config : AWS::Comprehend::DatasetInputDataConfig, "InputDataConfig", required: true

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # Tags for the dataset.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDatasetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the dataset.
    member dataset_arn : ::String, "DatasetArn"

    define_shape_methods
  end

  class CreateDocumentClassifierRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the document classifier.
    member document_classifier_name : ::String, "DocumentClassifierName", required: true

    # The version name given to the newly created classifier. Version names
    # can have a maximum of 256 characters. Alphanumeric characters, hyphens
    # (-) and underscores (_) are allowed. The version name must be unique
    # among all models with the same classifier name in the Amazon Web
    # Services account/Amazon Web Services Region.
    member version_name : ::String, "VersionName"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # Tags to associate with the document classifier. A tag is a key-value
    # pair that adds as a metadata to a resource used by Amazon Comprehend.
    # For example, a tag with "Sales" as the key might be added to a
    # resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::Comprehend::DocumentClassifierInputDataConfig, "InputDataConfig", required: true

    # Specifies the location for the output files from a custom classifier
    # job. This parameter is required for a request that creates a native
    # document model.
    member output_data_config : AWS::Comprehend::DocumentClassifierOutputDataConfig, "OutputDataConfig"

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The language of the input documents. You can specify any of the
    # languages supported by Amazon Comprehend. All documents must be in the
    # same language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for an optional private Virtual Private Cloud
    # (VPC) containing the resources you are using for your custom
    # classifier. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # Indicates the mode in which the classifier will be trained. The
    # classifier can be trained in multi-class (single-label) mode or
    # multi-label mode. Multi-class mode identifies a single class label for
    # each document and multi-label mode identifies one or more class labels
    # for each document. Multiple labels for an individual document are
    # separated by a delimiter. The default delimiter between labels is a
    # pipe (|).
    member mode : (AWS::Comprehend::DocumentClassifierMode | ::String), "Mode", converter: AWS::Comprehend::Converters::DocumentClassifierMode

    # ID for the KMS key that Amazon Comprehend uses to encrypt trained
    # custom models. The ModelKmsKeyId can be either of the following
    # formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member model_kms_key_id : ::String, "ModelKmsKeyId"

    # The resource-based policy to attach to your custom document classifier
    # model. You can use this policy to allow another Amazon Web Services
    # account to import your custom model.
    #
    # Provide your policy as a JSON body that you enter as a UTF-8 encoded
    # string without line breaks. To provide valid JSON, enclose the
    # attribute names and values in double quotes. If the JSON body is also
    # enclosed in double quotes, then you must escape the double quotes that
    # are inside the policy:
    #
    # `"{\"attribute\": \"value\", \"attribute\": [\"value\"]}"`
    #
    # To avoid escaping quotes, you can use single quotes to enclose the
    # policy and double quotes to enclose the JSON names and values:
    #
    # `'{"attribute": "value", "attribute": ["value"]}'`
    member model_policy : ::String, "ModelPolicy"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDocumentClassifierResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that identifies the document
    # classifier.
    member document_classifier_arn : ::String, "DocumentClassifierArn"

    define_shape_methods
  end

  class CreateEndpointRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # This is the descriptive suffix that becomes part of the `EndpointArn`
    # used for all subsequent requests to this resource.
    member endpoint_name : ::String, "EndpointName", required: true

    # The Amazon Resource Number (ARN) of the model to which the endpoint
    # will be attached.
    member model_arn : ::String, "ModelArn"

    # **Required.**
    # The desired number of inference units to be used by the model using
    # this endpoint.
    #
    # Each inference unit represents of a throughput of 100 characters per
    # second.
    member desired_inference_units : ::Int32, "DesiredInferenceUnits", required: true

    # An idempotency token provided by the customer. If this token matches a
    # previous endpoint creation request, Amazon Comprehend will not return
    # a `ResourceInUseException`.
    member client_request_token : ::String, "ClientRequestToken"

    # Tags to associate with the endpoint. A tag is a key-value pair that
    # adds metadata to the endpoint. For example, a tag with "Sales" as the
    # key might be added to an endpoint to indicate its use by the sales
    # department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to trained custom models encrypted with a
    # customer managed key (ModelKmsKeyId).
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # The Amazon Resource Number (ARN) of the flywheel to which the endpoint
    # will be attached.
    member flywheel_arn : ::String, "FlywheelArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEndpointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Number (ARN) of the endpoint being created.
    member endpoint_arn : ::String, "EndpointArn"

    # The Amazon Resource Number (ARN) of the model to which the endpoint is
    # attached.
    member model_arn : ::String, "ModelArn"

    define_shape_methods
  end

  class CreateEntityRecognizerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name given to the newly created recognizer. Recognizer names can
    # be a maximum of 256 characters. Alphanumeric characters, hyphens (-)
    # and underscores (_) are allowed. The name must be unique in the
    # account/Region.
    member recognizer_name : ::String, "RecognizerName", required: true

    # The version name given to the newly created recognizer. Version names
    # can be a maximum of 256 characters. Alphanumeric characters, hyphens
    # (-) and underscores (_) are allowed. The version name must be unique
    # among all models with the same recognizer name in the account/Region.
    member version_name : ::String, "VersionName"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # Tags to associate with the entity recognizer. A tag is a key-value
    # pair that adds as a metadata to a resource used by Amazon Comprehend.
    # For example, a tag with "Sales" as the key might be added to a
    # resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    # **Required.**
    # Specifies the format and location of the input data. The S3 bucket
    # containing the input data must be located in the same Region as the
    # entity recognizer being created.
    member input_data_config : AWS::Comprehend::EntityRecognizerInputDataConfig, "InputDataConfig", required: true

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # You can specify any of the following languages: English ("en"),
    # Spanish ("es"), French ("fr"), Italian ("it"), German ("de"), or
    # Portuguese ("pt"). If you plan to use this entity recognizer with PDF,
    # Word, or image input files, you must specify English as the language.
    # All training documents must be in the same language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for an optional private Virtual Private Cloud
    # (VPC) containing the resources you are using for your custom entity
    # recognizer. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # ID for the KMS key that Amazon Comprehend uses to encrypt trained
    # custom models. The ModelKmsKeyId can be either of the following
    # formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member model_kms_key_id : ::String, "ModelKmsKeyId"

    # The JSON resource-based policy to attach to your custom entity
    # recognizer model. You can use this policy to allow another Amazon Web
    # Services account to import your custom model.
    #
    # Provide your JSON as a UTF-8 encoded string without line breaks. To
    # provide valid JSON for your policy, enclose the attribute names and
    # values in double quotes. If the JSON body is also enclosed in double
    # quotes, then you must escape the double quotes that are inside the
    # policy:
    #
    # `"{\"attribute\": \"value\", \"attribute\": [\"value\"]}"`
    #
    # To avoid escaping quotes, you can use single quotes to enclose the
    # policy and double quotes to enclose the JSON names and values:
    #
    # `'{"attribute": "value", "attribute": ["value"]}'`
    member model_policy : ::String, "ModelPolicy"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEntityRecognizerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that identifies the entity recognizer.
    member entity_recognizer_arn : ::String, "EntityRecognizerArn"

    define_shape_methods
  end

  class CreateFlywheelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Name for the flywheel.
    member flywheel_name : ::String, "FlywheelName", required: true

    # To associate an existing model with the flywheel, specify the Amazon
    # Resource Number (ARN) of the model version. Do not set `TaskConfig` or
    # `ModelType` if you specify an `ActiveModelArn`.
    member active_model_arn : ::String, "ActiveModelArn"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend the permissions required to access the flywheel data in the
    # data lake.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # Configuration about the model associated with the flywheel. You need
    # to set `TaskConfig` if you are creating a flywheel for a new model.
    member task_config : AWS::Comprehend::TaskConfig, "TaskConfig"

    # The model type. You need to set `ModelType` if you are creating a
    # flywheel for a new model.
    member model_type : (AWS::Comprehend::ModelType | ::String), "ModelType", converter: AWS::Comprehend::Converters::ModelType

    # **Required.**
    # Enter the S3 location for the data lake. You can specify a new S3
    # bucket or a new folder of an existing S3 bucket. The flywheel creates
    # the data lake at this location.
    member data_lake_s3_uri : ::String, "DataLakeS3Uri", required: true

    # Data security configurations.
    member data_security_config : AWS::Comprehend::DataSecurityConfig, "DataSecurityConfig"

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # The tags to associate with this flywheel.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFlywheelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Number (ARN) of the flywheel.
    member flywheel_arn : ::String, "FlywheelArn"

    # The Amazon Resource Number (ARN) of the active model version.
    member active_model_arn : ::String, "ActiveModelArn"

    define_shape_methods
  end

  # Data security configuration.
  class DataSecurityConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # ID for the KMS key that Amazon Comprehend uses to encrypt trained
    # custom models. The ModelKmsKeyId can be either of the following
    # formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member model_kms_key_id : ::String, "ModelKmsKeyId"

    # ID for the KMS key that Amazon Comprehend uses to encrypt the volume.
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # ID for the KMS key that Amazon Comprehend uses to encrypt the data in
    # the data lake.
    member data_lake_kms_key_id : ::String, "DataLakeKmsKeyId"

    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    define_shape_methods
  end

  # An augmented manifest file that provides training data for your custom
  # model. An augmented manifest file is a labeled dataset that is produced
  # by Amazon SageMaker Ground Truth.
  class DatasetAugmentedManifestsListItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The JSON attribute that contains the annotations for your training
    # documents. The number of attribute names that you specify depends on
    # whether your augmented manifest file is the output of a single
    # labeling job or a chained labeling job.
    #
    # If your file is the output of a single labeling job, specify the
    # LabelAttributeName key that was used when the job was created in
    # Ground Truth.
    #
    # If your file is the output of a chained labeling job, specify the
    # LabelAttributeName key for one or more jobs in the chain. Each
    # LabelAttributeName key provides the annotations from an individual
    # job.
    member attribute_names : ::Array(::String), "AttributeNames", required: true

    # **Required.**
    # The Amazon S3 location of the augmented manifest file.
    member s3_uri : ::String, "S3Uri", required: true

    # The S3 prefix to the annotation files that are referred in the
    # augmented manifest file.
    member annotation_data_s3_uri : ::String, "AnnotationDataS3Uri"

    # The S3 prefix to the source files (PDFs) that are referred to in the
    # augmented manifest file.
    member source_documents_s3_uri : ::String, "SourceDocumentsS3Uri"

    # The type of augmented manifest. If you don't specify, the default is
    # PlainTextDocument.
    #
    # `PLAIN_TEXT_DOCUMENT` A document type that represents any unicode text
    # that is encoded in UTF-8.
    member document_type : (AWS::Comprehend::AugmentedManifestsDocumentTypeFormat | ::String), "DocumentType", converter: AWS::Comprehend::Converters::AugmentedManifestsDocumentTypeFormat

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::DatasetDataFormat, DatasetDataFormat,
    {ComprehendCsv, "COMPREHEND_CSV", ""},
    {AugmentedManifest, "AUGMENTED_MANIFEST", ""},
  )

  # Describes the dataset input data configuration for a document classifier
  # model.
  #
  # For more information on how the input file is formatted, see [Preparing
  # training
  # data](https://docs.aws.amazon.com/comprehend/latest/dg/prep-classifier-data.html)
  # in the Comprehend Developer Guide.
  class DatasetDocumentClassifierInputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 URI for the input data. The S3 bucket must be in the
    # same Region as the API endpoint that you are calling. The URI can
    # point to a single input file or it can provide the prefix for a
    # collection of input files.
    #
    # For example, if you use the URI `S3://bucketName/prefix`, if the
    # prefix is a single file, Amazon Comprehend uses that file as input. If
    # more than one file begins with the prefix, Amazon Comprehend uses all
    # of them as input.
    #
    # This parameter is required if you set `DataFormat` to
    # `COMPREHEND_CSV`.
    member s3_uri : ::String, "S3Uri", required: true

    # Indicates the delimiter used to separate each label for training a
    # multi-label classifier. The default delimiter between labels is a pipe
    # (|). You can use a different character as a delimiter (if it's an
    # allowed character) by specifying it under Delimiter for labels. If the
    # training documents use a delimiter other than the default or the
    # delimiter you specify, the labels on that line will be combined to
    # make a single unique label, such as LABELLABELLABEL.
    member label_delimiter : ::String, "LabelDelimiter"

    define_shape_methods
  end

  # Describes the annotations associated with a entity recognizer.
  class DatasetEntityRecognizerAnnotations
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon S3 location where the training documents for an
    # entity recognizer are located. The URI must be in the same Region as
    # the API endpoint that you are calling.
    member s3_uri : ::String, "S3Uri", required: true

    define_shape_methods
  end

  # Describes the documents submitted with a dataset for an entity
  # recognizer model.
  class DatasetEntityRecognizerDocuments
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon S3 location where the documents for the dataset
    # are located.
    member s3_uri : ::String, "S3Uri", required: true

    # Specifies how the text in an input file should be processed. This is
    # optional, and the default is ONE_DOC_PER_LINE. ONE_DOC_PER_FILE - Each
    # file is considered a separate document. Use this option when you are
    # processing large documents, such as newspaper articles or scientific
    # papers. ONE_DOC_PER_LINE - Each line in a file is considered a
    # separate document. Use this option when you are processing many short
    # documents, such as text messages.
    member input_format : (AWS::Comprehend::InputFormat | ::String), "InputFormat", converter: AWS::Comprehend::Converters::InputFormat

    define_shape_methods
  end

  # Describes the dataset entity list for an entity recognizer model.
  #
  # For more information on how the input file is formatted, see [Preparing
  # training
  # data](https://docs.aws.amazon.com/comprehend/latest/dg/prep-training-data-cer.html)
  # in the Comprehend Developer Guide.
  class DatasetEntityRecognizerEntityList
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon S3 location where the entity list is located.
    member s3_uri : ::String, "S3Uri", required: true

    define_shape_methods
  end

  # Specifies the format and location of the input data. You must provide
  # either the `Annotations` parameter or the `EntityList` parameter.
  class DatasetEntityRecognizerInputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The format and location of the training documents for your custom
    # entity recognizer.
    member documents : AWS::Comprehend::DatasetEntityRecognizerDocuments, "Documents", required: true

    # The S3 location of the annotation documents for your custom entity
    # recognizer.
    member annotations : AWS::Comprehend::DatasetEntityRecognizerAnnotations, "Annotations"

    # The S3 location of the entity list for your custom entity recognizer.
    member entity_list : AWS::Comprehend::DatasetEntityRecognizerEntityList, "EntityList"

    define_shape_methods
  end

  # Filter the datasets based on creation time or dataset status.
  class DatasetFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter the datasets based on the dataset status.
    member status : (AWS::Comprehend::DatasetStatus | ::String), "Status", converter: AWS::Comprehend::Converters::DatasetStatus

    # Filter the datasets based on the dataset type.
    member dataset_type : (AWS::Comprehend::DatasetType | ::String), "DatasetType", converter: AWS::Comprehend::Converters::DatasetType

    # Filter the datasets to include datasets created after the specified
    # time.
    member creation_time_after : ::Time, "CreationTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    # Filter the datasets to include datasets created before the specified
    # time.
    member creation_time_before : ::Time, "CreationTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Specifies the format and location of the input data for the dataset.
  class DatasetInputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of augmented manifest files that provide training data for your
    # custom model. An augmented manifest file is a labeled dataset that is
    # produced by Amazon SageMaker Ground Truth.
    member augmented_manifests : ::Array(AWS::Comprehend::DatasetAugmentedManifestsListItem), "AugmentedManifests"

    # `COMPREHEND_CSV`: The data format is a two-column CSV file, where the
    # first column contains labels and the second column contains documents.
    #
    # `AUGMENTED_MANIFEST`: The data format
    member data_format : (AWS::Comprehend::DatasetDataFormat | ::String), "DataFormat", converter: AWS::Comprehend::Converters::DatasetDataFormat

    # The input properties for training a document classifier model.
    #
    # For more information on how the input file is formatted, see
    # [Preparing training
    # data](https://docs.aws.amazon.com/comprehend/latest/dg/prep-classifier-data.html)
    # in the Comprehend Developer Guide.
    member document_classifier_input_data_config : AWS::Comprehend::DatasetDocumentClassifierInputDataConfig, "DocumentClassifierInputDataConfig"

    # The input properties for training an entity recognizer model.
    member entity_recognizer_input_data_config : AWS::Comprehend::DatasetEntityRecognizerInputDataConfig, "EntityRecognizerInputDataConfig"

    define_shape_methods
  end

  # Properties associated with the dataset.
  class DatasetProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the dataset.
    member dataset_arn : ::String, "DatasetArn"

    # The name of the dataset.
    member dataset_name : ::String, "DatasetName"

    # The dataset type (training data or test data).
    member dataset_type : (AWS::Comprehend::DatasetType | ::String), "DatasetType", converter: AWS::Comprehend::Converters::DatasetType

    # The S3 URI where the dataset is stored.
    member dataset_s3_uri : ::String, "DatasetS3Uri"

    # Description of the dataset.
    member description : ::String, "Description"

    # The dataset status. While the system creates the dataset, the status
    # is `CREATING`. When the dataset is ready to use, the status changes to
    # `COMPLETED`.
    member status : (AWS::Comprehend::DatasetStatus | ::String), "Status", converter: AWS::Comprehend::Converters::DatasetStatus

    # A description of the status of the dataset.
    member message : ::String, "Message"

    # The number of documents in the dataset.
    member number_of_documents : ::Int64, "NumberOfDocuments"

    # Creation time of the dataset.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Time when the data from the dataset becomes available in the data
    # lake.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::DatasetStatus, DatasetStatus,
    {Creating, "CREATING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::DatasetType, DatasetType,
    {Train, "TRAIN", ""},
    {Test, "TEST", ""},
  )

  class DeleteDocumentClassifierRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the document
    # classifier.
    member document_classifier_arn : ::String, "DocumentClassifierArn", required: true

    define_shape_methods
  end

  class DeleteDocumentClassifierResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteEndpointRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the endpoint being deleted.
    member endpoint_arn : ::String, "EndpointArn", required: true

    define_shape_methods
  end

  class DeleteEndpointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteEntityRecognizerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the entity recognizer.
    member entity_recognizer_arn : ::String, "EntityRecognizerArn", required: true

    define_shape_methods
  end

  class DeleteEntityRecognizerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteFlywheelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the flywheel to delete.
    member flywheel_arn : ::String, "FlywheelArn", required: true

    define_shape_methods
  end

  class DeleteFlywheelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model version that has
    # the policy to delete.
    member resource_arn : ::String, "ResourceArn", required: true

    # The revision ID of the policy to delete.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeDatasetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the dataset.
    member dataset_arn : ::String, "DatasetArn", required: true

    define_shape_methods
  end

  class DescribeDatasetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The dataset properties.
    member dataset_properties : AWS::Comprehend::DatasetProperties, "DatasetProperties"

    define_shape_methods
  end

  class DescribeDocumentClassificationJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend generated for the job. The
    # `StartDocumentClassificationJob` operation returns this identifier in
    # its response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeDocumentClassificationJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that describes the properties associated with the document
    # classification job.
    member document_classification_job_properties : AWS::Comprehend::DocumentClassificationJobProperties, "DocumentClassificationJobProperties"

    define_shape_methods
  end

  class DescribeDocumentClassifierRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the document
    # classifier. The `CreateDocumentClassifier` operation returns this
    # identifier in its response.
    member document_classifier_arn : ::String, "DocumentClassifierArn", required: true

    define_shape_methods
  end

  class DescribeDocumentClassifierResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with a document
    # classifier.
    member document_classifier_properties : AWS::Comprehend::DocumentClassifierProperties, "DocumentClassifierProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document_classifier_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeDominantLanguageDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend generated for the job. The
    # `StartDominantLanguageDetectionJob` operation returns this identifier
    # in its response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeDominantLanguageDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with a dominant
    # language detection job.
    member dominant_language_detection_job_properties : AWS::Comprehend::DominantLanguageDetectionJobProperties, "DominantLanguageDetectionJobProperties"

    define_shape_methods
  end

  class DescribeEndpointRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the endpoint being described.
    member endpoint_arn : ::String, "EndpointArn", required: true

    define_shape_methods
  end

  class DescribeEndpointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes information associated with the specific endpoint.
    member endpoint_properties : AWS::Comprehend::EndpointProperties, "EndpointProperties"

    define_shape_methods
  end

  class DescribeEntitiesDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend generated for the job. The
    # `StartEntitiesDetectionJob` operation returns this identifier in its
    # response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeEntitiesDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with an entities
    # detection job.
    member entities_detection_job_properties : AWS::Comprehend::EntitiesDetectionJobProperties, "EntitiesDetectionJobProperties"

    define_shape_methods
  end

  class DescribeEntityRecognizerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the entity recognizer.
    member entity_recognizer_arn : ::String, "EntityRecognizerArn", required: true

    define_shape_methods
  end

  class DescribeEntityRecognizerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes information associated with an entity recognizer.
    member entity_recognizer_properties : AWS::Comprehend::EntityRecognizerProperties, "EntityRecognizerProperties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_recognizer_properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeEventsDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the events detection job.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeEventsDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with an event
    # detection job.
    member events_detection_job_properties : AWS::Comprehend::EventsDetectionJobProperties, "EventsDetectionJobProperties"

    define_shape_methods
  end

  class DescribeFlywheelIterationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member flywheel_arn : ::String, "FlywheelArn", required: true

    # **Required.**
    member flywheel_iteration_id : ::String, "FlywheelIterationId", required: true

    define_shape_methods
  end

  class DescribeFlywheelIterationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The configuration properties of a flywheel iteration.
    member flywheel_iteration_properties : AWS::Comprehend::FlywheelIterationProperties, "FlywheelIterationProperties"

    define_shape_methods
  end

  class DescribeFlywheelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the flywheel.
    member flywheel_arn : ::String, "FlywheelArn", required: true

    define_shape_methods
  end

  class DescribeFlywheelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The flywheel properties.
    member flywheel_properties : AWS::Comprehend::FlywheelProperties, "FlywheelProperties"

    define_shape_methods
  end

  class DescribeKeyPhrasesDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend generated for the job. The
    # `StartKeyPhrasesDetectionJob` operation returns this identifier in its
    # response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeKeyPhrasesDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with a key phrases
    # detection job.
    member key_phrases_detection_job_properties : AWS::Comprehend::KeyPhrasesDetectionJobProperties, "KeyPhrasesDetectionJobProperties"

    define_shape_methods
  end

  class DescribePiiEntitiesDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend generated for the job. The
    # operation returns this identifier in its response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribePiiEntitiesDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member pii_entities_detection_job_properties : AWS::Comprehend::PiiEntitiesDetectionJobProperties, "PiiEntitiesDetectionJobProperties"

    define_shape_methods
  end

  class DescribeResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model version that has
    # the resource policy.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DescribeResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The JSON body of the resource-based policy.
    member resource_policy : ::String, "ResourcePolicy"

    # The time at which the policy was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the policy was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The revision ID of the policy. Each time you modify a policy, Amazon
    # Comprehend assigns a new revision ID, and it deletes the prior version
    # of the policy.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  class DescribeSentimentDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend generated for the job. The
    # operation returns this identifier in its response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeSentimentDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with a sentiment
    # detection job.
    member sentiment_detection_job_properties : AWS::Comprehend::SentimentDetectionJobProperties, "SentimentDetectionJobProperties"

    define_shape_methods
  end

  class DescribeTargetedSentimentDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier that Amazon Comprehend generated for the job. The
    # `StartTargetedSentimentDetectionJob` operation returns this identifier
    # in its response.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeTargetedSentimentDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains the properties associated with a targeted
    # sentiment detection job.
    member targeted_sentiment_detection_job_properties : AWS::Comprehend::TargetedSentimentDetectionJobProperties, "TargetedSentimentDetectionJobProperties"

    define_shape_methods
  end

  class DescribeTopicsDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier assigned by the user to the detection job.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class DescribeTopicsDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of properties for the requested job.
    member topics_detection_job_properties : AWS::Comprehend::TopicsDetectionJobProperties, "TopicsDetectionJobProperties"

    define_shape_methods
  end

  class DetectDominantLanguageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A UTF-8 text string. The string must contain at least 20 characters.
    # The maximum string size is 100 KB.
    member text : ::String, "Text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DetectDominantLanguageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Array of languages that Amazon Comprehend detected in the input text.
    # The array is sorted in descending order of the score (the dominant
    # language is always the first element in the array).
    #
    # For each language, the response returns the RFC 5646 language code and
    # the level of confidence that Amazon Comprehend has in the accuracy of
    # its inference. For more information about RFC 5646, see [Tags for
    # Identifying Languages](https://tools.ietf.org/html/rfc5646) on the
    # *IETF Tools* web site.
    member languages : ::Array(AWS::Comprehend::DominantLanguage), "Languages"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " languages="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DetectEntitiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A UTF-8 text string. The maximum string size is 100 KB. If you enter
    # text using this parameter, do not use the `Bytes` parameter.
    member text : ::String, "Text"

    # The language of the input documents. You can specify any of the
    # primary languages supported by Amazon Comprehend. If your request
    # includes the endpoint for a custom entity recognition model, Amazon
    # Comprehend uses the language of your custom model, and it ignores any
    # language code that you specify here.
    #
    # All input documents must be in the same language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode

    # The Amazon Resource Name of an endpoint that is associated with a
    # custom entity recognition model. Provide an endpoint if you want to
    # detect entities by using your own custom model instead of the default
    # model that is used by Amazon Comprehend.
    #
    # If you specify an endpoint, Amazon Comprehend uses the language of
    # your custom model, and it ignores any language code that you provide
    # in your request.
    #
    # For information about endpoints, see [Managing
    # endpoints](https://docs.aws.amazon.com/comprehend/latest/dg/manage-endpoints.html).
    member endpoint_arn : ::String, "EndpointArn"

    # This field applies only when you use a custom entity recognition model
    # that was trained with PDF annotations. For other cases, enter your
    # text input in the `Text` field.
    #
    # Use the `Bytes` parameter to input a text, PDF, Word or image file.
    # Using a plain-text file in the `Bytes` parameter is equivelent to
    # using the `Text` parameter (the `Entities` field in the response is
    # identical).
    #
    # You can also use the `Bytes` parameter to input an Amazon Textract
    # `DetectDocumentText` or `AnalyzeDocument` output file.
    #
    # Provide the input document as a sequence of base64-encoded bytes. If
    # your code uses an Amazon Web Services SDK to detect entities, the SDK
    # may encode the document file bytes for you.
    #
    # The maximum length of this field depends on the input document type.
    # For details, see [Inputs for real-time custom
    # analysis](https://docs.aws.amazon.com/comprehend/latest/dg/idp-inputs-sync.html)
    # in the Comprehend Developer Guide.
    #
    # If you use the `Bytes` parameter, do not use the `Text` parameter.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    # Provides configuration parameters to override the default actions for
    # extracting text from PDF documents and image files.
    member document_reader_config : AWS::Comprehend::DocumentReaderConfig, "DocumentReaderConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ", endpoint_arn="
      @endpoint_arn.inspect(io)
      io << ", bytes="
      @bytes.inspect(io)
      io << ", document_reader_config="
      @document_reader_config.inspect(io)
      io << ">"
    end
  end

  class DetectEntitiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of entities identified in the input text. For each
    # entity, the response provides the entity text, entity type, where the
    # entity text begins and ends, and the level of confidence that Amazon
    # Comprehend has in the detection.
    #
    # If your request uses a custom entity recognition model, Amazon
    # Comprehend detects the entities that the model is trained to
    # recognize. Otherwise, it detects the default entity types. For a list
    # of default entity types, see
    # [Entities](https://docs.aws.amazon.com/comprehend/latest/dg/how-entities.html)
    # in the Comprehend Developer Guide.
    member entities : ::Array(AWS::Comprehend::Entity), "Entities"

    # Information about the document, discovered during text extraction.
    # This field is present in the response only if your request used the
    # `Byte` parameter.
    member document_metadata : AWS::Comprehend::DocumentMetadata, "DocumentMetadata"

    # The document type for each page in the input document. This field is
    # present in the response only if your request used the `Byte`
    # parameter.
    member document_type : ::Array(AWS::Comprehend::DocumentTypeListItem), "DocumentType"

    # Information about each block of text in the input document. Blocks are
    # nested. A page block contains a block for each line of text, which
    # contains a block for each word.
    #
    # The `Block` content for a Word input document does not include a
    # `Geometry` field.
    #
    # The `Block` field is not present in the response for plain-text
    # inputs.
    member blocks : ::Array(AWS::Comprehend::Block), "Blocks"

    # Page-level errors that the system detected while processing the input
    # document. The field is empty if the system encountered no errors.
    member errors : ::Array(AWS::Comprehend::ErrorsListItem), "Errors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entities="
      io << "[REDACTED]"
      io << ", document_metadata="
      io << "[REDACTED]"
      io << ", document_type="
      io << "[REDACTED]"
      io << ", blocks="
      io << "[REDACTED]"
      io << ", errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DetectKeyPhrasesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A UTF-8 text string. The string must contain less than 100 KB of UTF-8
    # encoded characters.
    member text : ::String, "Text", required: true

    # **Required.**
    # The language of the input documents. You can specify any of the
    # primary languages supported by Amazon Comprehend. All documents must
    # be in the same language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ">"
    end
  end

  class DetectKeyPhrasesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of key phrases that Amazon Comprehend identified in the
    # input text. For each key phrase, the response provides the text of the
    # key phrase, where the key phrase begins and ends, and the level of
    # confidence that Amazon Comprehend has in the accuracy of the
    # detection.
    member key_phrases : ::Array(AWS::Comprehend::KeyPhrase), "KeyPhrases"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_phrases="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DetectPiiEntitiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A UTF-8 text string. The maximum string size is 100 KB.
    member text : ::String, "Text", required: true

    # **Required.**
    # The language of the input text. Enter the language code for English
    # (en) or Spanish (es).
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    define_shape_methods
  end

  class DetectPiiEntitiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of PII entities identified in the input text. For each
    # entity, the response provides the entity type, where the entity text
    # begins and ends, and the level of confidence that Amazon Comprehend
    # has in the detection.
    member entities : ::Array(AWS::Comprehend::PiiEntity), "Entities"

    define_shape_methods
  end

  class DetectSentimentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A UTF-8 text string. The maximum string size is 5 KB.
    member text : ::String, "Text", required: true

    # **Required.**
    # The language of the input documents. You can specify any of the
    # primary languages supported by Amazon Comprehend. All documents must
    # be in the same language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ">"
    end
  end

  class DetectSentimentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The inferred sentiment that Amazon Comprehend has the highest level of
    # confidence in.
    member sentiment : (AWS::Comprehend::SentimentType | ::String), "Sentiment", converter: AWS::Comprehend::Converters::SentimentType

    # An object that lists the sentiments, and their corresponding
    # confidence levels.
    member sentiment_score : AWS::Comprehend::SentimentScore, "SentimentScore"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sentiment="
      io << "[REDACTED]"
      io << ", sentiment_score="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DetectSyntaxRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A UTF-8 string. The maximum string size is 5 KB.
    member text : ::String, "Text", required: true

    # **Required.**
    # The language code of the input documents. You can specify any of the
    # following languages supported by Amazon Comprehend: German ("de"),
    # English ("en"), Spanish ("es"), French ("fr"), Italian ("it"), or
    # Portuguese ("pt").
    member language_code : (AWS::Comprehend::SyntaxLanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::SyntaxLanguageCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ">"
    end
  end

  class DetectSyntaxResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A collection of syntax tokens describing the text. For each token, the
    # response provides the text, the token type, where the text begins and
    # ends, and the level of confidence that Amazon Comprehend has that the
    # token is correct. For a list of token types, see
    # [Syntax](https://docs.aws.amazon.com/comprehend/latest/dg/how-syntax.html)
    # in the Comprehend Developer Guide.
    member syntax_tokens : ::Array(AWS::Comprehend::SyntaxToken), "SyntaxTokens"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " syntax_tokens="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DetectTargetedSentimentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A UTF-8 text string. The maximum string length is 5 KB.
    member text : ::String, "Text", required: true

    # **Required.**
    # The language of the input documents. Currently, English is the only
    # supported language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ">"
    end
  end

  class DetectTargetedSentimentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Targeted sentiment analysis for each of the entities identified in the
    # input text.
    member entities : ::Array(AWS::Comprehend::TargetedSentimentEntity), "Entities"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entities="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DetectToxicContentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of up to 10 text strings. Each string has a maximum size of 1
    # KB, and the maximum size of the list is 10 KB.
    member text_segments : ::Array(AWS::Comprehend::TextSegment), "TextSegments", required: true

    # **Required.**
    # The language of the input text. Currently, English is the only
    # supported language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text_segments="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ">"
    end
  end

  class DetectToxicContentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Results of the content moderation analysis. Each entry in the results
    # list contains a list of toxic content types identified in the text,
    # along with a confidence score for each content type. The results list
    # also includes a toxicity score for each entry in the results list.
    member result_list : ::Array(AWS::Comprehend::ToxicLabels), "ResultList"

    define_shape_methods
  end

  # Specifies the class that categorizes the document being analyzed
  class DocumentClass
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the class.
    member name : ::String, "Name"

    # The confidence score that Amazon Comprehend has this class correctly
    # attributed.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # Page number in the input document. This field is present in the
    # response only if your request includes the `Byte` parameter.
    member page : ::Int32, "Page"

    define_shape_methods
  end

  # Configuration required for a document classification model.
  class DocumentClassificationConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Classification mode indicates whether the documents are `MULTI_CLASS`
    # or `MULTI_LABEL`.
    member mode : (AWS::Comprehend::DocumentClassifierMode | ::String), "Mode", converter: AWS::Comprehend::Converters::DocumentClassifierMode, required: true

    # One or more labels to associate with the custom classifier.
    member labels : ::Array(::String), "Labels"

    define_shape_methods
  end

  # Provides information for filtering a list of document classification
  # jobs. For more information, see the operation. You can provide only one
  # filter parameter in each request.
  class DocumentClassificationJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters on the name of the job.
    member job_name : ::String, "JobName"

    # Filters the list based on job status. Returns only jobs with the
    # specified status.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted before the specified time.
    # Jobs are returned in ascending order, oldest to newest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted after the specified time.
    # Jobs are returned in descending order, newest to oldest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about a document classification job.
  class DocumentClassificationJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier assigned to the document classification job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the document classification job. It
    # is a unique, fully qualified identifier for the job. It includes the
    # Amazon Web Services account, Amazon Web Services Region, and the job
    # ID. The format of the ARN is as follows:
    #
    # `arn::comprehend:::document-classification-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:document-classification-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The name that you assigned to the document classification job.
    member job_name : ::String, "JobName"

    # The current status of the document classification job. If the status
    # is `FAILED`, the `Message` field shows the reason for the failure.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # A description of the status of the job.
    member message : ::String, "Message"

    # The time that the document classification job was submitted for
    # processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the document classification job completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) that identifies the document
    # classifier.
    member document_classifier_arn : ::String, "DocumentClassifierArn"

    # The input data configuration that you supplied when you created the
    # document classification job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig"

    # The output data configuration that you supplied when you created the
    # document classification job.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for a private Virtual Private Cloud (VPC)
    # containing the resources you are using for your document
    # classification job. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # The Amazon Resource Number (ARN) of the flywheel
    member flywheel_arn : ::String, "FlywheelArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::DocumentClassifierDataFormat, DocumentClassifierDataFormat,
    {ComprehendCsv, "COMPREHEND_CSV", ""},
    {AugmentedManifest, "AUGMENTED_MANIFEST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::DocumentClassifierDocumentTypeFormat, DocumentClassifierDocumentTypeFormat,
    {PlainTextDocument, "PLAIN_TEXT_DOCUMENT", ""},
    {SemiStructuredDocument, "SEMI_STRUCTURED_DOCUMENT", ""},
  )

  # The location of the training documents. This parameter is required in a
  # request to create a semi-structured document classification model.
  class DocumentClassifierDocuments
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The S3 URI location of the training documents specified in the S3Uri
    # CSV file.
    member s3_uri : ::String, "S3Uri", required: true

    # The S3 URI location of the test documents included in the TestS3Uri
    # CSV file. This field is not required if you do not specify a test CSV
    # file.
    member test_s3_uri : ::String, "TestS3Uri"

    define_shape_methods
  end

  # Provides information for filtering a list of document classifiers. You
  # can only specify one filtering parameter in a request. For more
  # information, see the `ListDocumentClassifiers` operation.
  class DocumentClassifierFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the list of classifiers based on status.
    member status : (AWS::Comprehend::ModelStatus | ::String), "Status", converter: AWS::Comprehend::Converters::ModelStatus

    # The name that you assigned to the document classifier
    member document_classifier_name : ::String, "DocumentClassifierName"

    # Filters the list of classifiers based on the time that the classifier
    # was submitted for processing. Returns only classifiers submitted
    # before the specified time. Classifiers are returned in ascending
    # order, oldest to newest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of classifiers based on the time that the classifier
    # was submitted for processing. Returns only classifiers submitted after
    # the specified time. Classifiers are returned in descending order,
    # newest to oldest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The input properties for training a document classifier.
  #
  # For more information on how the input file is formatted, see [Preparing
  # training
  # data](https://docs.aws.amazon.com/comprehend/latest/dg/prep-classifier-data.html)
  # in the Comprehend Developer Guide.
  class DocumentClassifierInputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The format of your training data:
    #
    # - `COMPREHEND_CSV`: A two-column CSV file, where labels are provided
    #   in the first column, and documents are provided in the second. If
    #   you use this value, you must provide the `S3Uri` parameter in your
    #   request.
    # - `AUGMENTED_MANIFEST`: A labeled dataset that is produced by Amazon
    #   SageMaker Ground Truth. This file is in JSON lines format. Each line
    #   is a complete JSON object that contains a training document and its
    #   associated labels. If you use this value, you must provide the
    #   `AugmentedManifests` parameter in your request.
    #
    # If you don't specify a value, Amazon Comprehend uses `COMPREHEND_CSV`
    # as the default.
    member data_format : (AWS::Comprehend::DocumentClassifierDataFormat | ::String), "DataFormat", converter: AWS::Comprehend::Converters::DocumentClassifierDataFormat

    # The Amazon S3 URI for the input data. The S3 bucket must be in the
    # same Region as the API endpoint that you are calling. The URI can
    # point to a single input file or it can provide the prefix for a
    # collection of input files.
    #
    # For example, if you use the URI `S3://bucketName/prefix`, if the
    # prefix is a single file, Amazon Comprehend uses that file as input. If
    # more than one file begins with the prefix, Amazon Comprehend uses all
    # of them as input.
    #
    # This parameter is required if you set `DataFormat` to
    # `COMPREHEND_CSV`.
    member s3_uri : ::String, "S3Uri"

    # This specifies the Amazon S3 location that contains the test
    # annotations for the document classifier. The URI must be in the same
    # Amazon Web Services Region as the API endpoint that you are calling.
    member test_s3_uri : ::String, "TestS3Uri"

    # Indicates the delimiter used to separate each label for training a
    # multi-label classifier. The default delimiter between labels is a pipe
    # (|). You can use a different character as a delimiter (if it's an
    # allowed character) by specifying it under Delimiter for labels. If the
    # training documents use a delimiter other than the default or the
    # delimiter you specify, the labels on that line will be combined to
    # make a single unique label, such as LABELLABELLABEL.
    member label_delimiter : ::String, "LabelDelimiter"

    # A list of augmented manifest files that provide training data for your
    # custom model. An augmented manifest file is a labeled dataset that is
    # produced by Amazon SageMaker Ground Truth.
    #
    # This parameter is required if you set `DataFormat` to
    # `AUGMENTED_MANIFEST`.
    member augmented_manifests : ::Array(AWS::Comprehend::AugmentedManifestsListItem), "AugmentedManifests"

    # The type of input documents for training the model. Provide plain-text
    # documents to create a plain-text model, and provide semi-structured
    # documents to create a native document model.
    member document_type : (AWS::Comprehend::DocumentClassifierDocumentTypeFormat | ::String), "DocumentType", converter: AWS::Comprehend::Converters::DocumentClassifierDocumentTypeFormat

    # The S3 location of the training documents. This parameter is required
    # in a request to create a native document model.
    member documents : AWS::Comprehend::DocumentClassifierDocuments, "Documents"

    member document_reader_config : AWS::Comprehend::DocumentReaderConfig, "DocumentReaderConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::DocumentClassifierMode, DocumentClassifierMode,
    {MultiClass, "MULTI_CLASS", ""},
    {MultiLabel, "MULTI_LABEL", ""},
  )

  # Provide the location for output data from a custom classifier job. This
  # field is mandatory if you are training a native document model.
  class DocumentClassifierOutputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # When you use the `OutputDataConfig` object while creating a custom
    # classifier, you specify the Amazon S3 location where you want to write
    # the confusion matrix and other output files. The URI must be in the
    # same Region as the API endpoint that you are calling. The location is
    # used as the prefix for the actual location of this output file.
    #
    # When the custom classifier job is finished, the service creates the
    # output file in a directory specific to the job. The `S3Uri` field
    # contains the location of the output file, called `output.tar.gz`. It
    # is a compressed archive that contains the confusion matrix.
    member s3_uri : ::String, "S3Uri"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt the output results from an analysis
    # job. The KmsKeyId can be one of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - KMS Key Alias: `"alias/ExampleAlias"`
    # - ARN of a KMS Key Alias:
    #   `"arn:aws:kms:us-west-2:111122223333:alias/ExampleAlias"`
    member kms_key_id : ::String, "KmsKeyId"

    # The Amazon S3 prefix for the data lake location of the flywheel
    # statistics.
    member flywheel_stats_s3_prefix : ::String, "FlywheelStatsS3Prefix"

    define_shape_methods
  end

  # Provides information about a document classifier.
  class DocumentClassifierProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that identifies the document
    # classifier.
    member document_classifier_arn : ::String, "DocumentClassifierArn"

    # The language code for the language of the documents that the
    # classifier was trained on.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode

    # The status of the document classifier. If the status is `TRAINED` the
    # classifier is ready to use. If the status is `TRAINED_WITH_WARNINGS`
    # the classifier training succeeded, but you should review the warnings
    # returned in the `CreateDocumentClassifier` response.
    #
    # If the status is `FAILED` you can see additional information about why
    # the classifier wasn't trained in the `Message` field.
    member status : (AWS::Comprehend::ModelStatus | ::String), "Status", converter: AWS::Comprehend::Converters::ModelStatus

    # Additional information about the status of the classifier.
    member message : ::String, "Message"

    # The time that the document classifier was submitted for training.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that training the document classifier completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the time when the training starts on documentation
    # classifiers. You are billed for the time interval between this time
    # and the value of TrainingEndTime.
    member training_start_time : ::Time, "TrainingStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that training of the document classifier was completed.
    # Indicates the time when the training completes on documentation
    # classifiers. You are billed for the time interval between this time
    # and the value of TrainingStartTime.
    member training_end_time : ::Time, "TrainingEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The input data configuration that you supplied when you created the
    # document classifier for training.
    member input_data_config : AWS::Comprehend::DocumentClassifierInputDataConfig, "InputDataConfig"

    # Provides output results configuration parameters for custom classifier
    # jobs.
    member output_data_config : AWS::Comprehend::DocumentClassifierOutputDataConfig, "OutputDataConfig"

    # Information about the document classifier, including the number of
    # documents used for training the classifier, the number of documents
    # used for test the classifier, and an accuracy rating.
    member classifier_metadata : AWS::Comprehend::ClassifierMetadata, "ClassifierMetadata"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for a private Virtual Private Cloud (VPC)
    # containing the resources you are using for your custom classifier. For
    # more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # Indicates the mode in which the specific classifier was trained. This
    # also indicates the format of input documents and the format of the
    # confusion matrix. Each classifier can only be trained in one mode and
    # this cannot be changed once the classifier is trained.
    member mode : (AWS::Comprehend::DocumentClassifierMode | ::String), "Mode", converter: AWS::Comprehend::Converters::DocumentClassifierMode

    # ID for the KMS key that Amazon Comprehend uses to encrypt trained
    # custom models. The ModelKmsKeyId can be either of the following
    # formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member model_kms_key_id : ::String, "ModelKmsKeyId"

    # The version name that you assigned to the document classifier.
    member version_name : ::String, "VersionName"

    # The Amazon Resource Name (ARN) of the source model. This model was
    # imported from a different Amazon Web Services account to create the
    # document classifier model in your Amazon Web Services account.
    member source_model_arn : ::String, "SourceModelArn"

    # The Amazon Resource Number (ARN) of the flywheel
    member flywheel_arn : ::String, "FlywheelArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document_classifier_arn="
      @document_classifier_arn.inspect(io)
      io << ", language_code="
      @language_code.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", message="
      @message.inspect(io)
      io << ", submit_time="
      @submit_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", training_start_time="
      @training_start_time.inspect(io)
      io << ", training_end_time="
      @training_end_time.inspect(io)
      io << ", input_data_config="
      @input_data_config.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ", classifier_metadata="
      io << "[REDACTED]"
      io << ", data_access_role_arn="
      @data_access_role_arn.inspect(io)
      io << ", volume_kms_key_id="
      @volume_kms_key_id.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", mode="
      @mode.inspect(io)
      io << ", model_kms_key_id="
      @model_kms_key_id.inspect(io)
      io << ", version_name="
      @version_name.inspect(io)
      io << ", source_model_arn="
      @source_model_arn.inspect(io)
      io << ", flywheel_arn="
      @flywheel_arn.inspect(io)
      io << ">"
    end
  end

  # Describes information about a document classifier and its versions.
  class DocumentClassifierSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name that you assigned the document classifier.
    member document_classifier_name : ::String, "DocumentClassifierName"

    # The number of versions you created.
    member number_of_versions : ::Int32, "NumberOfVersions"

    # The time that the latest document classifier version was submitted for
    # processing.
    member latest_version_created_at : ::Time, "LatestVersionCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The version name you assigned to the latest document classifier
    # version.
    member latest_version_name : ::String, "LatestVersionName"

    # Provides the status of the latest document classifier version.
    member latest_version_status : (AWS::Comprehend::ModelStatus | ::String), "LatestVersionStatus", converter: AWS::Comprehend::Converters::ModelStatus

    define_shape_methods
  end

  # Specifies one of the label or labels that categorize the document being
  # analyzed.
  class DocumentLabel
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the label.
    member name : ::String, "Name"

    # The confidence score that Amazon Comprehend has this label correctly
    # attributed.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # Page number where the label occurs. This field is present in the
    # response only if your request includes the `Byte` parameter.
    member page : ::Int32, "Page"

    define_shape_methods
  end

  # Information about the document, discovered during text extraction.
  class DocumentMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Number of pages in the document.
    member pages : ::Int32, "Pages"

    # List of pages in the document, with the number of characters extracted
    # from each page.
    member extracted_characters : ::Array(AWS::Comprehend::ExtractedCharactersListItem), "ExtractedCharacters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::DocumentReadAction, DocumentReadAction,
    {TextractDetectDocumentText, "TEXTRACT_DETECT_DOCUMENT_TEXT", ""},
    {TextractAnalyzeDocument, "TEXTRACT_ANALYZE_DOCUMENT", ""},
  )

  # TABLES or FORMS
  ::AWS::Core.define_aws_enum(::AWS::Comprehend::DocumentReadFeatureTypes, DocumentReadFeatureTypes,
    {Tables, "TABLES", ""},
    {Forms, "FORMS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::DocumentReadMode, DocumentReadMode,
    {ServiceDefault, "SERVICE_DEFAULT", ""},
    {ForceDocumentReadAction, "FORCE_DOCUMENT_READ_ACTION", ""},
  )

  # Provides configuration parameters to override the default actions for
  # extracting text from PDF documents and image files.
  #
  # By default, Amazon Comprehend performs the following actions to extract
  # text from files, based on the input file type:
  #
  # - **Word files** - Amazon Comprehend parser extracts the text.
  # - **Digital PDF files** - Amazon Comprehend parser extracts the text.
  # - **Image files and scanned PDF files** - Amazon Comprehend uses the
  #   Amazon Textract `DetectDocumentText` API to extract the text.
  #
  # `DocumentReaderConfig` does not apply to plain text files or Word files.
  #
  # For image files and PDF documents, you can override these default
  # actions using the fields listed below. For more information, see
  # [Setting text extraction
  # options](https://docs.aws.amazon.com/comprehend/latest/dg/idp-set-textract-options.html)
  # in the Comprehend Developer Guide.
  class DocumentReaderConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # This field defines the Amazon Textract API operation that Amazon
    # Comprehend uses to extract text from PDF files and image files. Enter
    # one of the following values:
    #
    # - `TEXTRACT_DETECT_DOCUMENT_TEXT` - The Amazon Comprehend service uses
    #   the `DetectDocumentText` API operation.
    # - `TEXTRACT_ANALYZE_DOCUMENT` - The Amazon Comprehend service uses the
    #   `AnalyzeDocument` API operation.
    member document_read_action : (AWS::Comprehend::DocumentReadAction | ::String), "DocumentReadAction", converter: AWS::Comprehend::Converters::DocumentReadAction, required: true

    # Determines the text extraction actions for PDF files. Enter one of the
    # following values:
    #
    # - `SERVICE_DEFAULT` - use the Amazon Comprehend service defaults for
    #   PDF files.
    # - `FORCE_DOCUMENT_READ_ACTION` - Amazon Comprehend uses the Textract
    #   API specified by DocumentReadAction for all PDF files, including
    #   digital PDF files.
    member document_read_mode : (AWS::Comprehend::DocumentReadMode | ::String), "DocumentReadMode", converter: AWS::Comprehend::Converters::DocumentReadMode

    # Specifies the type of Amazon Textract features to apply. If you chose
    # `TEXTRACT_ANALYZE_DOCUMENT` as the read action, you must specify one
    # or both of the following values:
    #
    # - `TABLES` - Returns additional information about any tables that are
    #   detected in the input document.
    # - `FORMS` - Returns additional information about any forms that are
    #   detected in the input document.
    member feature_types : ::Array((AWS::Comprehend::DocumentReadFeatureTypes | ::String)), "FeatureTypes", converter: ::JSON::ArrayConverter(AWS::Comprehend::Converters::DocumentReadFeatureTypes)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::DocumentType, DocumentType,
    {NativePdf, "NATIVE_PDF", ""},
    {ScannedPdf, "SCANNED_PDF", ""},
    {MsWord, "MS_WORD", ""},
    {Image, "IMAGE", ""},
    {PlainText, "PLAIN_TEXT", ""},
    {TextractDetectDocumentTextJson, "TEXTRACT_DETECT_DOCUMENT_TEXT_JSON", ""},
    {TextractAnalyzeDocumentJson, "TEXTRACT_ANALYZE_DOCUMENT_JSON", ""},
  )

  # Document type for each page in the document.
  class DocumentTypeListItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Page number.
    member page : ::Int32, "Page"

    # Document type.
    member type_ : (AWS::Comprehend::DocumentType | ::String), "Type", converter: AWS::Comprehend::Converters::DocumentType

    define_shape_methods
  end

  # Returns the code for the dominant language in the input text and the
  # level of confidence that Amazon Comprehend has in the accuracy of the
  # detection.
  class DominantLanguage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The RFC 5646 language code for the dominant language. For more
    # information about RFC 5646, see [Tags for Identifying
    # Languages](https://tools.ietf.org/html/rfc5646) on the *IETF Tools*
    # web site.
    member language_code : ::String, "LanguageCode"

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # the detection.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Provides information for filtering a list of dominant language detection
  # jobs. For more information, see the operation.
  class DominantLanguageDetectionJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters on the name of the job.
    member job_name : ::String, "JobName"

    # Filters the list of jobs based on job status. Returns only jobs with
    # the specified status.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted before the specified time.
    # Jobs are returned in ascending order, oldest to newest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted after the specified time.
    # Jobs are returned in descending order, newest to oldest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about a dominant language detection job.
  class DominantLanguageDetectionJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier assigned to the dominant language detection job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the dominant language detection job.
    # It is a unique, fully qualified identifier for the job. It includes
    # the Amazon Web Services account, Amazon Web Services Region, and the
    # job ID. The format of the ARN is as follows:
    #
    # `arn::comprehend:::dominant-language-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:dominant-language-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The name that you assigned to the dominant language detection job.
    member job_name : ::String, "JobName"

    # The current status of the dominant language detection job. If the
    # status is `FAILED`, the `Message` field shows the reason for the
    # failure.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # A description for the status of a job.
    member message : ::String, "Message"

    # The time that the dominant language detection job was submitted for
    # processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the dominant language detection job completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The input data configuration that you supplied when you created the
    # dominant language detection job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig"

    # The output data configuration that you supplied when you created the
    # dominant language detection job.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for a private Virtual Private Cloud (VPC)
    # containing the resources you are using for your dominant language
    # detection job. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    define_shape_methods
  end

  # The filter used to determine which endpoints are returned. You can
  # filter jobs on their name, model, status, or the date and time that they
  # were created. You can only set one filter at a time.
  class EndpointFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Number (ARN) of the model to which the endpoint is
    # attached.
    member model_arn : ::String, "ModelArn"

    # Specifies the status of the endpoint being returned. Possible values
    # are: Creating, Ready, Updating, Deleting, Failed.
    member status : (AWS::Comprehend::EndpointStatus | ::String), "Status", converter: AWS::Comprehend::Converters::EndpointStatus

    # Specifies a date before which the returned endpoint or endpoints were
    # created.
    member creation_time_before : ::Time, "CreationTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Specifies a date after which the returned endpoint or endpoints were
    # created.
    member creation_time_after : ::Time, "CreationTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Specifies information about the specified endpoint. For information
  # about endpoints, see [Managing
  # endpoints](https://docs.aws.amazon.com/comprehend/latest/dg/manage-endpoints.html).
  class EndpointProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Number (ARN) of the endpoint.
    member endpoint_arn : ::String, "EndpointArn"

    # Specifies the status of the endpoint. Because the endpoint updates and
    # creation are asynchronous, so customers will need to wait for the
    # endpoint to be `Ready` status before making inference requests.
    member status : (AWS::Comprehend::EndpointStatus | ::String), "Status", converter: AWS::Comprehend::Converters::EndpointStatus

    # Specifies a reason for failure in cases of `Failed` status.
    member message : ::String, "Message"

    # The Amazon Resource Number (ARN) of the model to which the endpoint is
    # attached.
    member model_arn : ::String, "ModelArn"

    # ARN of the new model to use for updating an existing endpoint. This
    # ARN is going to be different from the model ARN when the update is in
    # progress
    member desired_model_arn : ::String, "DesiredModelArn"

    # The desired number of inference units to be used by the model using
    # this endpoint.
    #
    # Each inference unit represents of a throughput of 100 characters per
    # second.
    member desired_inference_units : ::Int32, "DesiredInferenceUnits"

    # The number of inference units currently used by the model using this
    # endpoint.
    member current_inference_units : ::Int32, "CurrentInferenceUnits"

    # The creation date and time of the endpoint.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the endpoint was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to trained custom models encrypted with a
    # customer managed key (ModelKmsKeyId).
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Data access role ARN to use in case the new model is encrypted with a
    # customer KMS key.
    member desired_data_access_role_arn : ::String, "DesiredDataAccessRoleArn"

    # The Amazon Resource Number (ARN) of the flywheel
    member flywheel_arn : ::String, "FlywheelArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::EndpointStatus, EndpointStatus,
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {InService, "IN_SERVICE", ""},
    {Updating, "UPDATING", ""},
  )

  # Provides information for filtering a list of dominant language detection
  # jobs. For more information, see the operation.
  class EntitiesDetectionJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters on the name of the job.
    member job_name : ::String, "JobName"

    # Filters the list of jobs based on job status. Returns only jobs with
    # the specified status.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted before the specified time.
    # Jobs are returned in ascending order, oldest to newest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted after the specified time.
    # Jobs are returned in descending order, newest to oldest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about an entities detection job.
  class EntitiesDetectionJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier assigned to the entities detection job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the entities detection job. It is a
    # unique, fully qualified identifier for the job. It includes the Amazon
    # Web Services account, Amazon Web Services Region, and the job ID. The
    # format of the ARN is as follows:
    #
    # `arn::comprehend:::entities-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:entities-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The name that you assigned the entities detection job.
    member job_name : ::String, "JobName"

    # The current status of the entities detection job. If the status is
    # `FAILED`, the `Message` field shows the reason for the failure.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # A description of the status of a job.
    member message : ::String, "Message"

    # The time that the entities detection job was submitted for processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the entities detection job completed
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) that identifies the entity recognizer.
    member entity_recognizer_arn : ::String, "EntityRecognizerArn"

    # The input data configuration that you supplied when you created the
    # entities detection job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig"

    # The output data configuration that you supplied when you created the
    # entities detection job.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig"

    # The language code of the input documents.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for a private Virtual Private Cloud (VPC)
    # containing the resources you are using for your entity detection job.
    # For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # The Amazon Resource Name (ARN) of the flywheel associated with this
    # job.
    member flywheel_arn : ::String, "FlywheelArn"

    define_shape_methods
  end

  # Provides information about an entity.
  class Entity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # the detection.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The entity type. For entity detection using the built-in model, this
    # field contains one of the standard entity types listed below.
    #
    # For custom entity detection, this field contains one of the entity
    # types that you specified when you trained your custom model.
    member type_ : (AWS::Comprehend::EntityType | ::String), "Type", converter: AWS::Comprehend::Converters::EntityType

    # The text of the entity.
    member text : ::String, "Text"

    # The zero-based offset from the beginning of the source text to the
    # first character in the entity.
    #
    # This field is empty for non-text input.
    member begin_offset : ::Int32, "BeginOffset"

    # The zero-based offset from the beginning of the source text to the
    # last character in the entity.
    #
    # This field is empty for non-text input.
    member end_offset : ::Int32, "EndOffset"

    # A reference to each block for this entity. This field is empty for
    # plain-text input.
    member block_references : ::Array(AWS::Comprehend::BlockReference), "BlockReferences"

    define_shape_methods
  end

  # Specifies one of the label or labels that categorize the personally
  # identifiable information (PII) entity being analyzed.
  class EntityLabel
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the label.
    member name : (AWS::Comprehend::PiiEntityType | ::String), "Name", converter: AWS::Comprehend::Converters::PiiEntityType

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # the detection.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Configuration required for an entity recognition model.
  class EntityRecognitionConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Up to 25 entity types that the model is trained to recognize.
    member entity_types : ::Array(AWS::Comprehend::EntityTypesListItem), "EntityTypes", required: true

    define_shape_methods
  end

  # Describes the annotations associated with a entity recognizer.
  class EntityRecognizerAnnotations
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon S3 location where the annotations for an entity
    # recognizer are located. The URI must be in the same Region as the API
    # endpoint that you are calling.
    member s3_uri : ::String, "S3Uri", required: true

    # Specifies the Amazon S3 location where the test annotations for an
    # entity recognizer are located. The URI must be in the same Region as
    # the API endpoint that you are calling.
    member test_s3_uri : ::String, "TestS3Uri"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::EntityRecognizerDataFormat, EntityRecognizerDataFormat,
    {ComprehendCsv, "COMPREHEND_CSV", ""},
    {AugmentedManifest, "AUGMENTED_MANIFEST", ""},
  )

  # Describes the training documents submitted with an entity recognizer.
  class EntityRecognizerDocuments
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon S3 location where the training documents for an
    # entity recognizer are located. The URI must be in the same Region as
    # the API endpoint that you are calling.
    member s3_uri : ::String, "S3Uri", required: true

    # Specifies the Amazon S3 location where the test documents for an
    # entity recognizer are located. The URI must be in the same Amazon Web
    # Services Region as the API endpoint that you are calling.
    member test_s3_uri : ::String, "TestS3Uri"

    # Specifies how the text in an input file should be processed. This is
    # optional, and the default is ONE_DOC_PER_LINE. ONE_DOC_PER_FILE - Each
    # file is considered a separate document. Use this option when you are
    # processing large documents, such as newspaper articles or scientific
    # papers. ONE_DOC_PER_LINE - Each line in a file is considered a
    # separate document. Use this option when you are processing many short
    # documents, such as text messages.
    member input_format : (AWS::Comprehend::InputFormat | ::String), "InputFormat", converter: AWS::Comprehend::Converters::InputFormat

    define_shape_methods
  end

  # Describes the entity list submitted with an entity recognizer.
  class EntityRecognizerEntityList
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the Amazon S3 location where the entity list is located. The
    # URI must be in the same Region as the API endpoint that you are
    # calling.
    member s3_uri : ::String, "S3Uri", required: true

    define_shape_methods
  end

  # Detailed information about the accuracy of an entity recognizer.
  class EntityRecognizerEvaluationMetrics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A measure of the usefulness of the recognizer results in the test
    # data. High precision means that the recognizer returned substantially
    # more relevant results than irrelevant ones.
    member precision : ::Float64, "Precision", converter: AWS::JSON::Float64Converter

    # A measure of how complete the recognizer results are for the test
    # data. High recall means that the recognizer returned most of the
    # relevant results.
    member recall : ::Float64, "Recall", converter: AWS::JSON::Float64Converter

    # A measure of how accurate the recognizer results are for the test
    # data. It is derived from the `Precision` and `Recall` values. The
    # `F1Score` is the harmonic average of the two scores. For plain text
    # entity recognizer models, the range is 0 to 100, where 100 is the best
    # score. For PDF/Word entity recognizer models, the range is 0 to 1,
    # where 1 is the best score.
    member f1_score : ::Float64, "F1Score", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Provides information for filtering a list of entity recognizers. You can
  # only specify one filtering parameter in a request. For more information,
  # see the `ListEntityRecognizers` operation./>
  class EntityRecognizerFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of an entity recognizer.
    member status : (AWS::Comprehend::ModelStatus | ::String), "Status", converter: AWS::Comprehend::Converters::ModelStatus

    # The name that you assigned the entity recognizer.
    member recognizer_name : ::String, "RecognizerName"

    # Filters the list of entities based on the time that the list was
    # submitted for processing. Returns only jobs submitted before the
    # specified time. Jobs are returned in descending order, newest to
    # oldest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of entities based on the time that the list was
    # submitted for processing. Returns only jobs submitted after the
    # specified time. Jobs are returned in ascending order, oldest to
    # newest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Specifies the format and location of the input data.
  class EntityRecognizerInputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The entity types in the labeled training data that Amazon Comprehend
    # uses to train the custom entity recognizer. Any entity types that you
    # don't specify are ignored.
    #
    # A maximum of 25 entity types can be used at one time to train an
    # entity recognizer. Entity types must not contain the following invalid
    # characters: \n (line break), \\n (escaped line break), \r (carriage
    # return), \\r (escaped carriage return), \t (tab), \\t (escaped tab),
    # space, and , (comma).
    member entity_types : ::Array(AWS::Comprehend::EntityTypesListItem), "EntityTypes", required: true

    # The format of your training data:
    #
    # - `COMPREHEND_CSV`: A CSV file that supplements your training
    #   documents. The CSV file contains information about the custom
    #   entities that your trained model will detect. The required format of
    #   the file depends on whether you are providing annotations or an
    #   entity list. If you use this value, you must provide your CSV file
    #   by using either the `Annotations` or `EntityList` parameters. You
    #   must provide your training documents by using the `Documents`
    #   parameter.
    # - `AUGMENTED_MANIFEST`: A labeled dataset that is produced by Amazon
    #   SageMaker Ground Truth. This file is in JSON lines format. Each line
    #   is a complete JSON object that contains a training document and its
    #   labels. Each label annotates a named entity in the training
    #   document. If you use this value, you must provide the
    #   `AugmentedManifests` parameter in your request.
    #
    # If you don't specify a value, Amazon Comprehend uses `COMPREHEND_CSV`
    # as the default.
    member data_format : (AWS::Comprehend::EntityRecognizerDataFormat | ::String), "DataFormat", converter: AWS::Comprehend::Converters::EntityRecognizerDataFormat

    # The S3 location of the folder that contains the training documents for
    # your custom entity recognizer.
    #
    # This parameter is required if you set `DataFormat` to
    # `COMPREHEND_CSV`.
    member documents : AWS::Comprehend::EntityRecognizerDocuments, "Documents"

    # The S3 location of the CSV file that annotates your training
    # documents.
    member annotations : AWS::Comprehend::EntityRecognizerAnnotations, "Annotations"

    # The S3 location of the CSV file that has the entity list for your
    # custom entity recognizer.
    member entity_list : AWS::Comprehend::EntityRecognizerEntityList, "EntityList"

    # A list of augmented manifest files that provide training data for your
    # custom model. An augmented manifest file is a labeled dataset that is
    # produced by Amazon SageMaker Ground Truth.
    #
    # This parameter is required if you set `DataFormat` to
    # `AUGMENTED_MANIFEST`.
    member augmented_manifests : ::Array(AWS::Comprehend::AugmentedManifestsListItem), "AugmentedManifests"

    define_shape_methods
  end

  # Detailed information about an entity recognizer.
  class EntityRecognizerMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of documents in the input data that were used to train the
    # entity recognizer. Typically this is 80 to 90 percent of the input
    # documents.
    member number_of_trained_documents : ::Int32, "NumberOfTrainedDocuments"

    # The number of documents in the input data that were used to test the
    # entity recognizer. Typically this is 10 to 20 percent of the input
    # documents.
    member number_of_test_documents : ::Int32, "NumberOfTestDocuments"

    # Detailed information about the accuracy of an entity recognizer.
    member evaluation_metrics : AWS::Comprehend::EntityRecognizerEvaluationMetrics, "EvaluationMetrics"

    # Entity types from the metadata of an entity recognizer.
    member entity_types : ::Array(AWS::Comprehend::EntityRecognizerMetadataEntityTypesListItem), "EntityTypes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " number_of_trained_documents="
      io << "[REDACTED]"
      io << ", number_of_test_documents="
      io << "[REDACTED]"
      io << ", evaluation_metrics="
      io << "[REDACTED]"
      io << ", entity_types="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Individual item from the list of entity types in the metadata of an
  # entity recognizer.
  class EntityRecognizerMetadataEntityTypesListItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Type of entity from the list of entity types in the metadata of an
    # entity recognizer.
    member type_ : ::String, "Type"

    # Detailed information about the accuracy of the entity recognizer for a
    # specific item on the list of entity types.
    member evaluation_metrics : AWS::Comprehend::EntityTypesEvaluationMetrics, "EvaluationMetrics"

    # Indicates the number of times the given entity type was seen in the
    # training data.
    member number_of_train_mentions : ::Int32, "NumberOfTrainMentions"

    define_shape_methods
  end

  # Output data configuration.
  class EntityRecognizerOutputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 prefix for the data lake location of the flywheel
    # statistics.
    member flywheel_stats_s3_prefix : ::String, "FlywheelStatsS3Prefix"

    define_shape_methods
  end

  # Describes information about an entity recognizer.
  class EntityRecognizerProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) that identifies the entity recognizer.
    member entity_recognizer_arn : ::String, "EntityRecognizerArn"

    # The language of the input documents. All documents must be in the same
    # language. Only English ("en") is currently supported.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode

    # Provides the status of the entity recognizer.
    member status : (AWS::Comprehend::ModelStatus | ::String), "Status", converter: AWS::Comprehend::Converters::ModelStatus

    # A description of the status of the recognizer.
    member message : ::String, "Message"

    # The time that the recognizer was submitted for processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the recognizer creation completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that training of the entity recognizer started.
    member training_start_time : ::Time, "TrainingStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that training of the entity recognizer was completed.
    member training_end_time : ::Time, "TrainingEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The input data properties of an entity recognizer.
    member input_data_config : AWS::Comprehend::EntityRecognizerInputDataConfig, "InputDataConfig"

    # Provides information about an entity recognizer.
    member recognizer_metadata : AWS::Comprehend::EntityRecognizerMetadata, "RecognizerMetadata"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for a private Virtual Private Cloud (VPC)
    # containing the resources you are using for your custom entity
    # recognizer. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # ID for the KMS key that Amazon Comprehend uses to encrypt trained
    # custom models. The ModelKmsKeyId can be either of the following
    # formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member model_kms_key_id : ::String, "ModelKmsKeyId"

    # The version name you assigned to the entity recognizer.
    member version_name : ::String, "VersionName"

    # The Amazon Resource Name (ARN) of the source model. This model was
    # imported from a different Amazon Web Services account to create the
    # entity recognizer model in your Amazon Web Services account.
    member source_model_arn : ::String, "SourceModelArn"

    # The Amazon Resource Number (ARN) of the flywheel
    member flywheel_arn : ::String, "FlywheelArn"

    # Output data configuration.
    member output_data_config : AWS::Comprehend::EntityRecognizerOutputDataConfig, "OutputDataConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_recognizer_arn="
      @entity_recognizer_arn.inspect(io)
      io << ", language_code="
      @language_code.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", message="
      @message.inspect(io)
      io << ", submit_time="
      @submit_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", training_start_time="
      @training_start_time.inspect(io)
      io << ", training_end_time="
      @training_end_time.inspect(io)
      io << ", input_data_config="
      @input_data_config.inspect(io)
      io << ", recognizer_metadata="
      io << "[REDACTED]"
      io << ", data_access_role_arn="
      @data_access_role_arn.inspect(io)
      io << ", volume_kms_key_id="
      @volume_kms_key_id.inspect(io)
      io << ", vpc_config="
      @vpc_config.inspect(io)
      io << ", model_kms_key_id="
      @model_kms_key_id.inspect(io)
      io << ", version_name="
      @version_name.inspect(io)
      io << ", source_model_arn="
      @source_model_arn.inspect(io)
      io << ", flywheel_arn="
      @flywheel_arn.inspect(io)
      io << ", output_data_config="
      @output_data_config.inspect(io)
      io << ">"
    end
  end

  # Describes the information about an entity recognizer and its versions.
  class EntityRecognizerSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name that you assigned the entity recognizer.
    member recognizer_name : ::String, "RecognizerName"

    # The number of versions you created.
    member number_of_versions : ::Int32, "NumberOfVersions"

    # The time that the latest entity recognizer version was submitted for
    # processing.
    member latest_version_created_at : ::Time, "LatestVersionCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The version name you assigned to the latest entity recognizer version.
    member latest_version_name : ::String, "LatestVersionName"

    # Provides the status of the latest entity recognizer version.
    member latest_version_status : (AWS::Comprehend::ModelStatus | ::String), "LatestVersionStatus", converter: AWS::Comprehend::Converters::ModelStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::EntityType, EntityType,
    {Person, "PERSON", ""},
    {Location, "LOCATION", ""},
    {Organization, "ORGANIZATION", ""},
    {CommercialItem, "COMMERCIAL_ITEM", ""},
    {Event, "EVENT", ""},
    {Date, "DATE", ""},
    {Quantity, "QUANTITY", ""},
    {Title, "TITLE", ""},
    {Other, "OTHER", ""},
  )

  # Detailed information about the accuracy of an entity recognizer for a
  # specific entity type.
  class EntityTypesEvaluationMetrics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A measure of the usefulness of the recognizer results for a specific
    # entity type in the test data. High precision means that the recognizer
    # returned substantially more relevant results than irrelevant ones.
    member precision : ::Float64, "Precision", converter: AWS::JSON::Float64Converter

    # A measure of how complete the recognizer results are for a specific
    # entity type in the test data. High recall means that the recognizer
    # returned most of the relevant results.
    member recall : ::Float64, "Recall", converter: AWS::JSON::Float64Converter

    # A measure of how accurate the recognizer results are for a specific
    # entity type in the test data. It is derived from the `Precision` and
    # `Recall` values. The `F1Score` is the harmonic average of the two
    # scores. The highest score is 1, and the worst score is 0.
    member f1_score : ::Float64, "F1Score", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # An entity type within a labeled training dataset that Amazon Comprehend
  # uses to train a custom entity recognizer.
  class EntityTypesListItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An entity type within a labeled training dataset that Amazon
    # Comprehend uses to train a custom entity recognizer.
    #
    # Entity types must not contain the following invalid characters: \n
    # (line break), \\n (escaped line break, \r (carriage return), \\r
    # (escaped carriage return), \t (tab), \\t (escaped tab), and , (comma).
    member type_ : ::String, "Type", required: true

    define_shape_methods
  end

  # Text extraction encountered one or more page-level errors in the input
  # document.
  #
  # The `ErrorCode` contains one of the following values:
  #
  # - TEXTRACT_BAD_PAGE - Amazon Textract cannot read the page. For more
  #   information about page limits in Amazon Textract, see [Page Quotas in
  #   Amazon
  #   Textract](https://docs.aws.amazon.com/textract/latest/dg/limits-document.html).
  # - TEXTRACT_PROVISIONED_THROUGHPUT_EXCEEDED - The number of requests
  #   exceeded your throughput limit. For more information about throughput
  #   quotas in Amazon Textract, see [Default quotas in Amazon
  #   Textract](https://docs.aws.amazon.com/textract/latest/dg/limits-quotas-explained.html).
  # - PAGE_CHARACTERS_EXCEEDED - Too many text characters on the page
  #   (10,000 characters maximum).
  # - PAGE_SIZE_EXCEEDED - The maximum page size is 10 MB.
  # - INTERNAL_SERVER_ERROR - The request encountered a service issue. Try
  #   the API request again.
  class ErrorsListItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Page number where the error occurred.
    member page : ::Int32, "Page"

    # Error code for the cause of the error.
    member error_code : (AWS::Comprehend::PageBasedErrorCode | ::String), "ErrorCode", converter: AWS::Comprehend::Converters::PageBasedErrorCode

    # Text message explaining the reason for the error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Provides information for filtering a list of event detection jobs.
  class EventsDetectionJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters on the name of the events detection job.
    member job_name : ::String, "JobName"

    # Filters the list of jobs based on job status. Returns only jobs with
    # the specified status.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted before the specified time.
    # Jobs are returned in ascending order, oldest to newest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted after the specified time.
    # Jobs are returned in descending order, newest to oldest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about an events detection job.
  class EventsDetectionJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier assigned to the events detection job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the events detection job. It is a
    # unique, fully qualified identifier for the job. It includes the Amazon
    # Web Services account, Amazon Web Services Region, and the job ID. The
    # format of the ARN is as follows:
    #
    # `arn::comprehend:::events-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:events-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The name you assigned the events detection job.
    member job_name : ::String, "JobName"

    # The current status of the events detection job.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # A description of the status of the events detection job.
    member message : ::String, "Message"

    # The time that the events detection job was submitted for processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the events detection job completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The input data configuration that you supplied when you created the
    # events detection job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig"

    # The output data configuration that you supplied when you created the
    # events detection job.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig"

    # The language code of the input documents.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # The types of events that are detected by the job.
    member target_event_types : ::Array(::String), "TargetEventTypes"

    define_shape_methods
  end

  # Array of the number of characters extracted from each page.
  class ExtractedCharactersListItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Page number.
    member page : ::Int32, "Page"

    # Number of characters extracted from each page.
    member count : ::Int32, "Count"

    define_shape_methods
  end

  # Filter the flywheels based on creation time or flywheel status.
  class FlywheelFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter the flywheels based on the flywheel status.
    member status : (AWS::Comprehend::FlywheelStatus | ::String), "Status", converter: AWS::Comprehend::Converters::FlywheelStatus

    # Filter the flywheels to include flywheels created after the specified
    # time.
    member creation_time_after : ::Time, "CreationTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    # Filter the flywheels to include flywheels created before the specified
    # time.
    member creation_time_before : ::Time, "CreationTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Filter the flywheel iterations based on creation time.
  class FlywheelIterationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filter the flywheel iterations to include iterations created after the
    # specified time.
    member creation_time_after : ::Time, "CreationTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    # Filter the flywheel iterations to include iterations created before
    # the specified time.
    member creation_time_before : ::Time, "CreationTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The configuration properties of a flywheel iteration.
  class FlywheelIterationProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member flywheel_arn : ::String, "FlywheelArn"

    member flywheel_iteration_id : ::String, "FlywheelIterationId"

    # The creation start time of the flywheel iteration.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The completion time of this flywheel iteration.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the flywheel iteration.
    member status : (AWS::Comprehend::FlywheelIterationStatus | ::String), "Status", converter: AWS::Comprehend::Converters::FlywheelIterationStatus

    # A description of the status of the flywheel iteration.
    member message : ::String, "Message"

    # The ARN of the evaluated model associated with this flywheel
    # iteration.
    member evaluated_model_arn : ::String, "EvaluatedModelArn"

    member evaluated_model_metrics : AWS::Comprehend::FlywheelModelEvaluationMetrics, "EvaluatedModelMetrics"

    # The ARN of the trained model associated with this flywheel iteration.
    member trained_model_arn : ::String, "TrainedModelArn"

    # The metrics associated with the trained model.
    member trained_model_metrics : AWS::Comprehend::FlywheelModelEvaluationMetrics, "TrainedModelMetrics"

    member evaluation_manifest_s3_prefix : ::String, "EvaluationManifestS3Prefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::FlywheelIterationStatus, FlywheelIterationStatus,
    {Training, "TRAINING", ""},
    {Evaluating, "EVALUATING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {StopRequested, "STOP_REQUESTED", ""},
    {Stopped, "STOPPED", ""},
  )

  # The evaluation metrics associated with the evaluated model.
  class FlywheelModelEvaluationMetrics
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The average F1 score from the evaluation metrics.
    member average_f1_score : ::Float64, "AverageF1Score", converter: AWS::JSON::Float64Converter

    # Average precision metric for the model.
    member average_precision : ::Float64, "AveragePrecision", converter: AWS::JSON::Float64Converter

    # Average recall metric for the model.
    member average_recall : ::Float64, "AverageRecall", converter: AWS::JSON::Float64Converter

    # Average accuracy metric for the model.
    member average_accuracy : ::Float64, "AverageAccuracy", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The flywheel properties.
  class FlywheelProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Number (ARN) of the flywheel.
    member flywheel_arn : ::String, "FlywheelArn"

    # The Amazon Resource Number (ARN) of the active model version.
    member active_model_arn : ::String, "ActiveModelArn"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend permission to access the flywheel data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Configuration about the model associated with a flywheel.
    member task_config : AWS::Comprehend::TaskConfig, "TaskConfig"

    # Amazon S3 URI of the data lake location.
    member data_lake_s3_uri : ::String, "DataLakeS3Uri"

    # Data security configuration.
    member data_security_config : AWS::Comprehend::DataSecurityConfig, "DataSecurityConfig"

    # The status of the flywheel.
    member status : (AWS::Comprehend::FlywheelStatus | ::String), "Status", converter: AWS::Comprehend::Converters::FlywheelStatus

    # Model type of the flywheel's model.
    member model_type : (AWS::Comprehend::ModelType | ::String), "ModelType", converter: AWS::Comprehend::Converters::ModelType

    # A description of the status of the flywheel.
    member message : ::String, "Message"

    # Creation time of the flywheel.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Last modified time for the flywheel.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The most recent flywheel iteration.
    member latest_flywheel_iteration : ::String, "LatestFlywheelIteration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::FlywheelStatus, FlywheelStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Flywheel summary information.
  class FlywheelSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Number (ARN) of the flywheel
    member flywheel_arn : ::String, "FlywheelArn"

    # ARN of the active model version for the flywheel.
    member active_model_arn : ::String, "ActiveModelArn"

    # Amazon S3 URI of the data lake location.
    member data_lake_s3_uri : ::String, "DataLakeS3Uri"

    # The status of the flywheel.
    member status : (AWS::Comprehend::FlywheelStatus | ::String), "Status", converter: AWS::Comprehend::Converters::FlywheelStatus

    # Model type of the flywheel's model.
    member model_type : (AWS::Comprehend::ModelType | ::String), "ModelType", converter: AWS::Comprehend::Converters::ModelType

    # A description of the status of the flywheel.
    member message : ::String, "Message"

    # Creation time of the flywheel.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Last modified time for the flywheel.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The most recent flywheel iteration.
    member latest_flywheel_iteration : ::String, "LatestFlywheelIteration"

    define_shape_methods
  end

  # Information about the location of items on a document page.
  #
  # For additional information, see
  # [Geometry](https://docs.aws.amazon.com/textract/latest/dg/API_Geometry.html)
  # in the Amazon Textract API reference.
  class Geometry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An axis-aligned coarse representation of the location of the
    # recognized item on the document page.
    member bounding_box : AWS::Comprehend::BoundingBox, "BoundingBox"

    # Within the bounding box, a fine-grained polygon around the recognized
    # item.
    member polygon : ::Array(AWS::Comprehend::Point), "Polygon"

    define_shape_methods
  end

  class ImportModelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model to import.
    member source_model_arn : ::String, "SourceModelArn", required: true

    # The name to assign to the custom model that is created in Amazon
    # Comprehend by this import.
    member model_name : ::String, "ModelName"

    # The version name given to the custom model that is created by this
    # import. Version names can have a maximum of 256 characters.
    # Alphanumeric characters, hyphens (-) and underscores (_) are allowed.
    # The version name must be unique among all models with the same
    # classifier name in the account/Region.
    member version_name : ::String, "VersionName"

    # ID for the KMS key that Amazon Comprehend uses to encrypt trained
    # custom models. The ModelKmsKeyId can be either of the following
    # formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member model_kms_key_id : ::String, "ModelKmsKeyId"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend permission to use Amazon Key Management Service (KMS) to
    # encrypt or decrypt the custom model.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Tags to associate with the custom model that is created by this
    # import. A tag is a key-value pair that adds as a metadata to a
    # resource used by Amazon Comprehend. For example, a tag with "Sales" as
    # the key might be added to a resource to indicate its use by the sales
    # department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods
  end

  class ImportModelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the custom model being imported.
    member model_arn : ::String, "ModelArn"

    define_shape_methods
  end

  # The input properties for an inference job. The document reader config
  # field applies only to non-text inputs for custom analysis.
  class InputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 URI for the input data. The URI must be in same Region
    # as the API endpoint that you are calling. The URI can point to a
    # single input file or it can provide the prefix for a collection of
    # data files.
    #
    # For example, if you use the URI `S3://bucketName/prefix`, if the
    # prefix is a single file, Amazon Comprehend uses that file as input. If
    # more than one file begins with the prefix, Amazon Comprehend uses all
    # of them as input.
    member s3_uri : ::String, "S3Uri", required: true

    # Specifies how the text in an input file should be processed:
    #
    # - `ONE_DOC_PER_FILE` - Each file is considered a separate document.
    #   Use this option when you are processing large documents, such as
    #   newspaper articles or scientific papers.
    # - `ONE_DOC_PER_LINE` - Each line in a file is considered a separate
    #   document. Use this option when you are processing many short
    #   documents, such as text messages.
    member input_format : (AWS::Comprehend::InputFormat | ::String), "InputFormat", converter: AWS::Comprehend::Converters::InputFormat

    # Provides configuration parameters to override the default actions for
    # extracting text from PDF documents and image files.
    member document_reader_config : AWS::Comprehend::DocumentReaderConfig, "DocumentReaderConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::InputFormat, InputFormat,
    {OneDocPerFile, "ONE_DOC_PER_FILE", ""},
    {OneDocPerLine, "ONE_DOC_PER_LINE", ""},
  )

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

  # The filter specified for the operation is invalid. Specify a different
  # filter.
  class InvalidFilterException < ServiceError
    cbor_error InvalidFilterExceptionPayload, message: message
  end

  # Provides additional detail about why the request failed.
  class InvalidRequestDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Reason codes include the following values:
    #
    # - DOCUMENT_SIZE_EXCEEDED - Document size is too large. Check the size
    #   of your file and resubmit the request.
    # - UNSUPPORTED_DOC_TYPE - Document type is not supported. Check the
    #   file type and resubmit the request.
    # - PAGE_LIMIT_EXCEEDED - Too many pages in the document. Check the
    #   number of pages in your file and resubmit the request.
    # - TEXTRACT_ACCESS_DENIED - Access denied to Amazon Textract. Verify
    #   that your account has permission to use Amazon Textract API
    #   operations and resubmit the request.
    # - NOT_TEXTRACT_JSON - Document is not Amazon Textract JSON format.
    #   Verify the format and resubmit the request.
    # - MISMATCHED_TOTAL_PAGE_COUNT - Check the number of pages in your file
    #   and resubmit the request.
    # - INVALID_DOCUMENT - Invalid document. Check the file and resubmit the
    #   request.
    member reason : (AWS::Comprehend::InvalidRequestDetailReason | ::String), "Reason", converter: AWS::Comprehend::Converters::InvalidRequestDetailReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::InvalidRequestDetailReason, InvalidRequestDetailReason,
    {DocumentSizeExceeded, "DOCUMENT_SIZE_EXCEEDED", ""},
    {UnsupportedDocType, "UNSUPPORTED_DOC_TYPE", ""},
    {PageLimitExceeded, "PAGE_LIMIT_EXCEEDED", ""},
    {TextractAccessDenied, "TEXTRACT_ACCESS_DENIED", ""},
  )

  struct InvalidRequestExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member reason : (AWS::Comprehend::InvalidRequestReason | ::String), "Reason", converter: AWS::Comprehend::Converters::InvalidRequestReason

    member detail : AWS::Comprehend::InvalidRequestDetail, "Detail"

    define_shape_methods
  end

  # The request is invalid.
  class InvalidRequestException < ServiceError
    cbor_error InvalidRequestExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::InvalidRequestReason, InvalidRequestReason,
    {InvalidDocument, "INVALID_DOCUMENT", ""},
  )

  struct JobNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified job was not found. Check the job ID and try again.
  class JobNotFoundException < ServiceError
    cbor_error JobNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::JobStatus, JobStatus,
    {Submitted, "SUBMITTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {StopRequested, "STOP_REQUESTED", ""},
    {Stopped, "STOPPED", ""},
  )

  # Describes a key noun phrase.
  class KeyPhrase
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # the detection.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The text of a key noun phrase.
    member text : ::String, "Text"

    # The zero-based offset from the beginning of the source text to the
    # first character in the key phrase.
    member begin_offset : ::Int32, "BeginOffset"

    # The zero-based offset from the beginning of the source text to the
    # last character in the key phrase.
    member end_offset : ::Int32, "EndOffset"

    define_shape_methods
  end

  # Provides information for filtering a list of dominant language detection
  # jobs. For more information, see the operation.
  class KeyPhrasesDetectionJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters on the name of the job.
    member job_name : ::String, "JobName"

    # Filters the list of jobs based on job status. Returns only jobs with
    # the specified status.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted before the specified time.
    # Jobs are returned in ascending order, oldest to newest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted after the specified time.
    # Jobs are returned in descending order, newest to oldest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about a key phrases detection job.
  class KeyPhrasesDetectionJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier assigned to the key phrases detection job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the key phrases detection job. It is
    # a unique, fully qualified identifier for the job. It includes the
    # Amazon Web Services account, Amazon Web Services Region, and the job
    # ID. The format of the ARN is as follows:
    #
    # `arn::comprehend:::key-phrases-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:key-phrases-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The name that you assigned the key phrases detection job.
    member job_name : ::String, "JobName"

    # The current status of the key phrases detection job. If the status is
    # `FAILED`, the `Message` field shows the reason for the failure.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # A description of the status of a job.
    member message : ::String, "Message"

    # The time that the key phrases detection job was submitted for
    # processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the key phrases detection job completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The input data configuration that you supplied when you created the
    # key phrases detection job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig"

    # The output data configuration that you supplied when you created the
    # key phrases detection job.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig"

    # The language code of the input documents.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # ID for the KMS key that Amazon Comprehend uses to encrypt data on the
    # storage volume attached to the ML compute instance(s) that process the
    # analysis job. The VolumeKmsKeyId can be either of the following
    # formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for a private Virtual Private Cloud (VPC)
    # containing the resources you are using for your key phrases detection
    # job. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    define_shape_methods
  end

  struct KmsKeyValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The KMS customer managed key (CMK) entered cannot be validated. Verify
  # the key and re-enter it.
  class KmsKeyValidationException < ServiceError
    cbor_error KmsKeyValidationExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::LanguageCode, LanguageCode,
    {En, "en", ""},
    {Es, "es", ""},
    {Fr, "fr", ""},
    {De, "de", ""},
    {It, "it", ""},
    {Pt, "pt", ""},
    {Ar, "ar", ""},
    {Hi, "hi", ""},
    {Ja, "ja", ""},
    {Ko, "ko", ""},
    {Zh, "zh", ""},
    {ZhTw, "zh-TW", ""},
  )

  class ListDatasetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Number (ARN) of the flywheel.
    member flywheel_arn : ::String, "FlywheelArn"

    # Filters the datasets to be returned in the response.
    member filter : AWS::Comprehend::DatasetFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a response. The default is 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDatasetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The dataset properties list.
    member dataset_properties_list : ::Array(AWS::Comprehend::DatasetProperties), "DatasetPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDocumentClassificationJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs on their
    # names, status, or the date and time that they were submitted. You can
    # only set one filter at a time.
    member filter : AWS::Comprehend::DocumentClassificationJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDocumentClassificationJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job returned.
    member document_classification_job_properties_list : ::Array(AWS::Comprehend::DocumentClassificationJobProperties), "DocumentClassificationJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDocumentClassifierSummariesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return on each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDocumentClassifierSummariesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of summaries of document classifiers.
    member document_classifier_summaries_list : ::Array(AWS::Comprehend::DocumentClassifierSummary), "DocumentClassifierSummariesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDocumentClassifiersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs on their name,
    # status, or the date and time that they were submitted. You can only
    # set one filter at a time.
    member filter : AWS::Comprehend::DocumentClassifierFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDocumentClassifiersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job returned.
    member document_classifier_properties_list : ::Array(AWS::Comprehend::DocumentClassifierProperties), "DocumentClassifierPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " document_classifier_properties_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListDominantLanguageDetectionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters that jobs that are returned. You can filter jobs on their
    # name, status, or the date and time that they were submitted. You can
    # only set one filter at a time.
    member filter : AWS::Comprehend::DominantLanguageDetectionJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDominantLanguageDetectionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member dominant_language_detection_job_properties_list : ::Array(AWS::Comprehend::DominantLanguageDetectionJobProperties), "DominantLanguageDetectionJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEndpointsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the endpoints that are returned. You can filter endpoints on
    # their name, model, status, or the date and time that they were
    # created. You can only set one filter at a time.
    member filter : AWS::Comprehend::EndpointFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEndpointsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Displays a list of endpoint properties being retrieved by the service
    # in response to the request.
    member endpoint_properties_list : ::Array(AWS::Comprehend::EndpointProperties), "EndpointPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEntitiesDetectionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs on their name,
    # status, or the date and time that they were submitted. You can only
    # set one filter at a time.
    member filter : AWS::Comprehend::EntitiesDetectionJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEntitiesDetectionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member entities_detection_job_properties_list : ::Array(AWS::Comprehend::EntitiesDetectionJobProperties), "EntitiesDetectionJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEntityRecognizerSummariesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return on each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEntityRecognizerSummariesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list entity recognizer summaries.
    member entity_recognizer_summaries_list : ::Array(AWS::Comprehend::EntityRecognizerSummary), "EntityRecognizerSummariesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEntityRecognizersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the list of entities returned. You can filter on `Status`,
    # `SubmitTimeBefore`, or `SubmitTimeAfter`. You can only set one filter
    # at a time.
    member filter : AWS::Comprehend::EntityRecognizerFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return on each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEntityRecognizersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of properties of an entity recognizer.
    member entity_recognizer_properties_list : ::Array(AWS::Comprehend::EntityRecognizerProperties), "EntityRecognizerPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_recognizer_properties_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListEventsDetectionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs on their name,
    # status, or the date and time that they were submitted. You can only
    # set one filter at a time.
    member filter : AWS::Comprehend::EventsDetectionJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEventsDetectionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member events_detection_job_properties_list : ::Array(AWS::Comprehend::EventsDetectionJobProperties), "EventsDetectionJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFlywheelIterationHistoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the flywheel.
    member flywheel_arn : ::String, "FlywheelArn", required: true

    # Filter the flywheel iteration history based on creation time.
    member filter : AWS::Comprehend::FlywheelIterationFilter, "Filter"

    # Next token
    member next_token : ::String, "NextToken"

    # Maximum number of iteration history results to return
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFlywheelIterationHistoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of flywheel iteration properties
    member flywheel_iteration_properties_list : ::Array(AWS::Comprehend::FlywheelIterationProperties), "FlywheelIterationPropertiesList"

    # Next token
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFlywheelsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the flywheels that are returned. You can filter flywheels on
    # their status, or the date and time that they were submitted. You can
    # only set one filter at a time.
    member filter : AWS::Comprehend::FlywheelFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a response. The default is 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFlywheelsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of flywheel properties retrieved by the service in response to
    # the request.
    member flywheel_summary_list : ::Array(AWS::Comprehend::FlywheelSummary), "FlywheelSummaryList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListKeyPhrasesDetectionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs on their name,
    # status, or the date and time that they were submitted. You can only
    # set one filter at a time.
    member filter : AWS::Comprehend::KeyPhrasesDetectionJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListKeyPhrasesDetectionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member key_phrases_detection_job_properties_list : ::Array(AWS::Comprehend::KeyPhrasesDetectionJobProperties), "KeyPhrasesDetectionJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPiiEntitiesDetectionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs on their name,
    # status, or the date and time that they were submitted. You can only
    # set one filter at a time.
    member filter : AWS::Comprehend::PiiEntitiesDetectionJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPiiEntitiesDetectionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member pii_entities_detection_job_properties_list : ::Array(AWS::Comprehend::PiiEntitiesDetectionJobProperties), "PiiEntitiesDetectionJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSentimentDetectionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs on their name,
    # status, or the date and time that they were submitted. You can only
    # set one filter at a time.
    member filter : AWS::Comprehend::SentimentDetectionJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListSentimentDetectionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member sentiment_detection_job_properties_list : ::Array(AWS::Comprehend::SentimentDetectionJobProperties), "SentimentDetectionJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the given Amazon Comprehend resource
    # you are querying.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the given Amazon Comprehend resource
    # you are querying.
    member resource_arn : ::String, "ResourceArn"

    # Tags associated with the Amazon Comprehend resource being queried. A
    # tag is a key-value pair that adds as a metadata to a resource used by
    # Amazon Comprehend. For example, a tag with "Sales" as the key might be
    # added to a resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods
  end

  class ListTargetedSentimentDetectionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. You can filter jobs on their name,
    # status, or the date and time that they were submitted. You can only
    # set one filter at a time.
    member filter : AWS::Comprehend::TargetedSentimentDetectionJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTargetedSentimentDetectionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member targeted_sentiment_detection_job_properties_list : ::Array(AWS::Comprehend::TargetedSentimentDetectionJobProperties), "TargetedSentimentDetectionJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTopicsDetectionJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the jobs that are returned. Jobs can be filtered on their
    # name, status, or the date and time that they were submitted. You can
    # set only one filter at a time.
    member filter : AWS::Comprehend::TopicsDetectionJobFilter, "Filter"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return in each page. The default is
    # 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTopicsDetectionJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list containing the properties of each job that is returned.
    member topics_detection_job_properties_list : ::Array(AWS::Comprehend::TopicsDetectionJobProperties), "TopicsDetectionJobPropertiesList"

    # Identifies the next page of results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains the sentiment and sentiment score for one mention of an entity.
  #
  # For more information about targeted sentiment, see [Targeted
  # sentiment](https://docs.aws.amazon.com/comprehend/latest/dg/how-targeted-sentiment.html)
  # in the *Amazon Comprehend Developer Guide*.
  class MentionSentiment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The sentiment of the mention.
    member sentiment : (AWS::Comprehend::SentimentType | ::String), "Sentiment", converter: AWS::Comprehend::Converters::SentimentType

    member sentiment_score : AWS::Comprehend::SentimentScore, "SentimentScore"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::ModelStatus, ModelStatus,
    {Submitted, "SUBMITTED", ""},
    {Training, "TRAINING", ""},
    {Deleting, "DELETING", ""},
    {StopRequested, "STOP_REQUESTED", ""},
    {Stopped, "STOPPED", ""},
    {InError, "IN_ERROR", ""},
    {Trained, "TRAINED", ""},
    {TrainedWithWarning, "TRAINED_WITH_WARNING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::ModelType, ModelType,
    {DocumentClassifier, "DOCUMENT_CLASSIFIER", ""},
    {EntityRecognizer, "ENTITY_RECOGNIZER", ""},
  )

  # Provides configuration parameters for the output of inference jobs.
  class OutputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # When you use the `OutputDataConfig` object with asynchronous
    # operations, you specify the Amazon S3 location where you want to write
    # the output data. The URI must be in the same Region as the API
    # endpoint that you are calling. The location is used as the prefix for
    # the actual location of the output file.
    #
    # When the topic detection job is finished, the service creates an
    # output file in a directory specific to the job. The `S3Uri` field
    # contains the location of the output file, called `output.tar.gz`. It
    # is a compressed archive that contains the ouput of the operation.
    #
    # For a PII entity detection job, the output file is plain text, not a
    # compressed archive. The output file name is the same as the input
    # file, with `.out` appended at the end.
    member s3_uri : ::String, "S3Uri", required: true

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt the output results from an analysis
    # job. Specify the Key Id of a symmetric key, because you cannot use an
    # asymmetric key for uploading data to S3.
    #
    # The KmsKeyId can be one of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - KMS Key Alias: `"alias/ExampleAlias"`
    # - ARN of a KMS Key Alias:
    #   `"arn:aws:kms:us-west-2:111122223333:alias/ExampleAlias"`
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::PageBasedErrorCode, PageBasedErrorCode,
    {TextractBadPage, "TEXTRACT_BAD_PAGE", ""},
    {TextractProvisionedThroughputExceeded, "TEXTRACT_PROVISIONED_THROUGHPUT_EXCEEDED", ""},
    {PageCharactersExceeded, "PAGE_CHARACTERS_EXCEEDED", ""},
    {PageSizeExceeded, "PAGE_SIZE_EXCEEDED", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::PageBasedWarningCode, PageBasedWarningCode,
    {InferencingPlaintextWithNativeTrainedModel, "INFERENCING_PLAINTEXT_WITH_NATIVE_TRAINED_MODEL", ""},
    {InferencingNativeDocumentWithPlaintextTrainedModel, "INFERENCING_NATIVE_DOCUMENT_WITH_PLAINTEXT_TRAINED_MODEL", ""},
  )

  # Identifies the part of speech represented by the token and gives the
  # confidence that Amazon Comprehend has that the part of speech was
  # correctly identified. For more information about the parts of speech
  # that Amazon Comprehend can identify, see
  # [Syntax](https://docs.aws.amazon.com/comprehend/latest/dg/how-syntax.html)
  # in the Comprehend Developer Guide.
  class PartOfSpeechTag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifies the part of speech that the token represents.
    member tag : (AWS::Comprehend::PartOfSpeechTagType | ::String), "Tag", converter: AWS::Comprehend::Converters::PartOfSpeechTagType

    # The confidence that Amazon Comprehend has that the part of speech was
    # correctly identified.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::PartOfSpeechTagType, PartOfSpeechTagType,
    {Adj, "ADJ", ""},
    {Adp, "ADP", ""},
    {Adv, "ADV", ""},
    {Aux, "AUX", ""},
    {Conj, "CONJ", ""},
    {Cconj, "CCONJ", ""},
    {Det, "DET", ""},
    {Intj, "INTJ", ""},
    {Noun, "NOUN", ""},
    {Num, "NUM", ""},
    {O, "O", ""},
    {Part, "PART", ""},
    {Pron, "PRON", ""},
    {Propn, "PROPN", ""},
    {Punct, "PUNCT", ""},
    {Sconj, "SCONJ", ""},
    {Sym, "SYM", ""},
    {Verb, "VERB", ""},
  )

  # Provides information for filtering a list of PII entity detection jobs.
  class PiiEntitiesDetectionJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters on the name of the job.
    member job_name : ::String, "JobName"

    # Filters the list of jobs based on job status. Returns only jobs with
    # the specified status.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted before the specified time.
    # Jobs are returned in ascending order, oldest to newest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted after the specified time.
    # Jobs are returned in descending order, newest to oldest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about a PII entities detection job.
  class PiiEntitiesDetectionJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier assigned to the PII entities detection job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the PII entities detection job. It
    # is a unique, fully qualified identifier for the job. It includes the
    # Amazon Web Services account, Amazon Web Services Region, and the job
    # ID. The format of the ARN is as follows:
    #
    # `arn::comprehend:::pii-entities-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:pii-entities-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The name that you assigned the PII entities detection job.
    member job_name : ::String, "JobName"

    # The current status of the PII entities detection job. If the status is
    # `FAILED`, the `Message` field shows the reason for the failure.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # A description of the status of a job.
    member message : ::String, "Message"

    # The time that the PII entities detection job was submitted for
    # processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the PII entities detection job completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The input properties for a PII entities detection job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig"

    # The output data configuration that you supplied when you created the
    # PII entities detection job.
    member output_data_config : AWS::Comprehend::PiiOutputDataConfig, "OutputDataConfig"

    # Provides configuration parameters for PII entity redaction.
    #
    # This parameter is required if you set the `Mode` parameter to
    # `ONLY_REDACTION`. In that case, you must provide a `RedactionConfig`
    # definition that includes the `PiiEntityTypes` parameter.
    member redaction_config : AWS::Comprehend::RedactionConfig, "RedactionConfig"

    # The language code of the input documents.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Specifies whether the output provides the locations (offsets) of PII
    # entities or a file in which PII entities are redacted.
    member mode : (AWS::Comprehend::PiiEntitiesDetectionMode | ::String), "Mode", converter: AWS::Comprehend::Converters::PiiEntitiesDetectionMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::PiiEntitiesDetectionMaskMode, PiiEntitiesDetectionMaskMode,
    {Mask, "MASK", ""},
    {ReplaceWithPiiEntityType, "REPLACE_WITH_PII_ENTITY_TYPE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::PiiEntitiesDetectionMode, PiiEntitiesDetectionMode,
    {OnlyRedaction, "ONLY_REDACTION", ""},
    {OnlyOffsets, "ONLY_OFFSETS", ""},
  )

  # Provides information about a PII entity.
  class PiiEntity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # the detection.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The entity's type.
    member type_ : (AWS::Comprehend::PiiEntityType | ::String), "Type", converter: AWS::Comprehend::Converters::PiiEntityType

    # The zero-based offset from the beginning of the source text to the
    # first character in the entity.
    member begin_offset : ::Int32, "BeginOffset"

    # The zero-based offset from the beginning of the source text to the
    # last character in the entity.
    member end_offset : ::Int32, "EndOffset"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::PiiEntityType, PiiEntityType,
    {BankAccountNumber, "BANK_ACCOUNT_NUMBER", ""},
    {BankRouting, "BANK_ROUTING", ""},
    {CreditDebitNumber, "CREDIT_DEBIT_NUMBER", ""},
    {CreditDebitCvv, "CREDIT_DEBIT_CVV", ""},
    {CreditDebitExpiry, "CREDIT_DEBIT_EXPIRY", ""},
    {Pin, "PIN", ""},
    {Email, "EMAIL", ""},
    {Address, "ADDRESS", ""},
    {Name, "NAME", ""},
    {Phone, "PHONE", ""},
    {Ssn, "SSN", ""},
    {DateTime, "DATE_TIME", ""},
    {PassportNumber, "PASSPORT_NUMBER", ""},
    {DriverId, "DRIVER_ID", ""},
    {Url, "URL", ""},
    {Age, "AGE", ""},
    {Username, "USERNAME", ""},
    {Password, "PASSWORD", ""},
    {AwsAccessKey, "AWS_ACCESS_KEY", ""},
    {AwsSecretKey, "AWS_SECRET_KEY", ""},
    {IpAddress, "IP_ADDRESS", ""},
    {MacAddress, "MAC_ADDRESS", ""},
    {All, "ALL", ""},
    {LicensePlate, "LICENSE_PLATE", ""},
    {VehicleIdentificationNumber, "VEHICLE_IDENTIFICATION_NUMBER", ""},
    {UkNationalInsuranceNumber, "UK_NATIONAL_INSURANCE_NUMBER", ""},
    {CaSocialInsuranceNumber, "CA_SOCIAL_INSURANCE_NUMBER", ""},
    {UsIndividualTaxIdentificationNumber, "US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER", ""},
    {UkUniqueTaxpayerReferenceNumber, "UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER", ""},
    {InPermanentAccountNumber, "IN_PERMANENT_ACCOUNT_NUMBER", ""},
    {InNrega, "IN_NREGA", ""},
    {InternationalBankAccountNumber, "INTERNATIONAL_BANK_ACCOUNT_NUMBER", ""},
    {SwiftCode, "SWIFT_CODE", ""},
    {UkNationalHealthServiceNumber, "UK_NATIONAL_HEALTH_SERVICE_NUMBER", ""},
    {CaHealthNumber, "CA_HEALTH_NUMBER", ""},
    {InAadhaar, "IN_AADHAAR", ""},
    {InVoterNumber, "IN_VOTER_NUMBER", ""},
  )

  # Provides configuration parameters for the output of PII entity detection
  # jobs.
  class PiiOutputDataConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # When you use the `PiiOutputDataConfig` object with asynchronous
    # operations, you specify the Amazon S3 location where you want to write
    # the output data.
    #
    # For a PII entity detection job, the output file is plain text, not a
    # compressed archive. The output file name is the same as the input
    # file, with `.out` appended at the end.
    member s3_uri : ::String, "S3Uri", required: true

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt the output results from an analysis
    # job.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  # The X and Y coordinates of a point on a document page.
  #
  # For additional information, see
  # [Point](https://docs.aws.amazon.com/textract/latest/dg/API_Point.html)
  # in the Amazon Textract API reference.
  class Point
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The value of the X coordinate for a point on a polygon
    member x : ::Float32, "X", converter: AWS::JSON::Float32Converter

    # The value of the Y coordinate for a point on a polygon
    member y : ::Float32, "Y", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the custom model to attach the
    # policy to.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The JSON resource-based policy to attach to your custom model. Provide
    # your JSON as a UTF-8 encoded string without line breaks. To provide
    # valid JSON for your policy, enclose the attribute names and values in
    # double quotes. If the JSON body is also enclosed in double quotes,
    # then you must escape the double quotes that are inside the policy:
    #
    # `"{\"attribute\": \"value\", \"attribute\": [\"value\"]}"`
    #
    # To avoid escaping quotes, you can use single quotes to enclose the
    # policy and double quotes to enclose the JSON names and values:
    #
    # `'{"attribute": "value", "attribute": ["value"]}'`
    member resource_policy : ::String, "ResourcePolicy", required: true

    # The revision ID that Amazon Comprehend assigned to the policy that you
    # are updating. If you are creating a new policy that has no prior
    # version, don't use this parameter. Amazon Comprehend creates the
    # revision ID for you.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The revision ID of the policy. Each time you modify a policy, Amazon
    # Comprehend assigns a new revision ID, and it deletes the prior version
    # of the policy.
    member policy_revision_id : ::String, "PolicyRevisionId"

    define_shape_methods
  end

  # Provides configuration parameters for PII entity redaction.
  class RedactionConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of the types of PII entities that Amazon Comprehend detects
    # in the input text for your request.
    member pii_entity_types : ::Array((AWS::Comprehend::PiiEntityType | ::String)), "PiiEntityTypes", converter: ::JSON::ArrayConverter(AWS::Comprehend::Converters::PiiEntityType)

    # Specifies whether the PII entity is redacted with the mask character
    # or the entity type.
    member mask_mode : (AWS::Comprehend::PiiEntitiesDetectionMaskMode | ::String), "MaskMode", converter: AWS::Comprehend::Converters::PiiEntitiesDetectionMaskMode

    # A character that replaces each character in the redacted PII entity.
    member mask_character : ::String, "MaskCharacter"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::RelationshipType, RelationshipType,
    {Child, "CHILD", ""},
  )

  # List of child blocks for the current block.
  class RelationshipsListItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Identifers of the child blocks.
    member ids : ::Array(::String), "Ids"

    # Only supported relationship is a child relationship.
    member type_ : (AWS::Comprehend::RelationshipType | ::String), "Type", converter: AWS::Comprehend::Converters::RelationshipType

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource name is already in use. Use a different name and
  # try your request again.
  class ResourceInUseException < ServiceError
    cbor_error ResourceInUseExceptionPayload, message: message
  end

  struct ResourceLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The maximum number of resources per account has been exceeded. Review
  # the resources, and then try your request again.
  class ResourceLimitExceededException < ServiceError
    cbor_error ResourceLimitExceededExceptionPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource ARN was not found. Check the ARN and try your
  # request again.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  struct ResourceUnavailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource is not available. Check the resource and try your
  # request again.
  class ResourceUnavailableException < ServiceError
    cbor_error ResourceUnavailableExceptionPayload, message: message
  end

  # Provides information for filtering a list of dominant language detection
  # jobs. For more information, see the operation.
  class SentimentDetectionJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters on the name of the job.
    member job_name : ::String, "JobName"

    # Filters the list of jobs based on job status. Returns only jobs with
    # the specified status.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted before the specified time.
    # Jobs are returned in ascending order, oldest to newest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted after the specified time.
    # Jobs are returned in descending order, newest to oldest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about a sentiment detection job.
  class SentimentDetectionJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier assigned to the sentiment detection job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the sentiment detection job. It is a
    # unique, fully qualified identifier for the job. It includes the Amazon
    # Web Services account, Amazon Web Services Region, and the job ID. The
    # format of the ARN is as follows:
    #
    # `arn::comprehend:::sentiment-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:sentiment-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The name that you assigned to the sentiment detection job
    member job_name : ::String, "JobName"

    # The current status of the sentiment detection job. If the status is
    # `FAILED`, the `Messages` field shows the reason for the failure.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # A description of the status of a job.
    member message : ::String, "Message"

    # The time that the sentiment detection job was submitted for
    # processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the sentiment detection job ended.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The input data configuration that you supplied when you created the
    # sentiment detection job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig"

    # The output data configuration that you supplied when you created the
    # sentiment detection job.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig"

    # The language code of the input documents.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for a private Virtual Private Cloud (VPC)
    # containing the resources you are using for your sentiment detection
    # job. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    define_shape_methods
  end

  # Describes the level of confidence that Amazon Comprehend has in the
  # accuracy of its detection of sentiments.
  class SentimentScore
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # its detection of the `POSITIVE` sentiment.
    member positive : ::Float32, "Positive", converter: AWS::JSON::Float32Converter

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # its detection of the `NEGATIVE` sentiment.
    member negative : ::Float32, "Negative", converter: AWS::JSON::Float32Converter

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # its detection of the `NEUTRAL` sentiment.
    member neutral : ::Float32, "Neutral", converter: AWS::JSON::Float32Converter

    # The level of confidence that Amazon Comprehend has in the accuracy of
    # its detection of the `MIXED` sentiment.
    member mixed : ::Float32, "Mixed", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::SentimentType, SentimentType,
    {Positive, "POSITIVE", ""},
    {Negative, "NEGATIVE", ""},
    {Neutral, "NEUTRAL", ""},
    {Mixed, "MIXED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::Split, Split,
    {Train, "TRAIN", ""},
    {Test, "TEST", ""},
  )

  class StartDocumentClassificationJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # The Amazon Resource Name (ARN) of the document classifier to use to
    # process the job.
    member document_classifier_arn : ::String, "DocumentClassifierArn"

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for an optional private Virtual Private Cloud
    # (VPC) containing the resources you are using for your document
    # classification job. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # Tags to associate with the document classification job. A tag is a
    # key-value pair that adds metadata to a resource used by Amazon
    # Comprehend. For example, a tag with "Sales" as the key might be added
    # to a resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    # The Amazon Resource Number (ARN) of the flywheel associated with the
    # model to use.
    member flywheel_arn : ::String, "FlywheelArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartDocumentClassificationJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of the job,
    # use this identifier with the `DescribeDocumentClassificationJob`
    # operation.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the document classification job. It
    # is a unique, fully qualified identifier for the job. It includes the
    # Amazon Web Services account, Amazon Web Services Region, and the job
    # ID. The format of the ARN is as follows:
    #
    # `arn::comprehend:::document-classification-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:document-classification-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The status of the job:
    #
    # - SUBMITTED - The job has been received and queued for processing.
    # - IN_PROGRESS - Amazon Comprehend is processing the job.
    # - COMPLETED - The job was successfully completed and the output is
    #   available.
    # - FAILED - The job did not complete. For details, use the
    #   `DescribeDocumentClassificationJob` operation.
    # - STOP_REQUESTED - Amazon Comprehend has received a stop request for
    #   the job and is processing the request.
    # - STOPPED - The job was successfully stopped without completing.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # The ARN of the custom classification model.
    member document_classifier_arn : ::String, "DocumentClassifierArn"

    define_shape_methods
  end

  class StartDominantLanguageDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data. For more information, see
    # [Role-based
    # permissions](https://docs.aws.amazon.com/comprehend/latest/dg/security_iam_id-based-policy-examples.html#auth-role-permissions).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # An identifier for the job.
    member job_name : ::String, "JobName"

    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for an optional private Virtual Private Cloud
    # (VPC) containing the resources you are using for your dominant
    # language detection job. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # Tags to associate with the dominant language detection job. A tag is a
    # key-value pair that adds metadata to a resource used by Amazon
    # Comprehend. For example, a tag with "Sales" as the key might be added
    # to a resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartDominantLanguageDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of a job, use
    # this identifier with the operation.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the dominant language detection job.
    # It is a unique, fully qualified identifier for the job. It includes
    # the Amazon Web Services account, Amazon Web Services Region, and the
    # job ID. The format of the ARN is as follows:
    #
    # `arn::comprehend:::dominant-language-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:dominant-language-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The status of the job.
    #
    # - SUBMITTED - The job has been received and is queued for processing.
    # - IN_PROGRESS - Amazon Comprehend is processing the job.
    # - COMPLETED - The job was successfully completed and the output is
    #   available.
    # - FAILED - The job did not complete. To get details, use the
    #   operation.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StartEntitiesDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data. For more information, see
    # [Role-based
    # permissions](https://docs.aws.amazon.com/comprehend/latest/dg/security_iam_id-based-policy-examples.html#auth-role-permissions).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # The Amazon Resource Name (ARN) that identifies the specific entity
    # recognizer to be used by the `StartEntitiesDetectionJob`. This ARN is
    # optional and is only used for a custom entity recognition job.
    member entity_recognizer_arn : ::String, "EntityRecognizerArn"

    # **Required.**
    # The language of the input documents. All documents must be in the same
    # language. You can specify any of the languages supported by Amazon
    # Comprehend. If custom entities recognition is used, this parameter is
    # ignored and the language used for training the model is used instead.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for an optional private Virtual Private Cloud
    # (VPC) containing the resources you are using for your entity detection
    # job. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # Tags to associate with the entities detection job. A tag is a
    # key-value pair that adds metadata to a resource used by Amazon
    # Comprehend. For example, a tag with "Sales" as the key might be added
    # to a resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    # The Amazon Resource Number (ARN) of the flywheel associated with the
    # model to use.
    member flywheel_arn : ::String, "FlywheelArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartEntitiesDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of job, use
    # this identifier with the operation.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the entities detection job. It is a
    # unique, fully qualified identifier for the job. It includes the Amazon
    # Web Services account, Amazon Web Services Region, and the job ID. The
    # format of the ARN is as follows:
    #
    # `arn::comprehend:::entities-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:entities-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The status of the job.
    #
    # - SUBMITTED - The job has been received and is queued for processing.
    # - IN_PROGRESS - Amazon Comprehend is processing the job.
    # - COMPLETED - The job was successfully completed and the output is
    #   available.
    # - FAILED - The job did not complete. To get details, use the
    #   operation.
    # - STOP_REQUESTED - Amazon Comprehend has received a stop request for
    #   the job and is processing the request.
    # - STOPPED - The job was successfully stopped without completing.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # The ARN of the custom entity recognition model.
    member entity_recognizer_arn : ::String, "EntityRecognizerArn"

    define_shape_methods
  end

  class StartEventsDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the events detection job.
    member job_name : ::String, "JobName"

    # **Required.**
    # The language code of the input documents.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    # An unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The types of events to detect in the input documents.
    member target_event_types : ::Array(::String), "TargetEventTypes", required: true

    # Tags to associate with the events detection job. A tag is a key-value
    # pair that adds metadata to a resource used by Amazon Comprehend. For
    # example, a tag with "Sales" as the key might be added to a resource to
    # indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartEventsDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the events detection job. It is a
    # unique, fully qualified identifier for the job. It includes the Amazon
    # Web Services account, Amazon Web Services Region, and the job ID. The
    # format of the ARN is as follows:
    #
    # `arn::comprehend:::events-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:events-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The status of the events detection job.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StartFlywheelIterationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the flywheel.
    member flywheel_arn : ::String, "FlywheelArn", required: true

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods
  end

  class StartFlywheelIterationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member flywheel_arn : ::String, "FlywheelArn"

    member flywheel_iteration_id : ::String, "FlywheelIterationId"

    define_shape_methods
  end

  class StartKeyPhrasesDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data. For more information, see
    # [Role-based
    # permissions](https://docs.aws.amazon.com/comprehend/latest/dg/security_iam_id-based-policy-examples.html#auth-role-permissions).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # **Required.**
    # The language of the input documents. You can specify any of the
    # primary languages supported by Amazon Comprehend. All documents must
    # be in the same language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for an optional private Virtual Private Cloud
    # (VPC) containing the resources you are using for your key phrases
    # detection job. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # Tags to associate with the key phrases detection job. A tag is a
    # key-value pair that adds metadata to a resource used by Amazon
    # Comprehend. For example, a tag with "Sales" as the key might be added
    # to a resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartKeyPhrasesDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of a job, use
    # this identifier with the operation.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the key phrase detection job. It is
    # a unique, fully qualified identifier for the job. It includes the
    # Amazon Web Services account, Amazon Web Services Region, and the job
    # ID. The format of the ARN is as follows:
    #
    # `arn::comprehend:::key-phrases-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:key-phrases-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The status of the job.
    #
    # - SUBMITTED - The job has been received and is queued for processing.
    # - IN_PROGRESS - Amazon Comprehend is processing the job.
    # - COMPLETED - The job was successfully completed and the output is
    #   available.
    # - FAILED - The job did not complete. To get details, use the
    #   operation.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StartPiiEntitiesDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The input properties for a PII entities detection job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Provides conﬁguration parameters for the output of PII entity
    # detection jobs.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # Specifies whether the output provides the locations (offsets) of PII
    # entities or a file in which PII entities are redacted.
    member mode : (AWS::Comprehend::PiiEntitiesDetectionMode | ::String), "Mode", converter: AWS::Comprehend::Converters::PiiEntitiesDetectionMode, required: true

    # Provides configuration parameters for PII entity redaction.
    #
    # This parameter is required if you set the `Mode` parameter to
    # `ONLY_REDACTION`. In that case, you must provide a `RedactionConfig`
    # definition that includes the `PiiEntityTypes` parameter.
    member redaction_config : AWS::Comprehend::RedactionConfig, "RedactionConfig"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # **Required.**
    # The language of the input documents. Enter the language code for
    # English (en) or Spanish (es).
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # Tags to associate with the PII entities detection job. A tag is a
    # key-value pair that adds metadata to a resource used by Amazon
    # Comprehend. For example, a tag with "Sales" as the key might be added
    # to a resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartPiiEntitiesDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the PII entity detection job. It is
    # a unique, fully qualified identifier for the job. It includes the
    # Amazon Web Services account, Amazon Web Services Region, and the job
    # ID. The format of the ARN is as follows:
    #
    # `arn::comprehend:::pii-entities-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:pii-entities-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The status of the job.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StartSentimentDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data. For more information, see
    # [Role-based
    # permissions](https://docs.aws.amazon.com/comprehend/latest/dg/security_iam_id-based-policy-examples.html#auth-role-permissions).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # **Required.**
    # The language of the input documents. You can specify any of the
    # primary languages supported by Amazon Comprehend. All documents must
    # be in the same language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for an optional private Virtual Private Cloud
    # (VPC) containing the resources you are using for your sentiment
    # detection job. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # Tags to associate with the sentiment detection job. A tag is a
    # key-value pair that adds metadata to a resource used by Amazon
    # Comprehend. For example, a tag with "Sales" as the key might be added
    # to a resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartSentimentDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of a job, use
    # this identifier with the operation.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the sentiment detection job. It is a
    # unique, fully qualified identifier for the job. It includes the Amazon
    # Web Services account, Amazon Web Services Region, and the job ID. The
    # format of the ARN is as follows:
    #
    # `arn::comprehend:::sentiment-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:sentiment-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The status of the job.
    #
    # - SUBMITTED - The job has been received and is queued for processing.
    # - IN_PROGRESS - Amazon Comprehend is processing the job.
    # - COMPLETED - The job was successfully completed and the output is
    #   available.
    # - FAILED - The job did not complete. To get details, use the
    #   operation.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StartTargetedSentimentDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data. For more information, see
    # [Role-based
    # permissions](https://docs.aws.amazon.com/comprehend/latest/dg/security_iam_id-based-policy-examples.html#auth-role-permissions).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # **Required.**
    # The language of the input documents. Currently, English is the only
    # supported language.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    # A unique identifier for the request. If you don't set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # ID for the KMS key that Amazon Comprehend uses to encrypt data on the
    # storage volume attached to the ML compute instance(s) that process the
    # analysis job. The VolumeKmsKeyId can be either of the following
    # formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # Tags to associate with the targeted sentiment detection job. A tag is
    # a key-value pair that adds metadata to a resource used by Amazon
    # Comprehend. For example, a tag with "Sales" as the key might be added
    # to a resource to indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartTargetedSentimentDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of a job, use
    # this identifier with the `DescribeTargetedSentimentDetectionJob`
    # operation.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the targeted sentiment detection
    # job. It is a unique, fully qualified identifier for the job. It
    # includes the Amazon Web Services account, Amazon Web Services Region,
    # and the job ID. The format of the ARN is as follows:
    #
    # `arn::comprehend:::targeted-sentiment-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:targeted-sentiment-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The status of the job.
    #
    # - SUBMITTED - The job has been received and is queued for processing.
    # - IN_PROGRESS - Amazon Comprehend is processing the job.
    # - COMPLETED - The job was successfully completed and the output is
    #   available.
    # - FAILED - The job did not complete. To get details, use the
    #   `DescribeTargetedSentimentDetectionJob` operation.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StartTopicsDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies the format and location of the input data for the job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig", required: true

    # **Required.**
    # Specifies where to send the output files. The output is a compressed
    # archive with two files, `topic-terms.csv` that lists the terms
    # associated with each topic, and `doc-topics.csv` that lists the
    # documents associated with each topic
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data. For more information, see
    # [Role-based
    # permissions](https://docs.aws.amazon.com/comprehend/latest/dg/security_iam_id-based-policy-examples.html#auth-role-permissions).
    member data_access_role_arn : ::String, "DataAccessRoleArn", required: true

    # The identifier of the job.
    member job_name : ::String, "JobName"

    # The number of topics to detect.
    member number_of_topics : ::Int32, "NumberOfTopics"

    # A unique identifier for the request. If you do not set the client
    # request token, Amazon Comprehend generates one.
    member client_request_token : ::String, "ClientRequestToken"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for an optional private Virtual Private Cloud
    # (VPC) containing the resources you are using for your topic detection
    # job. For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    # Tags to associate with the topics detection job. A tag is a key-value
    # pair that adds metadata to a resource used by Amazon Comprehend. For
    # example, a tag with "Sales" as the key might be added to a resource to
    # indicate its use by the sales department.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartTopicsDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier generated for the job. To get the status of the job,
    # use this identifier with the `DescribeTopicDetectionJob` operation.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the topics detection job. It is a
    # unique, fully qualified identifier for the job. It includes the Amazon
    # Web Services account, Amazon Web Services Region, and the job ID. The
    # format of the ARN is as follows:
    #
    # `arn::comprehend:::topics-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:document-classification-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The status of the job:
    #
    # - SUBMITTED - The job has been received and is queued for processing.
    # - IN_PROGRESS - Amazon Comprehend is processing the job.
    # - COMPLETED - The job was successfully completed and the output is
    #   available.
    # - FAILED - The job did not complete. To get details, use the
    #   `DescribeTopicDetectionJob` operation.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StopDominantLanguageDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the dominant language detection job to stop.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopDominantLanguageDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the dominant language detection job to stop.
    member job_id : ::String, "JobId"

    # Either `STOP_REQUESTED` if the job is currently running, or `STOPPED`
    # if the job was previously stopped with the
    # `StopDominantLanguageDetectionJob` operation.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StopEntitiesDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the entities detection job to stop.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopEntitiesDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the entities detection job to stop.
    member job_id : ::String, "JobId"

    # Either `STOP_REQUESTED` if the job is currently running, or `STOPPED`
    # if the job was previously stopped with the `StopEntitiesDetectionJob`
    # operation.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StopEventsDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the events detection job to stop.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopEventsDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the events detection job to stop.
    member job_id : ::String, "JobId"

    # The status of the events detection job.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StopKeyPhrasesDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the key phrases detection job to stop.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopKeyPhrasesDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the key phrases detection job to stop.
    member job_id : ::String, "JobId"

    # Either `STOP_REQUESTED` if the job is currently running, or `STOPPED`
    # if the job was previously stopped with the
    # `StopKeyPhrasesDetectionJob` operation.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StopPiiEntitiesDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the PII entities detection job to stop.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopPiiEntitiesDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the PII entities detection job to stop.
    member job_id : ::String, "JobId"

    # The status of the PII entities detection job.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StopSentimentDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the sentiment detection job to stop.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopSentimentDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the sentiment detection job to stop.
    member job_id : ::String, "JobId"

    # Either `STOP_REQUESTED` if the job is currently running, or `STOPPED`
    # if the job was previously stopped with the `StopSentimentDetectionJob`
    # operation.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StopTargetedSentimentDetectionJobRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the targeted sentiment detection job to stop.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class StopTargetedSentimentDetectionJobResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the targeted sentiment detection job to stop.
    member job_id : ::String, "JobId"

    # Either `STOP_REQUESTED` if the job is currently running, or `STOPPED`
    # if the job was previously stopped with the `StopSentimentDetectionJob`
    # operation.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    define_shape_methods
  end

  class StopTrainingDocumentClassifierRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the document classifier
    # currently being trained.
    member document_classifier_arn : ::String, "DocumentClassifierArn", required: true

    define_shape_methods
  end

  class StopTrainingDocumentClassifierResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class StopTrainingEntityRecognizerRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the entity recognizer
    # currently being trained.
    member entity_recognizer_arn : ::String, "EntityRecognizerArn", required: true

    define_shape_methods
  end

  class StopTrainingEntityRecognizerResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::SyntaxLanguageCode, SyntaxLanguageCode,
    {En, "en", ""},
    {Es, "es", ""},
    {Fr, "fr", ""},
    {De, "de", ""},
    {It, "it", ""},
    {Pt, "pt", ""},
  )

  # Represents a work in the input text that was recognized and assigned a
  # part of speech. There is one syntax token record for each word in the
  # source text.
  class SyntaxToken
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for a token.
    member token_id : ::Int32, "TokenId"

    # The word that was recognized in the source text.
    member text : ::String, "Text"

    # The zero-based offset from the beginning of the source text to the
    # first character in the word.
    member begin_offset : ::Int32, "BeginOffset"

    # The zero-based offset from the beginning of the source text to the
    # last character in the word.
    member end_offset : ::Int32, "EndOffset"

    # Provides the part of speech label and the confidence level that Amazon
    # Comprehend has that the part of speech was correctly identified. For
    # more information, see
    # [Syntax](https://docs.aws.amazon.com/comprehend/latest/dg/how-syntax.html)
    # in the Comprehend Developer Guide.
    member part_of_speech : AWS::Comprehend::PartOfSpeechTag, "PartOfSpeech"

    define_shape_methods
  end

  # A key-value pair that adds as a metadata to a resource used by Amazon
  # Comprehend. For example, a tag with the key-value pair
  # ‘Department’:’Sales’ might be added to a resource to indicate
  # its use by a particular department.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The initial part of a key-value pair that forms a tag associated with
    # a given resource. For instance, if you want to show which resources
    # are used by which departments, you might use “Department” as the
    # key portion of the pair, with multiple possible values such as
    # “sales,” “legal,” and “administration.”
    member key : ::String, "Key", required: true

    # The second part of a key-value pair that forms a tag associated with a
    # given resource. For instance, if you want to show which resources are
    # used by which departments, you might use “Department” as the
    # initial (key) portion of the pair, with a value of “sales” to
    # indicate the sales department.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the given Amazon Comprehend resource
    # to which you want to associate the tags.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Tags being associated with a specific Amazon Comprehend resource.
    # There can be a maximum of 50 tags (both existing and pending)
    # associated with a specific resource.
    member tags : ::Array(AWS::Comprehend::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Provides information for filtering a list of dominant language detection
  # jobs. For more information, see the `ListTargetedSentimentDetectionJobs`
  # operation.
  class TargetedSentimentDetectionJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters on the name of the job.
    member job_name : ::String, "JobName"

    # Filters the list of jobs based on job status. Returns only jobs with
    # the specified status.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted before the specified time.
    # Jobs are returned in ascending order, oldest to newest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Returns only jobs submitted after the specified time.
    # Jobs are returned in descending order, newest to oldest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about a targeted sentiment detection job.
  class TargetedSentimentDetectionJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier assigned to the targeted sentiment detection job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the targeted sentiment detection
    # job. It is a unique, fully qualified identifier for the job. It
    # includes the Amazon Web Services account, Amazon Web Services Region,
    # and the job ID. The format of the ARN is as follows:
    #
    # `arn::comprehend:::targeted-sentiment-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:targeted-sentiment-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The name that you assigned to the targeted sentiment detection job.
    member job_name : ::String, "JobName"

    # The current status of the targeted sentiment detection job. If the
    # status is `FAILED`, the `Messages` field shows the reason for the
    # failure.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # A description of the status of a job.
    member message : ::String, "Message"

    # The time that the targeted sentiment detection job was submitted for
    # processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the targeted sentiment detection job ended.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig"

    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig"

    # The language code of the input documents.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your input data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # ID for the KMS key that Amazon Comprehend uses to encrypt the data on
    # the storage volume attached to the ML compute instance(s) that process
    # the targeted sentiment detection job. The VolumeKmsKeyId can be either
    # of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    define_shape_methods
  end

  # Information about one of the entities found by targeted sentiment
  # analysis.
  #
  # For more information about targeted sentiment, see [Targeted
  # sentiment](https://docs.aws.amazon.com/comprehend/latest/dg/how-targeted-sentiment.html)
  # in the *Amazon Comprehend Developer Guide*.
  class TargetedSentimentEntity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # One or more index into the Mentions array that provides the best name
    # for the entity group.
    member descriptive_mention_index : ::Array(::Int32), "DescriptiveMentionIndex"

    # An array of mentions of the entity in the document. The array
    # represents a co-reference group. See [Co-reference
    # group](https://docs.aws.amazon.com/comprehend/latest/dg/how-targeted-sentiment.html#how-targeted-sentiment-values)
    # for an example.
    member mentions : ::Array(AWS::Comprehend::TargetedSentimentMention), "Mentions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::TargetedSentimentEntityType, TargetedSentimentEntityType,
    {Person, "PERSON", ""},
    {Location, "LOCATION", ""},
    {Organization, "ORGANIZATION", ""},
    {Facility, "FACILITY", ""},
    {Brand, "BRAND", ""},
    {CommercialItem, "COMMERCIAL_ITEM", ""},
    {Movie, "MOVIE", ""},
    {Music, "MUSIC", ""},
    {Book, "BOOK", ""},
    {Software, "SOFTWARE", ""},
    {Game, "GAME", ""},
    {PersonalTitle, "PERSONAL_TITLE", ""},
    {Event, "EVENT", ""},
    {Date, "DATE", ""},
    {Quantity, "QUANTITY", ""},
    {Attribute, "ATTRIBUTE", ""},
    {Other, "OTHER", ""},
  )

  # Information about one mention of an entity. The mention information
  # includes the location of the mention in the text and the sentiment of
  # the mention.
  #
  # For more information about targeted sentiment, see [Targeted
  # sentiment](https://docs.aws.amazon.com/comprehend/latest/dg/how-targeted-sentiment.html)
  # in the *Amazon Comprehend Developer Guide*.
  class TargetedSentimentMention
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Model confidence that the entity is relevant. Value range is zero to
    # one, where one is highest confidence.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    # The confidence that all the entities mentioned in the group relate to
    # the same entity.
    member group_score : ::Float32, "GroupScore", converter: AWS::JSON::Float32Converter

    # The text in the document that identifies the entity.
    member text : ::String, "Text"

    # The type of the entity. Amazon Comprehend supports a variety of
    # [entity
    # types](https://docs.aws.amazon.com/comprehend/latest/dg/how-targeted-sentiment.html#how-targeted-sentiment-entities).
    member type_ : (AWS::Comprehend::TargetedSentimentEntityType | ::String), "Type", converter: AWS::Comprehend::Converters::TargetedSentimentEntityType

    # Contains the sentiment and sentiment score for the mention.
    member mention_sentiment : AWS::Comprehend::MentionSentiment, "MentionSentiment"

    # The offset into the document text where the mention begins.
    member begin_offset : ::Int32, "BeginOffset"

    # The offset into the document text where the mention ends.
    member end_offset : ::Int32, "EndOffset"

    define_shape_methods
  end

  # Configuration about the model associated with a flywheel.
  class TaskConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Language code for the language that the model supports.
    member language_code : (AWS::Comprehend::LanguageCode | ::String), "LanguageCode", converter: AWS::Comprehend::Converters::LanguageCode, required: true

    # Configuration required for a document classification model.
    member document_classification_config : AWS::Comprehend::DocumentClassificationConfig, "DocumentClassificationConfig"

    # Configuration required for an entity recognition model.
    member entity_recognition_config : AWS::Comprehend::EntityRecognitionConfig, "EntityRecognitionConfig"

    define_shape_methods
  end

  # One of the of text strings. Each string has a size limit of 1KB.
  class TextSegment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The text content.
    member text : ::String, "Text", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct TextSizeLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The size of the input text exceeds the limit. Use a smaller document.
  class TextSizeLimitExceededException < ServiceError
    cbor_error TextSizeLimitExceededExceptionPayload, message: message
  end

  struct TooManyRequestsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of requests exceeds the limit. Resubmit your request later.
  class TooManyRequestsException < ServiceError
    cbor_error TooManyRequestsExceptionPayload, message: message
  end

  struct TooManyTagKeysExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request contains more tag keys than can be associated with a
  # resource (50 tag keys per resource).
  class TooManyTagKeysException < ServiceError
    cbor_error TooManyTagKeysExceptionPayload, message: message
  end

  struct TooManyTagsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request contains more tags than can be associated with a resource
  # (50 tags per resource). The maximum number of tags includes both
  # existing tags and those included in your current request.
  class TooManyTagsException < ServiceError
    cbor_error TooManyTagsExceptionPayload, message: message
  end

  # Provides information for filtering topic detection jobs. For more
  # information, see .
  class TopicsDetectionJobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member job_name : ::String, "JobName"

    # Filters the list of topic detection jobs based on job status. Returns
    # only jobs with the specified status.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Only returns jobs submitted before the specified time.
    # Jobs are returned in descending order, newest to oldest.
    member submit_time_before : ::Time, "SubmitTimeBefore", converter: AWS::JSON::EpochSecondsConverter

    # Filters the list of jobs based on the time that the job was submitted
    # for processing. Only returns jobs submitted after the specified time.
    # Jobs are returned in ascending order, oldest to newest.
    member submit_time_after : ::Time, "SubmitTimeAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about a topic detection job.
  class TopicsDetectionJobProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier assigned to the topic detection job.
    member job_id : ::String, "JobId"

    # The Amazon Resource Name (ARN) of the topics detection job. It is a
    # unique, fully qualified identifier for the job. It includes the Amazon
    # Web Services account, Amazon Web Services Region, and the job ID. The
    # format of the ARN is as follows:
    #
    # `arn::comprehend:::topics-detection-job/`
    #
    # The following is an example job ARN:
    #
    # `arn:aws:comprehend:us-west-2:111122223333:topics-detection-job/1234abcd12ab34cd56ef1234567890ab`
    member job_arn : ::String, "JobArn"

    # The name of the topic detection job.
    member job_name : ::String, "JobName"

    # The current status of the topic detection job. If the status is
    # `Failed`, the reason for the failure is shown in the `Message` field.
    member job_status : (AWS::Comprehend::JobStatus | ::String), "JobStatus", converter: AWS::Comprehend::Converters::JobStatus

    # A description for the status of a job.
    member message : ::String, "Message"

    # The time that the topic detection job was submitted for processing.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the topic detection job was completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The input data configuration supplied when you created the topic
    # detection job.
    member input_data_config : AWS::Comprehend::InputDataConfig, "InputDataConfig"

    # The output data configuration supplied when you created the topic
    # detection job.
    member output_data_config : AWS::Comprehend::OutputDataConfig, "OutputDataConfig"

    # The number of topics to detect supplied when you created the topic
    # detection job. The default is 10.
    member number_of_topics : ::Int32, "NumberOfTopics"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend read access to your job data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # ID for the Amazon Web Services Key Management Service (KMS) key that
    # Amazon Comprehend uses to encrypt data on the storage volume attached
    # to the ML compute instance(s) that process the analysis job. The
    # VolumeKmsKeyId can be either of the following formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    # Configuration parameters for a private Virtual Private Cloud (VPC)
    # containing the resources you are using for your topic detection job.
    # For more information, see [Amazon
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    define_shape_methods
  end

  # Toxic content analysis result for one string. For more information about
  # toxicity detection, see [Toxicity
  # detection](https://docs.aws.amazon.com/comprehend/latest/dg/toxicity-detection.html)
  # in the *Amazon Comprehend Developer Guide*
  class ToxicContent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the toxic content type.
    member name : (AWS::Comprehend::ToxicContentType | ::String), "Name", converter: AWS::Comprehend::Converters::ToxicContentType

    # Model confidence in the detected content type. Value range is zero to
    # one, where one is highest confidence.
    member score : ::Float32, "Score", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Comprehend::ToxicContentType, ToxicContentType,
    {Graphic, "GRAPHIC", ""},
    {HarassmentOrAbuse, "HARASSMENT_OR_ABUSE", ""},
    {HateSpeech, "HATE_SPEECH", ""},
    {Insult, "INSULT", ""},
    {Profanity, "PROFANITY", ""},
    {Sexual, "SEXUAL", ""},
    {ViolenceOrThreat, "VIOLENCE_OR_THREAT", ""},
  )

  # Toxicity analysis result for one string. For more information about
  # toxicity detection, see [Toxicity
  # detection](https://docs.aws.amazon.com/comprehend/latest/dg/toxicity-detection.html)
  # in the *Amazon Comprehend Developer Guide*.
  class ToxicLabels
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Array of toxic content types identified in the string.
    member labels : ::Array(AWS::Comprehend::ToxicContent), "Labels"

    # Overall toxicity score for the string. Value range is zero to one,
    # where one is the highest confidence.
    member toxicity : ::Float32, "Toxicity", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  struct UnsupportedLanguageExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # Amazon Comprehend can't process the language of the input text. For a
  # list of supported languages, [Supported
  # languages](https://docs.aws.amazon.com/comprehend/latest/dg/supported-languages.html)
  # in the Comprehend Developer Guide.
  class UnsupportedLanguageException < ServiceError
    cbor_error UnsupportedLanguageExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the given Amazon Comprehend resource
    # from which you want to remove the tags.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The initial part of a key-value pair that forms a tag being removed
    # from a given resource. For example, a tag with "Sales" as the key
    # might be added to a resource to indicate its use by the sales
    # department. Keys must be unique and cannot be duplicated for a
    # particular resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Data security configuration.
  class UpdateDataSecurityConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # ID for the KMS key that Amazon Comprehend uses to encrypt trained
    # custom models. The ModelKmsKeyId can be either of the following
    # formats:
    #
    # - KMS Key ID: `"1234abcd-12ab-34cd-56ef-1234567890ab"`
    # - Amazon Resource Name (ARN) of a KMS Key:
    #   `"arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab"`
    member model_kms_key_id : ::String, "ModelKmsKeyId"

    # ID for the KMS key that Amazon Comprehend uses to encrypt the volume.
    member volume_kms_key_id : ::String, "VolumeKmsKeyId"

    member vpc_config : AWS::Comprehend::VpcConfig, "VpcConfig"

    define_shape_methods
  end

  class UpdateEndpointRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the endpoint being updated.
    member endpoint_arn : ::String, "EndpointArn", required: true

    # The ARN of the new model to use when updating an existing endpoint.
    member desired_model_arn : ::String, "DesiredModelArn"

    # The desired number of inference units to be used by the model using
    # this endpoint.
    #
    # Each inference unit represents of a throughput of 100 characters per
    # second.
    member desired_inference_units : ::Int32, "DesiredInferenceUnits"

    # Data access role ARN to use in case the new model is encrypted with a
    # customer CMK.
    member desired_data_access_role_arn : ::String, "DesiredDataAccessRoleArn"

    # The Amazon Resource Number (ARN) of the flywheel
    member flywheel_arn : ::String, "FlywheelArn"

    define_shape_methods
  end

  class UpdateEndpointResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Number (ARN) of the new model.
    member desired_model_arn : ::String, "DesiredModelArn"

    define_shape_methods
  end

  class UpdateFlywheelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Number (ARN) of the flywheel to update.
    member flywheel_arn : ::String, "FlywheelArn", required: true

    # The Amazon Resource Number (ARN) of the active model version.
    member active_model_arn : ::String, "ActiveModelArn"

    # The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    # Comprehend permission to access the flywheel data.
    member data_access_role_arn : ::String, "DataAccessRoleArn"

    # Flywheel data security configuration.
    member data_security_config : AWS::Comprehend::UpdateDataSecurityConfig, "DataSecurityConfig"

    define_shape_methods
  end

  class UpdateFlywheelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The flywheel properties.
    member flywheel_properties : AWS::Comprehend::FlywheelProperties, "FlywheelProperties"

    define_shape_methods
  end

  # Configuration parameters for an optional private Virtual Private Cloud
  # (VPC) containing the resources you are using for the job. For more
  # information, see [Amazon
  # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/what-is-amazon-vpc.html).
  class VpcConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID number for a security group on an instance of your private VPC.
    # Security groups on your VPC function serve as a virtual firewall to
    # control inbound and outbound traffic and provides security for the
    # resources that you’ll be accessing on the VPC. This ID number is
    # preceded by "sg-", for instance: "sg-03b388029b0a285ea". For more
    # information, see [Security Groups for your
    # VPC](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_SecurityGroups.html).
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    # **Required.**
    # The ID for each subnet being used in your private VPC. This subnet is
    # a subset of the a range of IPv4 addresses used by the VPC and is
    # specific to a given availability zone in the VPC’s Region. This ID
    # number is preceded by "subnet-", for instance:
    # "subnet-04ccf456919e69055". For more information, see [VPCs and
    # Subnets](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_Subnets.html).
    member subnets : ::Array(::String), "Subnets", required: true

    define_shape_methods
  end

  # The system identified one of the following warnings while processing the
  # input document:
  #
  # - The document to classify is plain text, but the classifier is a native
  #   document model.
  # - The document to classify is semi-structured, but the classifier is a
  #   plain-text model.
  class WarningsListItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Page number in the input document.
    member page : ::Int32, "Page"

    # The type of warning.
    member warn_code : (AWS::Comprehend::PageBasedWarningCode | ::String), "WarnCode", converter: AWS::Comprehend::Converters::PageBasedWarningCode

    # Text message associated with the warning.
    member warn_message : ::String, "WarnMessage"

    define_shape_methods
  end
end
