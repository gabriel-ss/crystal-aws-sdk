require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Textract
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # You aren't authorized to perform the action. Use the Amazon Resource
  # Name (ARN) of an authorized user or IAM role to perform the operation.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # An adapter selected for use when analyzing documents. Contains an
  # adapter ID and a version number. Contains information on pages selected
  # for analysis when analyzing documents asychronously.
  class Adapter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the adapter resource.
    member adapter_id : ::String, "AdapterId", required: true

    # **Required.**
    # A string that identifies the version of the adapter.
    member version : ::String, "Version", required: true

    # Pages is a parameter that the user inputs to specify which pages to
    # apply an adapter to. The following is a list of rules for using this
    # parameter.
    #
    # - If a page is not specified, it is set to `["1"]` by default.
    # - The following characters are allowed in the parameter's string: `0 1
    #   2 3 4 5 6 7 8 9 - *`. No whitespace is allowed.
    # - When using * to indicate all pages, it must be the only element in
    #   the list.
    # - You can use page intervals, such as `["1-3", "1-1", "4-*"]`. Where
    #   `*` indicates last page of document.
    # - Specified pages must be greater than 0 and less than or equal to the
    #   number of pages in the document.
    member pages : ::Array(::String), "Pages"

    define_shape_methods
  end

  # Contains information on the adapter, including the adapter ID, Name,
  # Creation time, and feature types.
  class AdapterOverview
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the adapter resource.
    member adapter_id : ::String, "AdapterId"

    # A string naming the adapter resource.
    member adapter_name : ::String, "AdapterName"

    # The date and time that the adapter was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The feature types that the adapter is operating on.
    member feature_types : ::Array((AWS::Textract::FeatureType | ::String)), "FeatureTypes", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::FeatureType)

    define_shape_methods
  end

  # The dataset configuration options for a given version of an adapter. Can
  # include an Amazon S3 bucket if specified.
  class AdapterVersionDatasetConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member manifest_s3_object : AWS::Textract::S3Object, "ManifestS3Object"

    define_shape_methods
  end

  # Contains information on the metrics used to evalute the peformance of a
  # given adapter version. Includes data for baseline model performance and
  # individual adapter version perfromance.
  class AdapterVersionEvaluationMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The F1 score, precision, and recall metrics for the baseline model.
    member baseline : AWS::Textract::EvaluationMetric, "Baseline"

    # The F1 score, precision, and recall metrics for the baseline model.
    member adapter_version : AWS::Textract::EvaluationMetric, "AdapterVersion"

    # Indicates the feature type being analyzed by a given adapter version.
    member feature_type : (AWS::Textract::FeatureType | ::String), "FeatureType", converter: AWS::Textract::Converters::FeatureType

    define_shape_methods
  end

  # Summary info for an adapter version. Contains information on the
  # AdapterId, AdapterVersion, CreationTime, FeatureTypes, and Status.
  class AdapterVersionOverview
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the adapter associated with a given adapter
    # version.
    member adapter_id : ::String, "AdapterId"

    # An identified for a given adapter version.
    member adapter_version : ::String, "AdapterVersion"

    # The date and time that a given adapter version was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The feature types that the adapter version is operating on.
    member feature_types : ::Array((AWS::Textract::FeatureType | ::String)), "FeatureTypes", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::FeatureType)

    # Contains information on the status of a given adapter version.
    member status : (AWS::Textract::AdapterVersionStatus | ::String), "Status", converter: AWS::Textract::Converters::AdapterVersionStatus

    # A message explaining the status of a given adapter vesion.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::AdapterVersionStatus, AdapterVersionStatus,
    {Active, "ACTIVE", ""},
    {AtRisk, "AT_RISK", ""},
    {Deprecated, "DEPRECATED", ""},
    {CreationError, "CREATION_ERROR", ""},
    {CreationInProgress, "CREATION_IN_PROGRESS", ""},
  )

  # Contains information about adapters used when analyzing a document, with
  # each adapter specified using an AdapterId and version
  class AdaptersConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of adapters to be used when analyzing the specified document.
    member adapters : ::Array(AWS::Textract::Adapter), "Adapters", required: true

    define_shape_methods
  end

  class AnalyzeDocumentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The input document as base64-encoded bytes or an Amazon S3 object. If
    # you use the AWS CLI to call Amazon Textract operations, you can't pass
    # image bytes. The document must be an image in JPEG, PNG, PDF, or TIFF
    # format.
    #
    # If you're using an AWS SDK to call Amazon Textract, you might not need
    # to base64-encode image bytes that are passed using the `Bytes` field.
    member document : AWS::Textract::Document, "Document", required: true

    # **Required.**
    # A list of the types of analysis to perform. Add TABLES to the list to
    # return information about the tables that are detected in the input
    # document. Add FORMS to return detected form data. Add SIGNATURES to
    # return the locations of detected signatures. Add LAYOUT to the list to
    # return information about the layout of the document. All lines and
    # words detected in the document are included in the response (including
    # text that isn't related to the value of `FeatureTypes`).
    member feature_types : ::Array((AWS::Textract::FeatureType | ::String)), "FeatureTypes", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::FeatureType), required: true

    # Sets the configuration for the human in the loop workflow for
    # analyzing documents.
    #
    # **Note:**
    #
    # Amazon Textract uses Amazon Augmented AI (A2I) to run the human review
    # workflows that you specify in `HumanLoopConfig`. A2I entered
    # maintenance mode in July 2026 and no longer accepts new customers. If
    # your account is not an existing A2I customer, requests fail with an
    # `InvalidParameterException`. For more information, see [AWS service
    # availability](https://aws.amazon.com/about-aws/whats-new/2026/06/aws-service-availability/).
    # If you're an existing A2I customer but receive this error, contact AWS
    # Support and request assistance from the A2I team.
    member human_loop_config : AWS::Textract::HumanLoopConfig, "HumanLoopConfig"

    # Contains Queries and the alias for those Queries, as determined by the
    # input.
    member queries_config : AWS::Textract::QueriesConfig, "QueriesConfig"

    # Specifies the adapter to be used when analyzing a document.
    member adapters_config : AWS::Textract::AdaptersConfig, "AdaptersConfig"

    define_shape_methods
  end

  class AnalyzeDocumentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Metadata about the analyzed document. An example is the number of
    # pages.
    member document_metadata : AWS::Textract::DocumentMetadata, "DocumentMetadata"

    # The items that are detected and analyzed by `AnalyzeDocument`.
    member blocks : ::Array(AWS::Textract::Block), "Blocks"

    # Shows the results of the human in the loop evaluation.
    member human_loop_activation_output : AWS::Textract::HumanLoopActivationOutput, "HumanLoopActivationOutput"

    # The version of the model used to analyze the document.
    member analyze_document_model_version : ::String, "AnalyzeDocumentModelVersion"

    define_shape_methods
  end

  class AnalyzeExpenseRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member document : AWS::Textract::Document, "Document", required: true

    define_shape_methods
  end

  class AnalyzeExpenseResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member document_metadata : AWS::Textract::DocumentMetadata, "DocumentMetadata"

    # The expenses detected by Amazon Textract.
    member expense_documents : ::Array(AWS::Textract::ExpenseDocument), "ExpenseDocuments"

    define_shape_methods
  end

  # Used to contain the information detected by an AnalyzeID operation.
  class AnalyzeIDDetections
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Text of either the normalized field or value associated with it.
    member text : ::String, "Text", required: true

    # Only returned for dates, returns the type of value detected and the
    # date written in a more machine readable way.
    member normalized_value : AWS::Textract::NormalizedValue, "NormalizedValue"

    # The confidence score of the detected text.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class AnalyzeIDRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The document being passed to AnalyzeID.
    member document_pages : ::Array(AWS::Textract::Document), "DocumentPages", required: true

    define_shape_methods
  end

  class AnalyzeIDResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of documents processed by AnalyzeID. Includes a number
    # denoting their place in the list and the response structure for the
    # document.
    member identity_documents : ::Array(AWS::Textract::IdentityDocument), "IdentityDocuments"

    member document_metadata : AWS::Textract::DocumentMetadata, "DocumentMetadata"

    # The version of the AnalyzeIdentity API being used to process
    # documents.
    member analyze_id_model_version : ::String, "AnalyzeIDModelVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::AutoUpdate, AutoUpdate,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct BadDocumentExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # Amazon Textract isn't able to read the document. For more information on
  # the document limits in Amazon Textract, see [Hard
  # limits](https://docs.aws.amazon.com/textract/latest/dg/limits.html).
  class BadDocumentException < ServiceError
    cbor_error BadDocumentExceptionPayload, message: message
  end

  # A `Block` represents items that are recognized in a document within a
  # group of pixels close to each other. The information returned in a
  # `Block` object depends on the type of operation. In text detection for
  # documents (for example DetectDocumentText), you get information about
  # the detected words and lines of text. In text analysis (for example
  # AnalyzeDocument), you can also get information about the fields, tables,
  # and selection elements that are detected in the document.
  #
  # An array of `Block` objects is returned by both synchronous and
  # asynchronous operations. In synchronous operations, such as
  # DetectDocumentText, the array of `Block` objects is the entire set of
  # results. In asynchronous operations, such as GetDocumentAnalysis, the
  # array is returned over one or more responses.
  #
  # For more information, see [How Amazon Textract
  # Works](https://docs.aws.amazon.com/textract/latest/dg/how-it-works.html).
  class Block
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of text item that's recognized. In operations for text
    # detection, the following types are returned:
    #
    # - *PAGE* - Contains a list of the LINE `Block` objects that are
    #   detected on a document page.
    # - *WORD* - A word detected on a document page. A word is one or more
    #   ISO basic Latin script characters that aren't separated by spaces.
    # - *LINE* - A string of space-delimited, contiguous words that are
    #   detected on a document page.
    #
    # In text analysis operations, the following types are returned:
    #
    # - *PAGE* - Contains a list of child `Block` objects that are detected
    #   on a document page.
    # - *KEY_VALUE_SET* - Stores the KEY and VALUE `Block` objects for
    #   linked text that's detected on a document page. Use the `EntityType`
    #   field to determine if a KEY_VALUE_SET object is a KEY `Block` object
    #   or a VALUE `Block` object.
    # - *WORD* - A word that's detected on a document page. A word is one or
    #   more ISO basic Latin script characters that aren't separated by
    #   spaces.
    # - *LINE* - A string of tab-delimited, contiguous words that are
    #   detected on a document page.
    # - *TABLE* - A table that's detected on a document page. A table is
    #   grid-based information with two or more rows or columns, with a cell
    #   span of one row and one column each.
    # - *TABLE_TITLE* - The title of a table. A title is typically a line of
    #   text above or below a table, or embedded as the first row of a
    #   table.
    # - *TABLE_FOOTER* - The footer associated with a table. A footer is
    #   typically a line or lines of text below a table or embedded as the
    #   last row of a table.
    # - *CELL* - A cell within a detected table. The cell is the parent of
    #   the block that contains the text in the cell.
    # - *MERGED_CELL* - A cell in a table whose content spans more than one
    #   row or column. The `Relationships` array for this cell contain data
    #   from individual cells.
    # - *SELECTION_ELEMENT* - A selection element such as an option button
    #   (radio button) or a check box that's detected on a document page.
    #   Use the value of `SelectionStatus` to determine the status of the
    #   selection element.
    # - *SIGNATURE* - The location and confidence score of a signature
    #   detected on a document page. Can be returned as part of a Key-Value
    #   pair or a detected cell.
    # - *QUERY* - A question asked during the call of AnalyzeDocument.
    #   Contains an alias and an ID that attaches it to its answer.
    # - *QUERY_RESULT* - A response to a question asked during the call of
    #   analyze document. Comes with an alias and ID for ease of locating in
    #   a response. Also contains location and confidence score.
    #
    # The following BlockTypes are only returned for Amazon Textract Layout.
    #
    # - `LAYOUT_TITLE` - The main title of the document.
    # - `LAYOUT_HEADER` - Text located in the top margin of the document.
    # - `LAYOUT_FOOTER` - Text located in the bottom margin of the document.
    # - `LAYOUT_SECTION_HEADER` - The titles of sections within a document.
    # - `LAYOUT_PAGE_NUMBER` - The page number of the documents.
    # - `LAYOUT_LIST` - Any information grouped together in list form.
    # - `LAYOUT_FIGURE` - Indicates the location of an image in a document.
    # - `LAYOUT_TABLE` - Indicates the location of a table in the document.
    # - `LAYOUT_KEY_VALUE` - Indicates the location of form key-values in a
    #   document.
    # - `LAYOUT_TEXT` - Text that is present typically as a part of
    #   paragraphs in documents.
    member block_type : (AWS::Textract::BlockType | ::String), "BlockType", converter: AWS::Textract::Converters::BlockType

    # The confidence score that Amazon Textract has in the accuracy of the
    # recognized text and the accuracy of the geometry points around the
    # recognized text.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    # The word or line of text that's recognized by Amazon Textract.
    member text : ::String, "Text"

    # The kind of text that Amazon Textract has detected. Can check for
    # handwritten text and printed text.
    member text_type : (AWS::Textract::TextType | ::String), "TextType", converter: AWS::Textract::Converters::TextType

    # The row in which a table cell is located. The first row position is 1.
    # `RowIndex` isn't returned by `DetectDocumentText` and
    # `GetDocumentTextDetection`.
    member row_index : ::Int32, "RowIndex"

    # The column in which a table cell appears. The first column position is
    # 1. `ColumnIndex` isn't returned by `DetectDocumentText` and
    # `GetDocumentTextDetection`.
    member column_index : ::Int32, "ColumnIndex"

    # The number of rows that a table cell spans. `RowSpan` isn't returned
    # by `DetectDocumentText` and `GetDocumentTextDetection`.
    member row_span : ::Int32, "RowSpan"

    # The number of columns that a table cell spans. `ColumnSpan` isn't
    # returned by `DetectDocumentText` and `GetDocumentTextDetection`.
    member column_span : ::Int32, "ColumnSpan"

    # The location of the recognized text on the image. It includes an
    # axis-aligned, coarse bounding box that surrounds the text, and a
    # finer-grain polygon for more accurate spatial information.
    member geometry : AWS::Textract::Geometry, "Geometry"

    # The identifier for the recognized text. The identifier is only unique
    # for a single operation.
    member id : ::String, "Id"

    # A list of relationship objects that describe how blocks are related to
    # each other. For example, a LINE block object contains a CHILD
    # relationship type with the WORD blocks that make up the line of text.
    # There aren't Relationship objects in the list for relationships that
    # don't exist, such as when the current block has no child blocks.
    member relationships : ::Array(AWS::Textract::Relationship), "Relationships"

    # The type of entity.
    #
    # The following entity types can be returned by FORMS analysis:
    #
    # - *KEY* - An identifier for a field on the document.
    # - *VALUE* - The field text.
    #
    # The following entity types can be returned by TABLES analysis:
    #
    # - *COLUMN_HEADER* - Identifies a cell that is a header of a column.
    # - *TABLE_TITLE* - Identifies a cell that is a title within the table.
    # - *TABLE_SECTION_TITLE* - Identifies a cell that is a title of a
    #   section within a table. A section title is a cell that typically
    #   spans an entire row above a section.
    # - *TABLE_FOOTER* - Identifies a cell that is a footer of a table.
    # - *TABLE_SUMMARY* - Identifies a summary cell of a table. A summary
    #   cell can be a row of a table or an additional, smaller table that
    #   contains summary information for another table.
    # - *STRUCTURED_TABLE* - Identifies a table with column headers where
    #   the content of each row corresponds to the headers.
    # - *SEMI_STRUCTURED_TABLE* - Identifies a non-structured table.
    #
    # `EntityTypes` isn't returned by `DetectDocumentText` and
    # `GetDocumentTextDetection`.
    member entity_types : ::Array((AWS::Textract::EntityType | ::String)), "EntityTypes", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::EntityType)

    # The selection status of a selection element, such as an option button
    # or check box.
    member selection_status : (AWS::Textract::SelectionStatus | ::String), "SelectionStatus", converter: AWS::Textract::Converters::SelectionStatus

    # The page on which a block was detected. `Page` is returned by
    # synchronous and asynchronous operations. Page values greater than 1
    # are only returned for multipage documents that are in PDF or TIFF
    # format. A scanned image (JPEG/PNG) provided to an asynchronous
    # operation, even if it contains multiple document pages, is considered
    # a single-page document. This means that for scanned images the value
    # of `Page` is always 1.
    member page : ::Int32, "Page"

    member query : AWS::Textract::Query, "Query"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::BlockType, BlockType,
    {KeyValueSet, "KEY_VALUE_SET", ""},
    {Page, "PAGE", ""},
    {Line, "LINE", ""},
    {Word, "WORD", ""},
    {Table, "TABLE", ""},
    {Cell, "CELL", ""},
    {SelectionElement, "SELECTION_ELEMENT", ""},
    {MergedCell, "MERGED_CELL", ""},
    {Title, "TITLE", ""},
    {Query, "QUERY", ""},
    {QueryResult, "QUERY_RESULT", ""},
    {Signature, "SIGNATURE", ""},
    {TableTitle, "TABLE_TITLE", ""},
    {TableFooter, "TABLE_FOOTER", ""},
    {LayoutText, "LAYOUT_TEXT", ""},
    {LayoutTitle, "LAYOUT_TITLE", ""},
    {LayoutHeader, "LAYOUT_HEADER", ""},
    {LayoutFooter, "LAYOUT_FOOTER", ""},
    {LayoutSectionHeader, "LAYOUT_SECTION_HEADER", ""},
    {LayoutPageNumber, "LAYOUT_PAGE_NUMBER", ""},
    {LayoutList, "LAYOUT_LIST", ""},
    {LayoutFigure, "LAYOUT_FIGURE", ""},
    {LayoutTable, "LAYOUT_TABLE", ""},
    {LayoutKeyValue, "LAYOUT_KEY_VALUE", ""},
  )

  # A filter used to limit results to a specific blueprint, and optionally a
  # specific version.
  class BlueprintFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint to filter by.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    # The version of the blueprint to filter by.
    member blueprint_version : ::String, "BlueprintVersion"

    define_shape_methods
  end

  # Associates a blueprint, and optionally a specific blueprint version,
  # with a project for custom output extraction.
  class BlueprintItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    # The version of the blueprint. If omitted, the latest version is used.
    member blueprint_version : ::String, "BlueprintVersion"

    define_shape_methods
  end

  # A summary of a blueprint, returned in the results of `ListBlueprints`.
  class BlueprintSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    # **Required.**
    # The date and time that the blueprint was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the blueprint.
    member blueprint_name : ::String, "BlueprintName"

    # The version of the blueprint.
    member blueprint_version : ::String, "BlueprintVersion"

    # Whether the blueprint is owned by your account or provided by Amazon
    # Textract.
    member resource_owner : (AWS::Textract::ResourceOwner | ::String), "ResourceOwner", converter: AWS::Textract::Converters::ResourceOwner

    # The date and time that the blueprint was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The bounding box around the detected page, text, key-value pair, table,
  # table cell, or selection element on a document page. The `left`
  # (x-coordinate) and `top` (y-coordinate) are coordinates that represent
  # the top and left sides of the bounding box. Note that the upper-left
  # corner of the image is the origin (0,0).
  #
  # The `top` and `left` values returned are ratios of the overall document
  # page size. For example, if the input image is 700 x 200 pixels, and the
  # top-left coordinate of the bounding box is 350 x 50 pixels, the API
  # returns a `left` value of 0.5 (350/700) and a `top` value of 0.25
  # (50/200).
  #
  # The `width` and `height` values represent the dimensions of the bounding
  # box as a ratio of the overall document page dimension. For example, if
  # the document page size is 700 x 200 pixels, and the bounding box width
  # is 70 pixels, the width returned is 0.1.
  class BoundingBox
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The width of the bounding box as a ratio of the overall document page
    # width.
    member width : ::Float32, "Width", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    # The height of the bounding box as a ratio of the overall document page
    # height.
    member height : ::Float32, "Height", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    # The left coordinate of the bounding box as a ratio of overall document
    # page width.
    member left : ::Float32, "Left", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    # The top coordinate of the bounding box as a ratio of overall document
    # page height.
    member top : ::Float32, "Top", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Controls whether bounding box geometry is returned in the extraction
  # output.
  class BoundingBoxConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Set to `ENABLED` to return bounding box geometry, or `DISABLED` to
    # omit it.
    member state : (AWS::Textract::State | ::String), "State", converter: AWS::Textract::Converters::State, required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::ContentClassifier, ContentClassifier,
    {FreeOfPersonallyIdentifiableInformation, "FreeOfPersonallyIdentifiableInformation", ""},
    {FreeOfAdultContent, "FreeOfAdultContent", ""},
  )

  class CreateAdapterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name to be assigned to the adapter being created.
    member adapter_name : ::String, "AdapterName", required: true

    # Idempotent token is used to recognize the request. If the same token
    # is used with multiple CreateAdapter requests, the same session is
    # returned. This token is employed to avoid unintentionally creating the
    # same session multiple times.
    member client_request_token : ::String, "ClientRequestToken"

    # The description to be assigned to the adapter being created.
    member description : ::String, "Description"

    # **Required.**
    # The type of feature that the adapter is being trained on. Currrenly,
    # supported feature types are: `QUERIES`
    member feature_types : ::Array((AWS::Textract::FeatureType | ::String)), "FeatureTypes", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::FeatureType), required: true

    # Controls whether or not the adapter should automatically update.
    member auto_update : (AWS::Textract::AutoUpdate | ::String), "AutoUpdate", converter: AWS::Textract::Converters::AutoUpdate

    # A list of tags to be added to the adapter.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAdapterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string containing the unique ID for the adapter that has been
    # created.
    member adapter_id : ::String, "AdapterId"

    define_shape_methods
  end

  class CreateAdapterVersionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A string containing a unique ID for the adapter that will receive a
    # new version.
    member adapter_id : ::String, "AdapterId", required: true

    # Idempotent token is used to recognize the request. If the same token
    # is used with multiple CreateAdapterVersion requests, the same session
    # is returned. This token is employed to avoid unintentionally creating
    # the same session multiple times.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # Specifies a dataset used to train a new adapter version. Takes a
    # ManifestS3Object as the value.
    member dataset_config : AWS::Textract::AdapterVersionDatasetConfig, "DatasetConfig", required: true

    # The identifier for your AWS Key Management Service key (AWS KMS key).
    # Used to encrypt your documents.
    member kms_key_id : ::String, "KMSKeyId"

    # **Required.**
    member output_config : AWS::Textract::OutputConfig, "OutputConfig", required: true

    # A set of tags (key-value pairs) that you want to attach to the adapter
    # version.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAdapterVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string containing the unique ID for the adapter that has received a
    # new version.
    member adapter_id : ::String, "AdapterId"

    # A string describing the new version of the adapter.
    member adapter_version : ::String, "AdapterVersion"

    define_shape_methods
  end

  class CreateBlueprintRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you use the same
    # token for a request that matches a previous request, the service
    # ignores the request, but does not return an error.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # A unique name for the blueprint.
    member blueprint_name : ::String, "BlueprintName", required: true

    # **Required.**
    # The schema of the blueprint, which defines the fields to extract and
    # their expected structure.
    member schema : ::String, "Schema", required: true

    # The AWS KMS encryption configuration used to encrypt the blueprint at
    # rest.
    member encryption_configuration : AWS::Textract::EncryptionConfiguration, "EncryptionConfiguration"

    # A set of tags (key-value pairs) to assign to the blueprint.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateBlueprintResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint that was created.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    define_shape_methods
  end

  class CreateBlueprintVersionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint to create a new
    # version of.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you use the same
    # token for a request that matches a previous request, the service
    # ignores the request, but does not return an error.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateBlueprintVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    # **Required.**
    # The version of the blueprint that was created.
    member blueprint_version : ::String, "BlueprintVersion", required: true

    define_shape_methods
  end

  class CreateProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you use the same
    # token for a request that matches a previous request, the service
    # ignores the request, but does not return an error.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # A unique name for the project.
    member project_name : ::String, "ProjectName", required: true

    # A description of the project.
    member project_description : ::String, "ProjectDescription"

    # **Required.**
    # The configuration that controls how Amazon Textract extracts content
    # from the document, including bounding boxes, granularity, and output
    # format.
    member extraction_configuration : AWS::Textract::ExtractionConfiguration, "ExtractionConfiguration", required: true

    # The configuration that controls generative capabilities such as
    # summarization and figure captioning.
    member generative_configuration : AWS::Textract::GenerativeConfiguration, "GenerativeConfiguration"

    # The configuration that associates blueprints with the project for
    # custom output extraction.
    member custom_configuration : AWS::Textract::CustomConfiguration, "CustomConfiguration"

    # The configuration that controls whether multi-document packets are
    # split into individual documents.
    member splitter_configuration : AWS::Textract::SplitterConfiguration, "SplitterConfiguration"

    # The configuration that controls detection and redaction of sensitive
    # data, such as personally identifiable information (PII).
    member sensitive_data_configuration : AWS::Textract::SensitiveDataConfiguration, "SensitiveDataConfiguration"

    # The AWS KMS encryption configuration used to encrypt the project at
    # rest. If you don't specify a value, Amazon Textract encrypts the
    # project using an AWS owned key.
    member encryption_configuration : AWS::Textract::EncryptionConfiguration, "EncryptionConfiguration"

    # A set of tags (key-value pairs) to assign to the project.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the project that was created.
    member project_arn : ::String, "ProjectArn", required: true

    # The status of the project, indicating whether creation completed
    # successfully or failed.
    member status : (AWS::Textract::ProjectStatus | ::String), "Status", converter: AWS::Textract::Converters::ProjectStatus

    define_shape_methods
  end

  # Associates blueprints with a project to produce custom structured
  # output. A fallback blueprint can be supplied for documents that do not
  # match a primary blueprint.
  class CustomConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The blueprints used to extract custom structured output.
    member blueprints : ::Array(AWS::Textract::BlueprintItem), "Blueprints", required: true

    # The blueprint used when a document does not match any of the primary
    # blueprints. Requires at least one blueprint in `Blueprints`.
    member fallback_blueprints : ::Array(AWS::Textract::BlueprintItem), "FallbackBlueprints"

    define_shape_methods
  end

  class DeleteAdapterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A string containing a unique ID for the adapter to be deleted.
    member adapter_id : ::String, "AdapterId", required: true

    define_shape_methods
  end

  class DeleteAdapterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteAdapterVersionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A string containing a unique ID for the adapter version that will be
    # deleted.
    member adapter_id : ::String, "AdapterId", required: true

    # **Required.**
    # Specifies the adapter version to be deleted.
    member adapter_version : ::String, "AdapterVersion", required: true

    define_shape_methods
  end

  class DeleteAdapterVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteBlueprintRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint to delete.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    # The version of the blueprint to delete. If omitted, the entire
    # blueprint and all of its versions are deleted.
    member blueprint_version : ::String, "BlueprintVersion"

    define_shape_methods
  end

  class DeleteBlueprintResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the project to delete.
    member project_arn : ::String, "ProjectArn", required: true

    define_shape_methods
  end

  class DeleteProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DetectDocumentTextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The input document as base64-encoded bytes or an Amazon S3 object. If
    # you use the AWS CLI to call Amazon Textract operations, you can't pass
    # image bytes. The document must be an image in JPEG or PNG format.
    #
    # If you're using an AWS SDK to call Amazon Textract, you might not need
    # to base64-encode image bytes that are passed using the `Bytes` field.
    member document : AWS::Textract::Document, "Document", required: true

    define_shape_methods
  end

  class DetectDocumentTextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Metadata about the document. It contains the number of pages that are
    # detected in the document.
    member document_metadata : AWS::Textract::DocumentMetadata, "DocumentMetadata"

    # An array of `Block` objects that contain the text that's detected in
    # the document.
    member blocks : ::Array(AWS::Textract::Block), "Blocks"

    member detect_document_text_model_version : ::String, "DetectDocumentTextModelVersion"

    define_shape_methods
  end

  # A structure that holds information regarding a detected signature on a
  # page.
  class DetectedSignature
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The page a detected signature was found on.
    member page : ::Int32, "Page"

    define_shape_methods
  end

  # The input document, either as bytes or as an S3 object.
  #
  # You pass image bytes to an Amazon Textract API operation by using the
  # `Bytes` property. For example, you would use the `Bytes` property to
  # pass a document loaded from a local file system. Image bytes passed by
  # using the `Bytes` property must be base64 encoded. Your code might not
  # need to encode document file bytes if you're using an AWS SDK to call
  # Amazon Textract API operations.
  #
  # You pass images stored in an S3 bucket to an Amazon Textract API
  # operation by using the `S3Object` property. Documents stored in an S3
  # bucket don't need to be base64 encoded.
  #
  # The AWS Region for the S3 bucket that contains the S3 object must match
  # the AWS Region that you use for Amazon Textract operations.
  #
  # If you use the AWS CLI to call Amazon Textract operations, passing image
  # bytes using the Bytes property isn't supported. You must first upload
  # the document to an Amazon S3 bucket, and then call the operation using
  # the S3Object property.
  #
  # For Amazon Textract to process an S3 object, the user must have
  # permission to access the S3 object.
  class Document
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A blob of base64-encoded document bytes. The maximum size of a
    # document that's provided in a blob of bytes is 5 MB. The document
    # bytes must be in PNG or JPEG format.
    #
    # If you're using an AWS SDK to call Amazon Textract, you might not need
    # to base64-encode image bytes passed using the `Bytes` field.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    # Identifies an S3 object as the document source. The maximum size of a
    # document that's stored in an S3 bucket is 5 MB.
    member s3_object : AWS::Textract::S3Object, "S3Object"

    define_shape_methods
  end

  # Summary information about documents grouped by the same document type.
  class DocumentGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of document that Amazon Textract has detected. See [Analyze
    # Lending Response
    # Objects](https://docs.aws.amazon.com/textract/latest/dg/lending-response-objects.html)
    # for a list of all types returned by Textract.
    member type_ : ::String, "Type"

    # An array that contains information about the pages of a document,
    # defined by logical boundary.
    member split_documents : ::Array(AWS::Textract::SplitDocument), "SplitDocuments"

    # A list of the detected signatures found in a document group.
    member detected_signatures : ::Array(AWS::Textract::DetectedSignature), "DetectedSignatures"

    # A list of any expected signatures not found in a document group.
    member undetected_signatures : ::Array(AWS::Textract::UndetectedSignature), "UndetectedSignatures"

    define_shape_methods
  end

  # The Amazon S3 bucket that contains the document to be processed. It's
  # used by asynchronous operations.
  #
  # The input document can be an image file in JPEG or PNG format. It can
  # also be a file in PDF format.
  class DocumentLocation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon S3 bucket that contains the input document.
    member s3_object : AWS::Textract::S3Object, "S3Object"

    define_shape_methods
  end

  # Information about the input document.
  class DocumentMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of pages that are detected in the document.
    member pages : ::Int32, "Pages"

    define_shape_methods
  end

  struct DocumentTooLargeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # The document can't be processed because it's too large. The maximum
  # document size for synchronous operations 10 MB. The maximum document
  # size for asynchronous operations is 500 MB for PDF files.
  class DocumentTooLargeException < ServiceError
    cbor_error DocumentTooLargeExceptionPayload, message: message
  end

  # Specifies the AWS Key Management Service (AWS KMS) key and encryption
  # context used to encrypt a resource at rest. When omitted, Amazon
  # Textract encrypts the resource using an AWS owned key.
  class EncryptionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the AWS KMS key to use for encryption. This can be a
    # key ID, key ARN, alias name, or alias ARN.
    member kms_key_id : ::String, "KmsKeyId", required: true

    # A set of key-value pairs that Amazon Textract includes as the AWS KMS
    # encryption context when encrypting and decrypting the resource.
    #
    # On `UpdateProject` and `UpdateBlueprint`, this member is the one
    # exception to replacing a supplied configuration whole. If you omit it,
    # the stored encryption context is kept. To clear a custom encryption
    # context, specify an empty map (`{}`).
    member kms_encryption_context : ::Hash(::String, ::String), "KmsEncryptionContext"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::EntityType, EntityType,
    {Key, "KEY", ""},
    {Value, "VALUE", ""},
    {ColumnHeader, "COLUMN_HEADER", ""},
    {TableTitle, "TABLE_TITLE", ""},
    {TableFooter, "TABLE_FOOTER", ""},
    {TableSectionTitle, "TABLE_SECTION_TITLE", ""},
    {TableSummary, "TABLE_SUMMARY", ""},
    {StructuredTable, "STRUCTURED_TABLE", ""},
    {SemiStructuredTable, "SEMI_STRUCTURED_TABLE", ""},
  )

  # The evaluation metrics (F1 score, Precision, and Recall) for an adapter
  # version.
  class EvaluationMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The F1 score for an adapter version.
    member f1_score : ::Float32, "F1Score", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    # The Precision score for an adapter version.
    member precision : ::Float32, "Precision", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    # The Recall score for an adapter version.
    member recall : ::Float32, "Recall", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Event bus settings for a job.
  class EventBridgeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Set to `ENABLED` to send events to an event bus, or `DISABLED` to not
    # send them.
    member state : (AWS::Textract::State | ::String), "State", converter: AWS::Textract::Converters::State, required: true

    define_shape_methods
  end

  # Returns the kind of currency detected.
  class ExpenseCurrency
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Currency code for detected currency. the current supported codes are:
    #
    # - USD
    # - EUR
    # - GBP
    # - CAD
    # - INR
    # - JPY
    # - CHF
    # - AUD
    # - CNY
    # - BZR
    # - SEK
    # - HKD
    member code : ::String, "Code"

    # Percentage confideence in the detected currency.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # An object used to store information about the Value or Label detected by
  # Amazon Textract.
  class ExpenseDetection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The word or line of text recognized by Amazon Textract
    member text : ::String, "Text"

    member geometry : AWS::Textract::Geometry, "Geometry"

    # The confidence in detection, as a percentage
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The structure holding all the information returned by AnalyzeExpense
  class ExpenseDocument
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Denotes which invoice or receipt in the document the information is
    # coming from. First document will be 1, the second 2, and so on.
    member expense_index : ::Int32, "ExpenseIndex"

    # Any information found outside of a table by Amazon Textract.
    member summary_fields : ::Array(AWS::Textract::ExpenseField), "SummaryFields"

    # Information detected on each table of a document, seperated into
    # `LineItems`.
    member line_item_groups : ::Array(AWS::Textract::LineItemGroup), "LineItemGroups"

    # This is a block object, the same as reported when DetectDocumentText
    # is run on a document. It provides word level recognition of text.
    member blocks : ::Array(AWS::Textract::Block), "Blocks"

    define_shape_methods
  end

  # Breakdown of detected information, seperated into the catagories Type,
  # LabelDetection, and ValueDetection
  class ExpenseField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The implied label of a detected element. Present alongside
    # LabelDetection for explicit elements.
    member type_ : AWS::Textract::ExpenseType, "Type"

    # The explicitly stated label of a detected element.
    member label_detection : AWS::Textract::ExpenseDetection, "LabelDetection"

    # The value of a detected element. Present in explicit and implicit
    # elements.
    member value_detection : AWS::Textract::ExpenseDetection, "ValueDetection"

    # The page number the value was detected on.
    member page_number : ::Int32, "PageNumber"

    # Shows the kind of currency, both the code and confidence associated
    # with any monatary value detected.
    member currency : AWS::Textract::ExpenseCurrency, "Currency"

    # Shows which group a response object belongs to, such as whether an
    # address line belongs to the vendor's address or the recipent's
    # address.
    member group_properties : ::Array(AWS::Textract::ExpenseGroupProperty), "GroupProperties"

    define_shape_methods
  end

  # Shows the group that a certain key belongs to. This helps differentiate
  # between names and addresses for different organizations, that can be
  # hard to determine via JSON response.
  class ExpenseGroupProperty
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Informs you on whether the expense group is a name or an address.
    member types : ::Array(::String), "Types"

    # Provides a group Id number, which will be the same for each in the
    # group.
    member id : ::String, "Id"

    define_shape_methods
  end

  # An object used to store information about the Type detected by Amazon
  # Textract.
  class ExpenseType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The word or line of text detected by Amazon Textract.
    member text : ::String, "Text"

    # The confidence of accuracy, as a percentage.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Contains information extracted by an analysis operation after using
  # StartLendingAnalysis.
  class Extraction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Holds the structured data returned by AnalyzeDocument for lending
    # documents.
    member lending_document : AWS::Textract::LendingDocument, "LendingDocument"

    member expense_document : AWS::Textract::ExpenseDocument, "ExpenseDocument"

    member identity_document : AWS::Textract::IdentityDocument, "IdentityDocument"

    define_shape_methods
  end

  # Controls how Amazon Textract extracts content from a document, including
  # whether bounding boxes are returned, the granularity of extraction, and
  # the output format.
  class ExtractionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Controls whether bounding box geometry is included in the extraction
    # output.
    member bounding_box : AWS::Textract::BoundingBoxConfiguration, "BoundingBox", required: true

    # **Required.**
    # Controls the granularity levels at which content is extracted.
    member granularity : AWS::Textract::ExtractionGranularity, "Granularity", required: true

    # **Required.**
    # Controls the format of the extraction output.
    member output_format : AWS::Textract::OutputFormat, "OutputFormat", required: true

    define_shape_methods
  end

  # Specifies the granularity levels at which Amazon Textract extracts
  # content from a document.
  class ExtractionGranularity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The granularity levels at which Amazon Textract extracts content, from
    # the whole document down to individual lines of text. Each type can
    # appear only once.
    member types : ::Array((AWS::Textract::ExtractionGranularityType | ::String)), "Types", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::ExtractionGranularityType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::ExtractionGranularityType, ExtractionGranularityType,
    {Document, "DOCUMENT", ""},
    {Page, "PAGE", ""},
    {Element, "ELEMENT", ""},
    {Word, "WORD", ""},
    {Line, "LINE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Textract::FeatureType, FeatureType,
    {Tables, "TABLES", ""},
    {Forms, "FORMS", ""},
    {Queries, "QUERIES", ""},
    {Signatures, "SIGNATURES", ""},
    {Layout, "LAYOUT", ""},
  )

  # Controls whether generative captions are produced for figures detected
  # in the document.
  class FigureCaptionConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Set to `ENABLED` to produce figure captions, or `DISABLED` to omit
    # them.
    member state : (AWS::Textract::State | ::String), "State", converter: AWS::Textract::Converters::State, required: true

    define_shape_methods
  end

  # Controls the generative capabilities applied during a document insights
  # job, such as summarization and figure captioning.
  class GenerativeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Controls whether a generative summary of the document is produced. If
    # you omit it, no summary is produced.
    member summarization : AWS::Textract::SummarizationConfiguration, "Summarization"

    # Controls whether generative captions are produced for figures detected
    # in the document. If you omit it, no figure captions are produced.
    member figure_caption : AWS::Textract::FigureCaptionConfiguration, "FigureCaption"

    define_shape_methods
  end

  # Information about where the following items are located on a document
  # page: detected page, text, key-value pairs, tables, table cells, and
  # selection elements.
  class Geometry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An axis-aligned coarse representation of the location of the
    # recognized item on the document page.
    member bounding_box : AWS::Textract::BoundingBox, "BoundingBox"

    # Within the bounding box, a fine-grained polygon around the recognized
    # item.
    member polygon : ::Array(AWS::Textract::Point), "Polygon"

    # Provides a numerical value corresponding to the rotation of the WORD
    # block. Possible values are 0, 90, 180, and 270.
    member rotation_angle : ::Float32, "RotationAngle", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class GetAdapterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A string containing a unique ID for the adapter.
    member adapter_id : ::String, "AdapterId", required: true

    define_shape_methods
  end

  class GetAdapterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string identifying the adapter that information has been retrieved
    # for.
    member adapter_id : ::String, "AdapterId"

    # The name of the requested adapter.
    member adapter_name : ::String, "AdapterName"

    # The date and time the requested adapter was created at.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The description for the requested adapter.
    member description : ::String, "Description"

    # List of the targeted feature types for the requested adapter.
    member feature_types : ::Array((AWS::Textract::FeatureType | ::String)), "FeatureTypes", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::FeatureType)

    # Binary value indicating if the adapter is being automatically updated
    # or not.
    member auto_update : (AWS::Textract::AutoUpdate | ::String), "AutoUpdate", converter: AWS::Textract::Converters::AutoUpdate

    # A set of tags (key-value pairs) associated with the adapter that has
    # been retrieved.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetAdapterVersionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A string specifying a unique ID for the adapter version you want to
    # retrieve information for.
    member adapter_id : ::String, "AdapterId", required: true

    # **Required.**
    # A string specifying the adapter version you want to retrieve
    # information for.
    member adapter_version : ::String, "AdapterVersion", required: true

    define_shape_methods
  end

  class GetAdapterVersionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string containing a unique ID for the adapter version being
    # retrieved.
    member adapter_id : ::String, "AdapterId"

    # A string containing the adapter version that has been retrieved.
    member adapter_version : ::String, "AdapterVersion"

    # The time that the adapter version was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # List of the targeted feature types for the requested adapter version.
    member feature_types : ::Array((AWS::Textract::FeatureType | ::String)), "FeatureTypes", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::FeatureType)

    # The status of the adapter version that has been requested.
    member status : (AWS::Textract::AdapterVersionStatus | ::String), "Status", converter: AWS::Textract::Converters::AdapterVersionStatus

    # A message that describes the status of the requested adapter version.
    member status_message : ::String, "StatusMessage"

    # Specifies a dataset used to train a new adapter version. Takes a
    # ManifestS3Objec as the value.
    member dataset_config : AWS::Textract::AdapterVersionDatasetConfig, "DatasetConfig"

    # The identifier for your AWS Key Management Service key (AWS KMS key).
    # Used to encrypt your documents.
    member kms_key_id : ::String, "KMSKeyId"

    member output_config : AWS::Textract::OutputConfig, "OutputConfig"

    # The evaluation metrics (F1 score, Precision, and Recall) for the
    # requested version, grouped by baseline metrics and adapter version.
    member evaluation_metrics : ::Array(AWS::Textract::AdapterVersionEvaluationMetric), "EvaluationMetrics"

    # A set of tags (key-value pairs) that are associated with the adapter
    # version.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetBlueprintRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint to retrieve.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    # The version of the blueprint to retrieve. If omitted, the latest
    # version is returned.
    member blueprint_version : ::String, "BlueprintVersion"

    define_shape_methods
  end

  class GetBlueprintResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    # **Required.**
    # The name of the blueprint.
    member blueprint_name : ::String, "BlueprintName", required: true

    # **Required.**
    # The schema of the blueprint, which defines the fields to extract and
    # their expected structure.
    member schema : ::String, "Schema", required: true

    # **Required.**
    # The date and time that the blueprint was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the blueprint was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The version of the blueprint.
    member blueprint_version : ::String, "BlueprintVersion"

    # The identifier of the AWS KMS key used to encrypt the blueprint.
    member kms_key_id : ::String, "KmsKeyId"

    # The AWS KMS encryption context used when encrypting the blueprint.
    member kms_encryption_context : ::Hash(::String, ::String), "KmsEncryptionContext"

    define_shape_methods
  end

  class GetDocumentAnalysisRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the text-detection job. The `JobId` is
    # returned from `StartDocumentAnalysis`. A `JobId` value is only valid
    # for 7 days.
    member job_id : ::String, "JobId", required: true

    # The maximum number of results to return per paginated call. The
    # largest value that you can specify is 1,000. If you specify a value
    # greater than 1,000, a maximum of 1,000 results is returned. The
    # default value is 1,000.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete (because there are more blocks
    # to retrieve), Amazon Textract returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of blocks.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetDocumentAnalysisResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about a document that Amazon Textract processed.
    # `DocumentMetadata` is returned in every page of paginated responses
    # from an Amazon Textract video operation.
    member document_metadata : AWS::Textract::DocumentMetadata, "DocumentMetadata"

    # The current status of the text detection job.
    member job_status : (AWS::Textract::JobStatus | ::String), "JobStatus", converter: AWS::Textract::Converters::JobStatus

    # If the response is truncated, Amazon Textract returns this token. You
    # can use this token in the subsequent request to retrieve the next set
    # of text detection results.
    member next_token : ::String, "NextToken"

    # The results of the text-analysis operation.
    member blocks : ::Array(AWS::Textract::Block), "Blocks"

    # A list of warnings that occurred during the document-analysis
    # operation.
    member warnings : ::Array(AWS::Textract::Warning), "Warnings"

    # Returns if the detection job could not be completed. Contains
    # explanation for what error occured.
    member status_message : ::String, "StatusMessage"

    member analyze_document_model_version : ::String, "AnalyzeDocumentModelVersion"

    define_shape_methods
  end

  class GetDocumentInsightsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the document insights job to
    # retrieve.
    member job_arn : ::String, "JobArn", required: true

    define_shape_methods
  end

  class GetDocumentInsightsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The current status of the document insights job, indicating whether it
    # is still running, has completed, or has failed. When the job has
    # failed, inspect `ErrorType` and `ErrorMessage` for details.
    member status : (AWS::Textract::JobStatus | ::String), "Status", converter: AWS::Textract::Converters::JobStatus, required: true

    # The Amazon S3 location where the analysis results are written.
    member output_configuration : AWS::Textract::OutputConfiguration, "OutputConfiguration"

    # The type of error that caused the job to fail. Present only when the
    # job status is a failure state.
    member error_type : ::String, "ErrorType"

    # A human-readable description of the error that caused the job to fail.
    # Present only when the job status is a failure state.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class GetDocumentTextDetectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the text detection job. The `JobId` is
    # returned from `StartDocumentTextDetection`. A `JobId` value is only
    # valid for 7 days.
    member job_id : ::String, "JobId", required: true

    # The maximum number of results to return per paginated call. The
    # largest value you can specify is 1,000. If you specify a value greater
    # than 1,000, a maximum of 1,000 results is returned. The default value
    # is 1,000.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete (because there are more blocks
    # to retrieve), Amazon Textract returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of blocks.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetDocumentTextDetectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about a document that Amazon Textract processed.
    # `DocumentMetadata` is returned in every page of paginated responses
    # from an Amazon Textract video operation.
    member document_metadata : AWS::Textract::DocumentMetadata, "DocumentMetadata"

    # The current status of the text detection job.
    member job_status : (AWS::Textract::JobStatus | ::String), "JobStatus", converter: AWS::Textract::Converters::JobStatus

    # If the response is truncated, Amazon Textract returns this token. You
    # can use this token in the subsequent request to retrieve the next set
    # of text-detection results.
    member next_token : ::String, "NextToken"

    # The results of the text-detection operation.
    member blocks : ::Array(AWS::Textract::Block), "Blocks"

    # A list of warnings that occurred during the text-detection operation
    # for the document.
    member warnings : ::Array(AWS::Textract::Warning), "Warnings"

    # Returns if the detection job could not be completed. Contains
    # explanation for what error occured.
    member status_message : ::String, "StatusMessage"

    member detect_document_text_model_version : ::String, "DetectDocumentTextModelVersion"

    define_shape_methods
  end

  class GetExpenseAnalysisRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the text detection job. The `JobId` is
    # returned from `StartExpenseAnalysis`. A `JobId` value is only valid
    # for 7 days.
    member job_id : ::String, "JobId", required: true

    # The maximum number of results to return per paginated call. The
    # largest value you can specify is 20. If you specify a value greater
    # than 20, a maximum of 20 results is returned. The default value is 20.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete (because there are more blocks
    # to retrieve), Amazon Textract returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of blocks.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetExpenseAnalysisResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about a document that Amazon Textract processed.
    # `DocumentMetadata` is returned in every page of paginated responses
    # from an Amazon Textract operation.
    member document_metadata : AWS::Textract::DocumentMetadata, "DocumentMetadata"

    # The current status of the text detection job.
    member job_status : (AWS::Textract::JobStatus | ::String), "JobStatus", converter: AWS::Textract::Converters::JobStatus

    # If the response is truncated, Amazon Textract returns this token. You
    # can use this token in the subsequent request to retrieve the next set
    # of text-detection results.
    member next_token : ::String, "NextToken"

    # The expenses detected by Amazon Textract.
    member expense_documents : ::Array(AWS::Textract::ExpenseDocument), "ExpenseDocuments"

    # A list of warnings that occurred during the text-detection operation
    # for the document.
    member warnings : ::Array(AWS::Textract::Warning), "Warnings"

    # Returns if the detection job could not be completed. Contains
    # explanation for what error occured.
    member status_message : ::String, "StatusMessage"

    # The current model version of AnalyzeExpense.
    member analyze_expense_model_version : ::String, "AnalyzeExpenseModelVersion"

    define_shape_methods
  end

  class GetLendingAnalysisRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the lending or text-detection job. The `JobId`
    # is returned from `StartLendingAnalysis`. A `JobId` value is only valid
    # for 7 days.
    member job_id : ::String, "JobId", required: true

    # The maximum number of results to return per paginated call. The
    # largest value that you can specify is 30. If you specify a value
    # greater than 30, a maximum of 30 results is returned. The default
    # value is 30.
    member max_results : ::Int32, "MaxResults"

    # If the previous response was incomplete, Amazon Textract returns a
    # pagination token in the response. You can use this pagination token to
    # retrieve the next set of lending results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetLendingAnalysisResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member document_metadata : AWS::Textract::DocumentMetadata, "DocumentMetadata"

    # The current status of the lending analysis job.
    member job_status : (AWS::Textract::JobStatus | ::String), "JobStatus", converter: AWS::Textract::Converters::JobStatus

    # If the response is truncated, Amazon Textract returns this token. You
    # can use this token in the subsequent request to retrieve the next set
    # of lending results.
    member next_token : ::String, "NextToken"

    # Holds the information returned by one of AmazonTextract's document
    # analysis operations for the pinstripe.
    member results : ::Array(AWS::Textract::LendingResult), "Results"

    # A list of warnings that occurred during the lending analysis
    # operation.
    member warnings : ::Array(AWS::Textract::Warning), "Warnings"

    # Returns if the lending analysis job could not be completed. Contains
    # explanation for what error occurred.
    member status_message : ::String, "StatusMessage"

    # The current model version of the Analyze Lending API.
    member analyze_lending_model_version : ::String, "AnalyzeLendingModelVersion"

    define_shape_methods
  end

  class GetLendingAnalysisSummaryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A unique identifier for the lending or text-detection job. The `JobId`
    # is returned from StartLendingAnalysis. A `JobId` value is only valid
    # for 7 days.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  class GetLendingAnalysisSummaryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member document_metadata : AWS::Textract::DocumentMetadata, "DocumentMetadata"

    # The current status of the lending analysis job.
    member job_status : (AWS::Textract::JobStatus | ::String), "JobStatus", converter: AWS::Textract::Converters::JobStatus

    # Contains summary information for documents grouped by type.
    member summary : AWS::Textract::LendingSummary, "Summary"

    # A list of warnings that occurred during the lending analysis
    # operation.
    member warnings : ::Array(AWS::Textract::Warning), "Warnings"

    # Returns if the lending analysis could not be completed. Contains
    # explanation for what error occurred.
    member status_message : ::String, "StatusMessage"

    # The current model version of the Analyze Lending API.
    member analyze_lending_model_version : ::String, "AnalyzeLendingModelVersion"

    define_shape_methods
  end

  class GetProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the project to retrieve.
    member project_arn : ::String, "ProjectArn", required: true

    define_shape_methods
  end

  class GetProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the project.
    member project_arn : ::String, "ProjectArn", required: true

    # **Required.**
    # The name of the project.
    member project_name : ::String, "ProjectName", required: true

    # **Required.**
    # The status of the project, indicating whether it was created
    # successfully or failed.
    member status : (AWS::Textract::ProjectStatus | ::String), "Status", converter: AWS::Textract::Converters::ProjectStatus, required: true

    # **Required.**
    # The date and time that the project was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that the project was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the project.
    member project_description : ::String, "ProjectDescription"

    # The configuration that controls how Amazon Textract extracts content
    # from the document, including bounding boxes, granularity, and output
    # format.
    member extraction_configuration : AWS::Textract::ExtractionConfiguration, "ExtractionConfiguration"

    # The configuration that controls generative capabilities such as
    # summarization and figure captioning.
    member generative_configuration : AWS::Textract::GenerativeConfiguration, "GenerativeConfiguration"

    # The configuration that associates blueprints with the project for
    # custom output extraction.
    member custom_configuration : AWS::Textract::CustomConfiguration, "CustomConfiguration"

    # The configuration that controls whether multi-document packets are
    # split into individual documents.
    member splitter_configuration : AWS::Textract::SplitterConfiguration, "SplitterConfiguration"

    # The configuration that controls detection and redaction of sensitive
    # data, such as personally identifiable information (PII).
    member sensitive_data_configuration : AWS::Textract::SensitiveDataConfiguration, "SensitiveDataConfiguration"

    # The AWS KMS encryption configuration used to encrypt the project at
    # rest.
    member encryption_configuration : AWS::Textract::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  # Shows the results of the human in the loop evaluation. If there is no
  # HumanLoopArn, the input did not trigger human review.
  class HumanLoopActivationOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the HumanLoop created.
    member human_loop_arn : ::String, "HumanLoopArn"

    # Shows if and why human review was needed.
    member human_loop_activation_reasons : ::Array(::String), "HumanLoopActivationReasons"

    # Shows the result of condition evaluations, including those conditions
    # which activated a human review.
    member human_loop_activation_conditions_evaluation_results : ::String, "HumanLoopActivationConditionsEvaluationResults"

    define_shape_methods
  end

  # Sets up the human review workflow the document will be sent to if one of
  # the conditions is met. You can also set certain attributes of the image
  # before review.
  #
  # **Note:**
  #
  # Amazon Textract uses Amazon Augmented AI (A2I) to run the human review
  # workflows that you specify in `HumanLoopConfig`. A2I entered maintenance
  # mode in July 2026 and no longer accepts new customers. If your account
  # is not an existing A2I customer, requests fail with an
  # `InvalidParameterException`. For more information, see [AWS service
  # availability](https://aws.amazon.com/about-aws/whats-new/2026/06/aws-service-availability/).
  # If you're an existing A2I customer but receive this error, contact AWS
  # Support and request assistance from the A2I team.
  class HumanLoopConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the human workflow used for this image. This should be
    # kept unique within a region.
    member human_loop_name : ::String, "HumanLoopName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow definition.
    member flow_definition_arn : ::String, "FlowDefinitionArn", required: true

    # Sets attributes of the input data.
    member data_attributes : AWS::Textract::HumanLoopDataAttributes, "DataAttributes"

    define_shape_methods
  end

  # Allows you to set attributes of the image. Currently, you can declare an
  # image as free of personally identifiable information and adult content.
  class HumanLoopDataAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Sets whether the input image is free of personally identifiable
    # information or adult content.
    member content_classifiers : ::Array((AWS::Textract::ContentClassifier | ::String)), "ContentClassifiers", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::ContentClassifier)

    define_shape_methods
  end

  struct HumanLoopQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resource type.
    member resource_type : ::String, "ResourceType"

    # The quota code.
    member quota_code : ::String, "QuotaCode"

    # The service code.
    member service_code : ::String, "ServiceCode"

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # Indicates you have exceeded the maximum number of active human in the
  # loop workflows available
  class HumanLoopQuotaExceededException < ServiceError
    cbor_error HumanLoopQuotaExceededExceptionPayload, message: message
  end

  struct IdempotentParameterMismatchExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # A `ClientRequestToken` input parameter was reused with an operation, but
  # at least one of the other input parameters is different from the
  # previous call to the operation.
  class IdempotentParameterMismatchException < ServiceError
    cbor_error IdempotentParameterMismatchExceptionPayload, message: message
  end

  # The structure that lists each document processed in an AnalyzeID
  # operation.
  class IdentityDocument
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Denotes the placement of a document in the IdentityDocument list. The
    # first document is marked 1, the second 2 and so on.
    member document_index : ::Int32, "DocumentIndex"

    # The structure used to record information extracted from identity
    # documents. Contains both normalized field and value of the extracted
    # text.
    member identity_document_fields : ::Array(AWS::Textract::IdentityDocumentField), "IdentityDocumentFields"

    # Individual word recognition, as returned by document detection.
    member blocks : ::Array(AWS::Textract::Block), "Blocks"

    define_shape_methods
  end

  # Structure containing both the normalized type of the extracted
  # information and the text associated with it. These are extracted as Type
  # and Value respectively.
  class IdentityDocumentField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member type_ : AWS::Textract::AnalyzeIDDetections, "Type"

    member value_detection : AWS::Textract::AnalyzeIDDetections, "ValueDetection"

    define_shape_methods
  end

  # The Amazon S3 location of the input document for a document insights
  # job.
  class InputConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 URI of the input document.
    member s3_uri : ::String, "S3Uri", required: true

    define_shape_methods
  end

  struct InternalServerErrorPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # Amazon Textract experienced a service issue. Try your call again.
  class InternalServerError < ServiceError
    cbor_error InternalServerErrorPayload, message: message
  end

  struct InvalidJobIdExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # An invalid job identifier was passed to an asynchronous analysis
  # operation.
  class InvalidJobIdException < ServiceError
    cbor_error InvalidJobIdExceptionPayload, message: message
  end

  struct InvalidKMSKeyExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # Indicates you do not have decrypt permissions with the KMS key entered,
  # or the KMS key was entered incorrectly.
  class InvalidKMSKeyException < ServiceError
    cbor_error InvalidKMSKeyExceptionPayload, message: message
  end

  struct InvalidParameterExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # An input parameter violated a constraint. For example, in synchronous
  # operations, an `InvalidParameterException` exception occurs when neither
  # of the `S3Object` or `Bytes` values are supplied in the `Document`
  # request parameter. Validate your parameter before calling the API
  # operation again.
  class InvalidParameterException < ServiceError
    cbor_error InvalidParameterExceptionPayload, message: message
  end

  struct InvalidS3ObjectExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # Amazon Textract is unable to access the S3 object that's specified in
  # the request. for more information, [Configure Access to Amazon
  # S3](https://docs.aws.amazon.com/AmazonS3/latest/dev/s3-access-control.html)
  # For troubleshooting information, see [Troubleshooting Amazon
  # S3](https://docs.aws.amazon.com/AmazonS3/latest/dev/troubleshooting.html)
  class InvalidS3ObjectException < ServiceError
    cbor_error InvalidS3ObjectExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::JobStatus, JobStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {PartialSuccess, "PARTIAL_SUCCESS", ""},
  )

  # The results extracted for a lending document.
  class LendingDetection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The text extracted for a detected value in a lending document.
    member text : ::String, "Text"

    # The selection status of a selection element, such as an option button
    # or check box.
    member selection_status : (AWS::Textract::SelectionStatus | ::String), "SelectionStatus", converter: AWS::Textract::Converters::SelectionStatus

    member geometry : AWS::Textract::Geometry, "Geometry"

    # The confidence level for the text of a detected value in a lending
    # document.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Holds the structured data returned by AnalyzeDocument for lending
  # documents.
  class LendingDocument
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of LendingField objects.
    member lending_fields : ::Array(AWS::Textract::LendingField), "LendingFields"

    # A list of signatures detected in a lending document.
    member signature_detections : ::Array(AWS::Textract::SignatureDetection), "SignatureDetections"

    define_shape_methods
  end

  # Holds the normalized key-value pairs returned by AnalyzeDocument,
  # including the document type, detected text, and geometry.
  class LendingField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of the lending document.
    member type_ : ::String, "Type"

    member key_detection : AWS::Textract::LendingDetection, "KeyDetection"

    # An array of LendingDetection objects.
    member value_detections : ::Array(AWS::Textract::LendingDetection), "ValueDetections"

    define_shape_methods
  end

  # Contains the detections for each page analyzed through the Analyze
  # Lending API.
  class LendingResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The page number for a page, with regard to whole submission.
    member page : ::Int32, "Page"

    # The classifier result for a given page.
    member page_classification : AWS::Textract::PageClassification, "PageClassification"

    # An array of Extraction to hold structured data. e.g. normalized key
    # value pairs instead of raw OCR detections .
    member extractions : ::Array(AWS::Textract::Extraction), "Extractions"

    define_shape_methods
  end

  # Contains information regarding DocumentGroups and
  # UndetectedDocumentTypes.
  class LendingSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Contains an array of all DocumentGroup objects.
    member document_groups : ::Array(AWS::Textract::DocumentGroup), "DocumentGroups"

    # UndetectedDocumentTypes.
    member undetected_document_types : ::Array(::String), "UndetectedDocumentTypes"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # An Amazon Textract service limit was exceeded. For example, if you start
  # too many asynchronous jobs concurrently, calls to start operations
  # (`StartDocumentTextDetection`, for example) raise a
  # LimitExceededException exception (HTTP status code: 400) until the
  # number of concurrently running jobs is below the Amazon Textract service
  # limit.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  # A structure that holds information about the different lines found in a
  # document's tables.
  class LineItemFields
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # ExpenseFields used to show information from detected lines on a table.
    member line_item_expense_fields : ::Array(AWS::Textract::ExpenseField), "LineItemExpenseFields"

    define_shape_methods
  end

  # A grouping of tables which contain LineItems, with each table identified
  # by the table's `LineItemGroupIndex`.
  class LineItemGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number used to identify a specific table in a document. The first
    # table encountered will have a LineItemGroupIndex of 1, the second 2,
    # etc.
    member line_item_group_index : ::Int32, "LineItemGroupIndex"

    # The breakdown of information on a particular line of a table.
    member line_items : ::Array(AWS::Textract::LineItemFields), "LineItems"

    define_shape_methods
  end

  class ListAdapterVersionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string containing a unique ID for the adapter to match for when
    # listing adapter versions.
    member adapter_id : ::String, "AdapterId"

    # Specifies the lower bound for the ListAdapterVersions operation.
    # Ensures ListAdapterVersions returns only adapter versions created
    # after the specified creation time.
    member after_creation_time : ::Time, "AfterCreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the upper bound for the ListAdapterVersions operation.
    # Ensures ListAdapterVersions returns only adapter versions created
    # after the specified creation time.
    member before_creation_time : ::Time, "BeforeCreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of results to return when listing adapter versions.
    member max_results : ::Int32, "MaxResults"

    # Identifies the next page of results to return when listing adapter
    # versions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAdapterVersionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Adapter versions that match the filtering criteria specified when
    # calling ListAdapters.
    member adapter_versions : ::Array(AWS::Textract::AdapterVersionOverview), "AdapterVersions"

    # Identifies the next page of results to return when listing adapter
    # versions.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAdaptersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the lower bound for the ListAdapters operation. Ensures
    # ListAdapters returns only adapters created after the specified
    # creation time.
    member after_creation_time : ::Time, "AfterCreationTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the upper bound for the ListAdapters operation. Ensures
    # ListAdapters returns only adapters created before the specified
    # creation time.
    member before_creation_time : ::Time, "BeforeCreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of results to return when listing adapters.
    member max_results : ::Int32, "MaxResults"

    # Identifies the next page of results to return when listing adapters.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAdaptersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of adapters that matches the filtering criteria specified when
    # calling ListAdapters.
    member adapters : ::Array(AWS::Textract::AdapterOverview), "Adapters"

    # Identifies the next page of results to return when listing adapters.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBlueprintsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of blueprints to return in each page of results. If
    # you don't specify a value, the service selects a default page size.
    # Use the `NextToken` value in the response to retrieve any remaining
    # results.
    member max_results : ::Int32, "MaxResults"

    # A pagination token returned from a previous call to `ListBlueprints`.
    # Use it to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # The Amazon Resource Name (ARN) of a blueprint to filter the results
    # by.
    member blueprint_arn : ::String, "BlueprintArn"

    # A filter that limits the results to blueprints associated with the
    # specified project.
    member project_filter : AWS::Textract::ProjectFilter, "ProjectFilter"

    # A filter that limits the results to blueprints owned by your account
    # or to blueprints provided by Amazon Textract.
    member resource_owner : (AWS::Textract::ResourceOwner | ::String), "ResourceOwner", converter: AWS::Textract::Converters::ResourceOwner

    define_shape_methods
  end

  class ListBlueprintsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of blueprint summaries that match the request.
    member blueprints : ::Array(AWS::Textract::BlueprintSummary), "Blueprints", required: true

    # A pagination token to use in a subsequent call to `ListBlueprints` to
    # retrieve the next page of results. This value is `null` when there are
    # no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProjectsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of projects to return in each page of results. If
    # you don't specify a value, the service selects a default page size.
    # Use the `NextToken` value in the response to retrieve any remaining
    # results.
    member max_results : ::Int32, "MaxResults"

    # A pagination token returned from a previous call to `ListProjects`.
    # Use it to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    # A filter that limits the results to projects associated with the
    # specified blueprint.
    member blueprint_filter : AWS::Textract::BlueprintFilter, "BlueprintFilter"

    define_shape_methods
  end

  class ListProjectsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of project summaries that match the request.
    member projects : ::Array(AWS::Textract::ProjectSummary), "Projects", required: true

    # A pagination token to use in a subsequent call to `ListProjects` to
    # retrieve the next page of results. This value is `null` when there are
    # no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that specifies the resource to list
    # tags for.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A set of tags (key-value pairs) that are part of the requested
    # resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Contains information relating to dates in a document, including the type
  # of value, and the value.
  class NormalizedValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The value of the date, written as Year-Month-DayTHour:Minute:Second.
    member value : ::String, "Value"

    # The normalized type of the value detected. In this case, DATE.
    member value_type : (AWS::Textract::ValueType | ::String), "ValueType", converter: AWS::Textract::Converters::ValueType

    define_shape_methods
  end

  # The Amazon Simple Notification Service (Amazon SNS) topic to which
  # Amazon Textract publishes the completion status of an asynchronous
  # document operation.
  class NotificationChannel
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon SNS topic that Amazon Textract posts the completion status
    # to.
    member sns_topic_arn : ::String, "SNSTopicArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that gives Amazon
    # Textract publishing permissions to the Amazon SNS topic.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  # Notification settings for a job.
  class NotificationConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Event bus settings.
    member event_bridge_configuration : AWS::Textract::EventBridgeConfiguration, "EventBridgeConfiguration", required: true

    define_shape_methods
  end

  # Controls whether an additional file format is produced alongside the
  # primary extraction output.
  class OutputAdditionalFileFormat
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Set to `ENABLED` to produce an additional file format, or `DISABLED`
    # to omit it.
    member state : (AWS::Textract::State | ::String), "State", converter: AWS::Textract::Converters::State, required: true

    define_shape_methods
  end

  # Sets whether or not your output will go to a user created bucket. Used
  # to set the name of the bucket, and the prefix on the output file.
  #
  # `OutputConfig` is an optional parameter which lets you adjust where your
  # output will be placed. By default, Amazon Textract will store the
  # results internally and can only be accessed by the Get API operations.
  # With `OutputConfig` enabled, you can set the name of the bucket the
  # output will be sent to the file prefix of the results where you can
  # download your results. Additionally, you can set the `KMSKeyID`
  # parameter to a customer master key (CMK) to encrypt your output. Without
  # this parameter set Amazon Textract will encrypt server-side using the
  # AWS managed CMK for Amazon S3.
  #
  # Decryption of Customer Content is necessary for processing of the
  # documents by Amazon Textract. If your account is opted out under an AI
  # services opt out policy then all unencrypted Customer Content is
  # immediately and permanently deleted after the Customer Content has been
  # processed by the service. No copy of of the output is retained by Amazon
  # Textract. For information about how to opt out, see [Managing AI
  # services opt-out
  # policy.](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_ai-opt-out.html)
  #
  # For more information on data privacy, see the [Data Privacy
  # FAQ](https://aws.amazon.com/compliance/data-privacy-faq/).
  class OutputConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the bucket your output will go to.
    member s3_bucket : ::String, "S3Bucket", required: true

    # The prefix of the object key that the output will be saved to. When
    # not enabled, the prefix will be “textract_output".
    member s3_prefix : ::String, "S3Prefix"

    define_shape_methods
  end

  # The Amazon S3 location where the results of a document insights job are
  # written.
  class OutputConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 URI where the analysis results are written.
    member s3_uri : ::String, "S3Uri", required: true

    define_shape_methods
  end

  # Controls the format of the extraction output, including the text format
  # and any additional file formats.
  class OutputFormat
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Controls whether an additional file format is produced alongside the
    # primary output.
    member additional_file_format : AWS::Textract::OutputAdditionalFileFormat, "AdditionalFileFormat", required: true

    # **Required.**
    # Controls the text formats produced in the extraction output.
    member text_format : AWS::Textract::OutputTextFormat, "TextFormat", required: true

    define_shape_methods
  end

  # Specifies the text formats produced in the extraction output.
  class OutputTextFormat
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The text formats produced in the extraction output. Each type can
    # appear only once, and `CSV` can't be the only type.
    member types : ::Array((AWS::Textract::OutputTextFormatType | ::String)), "Types", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::OutputTextFormatType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::OutputTextFormatType, OutputTextFormatType,
    {PlainText, "PLAIN_TEXT", ""},
    {Markdown, "MARKDOWN", ""},
    {Html, "HTML", ""},
    {Csv, "CSV", ""},
  )

  # Specifies which personally identifiable information (PII) entity types
  # to detect and how to mask them.
  class PIIEntitiesConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of PII entity types to detect. Each type can appear only
    # once.
    member pii_entity_types : ::Array((AWS::Textract::PIIEntityType | ::String)), "PiiEntityTypes", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::PIIEntityType), required: true

    # **Required.**
    # How detected PII is masked in the redacted output.
    member redaction_mask_mode : (AWS::Textract::PIIRedactionMaskMode | ::String), "RedactionMaskMode", converter: AWS::Textract::Converters::PIIRedactionMaskMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::PIIEntityType, PIIEntityType,
    {All, "ALL", ""},
    {Address, "ADDRESS", ""},
    {Age, "AGE", ""},
    {Name, "NAME", ""},
    {Email, "EMAIL", ""},
    {Phone, "PHONE", ""},
    {Username, "USERNAME", ""},
    {Password, "PASSWORD", ""},
    {DriverId, "DRIVER_ID", ""},
    {LicensePlate, "LICENSE_PLATE", ""},
    {VehicleIdentificationNumber, "VEHICLE_IDENTIFICATION_NUMBER", ""},
    {CreditDebitCardCvv, "CREDIT_DEBIT_CARD_CVV", ""},
    {CreditDebitCardExpiry, "CREDIT_DEBIT_CARD_EXPIRY", ""},
    {CreditDebitCardNumber, "CREDIT_DEBIT_CARD_NUMBER", ""},
    {Pin, "PIN", ""},
    {InternationalBankAccountNumber, "INTERNATIONAL_BANK_ACCOUNT_NUMBER", ""},
    {SwiftCode, "SWIFT_CODE", ""},
    {IpAddress, "IP_ADDRESS", ""},
    {MacAddress, "MAC_ADDRESS", ""},
    {Url, "URL", ""},
    {AwsAccessKey, "AWS_ACCESS_KEY", ""},
    {AwsSecretKey, "AWS_SECRET_KEY", ""},
    {UsBankAccountNumber, "US_BANK_ACCOUNT_NUMBER", ""},
    {UsBankRoutingNumber, "US_BANK_ROUTING_NUMBER", ""},
    {UsIndividualTaxIdentificationNumber, "US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER", ""},
    {UsPassportNumber, "US_PASSPORT_NUMBER", ""},
    {UsSocialSecurityNumber, "US_SOCIAL_SECURITY_NUMBER", ""},
    {CaHealthNumber, "CA_HEALTH_NUMBER", ""},
    {CaSocialInsuranceNumber, "CA_SOCIAL_INSURANCE_NUMBER", ""},
    {UkNationalHealthServiceNumber, "UK_NATIONAL_HEALTH_SERVICE_NUMBER", ""},
    {UkNationalInsuranceNumber, "UK_NATIONAL_INSURANCE_NUMBER", ""},
    {UkUniqueTaxpayerReferenceNumber, "UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Textract::PIIRedactionMaskMode, PIIRedactionMaskMode,
    {Pii, "PII", ""},
    {EntityType, "ENTITY_TYPE", ""},
  )

  # The class assigned to a Page object detected in an input document.
  # Contains information regarding the predicted type/class of a document's
  # page and the page number that the Page object was detected on.
  class PageClassification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The class, or document type, assigned to a detected Page object. The
    # class, or document type, assigned to a detected Page object.
    member page_type : ::Array(AWS::Textract::Prediction), "PageType", required: true

    # **Required.**
    # The page number the value was detected on, relative to Amazon
    # Textract's starting position.
    member page_number : ::Array(AWS::Textract::Prediction), "PageNumber", required: true

    define_shape_methods
  end

  # The X and Y coordinates of a point on a document page. The X and Y
  # values that are returned are ratios of the overall document page size.
  # For example, if the input document is 700 x 200 and the operation
  # returns X=0.5 and Y=0.25, then the point is at the (350,50) pixel
  # coordinate on the document page.
  #
  # An array of `Point` objects, `Polygon`, is returned by
  # DetectDocumentText. `Polygon` represents a fine-grained polygon around
  # detected text. For more information, see Geometry in the Amazon Textract
  # Developer Guide.
  class Point
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The value of the X coordinate for a point on a `Polygon`.
    member x : ::Float32, "X", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    # The value of the Y coordinate for a point on a `Polygon`.
    member y : ::Float32, "Y", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Contains information regarding predicted values returned by Amazon
  # Textract operations, including the predicted value and the confidence in
  # the predicted value.
  class Prediction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The predicted value of a detected object.
    member value : ::String, "Value"

    # Amazon Textract's confidence in its predicted value.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # A filter used to limit results to a specific project.
  class ProjectFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the project to filter by.
    member project_arn : ::String, "ProjectArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::ProjectStatus, ProjectStatus,
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # A summary of a project, returned in the results of `ListProjects`.
  class ProjectSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the project.
    member project_arn : ::String, "ProjectArn", required: true

    # **Required.**
    # The date and time that the project was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the project.
    member project_name : ::String, "ProjectName"

    # The date and time that the project was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ProvisionedThroughputExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # The number of requests exceeded your throughput limit. If you want to
  # increase this limit, contact Amazon Textract.
  class ProvisionedThroughputExceededException < ServiceError
    cbor_error ProvisionedThroughputExceededExceptionPayload, message: message
  end

  class QueriesConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member queries : ::Array(AWS::Textract::Query), "Queries", required: true

    define_shape_methods
  end

  # Each query contains the question you want to ask in the Text and the
  # alias you want to associate.
  class Query
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Question that Amazon Textract will apply to the document. An example
    # would be "What is the customer's SSN?"
    member text : ::String, "Text", required: true

    # Alias attached to the query, for ease of location.
    member alias_ : ::String, "Alias"

    # Pages is a parameter that the user inputs to specify which pages to
    # apply a query to. The following is a list of rules for using this
    # parameter.
    #
    # - If a page is not specified, it is set to `["1"]` by default.
    # - The following characters are allowed in the parameter's string: `0 1
    #   2 3 4 5 6 7 8 9 - *`. No whitespace is allowed.
    # - When using * to indicate all pages, it must be the only element in
    #   the list.
    # - You can use page intervals, such as `[“1-3”, “1-1”,
    #   “4-*”]`. Where `*` indicates last page of document.
    # - Specified pages must be greater than 0 and less than or equal to the
    #   number of pages in the document.
    member pages : ::Array(::String), "Pages"

    define_shape_methods
  end

  # Information about how blocks are related to each other. A `Block` object
  # contains 0 or more `Relation` objects in a list, `Relationships`. For
  # more information, see Block.
  #
  # The `Type` element provides the type of the relationship for all blocks
  # in the `IDs` array.
  class Relationship
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of relationship between the blocks in the IDs array and the
    # current block. The following list describes the relationship types
    # that can be returned.
    #
    # - *VALUE* - A list that contains the ID of the VALUE block that's
    #   associated with the KEY of a key-value pair.
    # - *CHILD* - A list of IDs that identify blocks found within the
    #   current block object. For example, WORD blocks have a CHILD
    #   relationship to the LINE block type.
    # - *MERGED_CELL* - A list of IDs that identify each of the MERGED_CELL
    #   block types in a table.
    # - *ANSWER* - A list that contains the ID of the QUERY_RESULT block
    #   that’s associated with the corresponding QUERY block.
    # - *TABLE* - A list of IDs that identify associated TABLE block types.
    # - *TABLE_TITLE* - A list that contains the ID for the TABLE_TITLE
    #   block type in a table.
    # - *TABLE_FOOTER* - A list of IDs that identify the TABLE_FOOTER block
    #   types in a table.
    member type_ : (AWS::Textract::RelationshipType | ::String), "Type", converter: AWS::Textract::Converters::RelationshipType

    # An array of IDs for related blocks. You can get the type of the
    # relationship from the `Type` element.
    member ids : ::Array(::String), "Ids"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::RelationshipType, RelationshipType,
    {Value, "VALUE", ""},
    {Child, "CHILD", ""},
    {ComplexFeatures, "COMPLEX_FEATURES", ""},
    {MergedCell, "MERGED_CELL", ""},
    {Title, "TITLE", ""},
    {Answer, "ANSWER", ""},
    {Table, "TABLE", ""},
    {TableTitle, "TABLE_TITLE", ""},
    {TableFooter, "TABLE_FOOTER", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # Returned when an operation tried to access a nonexistent resource.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::ResourceOwner, ResourceOwner,
    {Account, "ACCOUNT", ""},
    {Service, "SERVICE", ""},
  )

  # The S3 bucket name and file name that identifies the document.
  #
  # The AWS Region for the S3 bucket that contains the document must match
  # the Region that you use for Amazon Textract operations.
  #
  # For Amazon Textract to process a file in an S3 bucket, the user must
  # have permission to access the S3 bucket and file.
  class S3Object
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the S3 bucket. Note that the # character is not valid in
    # the file name.
    member bucket : ::String, "Bucket"

    # The file name of the input document. Image files may be in PDF, TIFF,
    # JPEG, or PNG format.
    member name : ::String, "Name"

    # If the bucket has versioning enabled, you can specify the object
    # version.
    member version : ::String, "Version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::SelectionStatus, SelectionStatus,
    {Selected, "SELECTED", ""},
    {NotSelected, "NOT_SELECTED", ""},
  )

  # Controls detection and redaction of sensitive data, such as personally
  # identifiable information (PII), in the output.
  class SensitiveDataConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The detection mode. Valid values:
    #
    # - `DETECTION` - Only detects sensitive data.
    # - `DETECTION_AND_REDACTION` - Detects and redacts sensitive data in
    #   the output.
    # - `DISABLED` - Does not detect sensitive data.
    member detection_mode : (AWS::Textract::SensitiveDataDetectionMode | ::String), "DetectionMode", converter: AWS::Textract::Converters::SensitiveDataDetectionMode, required: true

    # The configuration that specifies which PII entity types to detect and
    # how to mask them. If you omit it, Amazon Textract detects all PII
    # entity types (`ALL`) and masks them with `ENTITY_TYPE`.
    member pii_entities_configuration : AWS::Textract::PIIEntitiesConfiguration, "PiiEntitiesConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::SensitiveDataDetectionMode, SensitiveDataDetectionMode,
    {Detection, "DETECTION", ""},
    {DetectionAndRedaction, "DETECTION_AND_REDACTION", ""},
    {Disabled, "DISABLED", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # Returned when a request cannot be completed as it would exceed a maximum
  # service quota.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  # Information regarding a detected signature on a page.
  class SignatureDetection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The confidence, from 0 to 100, in the predicted values for a detected
    # signature.
    member confidence : ::Float32, "Confidence", converter: AWS::JSON::Float32Converter

    member geometry : AWS::Textract::Geometry, "Geometry"

    define_shape_methods
  end

  # Contains information about the pages of a document, defined by logical
  # boundary.
  class SplitDocument
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The index for a given document in a DocumentGroup of a specific Type.
    member index : ::Int32, "Index"

    # An array of page numbers for a for a given document, ordered by
    # logical boundary.
    member pages : ::Array(::Int32), "Pages"

    define_shape_methods
  end

  # Controls whether a multi-document packet is split into individual
  # documents before analysis.
  class SplitterConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Set to `ENABLED` to split multi-document packets, or `DISABLED` to
    # treat the input as a single document.
    member state : (AWS::Textract::State | ::String), "State", converter: AWS::Textract::Converters::State, required: true

    define_shape_methods
  end

  class StartDocumentAnalysisRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The location of the document to be processed.
    member document_location : AWS::Textract::DocumentLocation, "DocumentLocation", required: true

    # **Required.**
    # A list of the types of analysis to perform. Add TABLES to the list to
    # return information about the tables that are detected in the input
    # document. Add FORMS to return detected form data. To perform both
    # types of analysis, add TABLES and FORMS to `FeatureTypes`. All lines
    # and words detected in the document are included in the response
    # (including text that isn't related to the value of `FeatureTypes`).
    member feature_types : ::Array((AWS::Textract::FeatureType | ::String)), "FeatureTypes", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::FeatureType), required: true

    # The idempotent token that you use to identify the start request. If
    # you use the same token with multiple `StartDocumentAnalysis` requests,
    # the same `JobId` is returned. Use `ClientRequestToken` to prevent the
    # same job from being accidentally started more than once. For more
    # information, see [Calling Amazon Textract Asynchronous
    # Operations](https://docs.aws.amazon.com/textract/latest/dg/api-async.html).
    member client_request_token : ::String, "ClientRequestToken"

    # An identifier that you specify that's included in the completion
    # notification published to the Amazon SNS topic. For example, you can
    # use `JobTag` to identify the type of document that the completion
    # notification corresponds to (such as a tax form or a receipt).
    member job_tag : ::String, "JobTag"

    # The Amazon SNS topic ARN that you want Amazon Textract to publish the
    # completion status of the operation to.
    member notification_channel : AWS::Textract::NotificationChannel, "NotificationChannel"

    # Sets if the output will go to a customer defined bucket. By default,
    # Amazon Textract will save the results internally to be accessed by the
    # GetDocumentAnalysis operation.
    member output_config : AWS::Textract::OutputConfig, "OutputConfig"

    # The KMS key used to encrypt the inference results. This can be in
    # either Key ID or Key Alias format. When a KMS key is provided, the KMS
    # key will be used for server-side encryption of the objects in the
    # customer bucket. When this parameter is not enabled, the result will
    # be encrypted server side,using SSE-S3.
    member kms_key_id : ::String, "KMSKeyId"

    member queries_config : AWS::Textract::QueriesConfig, "QueriesConfig"

    # Specifies the adapter to be used when analyzing a document.
    member adapters_config : AWS::Textract::AdaptersConfig, "AdaptersConfig"

    define_shape_methods
  end

  class StartDocumentAnalysisResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier for the document text detection job. Use `JobId` to
    # identify the job in a subsequent call to `GetDocumentAnalysis`. A
    # `JobId` value is only valid for 7 days.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartDocumentInsightsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 location of the input document to analyze.
    member input_configuration : AWS::Textract::InputConfiguration, "InputConfiguration", required: true

    # **Required.**
    # The Amazon S3 location where the analysis results are written.
    member output_configuration : AWS::Textract::OutputConfiguration, "OutputConfiguration", required: true

    # The Amazon Resource Name (ARN) of the project whose configuration is
    # used to analyze the document.
    member project_arn : ::String, "ProjectArn"

    # The blueprints used to extract custom structured output from the
    # document.
    member blueprints : ::Array(AWS::Textract::BlueprintItem), "Blueprints"

    # The AWS KMS encryption configuration used to encrypt the analysis
    # output. If you don't specify a value, Amazon Textract encrypts the
    # output using an AWS owned key.
    member encryption_configuration : AWS::Textract::EncryptionConfiguration, "EncryptionConfiguration"

    # Notification settings for the job.
    member notification_configuration : AWS::Textract::NotificationConfiguration, "NotificationConfiguration"

    # A set of tags (key-value pairs) to assign to the document insights
    # job.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class StartDocumentInsightsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the document insights job that was
    # started. Use it with GetDocumentInsights to retrieve the results.
    member job_arn : ::String, "JobArn", required: true

    define_shape_methods
  end

  class StartDocumentTextDetectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The location of the document to be processed.
    member document_location : AWS::Textract::DocumentLocation, "DocumentLocation", required: true

    # The idempotent token that's used to identify the start request. If you
    # use the same token with multiple `StartDocumentTextDetection`
    # requests, the same `JobId` is returned. Use `ClientRequestToken` to
    # prevent the same job from being accidentally started more than once.
    # For more information, see [Calling Amazon Textract Asynchronous
    # Operations](https://docs.aws.amazon.com/textract/latest/dg/api-async.html).
    member client_request_token : ::String, "ClientRequestToken"

    # An identifier that you specify that's included in the completion
    # notification published to the Amazon SNS topic. For example, you can
    # use `JobTag` to identify the type of document that the completion
    # notification corresponds to (such as a tax form or a receipt).
    member job_tag : ::String, "JobTag"

    # The Amazon SNS topic ARN that you want Amazon Textract to publish the
    # completion status of the operation to.
    member notification_channel : AWS::Textract::NotificationChannel, "NotificationChannel"

    # Sets if the output will go to a customer defined bucket. By default
    # Amazon Textract will save the results internally to be accessed with
    # the GetDocumentTextDetection operation.
    member output_config : AWS::Textract::OutputConfig, "OutputConfig"

    # The KMS key used to encrypt the inference results. This can be in
    # either Key ID or Key Alias format. When a KMS key is provided, the KMS
    # key will be used for server-side encryption of the objects in the
    # customer bucket. When this parameter is not enabled, the result will
    # be encrypted server side,using SSE-S3.
    member kms_key_id : ::String, "KMSKeyId"

    define_shape_methods
  end

  class StartDocumentTextDetectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the text detection job for the document. Use `JobId`
    # to identify the job in a subsequent call to
    # `GetDocumentTextDetection`. A `JobId` value is only valid for 7 days.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartExpenseAnalysisRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The location of the document to be processed.
    member document_location : AWS::Textract::DocumentLocation, "DocumentLocation", required: true

    # The idempotent token that's used to identify the start request. If you
    # use the same token with multiple `StartDocumentTextDetection`
    # requests, the same `JobId` is returned. Use `ClientRequestToken` to
    # prevent the same job from being accidentally started more than once.
    # For more information, see [Calling Amazon Textract Asynchronous
    # Operations](https://docs.aws.amazon.com/textract/latest/dg/api-async.html)
    member client_request_token : ::String, "ClientRequestToken"

    # An identifier you specify that's included in the completion
    # notification published to the Amazon SNS topic. For example, you can
    # use `JobTag` to identify the type of document that the completion
    # notification corresponds to (such as a tax form or a receipt).
    member job_tag : ::String, "JobTag"

    # The Amazon SNS topic ARN that you want Amazon Textract to publish the
    # completion status of the operation to.
    member notification_channel : AWS::Textract::NotificationChannel, "NotificationChannel"

    # Sets if the output will go to a customer defined bucket. By default,
    # Amazon Textract will save the results internally to be accessed by the
    # `GetExpenseAnalysis` operation.
    member output_config : AWS::Textract::OutputConfig, "OutputConfig"

    # The KMS key used to encrypt the inference results. This can be in
    # either Key ID or Key Alias format. When a KMS key is provided, the KMS
    # key will be used for server-side encryption of the objects in the
    # customer bucket. When this parameter is not enabled, the result will
    # be encrypted server side,using SSE-S3.
    member kms_key_id : ::String, "KMSKeyId"

    define_shape_methods
  end

  class StartExpenseAnalysisResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the text detection job. The `JobId` is
    # returned from `StartExpenseAnalysis`. A `JobId` value is only valid
    # for 7 days.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  class StartLendingAnalysisRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member document_location : AWS::Textract::DocumentLocation, "DocumentLocation", required: true

    # The idempotent token that you use to identify the start request. If
    # you use the same token with multiple `StartLendingAnalysis` requests,
    # the same `JobId` is returned. Use `ClientRequestToken` to prevent the
    # same job from being accidentally started more than once. For more
    # information, see [Calling Amazon Textract Asynchronous
    # Operations](https://docs.aws.amazon.com/textract/latest/dg/api-sync.html).
    member client_request_token : ::String, "ClientRequestToken"

    # An identifier that you specify to be included in the completion
    # notification published to the Amazon SNS topic. For example, you can
    # use `JobTag` to identify the type of document that the completion
    # notification corresponds to (such as a tax form or a receipt).
    member job_tag : ::String, "JobTag"

    member notification_channel : AWS::Textract::NotificationChannel, "NotificationChannel"

    member output_config : AWS::Textract::OutputConfig, "OutputConfig"

    # The KMS key used to encrypt the inference results. This can be in
    # either Key ID or Key Alias format. When a KMS key is provided, the KMS
    # key will be used for server-side encryption of the objects in the
    # customer bucket. When this parameter is not enabled, the result will
    # be encrypted server side, using SSE-S3.
    member kms_key_id : ::String, "KMSKeyId"

    define_shape_methods
  end

  class StartLendingAnalysisResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique identifier for the lending or text-detection job. The `JobId`
    # is returned from `StartLendingAnalysis`. A `JobId` value is only valid
    # for 7 days.
    member job_id : ::String, "JobId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::State, State,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Controls whether a generative summary of the document is produced.
  class SummarizationConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Set to `ENABLED` to produce a summary, or `DISABLED` to omit it.
    member state : (AWS::Textract::State | ::String), "State", converter: AWS::Textract::Converters::State, required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that specifies the resource to be
    # tagged.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A set of tags (key-value pairs) that you want to assign to the
    # resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::TextType, TextType,
    {Handwriting, "HANDWRITING", ""},
    {Printed, "PRINTED", ""},
  )

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # Amazon Textract is temporarily unable to process the request. Try your
  # call again.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # A structure containing information about an undetected signature on a
  # page where it was expected but not found.
  class UndetectedSignature
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The page where a signature was expected but not found.
    member page : ::Int32, "Page"

    define_shape_methods
  end

  struct UnsupportedDocumentExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # The format of the input document isn't supported. Documents for
  # operations can be in PNG, JPEG, PDF, or TIFF format.
  class UnsupportedDocumentException < ServiceError
    cbor_error UnsupportedDocumentExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) that specifies the resource to be
    # untagged.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # Specifies the tags to be removed from the resource specified by the
    # ResourceARN.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateAdapterRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A string containing a unique ID for the adapter that will be updated.
    member adapter_id : ::String, "AdapterId", required: true

    # The new description to be applied to the adapter.
    member description : ::String, "Description"

    # The new name to be applied to the adapter.
    member adapter_name : ::String, "AdapterName"

    # The new auto-update status to be applied to the adapter.
    member auto_update : (AWS::Textract::AutoUpdate | ::String), "AutoUpdate", converter: AWS::Textract::Converters::AutoUpdate

    define_shape_methods
  end

  class UpdateAdapterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A string containing a unique ID for the adapter that has been updated.
    member adapter_id : ::String, "AdapterId"

    # A string containing the name of the adapter that has been updated.
    member adapter_name : ::String, "AdapterName"

    # An object specifying the creation time of the the adapter that has
    # been updated.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A string containing the description of the adapter that has been
    # updated.
    member description : ::String, "Description"

    # List of the targeted feature types for the updated adapter.
    member feature_types : ::Array((AWS::Textract::FeatureType | ::String)), "FeatureTypes", converter: ::JSON::ArrayConverter(AWS::Textract::Converters::FeatureType)

    # The auto-update status of the adapter that has been updated.
    member auto_update : (AWS::Textract::AutoUpdate | ::String), "AutoUpdate", converter: AWS::Textract::Converters::AutoUpdate

    define_shape_methods
  end

  class UpdateBlueprintRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint to update.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    # The updated schema of the blueprint, which defines the fields to
    # extract and their expected structure.
    member schema : ::String, "Schema"

    # The AWS KMS encryption configuration used to encrypt the blueprint at
    # rest.
    member encryption_configuration : AWS::Textract::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class UpdateBlueprintResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the blueprint that was updated.
    member blueprint_arn : ::String, "BlueprintArn", required: true

    define_shape_methods
  end

  class UpdateProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the project to update.
    member project_arn : ::String, "ProjectArn", required: true

    # The updated description of the project.
    member project_description : ::String, "ProjectDescription"

    # The configuration that controls how Amazon Textract extracts content
    # from the document, including bounding boxes, granularity, and output
    # format. Replaces the stored extraction configuration.
    member extraction_configuration : AWS::Textract::ExtractionConfiguration, "ExtractionConfiguration"

    # The configuration that controls generative capabilities such as
    # summarization and figure captioning. Replaces the stored generative
    # configuration, so a capability that you omit is turned off.
    member generative_configuration : AWS::Textract::GenerativeConfiguration, "GenerativeConfiguration"

    # The configuration that associates blueprints with the project for
    # custom output extraction. Replaces the stored custom configuration. To
    # disable custom configuration, specify an empty `Blueprints` list.
    member custom_configuration : AWS::Textract::CustomConfiguration, "CustomConfiguration"

    # The configuration that controls whether multi-document packets are
    # split into individual documents. Replaces the stored splitter
    # configuration.
    member splitter_configuration : AWS::Textract::SplitterConfiguration, "SplitterConfiguration"

    # The configuration that controls detection and redaction of sensitive
    # data, such as personally identifiable information (PII). Replaces the
    # stored sensitive data configuration. To turn off detection, set
    # `DetectionMode` to `DISABLED`.
    member sensitive_data_configuration : AWS::Textract::SensitiveDataConfiguration, "SensitiveDataConfiguration"

    # The AWS KMS encryption configuration used to encrypt the project at
    # rest.
    member encryption_configuration : AWS::Textract::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  class UpdateProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the project that was updated.
    member project_arn : ::String, "ProjectArn", required: true

    # The status of the project after the update.
    member status : (AWS::Textract::ProjectStatus | ::String), "Status", converter: AWS::Textract::Converters::ProjectStatus

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    member code : ::String, "Code"

    define_shape_methods
  end

  # Indicates that a request was not valid. Check request for proper
  # formatting.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Textract::ValueType, ValueType,
    {Date, "DATE", ""},
  )

  # A warning about an issue that occurred during asynchronous text analysis
  # (StartDocumentAnalysis) or asynchronous document text detection
  # (StartDocumentTextDetection).
  class Warning
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code for the warning.
    member error_code : ::String, "ErrorCode"

    # A list of the pages that the warning applies to.
    member pages : ::Array(::Int32), "Pages"

    define_shape_methods
  end
end
