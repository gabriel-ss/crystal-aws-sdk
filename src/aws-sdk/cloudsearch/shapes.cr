require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudSearch
  # The configured access rules for the domain's document and search
  # endpoints, and the current status of those rules.
  class AccessPoliciesStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member options : ::String, "Options", required: true,
      xml_read: {name: "Options", kind: :read_text}

    # **Required.**
    member status : AWS::CloudSearch::OptionStatus, "Status", required: true,
      xml_read: {name: "Status", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudSearch::AlgorithmicStemming, AlgorithmicStemming,
    {None, "none", ""},
    {Minimal, "minimal", ""},
    {Light, "light", ""},
    {Full, "full", ""},
  )

  # Synonyms, stopwords, and stemming options for an analysis scheme.
  # Includes tokenization dictionary for Japanese.
  class AnalysisOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A JSON object that defines synonym groups and aliases. A synonym group
    # is an array of arrays, where each sub-array is a group of terms where
    # each term in the group is considered a synonym of every other term in
    # the group. The aliases value is an object that contains a collection
    # of string:value pairs where the string specifies a term and the array
    # of values specifies each of the aliases for that term. An alias is
    # considered a synonym of the specified term, but the term is not
    # considered a synonym of the alias. For more information about
    # specifying synonyms, see
    # [Synonyms](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-analysis-schemes.html#synonyms)
    # in the *Amazon CloudSearch Developer Guide*.
    member synonyms : ::String, "Synonyms",
      query: {key: "Synonyms", kind: :scalar},
      xml_read: {name: "Synonyms", kind: :read_text}

    # A JSON array of terms to ignore during indexing and searching. For
    # example, `["a", "an", "the", "of"]`. The stopwords dictionary must
    # explicitly list each word you want to ignore. Wildcards and regular
    # expressions are not supported.
    member stopwords : ::String, "Stopwords",
      query: {key: "Stopwords", kind: :scalar},
      xml_read: {name: "Stopwords", kind: :read_text}

    # A JSON object that contains a collection of string:value pairs that
    # each map a term to its stem. For example, `{"term1": "stem1", "term2":
    # "stem2", "term3": "stem3"}`. The stemming dictionary is applied in
    # addition to any algorithmic stemming. This enables you to override the
    # results of the algorithmic stemming to correct specific cases of
    # overstemming or understemming. The maximum size of a stemming
    # dictionary is 500 KB.
    member stemming_dictionary : ::String, "StemmingDictionary",
      query: {key: "StemmingDictionary", kind: :scalar},
      xml_read: {name: "StemmingDictionary", kind: :read_text}

    # A JSON array that contains a collection of terms, tokens, readings and
    # part of speech for Japanese Tokenizaiton. The Japanese tokenization
    # dictionary enables you to override the default tokenization for
    # selected terms. This is only valid for Japanese language fields.
    member japanese_tokenization_dictionary : ::String, "JapaneseTokenizationDictionary",
      query: {key: "JapaneseTokenizationDictionary", kind: :scalar},
      xml_read: {name: "JapaneseTokenizationDictionary", kind: :read_text}

    # The level of algorithmic stemming to perform: `none`, `minimal`,
    # `light`, or `full`. The available levels vary depending on the
    # language. For more information, see [Language Specific Text Processing
    # Settings](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/text-processing.html#text-processing-settings)
    # in the *Amazon CloudSearch Developer Guide*
    member algorithmic_stemming : (AWS::CloudSearch::AlgorithmicStemming | ::String), "AlgorithmicStemming",
      query: {key: "AlgorithmicStemming", kind: :scalar},
      xml_read: {name: "AlgorithmicStemming", kind: :enum}

    define_shape_methods
  end

  # Configuration information for an analysis scheme. Each analysis scheme
  # has a unique name and specifies the language of the text to be
  # processed. The following options can be configured for an analysis
  # scheme: `Synonyms`, `Stopwords`, `StemmingDictionary`,
  # `JapaneseTokenizationDictionary` and `AlgorithmicStemming`.
  class AnalysisScheme
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member analysis_scheme_name : ::String, "AnalysisSchemeName", required: true,
      query: {key: "AnalysisSchemeName", kind: :scalar},
      xml_read: {name: "AnalysisSchemeName", kind: :read_text}

    # **Required.**
    member analysis_scheme_language : (AWS::CloudSearch::AnalysisSchemeLanguage | ::String), "AnalysisSchemeLanguage", required: true,
      query: {key: "AnalysisSchemeLanguage", kind: :scalar},
      xml_read: {name: "AnalysisSchemeLanguage", kind: :enum}

    member analysis_options : AWS::CloudSearch::AnalysisOptions, "AnalysisOptions",
      query: {key: "AnalysisOptions", kind: :nested},
      xml_read: {name: "AnalysisOptions", kind: :struct}

    define_shape_methods
  end

  # An [IETF RFC 4646](http://tools.ietf.org/html/rfc4646) language code or
  # `mul` for multiple languages.
  ::AWS::Core.define_aws_enum(::AWS::CloudSearch::AnalysisSchemeLanguage, AnalysisSchemeLanguage,
    {Ar, "ar", ""},
    {Bg, "bg", ""},
    {Ca, "ca", ""},
    {Cs, "cs", ""},
    {Da, "da", ""},
    {De, "de", ""},
    {El, "el", ""},
    {En, "en", ""},
    {Es, "es", ""},
    {Eu, "eu", ""},
    {Fa, "fa", ""},
    {Fi, "fi", ""},
    {Fr, "fr", ""},
    {Ga, "ga", ""},
    {Gl, "gl", ""},
    {He, "he", ""},
    {Hi, "hi", ""},
    {Hu, "hu", ""},
    {Hy, "hy", ""},
    {Id, "id", ""},
    {It, "it", ""},
    {Ja, "ja", ""},
    {Ko, "ko", ""},
    {Lv, "lv", ""},
    {Mul, "mul", ""},
    {Nl, "nl", ""},
    {No, "no", ""},
    {Pt, "pt", ""},
    {Ro, "ro", ""},
    {Ru, "ru", ""},
    {Sv, "sv", ""},
    {Th, "th", ""},
    {Tr, "tr", ""},
    {ZhHans, "zh-Hans", ""},
    {ZhHant, "zh-Hant", ""},
  )

  # The status and configuration of an `AnalysisScheme`.
  class AnalysisSchemeStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member options : AWS::CloudSearch::AnalysisScheme, "Options", required: true,
      xml_read: {name: "Options", kind: :struct}

    # **Required.**
    member status : AWS::CloudSearch::OptionStatus, "Status", required: true,
      xml_read: {name: "Status", kind: :struct}

    define_shape_methods
  end

  # The status and configuration of the domain's availability options.
  class AvailabilityOptionsStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The availability options configured for the domain.
    member options : ::Bool, "Options", default: false, required: true,
      xml_read: {name: "Options", kind: :read_bool}

    # **Required.**
    member status : AWS::CloudSearch::OptionStatus, "Status", required: true,
      xml_read: {name: "Status", kind: :struct}

    define_shape_methods
  end

  class BaseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member code : ::String, "Code",
      xml_read: {name: "Code", kind: :read_text}

    define_shape_methods
  end

  # An error occurred while processing the request.
  class BaseException < ServiceError
    query_error BaseExceptionPayload
  end

  # Container for the parameters to the `BuildSuggester` operation.
  # Specifies the name of the domain you want to update.
  class BuildSuggestersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    define_shape_methods
  end

  # The result of a `BuildSuggester` request. Contains a list of the fields
  # used for suggestions.
  class BuildSuggestersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member field_names : ::Array(::String), "FieldNames",
      xml_read: {name: "FieldNames", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Container for the parameters to the `CreateDomain` operation. Specifies
  # a name for the new search domain.
  class CreateDomainRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A name for the domain you are creating. Allowed characters are a-z
    # (lower-case letters), 0-9, and hyphen (-). Domain names must start
    # with a letter or number and be at least 3 and no more than 28
    # characters long.
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    define_shape_methods
  end

  # The result of a `CreateDomainRequest`. Contains the status of a newly
  # created domain.
  class CreateDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member domain_status : AWS::CloudSearch::DomainStatus, "DomainStatus",
      xml_read: {name: "DomainStatus", kind: :struct}

    define_shape_methods
  end

  # Options for a field that contains an array of dates. Present if
  # `IndexFieldType` specifies the field is of type `date-array`. All
  # options are enabled by default.
  class DateArrayOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document.
    member default_value : ::String, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_text}

    # A list of source fields to map to the field.
    member source_fields : ::String, "SourceFields",
      query: {key: "SourceFields", kind: :scalar},
      xml_read: {name: "SourceFields", kind: :read_text}

    # Whether facet information can be returned for the field.
    member facet_enabled : ::Bool, "FacetEnabled",
      query: {key: "FacetEnabled", kind: :scalar},
      xml_read: {name: "FacetEnabled", kind: :read_bool}

    # Whether the contents of the field are searchable.
    member search_enabled : ::Bool, "SearchEnabled",
      query: {key: "SearchEnabled", kind: :scalar},
      xml_read: {name: "SearchEnabled", kind: :read_bool}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    define_shape_methods
  end

  # Options for a date field. Dates and times are specified in UTC
  # (Coordinated Universal Time) according to IETF RFC3339:
  # yyyy-mm-ddT00:00:00Z. Present if `IndexFieldType` specifies the field is
  # of type `date`. All options are enabled by default.
  class DateOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document.
    member default_value : ::String, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_text}

    member source_field : ::String, "SourceField",
      query: {key: "SourceField", kind: :scalar},
      xml_read: {name: "SourceField", kind: :read_text}

    # Whether facet information can be returned for the field.
    member facet_enabled : ::Bool, "FacetEnabled",
      query: {key: "FacetEnabled", kind: :scalar},
      xml_read: {name: "FacetEnabled", kind: :read_bool}

    # Whether the contents of the field are searchable.
    member search_enabled : ::Bool, "SearchEnabled",
      query: {key: "SearchEnabled", kind: :scalar},
      xml_read: {name: "SearchEnabled", kind: :read_bool}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    # Whether the field can be used to sort the search results.
    member sort_enabled : ::Bool, "SortEnabled",
      query: {key: "SortEnabled", kind: :scalar},
      xml_read: {name: "SortEnabled", kind: :read_bool}

    define_shape_methods
  end

  # Container for the parameters to the `DefineAnalysisScheme` operation.
  # Specifies the name of the domain you want to update and the analysis
  # scheme configuration.
  class DefineAnalysisSchemeRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    member analysis_scheme : AWS::CloudSearch::AnalysisScheme, "AnalysisScheme", required: true,
      query: {key: "AnalysisScheme", kind: :nested}

    define_shape_methods
  end

  # The result of a `DefineAnalysisScheme` request. Contains the status of
  # the newly-configured analysis scheme.
  class DefineAnalysisSchemeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member analysis_scheme : AWS::CloudSearch::AnalysisSchemeStatus, "AnalysisScheme", required: true,
      xml_read: {name: "AnalysisScheme", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DefineExpression` operation.
  # Specifies the name of the domain you want to update and the expression
  # you want to configure.
  class DefineExpressionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    member expression : AWS::CloudSearch::Expression, "Expression", required: true,
      query: {key: "Expression", kind: :nested}

    define_shape_methods
  end

  # The result of a `DefineExpression` request. Contains the status of the
  # newly-configured expression.
  class DefineExpressionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member expression : AWS::CloudSearch::ExpressionStatus, "Expression", required: true,
      xml_read: {name: "Expression", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DefineIndexField` operation.
  # Specifies the name of the domain you want to update and the index field
  # configuration.
  class DefineIndexFieldRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    # The index field and field options you want to configure.
    member index_field : AWS::CloudSearch::IndexField, "IndexField", required: true,
      query: {key: "IndexField", kind: :nested}

    define_shape_methods
  end

  # The result of a `DefineIndexField` request. Contains the status of the
  # newly-configured index field.
  class DefineIndexFieldResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member index_field : AWS::CloudSearch::IndexFieldStatus, "IndexField", required: true,
      xml_read: {name: "IndexField", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DefineSuggester` operation.
  # Specifies the name of the domain you want to update and the suggester
  # configuration.
  class DefineSuggesterRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    member suggester : AWS::CloudSearch::Suggester, "Suggester", required: true,
      query: {key: "Suggester", kind: :nested}

    define_shape_methods
  end

  # The result of a `DefineSuggester` request. Contains the status of the
  # newly-configured suggester.
  class DefineSuggesterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member suggester : AWS::CloudSearch::SuggesterStatus, "Suggester", required: true,
      xml_read: {name: "Suggester", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DeleteAnalysisScheme` operation.
  # Specifies the name of the domain you want to update and the analysis
  # scheme you want to delete.
  class DeleteAnalysisSchemeRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    # The name of the analysis scheme you want to delete.
    member analysis_scheme_name : ::String, "AnalysisSchemeName", required: true,
      query: {key: "AnalysisSchemeName", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DeleteAnalysisScheme` request. Contains the status of
  # the deleted analysis scheme.
  class DeleteAnalysisSchemeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The status of the analysis scheme being deleted.
    member analysis_scheme : AWS::CloudSearch::AnalysisSchemeStatus, "AnalysisScheme", required: true,
      xml_read: {name: "AnalysisScheme", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DeleteDomain` operation. Specifies
  # the name of the domain you want to delete.
  class DeleteDomainRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the domain you want to permanently delete.
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DeleteDomain` request. Contains the status of a newly
  # deleted domain, or no status if the domain has already been completely
  # deleted.
  class DeleteDomainResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member domain_status : AWS::CloudSearch::DomainStatus, "DomainStatus",
      xml_read: {name: "DomainStatus", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DeleteExpression` operation.
  # Specifies the name of the domain you want to update and the name of the
  # expression you want to delete.
  class DeleteExpressionRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    # The name of the `Expression` to delete.
    member expression_name : ::String, "ExpressionName", required: true,
      query: {key: "ExpressionName", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DeleteExpression` request. Specifies the expression
  # being deleted.
  class DeleteExpressionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The status of the expression being deleted.
    member expression : AWS::CloudSearch::ExpressionStatus, "Expression", required: true,
      xml_read: {name: "Expression", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DeleteIndexField` operation.
  # Specifies the name of the domain you want to update and the name of the
  # index field you want to delete.
  class DeleteIndexFieldRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    # The name of the index field your want to remove from the domain's
    # indexing options.
    member index_field_name : ::String, "IndexFieldName", required: true,
      query: {key: "IndexFieldName", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DeleteIndexField` request.
  class DeleteIndexFieldResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The status of the index field being deleted.
    member index_field : AWS::CloudSearch::IndexFieldStatus, "IndexField", required: true,
      xml_read: {name: "IndexField", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DeleteSuggester` operation.
  # Specifies the name of the domain you want to update and name of the
  # suggester you want to delete.
  class DeleteSuggesterRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    # Specifies the name of the suggester you want to delete.
    member suggester_name : ::String, "SuggesterName", required: true,
      query: {key: "SuggesterName", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DeleteSuggester` request. Contains the status of the
  # deleted suggester.
  class DeleteSuggesterResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The status of the suggester being deleted.
    member suggester : AWS::CloudSearch::SuggesterStatus, "Suggester", required: true,
      xml_read: {name: "Suggester", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DescribeAnalysisSchemes` operation.
  # Specifies the name of the domain you want to describe. To limit the
  # response to particular analysis schemes, specify the names of the
  # analysis schemes you want to describe. To show the active configuration
  # and exclude any pending changes, set the `Deployed` option to `true`.
  class DescribeAnalysisSchemesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the domain you want to describe.
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # The analysis schemes you want to describe.
    member analysis_scheme_names : ::Array(::String), "AnalysisSchemeNames",
      query: {key: "AnalysisSchemeNames", kind: :list}

    # Whether to display the deployed configuration (`true`) or include any
    # pending changes (`false`). Defaults to `false`.
    member deployed : ::Bool, "Deployed",
      query: {key: "Deployed", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DescribeAnalysisSchemes` request. Contains the analysis
  # schemes configured for the domain specified in the request.
  class DescribeAnalysisSchemesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The analysis scheme descriptions.
    member analysis_schemes : ::Array(AWS::CloudSearch::AnalysisSchemeStatus), "AnalysisSchemes", required: true,
      xml_read: {name: "AnalysisSchemes", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DescribeAvailabilityOptions`
  # operation. Specifies the name of the domain you want to describe. To
  # show the active configuration and exclude any pending changes, set the
  # Deployed option to `true`.
  class DescribeAvailabilityOptionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the domain you want to describe.
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # Whether to display the deployed configuration (`true`) or include any
    # pending changes (`false`). Defaults to `false`.
    member deployed : ::Bool, "Deployed",
      query: {key: "Deployed", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DescribeAvailabilityOptions` request. Indicates whether
  # or not the Multi-AZ option is enabled for the domain specified in the
  # request.
  class DescribeAvailabilityOptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The availability options configured for the domain. Indicates whether
    # Multi-AZ is enabled for the domain.
    member availability_options : AWS::CloudSearch::AvailabilityOptionsStatus, "AvailabilityOptions",
      xml_read: {name: "AvailabilityOptions", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomainEndpointOptions`
  # operation. Specify the name of the domain you want to describe. To show
  # the active configuration and exclude any pending changes, set the
  # Deployed option to `true`.
  class DescribeDomainEndpointOptionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A string that represents the name of a domain.
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # Whether to retrieve the latest configuration (which might be in a
    # Processing state) or the current, active configuration. Defaults to
    # `false`.
    member deployed : ::Bool, "Deployed",
      query: {key: "Deployed", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DescribeDomainEndpointOptions` request. Contains the
  # status and configuration of a search domain's endpoint options.
  class DescribeDomainEndpointOptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The status and configuration of a search domain's endpoint options.
    member domain_endpoint_options : AWS::CloudSearch::DomainEndpointOptionsStatus, "DomainEndpointOptions",
      xml_read: {name: "DomainEndpointOptions", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomains` operation. By
  # default shows the status of all domains. To restrict the response to
  # particular domains, specify the names of the domains you want to
  # describe.
  class DescribeDomainsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # The names of the domains you want to include in the response.
    member domain_names : ::Array(::String), "DomainNames",
      query: {key: "DomainNames", kind: :list}

    define_shape_methods
  end

  # The result of a `DescribeDomains` request. Contains the status of the
  # domains specified in the request or all domains owned by the account.
  class DescribeDomainsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member domain_status_list : ::Array(AWS::CloudSearch::DomainStatus), "DomainStatusList", required: true,
      xml_read: {name: "DomainStatusList", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomains` operation.
  # Specifies the name of the domain you want to describe. To restrict the
  # response to particular expressions, specify the names of the expressions
  # you want to describe. To show the active configuration and exclude any
  # pending changes, set the `Deployed` option to `true`.
  class DescribeExpressionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the domain you want to describe.
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # Limits the `DescribeExpressions` response to the specified
    # expressions. If not specified, all expressions are shown.
    member expression_names : ::Array(::String), "ExpressionNames",
      query: {key: "ExpressionNames", kind: :list}

    # Whether to display the deployed configuration (`true`) or include any
    # pending changes (`false`). Defaults to `false`.
    member deployed : ::Bool, "Deployed",
      query: {key: "Deployed", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DescribeExpressions` request. Contains the expressions
  # configured for the domain specified in the request.
  class DescribeExpressionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The expressions configured for the domain.
    member expressions : ::Array(AWS::CloudSearch::ExpressionStatus), "Expressions", required: true,
      xml_read: {name: "Expressions", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DescribeIndexFields` operation.
  # Specifies the name of the domain you want to describe. To restrict the
  # response to particular index fields, specify the names of the index
  # fields you want to describe. To show the active configuration and
  # exclude any pending changes, set the `Deployed` option to `true`.
  class DescribeIndexFieldsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the domain you want to describe.
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # A list of the index fields you want to describe. If not specified,
    # information is returned for all configured index fields.
    member field_names : ::Array(::String), "FieldNames",
      query: {key: "FieldNames", kind: :list}

    # Whether to display the deployed configuration (`true`) or include any
    # pending changes (`false`). Defaults to `false`.
    member deployed : ::Bool, "Deployed",
      query: {key: "Deployed", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DescribeIndexFields` request. Contains the index fields
  # configured for the domain specified in the request.
  class DescribeIndexFieldsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The index fields configured for the domain.
    member index_fields : ::Array(AWS::CloudSearch::IndexFieldStatus), "IndexFields", required: true,
      xml_read: {name: "IndexFields", kind: :list, elem: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DescribeScalingParameters`
  # operation. Specifies the name of the domain you want to describe.
  class DescribeScalingParametersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DescribeScalingParameters` request. Contains the
  # scaling parameters configured for the domain specified in the request.
  class DescribeScalingParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member scaling_parameters : AWS::CloudSearch::ScalingParametersStatus, "ScalingParameters", required: true,
      xml_read: {name: "ScalingParameters", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DescribeServiceAccessPolicies`
  # operation. Specifies the name of the domain you want to describe. To
  # show the active configuration and exclude any pending changes, set the
  # `Deployed` option to `true`.
  class DescribeServiceAccessPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the domain you want to describe.
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # Whether to display the deployed configuration (`true`) or include any
    # pending changes (`false`). Defaults to `false`.
    member deployed : ::Bool, "Deployed",
      query: {key: "Deployed", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DescribeServiceAccessPolicies` request.
  class DescribeServiceAccessPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The access rules configured for the domain specified in the request.
    member access_policies : AWS::CloudSearch::AccessPoliciesStatus, "AccessPolicies", required: true,
      xml_read: {name: "AccessPolicies", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `DescribeSuggester` operation.
  # Specifies the name of the domain you want to describe. To restrict the
  # response to particular suggesters, specify the names of the suggesters
  # you want to describe. To show the active configuration and exclude any
  # pending changes, set the `Deployed` option to `true`.
  class DescribeSuggestersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # The name of the domain you want to describe.
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # The suggesters you want to describe.
    member suggester_names : ::Array(::String), "SuggesterNames",
      query: {key: "SuggesterNames", kind: :list}

    # Whether to display the deployed configuration (`true`) or include any
    # pending changes (`false`). Defaults to `false`.
    member deployed : ::Bool, "Deployed",
      query: {key: "Deployed", kind: :scalar}

    define_shape_methods
  end

  # The result of a `DescribeSuggesters` request.
  class DescribeSuggestersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The suggesters configured for the domain specified in the request.
    member suggesters : ::Array(AWS::CloudSearch::SuggesterStatus), "Suggesters", required: true,
      xml_read: {name: "Suggesters", kind: :list, elem: :struct}

    define_shape_methods
  end

  class DisabledOperationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member code : ::String, "Code",
      xml_read: {name: "Code", kind: :read_text}

    define_shape_methods
  end

  # The request was rejected because it attempted an operation which is not
  # enabled.
  class DisabledOperationException < ServiceError
    query_error DisabledOperationExceptionPayload
  end

  # Options for a search suggester.
  class DocumentSuggesterOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The name of the index field you want to use for suggestions.
    member source_field : ::String, "SourceField", required: true,
      query: {key: "SourceField", kind: :scalar},
      xml_read: {name: "SourceField", kind: :read_text}

    # The level of fuzziness allowed when suggesting matches for a string:
    # `none`, `low`, or `high`. With none, the specified string is treated
    # as an exact prefix. With low, suggestions must differ from the
    # specified string by no more than one character. With high, suggestions
    # can differ by up to two characters. The default is none.
    member fuzzy_matching : (AWS::CloudSearch::SuggesterFuzzyMatching | ::String), "FuzzyMatching",
      query: {key: "FuzzyMatching", kind: :scalar},
      xml_read: {name: "FuzzyMatching", kind: :enum}

    # An expression that computes a score for each suggestion to control how
    # they are sorted. The scores are rounded to the nearest integer, with a
    # floor of 0 and a ceiling of 2^31-1. A document's relevance score is
    # not computed for suggestions, so sort expressions cannot reference the
    # `_score` value. To sort suggestions using a numeric field or existing
    # expression, simply specify the name of the field or expression. If no
    # expression is configured for the suggester, the suggestions are sorted
    # with the closest matches listed first.
    member sort_expression : ::String, "SortExpression",
      query: {key: "SortExpression", kind: :scalar},
      xml_read: {name: "SortExpression", kind: :read_text}

    define_shape_methods
  end

  # The domain's endpoint options.
  class DomainEndpointOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # Whether the domain is HTTPS only enabled.
    member enforce_https : ::Bool, "EnforceHTTPS",
      query: {key: "EnforceHTTPS", kind: :scalar},
      xml_read: {name: "EnforceHTTPS", kind: :read_bool}

    # The minimum required TLS version
    member tls_security_policy : (AWS::CloudSearch::TLSSecurityPolicy | ::String), "TLSSecurityPolicy",
      query: {key: "TLSSecurityPolicy", kind: :scalar},
      xml_read: {name: "TLSSecurityPolicy", kind: :enum}

    define_shape_methods
  end

  # The configuration and status of the domain's endpoint options.
  class DomainEndpointOptionsStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The domain endpoint options configured for the domain.
    member options : AWS::CloudSearch::DomainEndpointOptions, "Options", required: true,
      xml_read: {name: "Options", kind: :struct}

    # **Required.**
    # The status of the configured domain endpoint options.
    member status : AWS::CloudSearch::OptionStatus, "Status", required: true,
      xml_read: {name: "Status", kind: :struct}

    define_shape_methods
  end

  # The current status of the search domain.
  class DomainStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member domain_id : ::String, "DomainId", required: true,
      xml_read: {name: "DomainId", kind: :read_text}

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      xml_read: {name: "DomainName", kind: :read_text}

    # **Required.**
    # True if IndexDocuments needs to be called to activate the current
    # domain configuration.
    member requires_index_documents : ::Bool, "RequiresIndexDocuments", required: true,
      xml_read: {name: "RequiresIndexDocuments", kind: :read_bool}

    member arn : ::String, "ARN",
      xml_read: {name: "ARN", kind: :read_text}

    # True if the search domain is created. It can take several minutes to
    # initialize a domain when CreateDomain is called. Newly created search
    # domains are returned from DescribeDomains with a false value for
    # Created until domain creation is complete.
    member created : ::Bool, "Created",
      xml_read: {name: "Created", kind: :read_bool}

    # True if the search domain has been deleted. The system must clean up
    # resources dedicated to the search domain when DeleteDomain is called.
    # Newly deleted search domains are returned from DescribeDomains with a
    # true value for IsDeleted for several minutes until resource cleanup is
    # complete.
    member deleted : ::Bool, "Deleted",
      xml_read: {name: "Deleted", kind: :read_bool}

    # The service endpoint for updating documents in a search domain.
    member doc_service : AWS::CloudSearch::ServiceEndpoint, "DocService",
      xml_read: {name: "DocService", kind: :struct}

    # The service endpoint for requesting search results from a search
    # domain.
    member search_service : AWS::CloudSearch::ServiceEndpoint, "SearchService",
      xml_read: {name: "SearchService", kind: :struct}

    # True if processing is being done to activate the current domain
    # configuration.
    member processing : ::Bool, "Processing",
      xml_read: {name: "Processing", kind: :read_bool}

    # The instance type that is being used to process search requests.
    member search_instance_type : ::String, "SearchInstanceType",
      xml_read: {name: "SearchInstanceType", kind: :read_text}

    # The number of partitions across which the search index is spread.
    member search_partition_count : ::Int32, "SearchPartitionCount",
      xml_read: {name: "SearchPartitionCount", kind: :read_i32}

    # The number of search instances that are available to process search
    # requests.
    member search_instance_count : ::Int32, "SearchInstanceCount",
      xml_read: {name: "SearchInstanceCount", kind: :read_i32}

    member limits : AWS::CloudSearch::Limits, "Limits",
      xml_read: {name: "Limits", kind: :struct}

    define_shape_methods
  end

  # Options for a field that contains an array of double-precision 64-bit
  # floating point values. Present if `IndexFieldType` specifies the field
  # is of type `double-array`. All options are enabled by default.
  class DoubleArrayOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document.
    member default_value : ::Float64, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_f64}

    # A list of source fields to map to the field.
    member source_fields : ::String, "SourceFields",
      query: {key: "SourceFields", kind: :scalar},
      xml_read: {name: "SourceFields", kind: :read_text}

    # Whether facet information can be returned for the field.
    member facet_enabled : ::Bool, "FacetEnabled",
      query: {key: "FacetEnabled", kind: :scalar},
      xml_read: {name: "FacetEnabled", kind: :read_bool}

    # Whether the contents of the field are searchable.
    member search_enabled : ::Bool, "SearchEnabled",
      query: {key: "SearchEnabled", kind: :scalar},
      xml_read: {name: "SearchEnabled", kind: :read_bool}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    define_shape_methods
  end

  # Options for a double-precision 64-bit floating point field. Present if
  # `IndexFieldType` specifies the field is of type `double`. All options
  # are enabled by default.
  class DoubleOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document. This can be important if you are using the field in an
    # expression and that field is not present in every document.
    member default_value : ::Float64, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_f64}

    # The name of the source field to map to the field.
    member source_field : ::String, "SourceField",
      query: {key: "SourceField", kind: :scalar},
      xml_read: {name: "SourceField", kind: :read_text}

    # Whether facet information can be returned for the field.
    member facet_enabled : ::Bool, "FacetEnabled",
      query: {key: "FacetEnabled", kind: :scalar},
      xml_read: {name: "FacetEnabled", kind: :read_bool}

    # Whether the contents of the field are searchable.
    member search_enabled : ::Bool, "SearchEnabled",
      query: {key: "SearchEnabled", kind: :scalar},
      xml_read: {name: "SearchEnabled", kind: :read_bool}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    # Whether the field can be used to sort the search results.
    member sort_enabled : ::Bool, "SortEnabled",
      query: {key: "SortEnabled", kind: :scalar},
      xml_read: {name: "SortEnabled", kind: :read_bool}

    define_shape_methods
  end

  # A named expression that can be evaluated at search time. Can be used to
  # sort the search results, define other expressions, or return computed
  # information in the search results.
  class Expression
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member expression_name : ::String, "ExpressionName", required: true,
      query: {key: "ExpressionName", kind: :scalar},
      xml_read: {name: "ExpressionName", kind: :read_text}

    # **Required.**
    member expression_value : ::String, "ExpressionValue", required: true,
      query: {key: "ExpressionValue", kind: :scalar},
      xml_read: {name: "ExpressionValue", kind: :read_text}

    define_shape_methods
  end

  # The value of an `Expression` and its current status.
  class ExpressionStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The expression that is evaluated for sorting while processing a search
    # request.
    member options : AWS::CloudSearch::Expression, "Options", required: true,
      xml_read: {name: "Options", kind: :struct}

    # **Required.**
    member status : AWS::CloudSearch::OptionStatus, "Status", required: true,
      xml_read: {name: "Status", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `IndexDocuments` operation.
  # Specifies the name of the domain you want to re-index.
  class IndexDocumentsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    define_shape_methods
  end

  # The result of an `IndexDocuments` request. Contains the status of the
  # indexing operation, including the fields being indexed.
  class IndexDocumentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The names of the fields that are currently being indexed.
    member field_names : ::Array(::String), "FieldNames",
      xml_read: {name: "FieldNames", kind: :list, elem: :read_text}

    define_shape_methods
  end

  # Configuration information for a field in the index, including its name,
  # type, and options. The supported options depend on the `IndexFieldType`.
  class IndexField
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A string that represents the name of an index field. CloudSearch
    # supports regular index fields as well as dynamic fields. A dynamic
    # field's name defines a pattern that begins or ends with a wildcard.
    # Any document fields that don't map to a regular index field but do
    # match a dynamic field's pattern are configured with the dynamic
    # field's indexing options.
    #
    # Regular field names begin with a letter and can contain the following
    # characters: a-z (lowercase), 0-9, and _ (underscore). Dynamic field
    # names must begin or end with a wildcard (*). The wildcard can also be
    # the only character in a dynamic field name. Multiple wildcards, and
    # wildcards embedded within a string are not supported.
    #
    # The name `score` is reserved and cannot be used as a field name. To
    # reference a document's ID, you can use the name `_id`.
    member index_field_name : ::String, "IndexFieldName", required: true,
      query: {key: "IndexFieldName", kind: :scalar},
      xml_read: {name: "IndexFieldName", kind: :read_text}

    # **Required.**
    member index_field_type : (AWS::CloudSearch::IndexFieldType | ::String), "IndexFieldType", required: true,
      query: {key: "IndexFieldType", kind: :scalar},
      xml_read: {name: "IndexFieldType", kind: :enum}

    member int_options : AWS::CloudSearch::IntOptions, "IntOptions",
      query: {key: "IntOptions", kind: :nested},
      xml_read: {name: "IntOptions", kind: :struct}

    member double_options : AWS::CloudSearch::DoubleOptions, "DoubleOptions",
      query: {key: "DoubleOptions", kind: :nested},
      xml_read: {name: "DoubleOptions", kind: :struct}

    member literal_options : AWS::CloudSearch::LiteralOptions, "LiteralOptions",
      query: {key: "LiteralOptions", kind: :nested},
      xml_read: {name: "LiteralOptions", kind: :struct}

    member text_options : AWS::CloudSearch::TextOptions, "TextOptions",
      query: {key: "TextOptions", kind: :nested},
      xml_read: {name: "TextOptions", kind: :struct}

    member date_options : AWS::CloudSearch::DateOptions, "DateOptions",
      query: {key: "DateOptions", kind: :nested},
      xml_read: {name: "DateOptions", kind: :struct}

    member lat_lon_options : AWS::CloudSearch::LatLonOptions, "LatLonOptions",
      query: {key: "LatLonOptions", kind: :nested},
      xml_read: {name: "LatLonOptions", kind: :struct}

    member int_array_options : AWS::CloudSearch::IntArrayOptions, "IntArrayOptions",
      query: {key: "IntArrayOptions", kind: :nested},
      xml_read: {name: "IntArrayOptions", kind: :struct}

    member double_array_options : AWS::CloudSearch::DoubleArrayOptions, "DoubleArrayOptions",
      query: {key: "DoubleArrayOptions", kind: :nested},
      xml_read: {name: "DoubleArrayOptions", kind: :struct}

    member literal_array_options : AWS::CloudSearch::LiteralArrayOptions, "LiteralArrayOptions",
      query: {key: "LiteralArrayOptions", kind: :nested},
      xml_read: {name: "LiteralArrayOptions", kind: :struct}

    member text_array_options : AWS::CloudSearch::TextArrayOptions, "TextArrayOptions",
      query: {key: "TextArrayOptions", kind: :nested},
      xml_read: {name: "TextArrayOptions", kind: :struct}

    member date_array_options : AWS::CloudSearch::DateArrayOptions, "DateArrayOptions",
      query: {key: "DateArrayOptions", kind: :nested},
      xml_read: {name: "DateArrayOptions", kind: :struct}

    define_shape_methods
  end

  # The value of an `IndexField` and its current status.
  class IndexFieldStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member options : AWS::CloudSearch::IndexField, "Options", required: true,
      xml_read: {name: "Options", kind: :struct}

    # **Required.**
    member status : AWS::CloudSearch::OptionStatus, "Status", required: true,
      xml_read: {name: "Status", kind: :struct}

    define_shape_methods
  end

  # The type of field. The valid options for a field depend on the field
  # type. For more information about the supported field types, see
  # [Configuring Index
  # Fields](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-index-fields.html)
  # in the *Amazon CloudSearch Developer Guide*.
  ::AWS::Core.define_aws_enum(::AWS::CloudSearch::IndexFieldType, IndexFieldType,
    {Int, "int", ""},
    {Double, "double", ""},
    {Literal, "literal", ""},
    {Text, "text", ""},
    {Date, "date", ""},
    {Latlon, "latlon", ""},
    {IntArray, "int-array", ""},
    {DoubleArray, "double-array", ""},
    {LiteralArray, "literal-array", ""},
    {TextArray, "text-array", ""},
    {DateArray, "date-array", ""},
  )

  # Options for a field that contains an array of 64-bit signed integers.
  # Present if `IndexFieldType` specifies the field is of type `int-array`.
  # All options are enabled by default.
  class IntArrayOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document.
    member default_value : ::Int64, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_i64}

    # A list of source fields to map to the field.
    member source_fields : ::String, "SourceFields",
      query: {key: "SourceFields", kind: :scalar},
      xml_read: {name: "SourceFields", kind: :read_text}

    # Whether facet information can be returned for the field.
    member facet_enabled : ::Bool, "FacetEnabled",
      query: {key: "FacetEnabled", kind: :scalar},
      xml_read: {name: "FacetEnabled", kind: :read_bool}

    # Whether the contents of the field are searchable.
    member search_enabled : ::Bool, "SearchEnabled",
      query: {key: "SearchEnabled", kind: :scalar},
      xml_read: {name: "SearchEnabled", kind: :read_bool}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    define_shape_methods
  end

  # Options for a 64-bit signed integer field. Present if `IndexFieldType`
  # specifies the field is of type `int`. All options are enabled by
  # default.
  class IntOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document. This can be important if you are using the field in an
    # expression and that field is not present in every document.
    member default_value : ::Int64, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_i64}

    # The name of the source field to map to the field.
    member source_field : ::String, "SourceField",
      query: {key: "SourceField", kind: :scalar},
      xml_read: {name: "SourceField", kind: :read_text}

    # Whether facet information can be returned for the field.
    member facet_enabled : ::Bool, "FacetEnabled",
      query: {key: "FacetEnabled", kind: :scalar},
      xml_read: {name: "FacetEnabled", kind: :read_bool}

    # Whether the contents of the field are searchable.
    member search_enabled : ::Bool, "SearchEnabled",
      query: {key: "SearchEnabled", kind: :scalar},
      xml_read: {name: "SearchEnabled", kind: :read_bool}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    # Whether the field can be used to sort the search results.
    member sort_enabled : ::Bool, "SortEnabled",
      query: {key: "SortEnabled", kind: :scalar},
      xml_read: {name: "SortEnabled", kind: :read_bool}

    define_shape_methods
  end

  class InternalExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member code : ::String, "Code",
      xml_read: {name: "Code", kind: :read_text}

    define_shape_methods
  end

  # An internal error occurred while processing the request. If this problem
  # persists, report an issue from the [Service Health
  # Dashboard](http://status.aws.amazon.com/).
  class InternalException < ServiceError
    query_error InternalExceptionPayload
  end

  class InvalidTypeExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member code : ::String, "Code",
      xml_read: {name: "Code", kind: :read_text}

    define_shape_methods
  end

  # The request was rejected because it specified an invalid type
  # definition.
  class InvalidTypeException < ServiceError
    query_error InvalidTypeExceptionPayload
  end

  # Options for a latlon field. A latlon field contains a location stored as
  # a latitude and longitude value pair. Present if `IndexFieldType`
  # specifies the field is of type `latlon`. All options are enabled by
  # default.
  class LatLonOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document.
    member default_value : ::String, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_text}

    member source_field : ::String, "SourceField",
      query: {key: "SourceField", kind: :scalar},
      xml_read: {name: "SourceField", kind: :read_text}

    # Whether facet information can be returned for the field.
    member facet_enabled : ::Bool, "FacetEnabled",
      query: {key: "FacetEnabled", kind: :scalar},
      xml_read: {name: "FacetEnabled", kind: :read_bool}

    # Whether the contents of the field are searchable.
    member search_enabled : ::Bool, "SearchEnabled",
      query: {key: "SearchEnabled", kind: :scalar},
      xml_read: {name: "SearchEnabled", kind: :read_bool}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    # Whether the field can be used to sort the search results.
    member sort_enabled : ::Bool, "SortEnabled",
      query: {key: "SortEnabled", kind: :scalar},
      xml_read: {name: "SortEnabled", kind: :read_bool}

    define_shape_methods
  end

  class LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member code : ::String, "Code",
      xml_read: {name: "Code", kind: :read_text}

    define_shape_methods
  end

  # The request was rejected because a resource limit has already been met.
  class LimitExceededException < ServiceError
    query_error LimitExceededExceptionPayload
  end

  class Limits
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member maximum_replication_count : ::Int32, "MaximumReplicationCount", required: true,
      xml_read: {name: "MaximumReplicationCount", kind: :read_i32}

    # **Required.**
    member maximum_partition_count : ::Int32, "MaximumPartitionCount", required: true,
      xml_read: {name: "MaximumPartitionCount", kind: :read_i32}

    define_shape_methods
  end

  # The result of a `ListDomainNames` request. Contains a list of the
  # domains owned by an account.
  class ListDomainNamesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The names of the search domains owned by an account.
    member domain_names : ::Hash(::String, ::String), "DomainNames",
      xml_read: {name: "DomainNames", kind: :expr, expr: AWS::Core::XML.read_map(reader, key_name: "key", value_name: "value", read_key: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) }, read_value: ->(reader : ::XML::Reader) { AWS::Core::XML.read_text(reader) })}

    define_shape_methods
  end

  # Options for a field that contains an array of literal strings. Present
  # if `IndexFieldType` specifies the field is of type `literal-array`. All
  # options are enabled by default.
  class LiteralArrayOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document.
    member default_value : ::String, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_text}

    # A list of source fields to map to the field.
    member source_fields : ::String, "SourceFields",
      query: {key: "SourceFields", kind: :scalar},
      xml_read: {name: "SourceFields", kind: :read_text}

    # Whether facet information can be returned for the field.
    member facet_enabled : ::Bool, "FacetEnabled",
      query: {key: "FacetEnabled", kind: :scalar},
      xml_read: {name: "FacetEnabled", kind: :read_bool}

    # Whether the contents of the field are searchable.
    member search_enabled : ::Bool, "SearchEnabled",
      query: {key: "SearchEnabled", kind: :scalar},
      xml_read: {name: "SearchEnabled", kind: :read_bool}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    define_shape_methods
  end

  # Options for literal field. Present if `IndexFieldType` specifies the
  # field is of type `literal`. All options are enabled by default.
  class LiteralOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document.
    member default_value : ::String, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_text}

    member source_field : ::String, "SourceField",
      query: {key: "SourceField", kind: :scalar},
      xml_read: {name: "SourceField", kind: :read_text}

    # Whether facet information can be returned for the field.
    member facet_enabled : ::Bool, "FacetEnabled",
      query: {key: "FacetEnabled", kind: :scalar},
      xml_read: {name: "FacetEnabled", kind: :read_bool}

    # Whether the contents of the field are searchable.
    member search_enabled : ::Bool, "SearchEnabled",
      query: {key: "SearchEnabled", kind: :scalar},
      xml_read: {name: "SearchEnabled", kind: :read_bool}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    # Whether the field can be used to sort the search results.
    member sort_enabled : ::Bool, "SortEnabled",
      query: {key: "SortEnabled", kind: :scalar},
      xml_read: {name: "SortEnabled", kind: :read_bool}

    define_shape_methods
  end

  # The state of processing a change to an option. One of:
  #
  # - RequiresIndexDocuments: The option's latest value will not be deployed
  #   until IndexDocuments has been called and indexing is complete.
  # - Processing: The option's latest value is in the process of being
  #   activated.
  # - Active: The option's latest value is fully deployed.
  # - FailedToValidate: The option value is not compatible with the domain's
  #   data and cannot be used to index the data. You must either modify the
  #   option value or update or remove the incompatible documents.
  ::AWS::Core.define_aws_enum(::AWS::CloudSearch::OptionState, OptionState,
    {RequiresIndexDocuments, "RequiresIndexDocuments", ""},
    {Processing, "Processing", ""},
    {Active, "Active", ""},
    {FailedToValidate, "FailedToValidate", ""},
  )

  # The status of domain configuration option.
  class OptionStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # A timestamp for when this option was created.
    member creation_date : ::Time, "CreationDate", required: true,
      xml_read: {name: "CreationDate", kind: :read_time}

    # **Required.**
    # A timestamp for when this option was last updated.
    member update_date : ::Time, "UpdateDate", required: true,
      xml_read: {name: "UpdateDate", kind: :read_time}

    # **Required.**
    # The state of processing a change to an option. Possible values:
    #
    # - `RequiresIndexDocuments`: the option's latest value will not be
    #   deployed until IndexDocuments has been called and indexing is
    #   complete.
    # - `Processing`: the option's latest value is in the process of being
    #   activated.
    # - `Active`: the option's latest value is completely deployed.
    # - `FailedToValidate`: the option value is not compatible with the
    #   domain's data and cannot be used to index the data. You must either
    #   modify the option value or update or remove the incompatible
    #   documents.
    member state : (AWS::CloudSearch::OptionState | ::String), "State", required: true,
      xml_read: {name: "State", kind: :enum}

    # A unique integer that indicates when this option was last updated.
    member update_version : ::Int32, "UpdateVersion", default: 0,
      xml_read: {name: "UpdateVersion", kind: :read_i32}

    # Indicates that the option will be deleted once processing is complete.
    member pending_deletion : ::Bool, "PendingDeletion",
      xml_read: {name: "PendingDeletion", kind: :read_bool}

    define_shape_methods
  end

  # The instance type (such as `search.m1.small`) on which an index
  # partition is hosted.
  ::AWS::Core.define_aws_enum(::AWS::CloudSearch::PartitionInstanceType, PartitionInstanceType,
    {SearchM1Small, "search.m1.small", ""},
    {SearchM1Large, "search.m1.large", ""},
    {SearchM2Xlarge, "search.m2.xlarge", ""},
    {SearchM22xlarge, "search.m2.2xlarge", ""},
    {SearchM3Medium, "search.m3.medium", ""},
    {SearchM3Large, "search.m3.large", ""},
    {SearchM3Xlarge, "search.m3.xlarge", ""},
    {SearchM32xlarge, "search.m3.2xlarge", ""},
    {SearchSmall, "search.small", ""},
    {SearchMedium, "search.medium", ""},
    {SearchLarge, "search.large", ""},
    {SearchXlarge, "search.xlarge", ""},
    {Search2xlarge, "search.2xlarge", ""},
    {SearchPreviousgenerationSmall, "search.previousgeneration.small", ""},
    {SearchPreviousgenerationLarge, "search.previousgeneration.large", ""},
    {SearchPreviousgenerationXlarge, "search.previousgeneration.xlarge", ""},
    {SearchPreviousgeneration2xlarge, "search.previousgeneration.2xlarge", ""},
  )

  class ResourceAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member code : ::String, "Code",
      xml_read: {name: "Code", kind: :read_text}

    define_shape_methods
  end

  # The request was rejected because it attempted to create a resource that
  # already exists.
  class ResourceAlreadyExistsException < ServiceError
    query_error ResourceAlreadyExistsExceptionPayload
  end

  class ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member code : ::String, "Code",
      xml_read: {name: "Code", kind: :read_text}

    define_shape_methods
  end

  # The request was rejected because it attempted to reference a resource
  # that does not exist.
  class ResourceNotFoundException < ServiceError
    query_error ResourceNotFoundExceptionPayload
  end

  # The desired instance type and desired number of replicas of each index
  # partition.
  class ScalingParameters
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The instance type that you want to preconfigure for your domain. For
    # example, `search.m1.small`.
    member desired_instance_type : (AWS::CloudSearch::PartitionInstanceType | ::String), "DesiredInstanceType",
      query: {key: "DesiredInstanceType", kind: :scalar},
      xml_read: {name: "DesiredInstanceType", kind: :enum}

    # The number of replicas you want to preconfigure for each index
    # partition.
    member desired_replication_count : ::Int32, "DesiredReplicationCount", default: 0,
      query: {key: "DesiredReplicationCount", kind: :scalar},
      xml_read: {name: "DesiredReplicationCount", kind: :read_i32}

    # The number of partitions you want to preconfigure for your domain.
    # Only valid when you select `m2.2xlarge` as the desired instance type.
    member desired_partition_count : ::Int32, "DesiredPartitionCount", default: 0,
      query: {key: "DesiredPartitionCount", kind: :scalar},
      xml_read: {name: "DesiredPartitionCount", kind: :read_i32}

    define_shape_methods
  end

  # The status and configuration of a search domain's scaling parameters.
  class ScalingParametersStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member options : AWS::CloudSearch::ScalingParameters, "Options", required: true,
      xml_read: {name: "Options", kind: :struct}

    # **Required.**
    member status : AWS::CloudSearch::OptionStatus, "Status", required: true,
      xml_read: {name: "Status", kind: :struct}

    define_shape_methods
  end

  # The endpoint to which service requests can be submitted.
  class ServiceEndpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member endpoint : ::String, "Endpoint",
      xml_read: {name: "Endpoint", kind: :read_text}

    define_shape_methods
  end

  # Configuration information for a search suggester. Each suggester has a
  # unique name and specifies the text field you want to use for
  # suggestions. The following options can be configured for a suggester:
  # `FuzzyMatching`, `SortExpression`.
  class Suggester
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member suggester_name : ::String, "SuggesterName", required: true,
      query: {key: "SuggesterName", kind: :scalar},
      xml_read: {name: "SuggesterName", kind: :read_text}

    # **Required.**
    member document_suggester_options : AWS::CloudSearch::DocumentSuggesterOptions, "DocumentSuggesterOptions", required: true,
      query: {key: "DocumentSuggesterOptions", kind: :nested},
      xml_read: {name: "DocumentSuggesterOptions", kind: :struct}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudSearch::SuggesterFuzzyMatching, SuggesterFuzzyMatching,
    {None, "none", ""},
    {Low, "low", ""},
    {High, "high", ""},
  )

  # The value of a `Suggester` and its current status.
  class SuggesterStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member options : AWS::CloudSearch::Suggester, "Options", required: true,
      xml_read: {name: "Options", kind: :struct}

    # **Required.**
    member status : AWS::CloudSearch::OptionStatus, "Status", required: true,
      xml_read: {name: "Status", kind: :struct}

    define_shape_methods
  end

  # The minimum required TLS version.
  ::AWS::Core.define_aws_enum(::AWS::CloudSearch::TLSSecurityPolicy, TLSSecurityPolicy,
    {PolicyMinTls10201907, "Policy-Min-TLS-1-0-2019-07", ""},
    {PolicyMinTls12201907, "Policy-Min-TLS-1-2-2019-07", ""},
  )

  # Options for a field that contains an array of text strings. Present if
  # `IndexFieldType` specifies the field is of type `text-array`. A
  # `text-array` field is always searchable. All options are enabled by
  # default.
  class TextArrayOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document.
    member default_value : ::String, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_text}

    # A list of source fields to map to the field.
    member source_fields : ::String, "SourceFields",
      query: {key: "SourceFields", kind: :scalar},
      xml_read: {name: "SourceFields", kind: :read_text}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    # Whether highlights can be returned for the field.
    member highlight_enabled : ::Bool, "HighlightEnabled",
      query: {key: "HighlightEnabled", kind: :scalar},
      xml_read: {name: "HighlightEnabled", kind: :read_bool}

    # The name of an analysis scheme for a `text-array` field.
    member analysis_scheme : ::String, "AnalysisScheme",
      query: {key: "AnalysisScheme", kind: :scalar},
      xml_read: {name: "AnalysisScheme", kind: :read_text}

    define_shape_methods
  end

  # Options for text field. Present if `IndexFieldType` specifies the field
  # is of type `text`. A `text` field is always searchable. All options are
  # enabled by default.
  class TextOptions
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # A value to use for the field if the field isn't specified for a
    # document.
    member default_value : ::String, "DefaultValue",
      query: {key: "DefaultValue", kind: :scalar},
      xml_read: {name: "DefaultValue", kind: :read_text}

    member source_field : ::String, "SourceField",
      query: {key: "SourceField", kind: :scalar},
      xml_read: {name: "SourceField", kind: :read_text}

    # Whether the contents of the field can be returned in the search
    # results.
    member return_enabled : ::Bool, "ReturnEnabled",
      query: {key: "ReturnEnabled", kind: :scalar},
      xml_read: {name: "ReturnEnabled", kind: :read_bool}

    # Whether the field can be used to sort the search results.
    member sort_enabled : ::Bool, "SortEnabled",
      query: {key: "SortEnabled", kind: :scalar},
      xml_read: {name: "SortEnabled", kind: :read_bool}

    # Whether highlights can be returned for the field.
    member highlight_enabled : ::Bool, "HighlightEnabled",
      query: {key: "HighlightEnabled", kind: :scalar},
      xml_read: {name: "HighlightEnabled", kind: :read_bool}

    # The name of an analysis scheme for a `text` field.
    member analysis_scheme : ::String, "AnalysisScheme",
      query: {key: "AnalysisScheme", kind: :scalar},
      xml_read: {name: "AnalysisScheme", kind: :read_text}

    define_shape_methods
  end

  # Container for the parameters to the `UpdateAvailabilityOptions`
  # operation. Specifies the name of the domain you want to update and the
  # Multi-AZ availability option.
  class UpdateAvailabilityOptionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    # You expand an existing search domain to a second Availability Zone by
    # setting the Multi-AZ option to true. Similarly, you can turn off the
    # Multi-AZ option to downgrade the domain to a single Availability Zone
    # by setting the Multi-AZ option to `false`.
    member multi_az : ::Bool, "MultiAZ", required: true,
      query: {key: "MultiAZ", kind: :scalar}

    define_shape_methods
  end

  # The result of a `UpdateAvailabilityOptions` request. Contains the status
  # of the domain's availability options.
  class UpdateAvailabilityOptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The newly-configured availability options. Indicates whether Multi-AZ
    # is enabled for the domain.
    member availability_options : AWS::CloudSearch::AvailabilityOptionsStatus, "AvailabilityOptions",
      xml_read: {name: "AvailabilityOptions", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `UpdateDomainEndpointOptions`
  # operation. Specifies the name of the domain you want to update and the
  # domain endpoint options.
  class UpdateDomainEndpointOptionsRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    # A string that represents the name of a domain.
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    # Whether to require that all requests to the domain arrive over HTTPS.
    # We recommend Policy-Min-TLS-1-2-2019-07 for TLSSecurityPolicy. For
    # compatibility with older clients, the default is
    # Policy-Min-TLS-1-0-2019-07.
    member domain_endpoint_options : AWS::CloudSearch::DomainEndpointOptions, "DomainEndpointOptions", required: true,
      query: {key: "DomainEndpointOptions", kind: :nested}

    define_shape_methods
  end

  # The result of a `UpdateDomainEndpointOptions` request. Contains the
  # configuration and status of the domain's endpoint options.
  class UpdateDomainEndpointOptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # The newly-configured domain endpoint options.
    member domain_endpoint_options : AWS::CloudSearch::DomainEndpointOptionsStatus, "DomainEndpointOptions",
      xml_read: {name: "DomainEndpointOptions", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `UpdateScalingParameters` operation.
  # Specifies the name of the domain you want to update and the scaling
  # parameters you want to configure.
  class UpdateScalingParametersRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    member scaling_parameters : AWS::CloudSearch::ScalingParameters, "ScalingParameters", required: true,
      query: {key: "ScalingParameters", kind: :nested}

    define_shape_methods
  end

  # The result of a `UpdateScalingParameters` request. Contains the status
  # of the newly-configured scaling parameters.
  class UpdateScalingParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    member scaling_parameters : AWS::CloudSearch::ScalingParametersStatus, "ScalingParameters", required: true,
      xml_read: {name: "ScalingParameters", kind: :struct}

    define_shape_methods
  end

  # Container for the parameters to the `UpdateServiceAccessPolicies`
  # operation. Specifies the name of the domain you want to update and the
  # access rules you want to configure.
  class UpdateServiceAccessPoliciesRequest
    include ::AWS::Core::QueryEncodable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::QueryEncoding

    # **Required.**
    member domain_name : ::String, "DomainName", required: true,
      query: {key: "DomainName", kind: :scalar}

    # **Required.**
    # The access rules you want to configure. These rules replace any
    # existing rules.
    member access_policies : ::String, "AccessPolicies", required: true,
      query: {key: "AccessPolicies", kind: :scalar}

    define_shape_methods
  end

  # The result of an `UpdateServiceAccessPolicies` request. Contains the new
  # access policies.
  class UpdateServiceAccessPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    # **Required.**
    # The access rules configured for the domain.
    member access_policies : AWS::CloudSearch::AccessPoliciesStatus, "AccessPolicies", required: true,
      xml_read: {name: "AccessPolicies", kind: :struct}

    define_shape_methods
  end

  class ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::XmlDecoding

    member code : ::String, "Code",
      xml_read: {name: "Code", kind: :read_text}

    define_shape_methods
  end

  # The request was rejected because it has invalid parameters.
  class ValidationException < ServiceError
    query_error ValidationExceptionPayload
  end
end
