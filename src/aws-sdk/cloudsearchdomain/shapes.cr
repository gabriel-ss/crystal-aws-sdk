require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudSearchDomain
  # A container for facet information.
  class Bucket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The facet value being counted.
    member value : ::String, "value"

    # The number of hits that contain the facet value in the specified facet
    # field.
    member count : ::Int64, "count", default: 0_i64

    define_shape_methods
  end

  # A container for the calculated facet values and counts.
  class BucketInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the calculated facet values and counts.
    member buckets : ::Array(AWS::CloudSearchDomain::Bucket), "buckets"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudSearchDomain::ContentType, ContentType,
    {ApplicationJson, "application/json", ""},
    {ApplicationXml, "application/xml", ""},
  )

  struct DocumentServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The return status of a document upload request, `error` or `success`.
    member status : ::String, "status"

    # The description of the errors returned by the document service.
    member message : ::String, "message"

    define_shape_methods
  end

  # Information about any problems encountered while processing an upload
  # request.
  class DocumentServiceException < ServiceError
    json_error DocumentServiceExceptionPayload, message: message, message_key: "message"
  end

  # A warning returned by the document service when an issue is discovered
  # while processing an upload request.
  class DocumentServiceWarning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description for a warning returned by the document service.
    member message : ::String, "message"

    define_shape_methods
  end

  # The statistics for a field calculated in the request.
  class FieldStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum value found in the specified field in the result set.
    #
    # If the field is numeric (`int`, `int-array`, `double`, or
    # `double-array`), `min` is the string representation of a
    # double-precision 64-bit floating point value. If the field is `date`
    # or `date-array`, `min` is the string representation of a date with the
    # format specified in [IETF
    # RFC3339](http://tools.ietf.org/html/rfc3339):
    # yyyy-mm-ddTHH:mm:ss.SSSZ.
    member min : ::String, "min"

    # The maximum value found in the specified field in the result set.
    #
    # If the field is numeric (`int`, `int-array`, `double`, or
    # `double-array`), `max` is the string representation of a
    # double-precision 64-bit floating point value. If the field is `date`
    # or `date-array`, `max` is the string representation of a date with the
    # format specified in [IETF
    # RFC3339](http://tools.ietf.org/html/rfc3339):
    # yyyy-mm-ddTHH:mm:ss.SSSZ.
    member max : ::String, "max"

    # The number of documents that contain a value in the specified field in
    # the result set.
    member count : ::Int64, "count", default: 0_i64

    # The number of documents that do not contain a value in the specified
    # field in the result set.
    member missing : ::Int64, "missing", default: 0_i64

    # The sum of the field values across the documents in the result set.
    # `null` for date fields.
    member sum : ::Float64, "sum", default: 0.0, converter: AWS::JSON::Float64Converter

    # The sum of all field values in the result set squared.
    member sum_of_squares : ::Float64, "sumOfSquares", default: 0.0, converter: AWS::JSON::Float64Converter

    # The average of the values found in the specified field in the result
    # set.
    #
    # If the field is numeric (`int`, `int-array`, `double`, or
    # `double-array`), `mean` is the string representation of a
    # double-precision 64-bit floating point value. If the field is `date`
    # or `date-array`, `mean` is the string representation of a date with
    # the format specified in [IETF
    # RFC3339](http://tools.ietf.org/html/rfc3339):
    # yyyy-mm-ddTHH:mm:ss.SSSZ.
    member mean : ::String, "mean"

    # The standard deviation of the values in the specified field in the
    # result set.
    member stddev : ::Float64, "stddev", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Information about a document that matches the search request.
  class Hit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The document ID of a document that matches the search request.
    member id : ::String, "id"

    # The fields returned from a document that matches the search request.
    member fields : ::Hash(::String, ::Array(::String)), "fields"

    # The expressions returned from a document that matches the search
    # request.
    member exprs : ::Hash(::String, ::String), "exprs"

    # The highlights returned from a document that matches the search
    # request.
    member highlights : ::Hash(::String, ::String), "highlights"

    define_shape_methods
  end

  # The collection of documents that match the search request.
  class Hits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of documents that match the search request.
    member found : ::Int64, "found", default: 0_i64

    # The index of the first matching document.
    member start : ::Int64, "start", default: 0_i64

    # A cursor that can be used to retrieve the next set of matching
    # documents when you want to page through a large result set.
    member cursor : ::String, "cursor"

    # A document that matches the search request.
    member hit : ::Array(AWS::CloudSearchDomain::Hit), "hit"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudSearchDomain::QueryParser, QueryParser,
    {Simple, "simple", ""},
    {Structured, "structured", ""},
    {Lucene, "lucene", ""},
    {Dismax, "dismax", ""},
  )

  struct SearchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error returned by the search service.
    member message : ::String, "message"

    define_shape_methods
  end

  # Information about any problems encountered while processing a search
  # request.
  class SearchException < ServiceError
    json_error SearchExceptionPayload, message: message, message_key: "message"
  end

  # Container for the parameters to the `Search` request.
  class SearchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Retrieves a cursor value you can use to page through large result
    # sets. Use the `size` parameter to control the number of hits to
    # include in each response. You can specify either the `cursor` or
    # `start` parameter in a request; they are mutually exclusive. To get
    # the first cursor, set the cursor value to `initial`. In subsequent
    # requests, specify the cursor value returned in the hits section of the
    # response.
    #
    # For more information, see [Paginating
    # Results](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/paginating-results.html)
    # in the *Amazon CloudSearch Developer Guide*.
    member cursor : ::String, "cursor", ignore_serialize: true, http: {location: :query, wire: "cursor"}

    # Defines one or more numeric expressions that can be used to sort
    # results or specify search or filter criteria. You can also specify
    # expressions as return fields.
    #
    # You specify the expressions in JSON using the form
    # `{"EXPRESSIONNAME":"EXPRESSION"}`. You can define and use multiple
    # expressions in a search request. For example:
    #
    # `{"expression1":"_score*rating", "expression2":"(1/rank)*year"}`
    #
    # For information about the variables, operators, and functions you can
    # use in expressions, see [Writing
    # Expressions](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-expressions.html#writing-expressions)
    # in the *Amazon CloudSearch Developer Guide*.
    member expr : ::String, "expr", ignore_serialize: true, http: {location: :query, wire: "expr"}

    # Specifies one or more fields for which to get facet information, and
    # options that control how the facet information is returned. Each
    # specified field must be facet-enabled in the domain configuration. The
    # fields and options are specified in JSON using the form
    # `{"FIELD":{"OPTION":VALUE,"OPTION:"STRING"},"FIELD":{"OPTION":VALUE,"OPTION":"STRING"}}`.
    #
    # You can specify the following faceting options:
    #
    # - `buckets` specifies an array of the facet values or ranges to count.
    #   Ranges are specified using the same syntax that you use to search
    #   for a range of values. For more information, see [Searching for a
    #   Range of
    #   Values](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/searching-ranges.html)
    #   in the *Amazon CloudSearch Developer Guide*. Buckets are returned in
    #   the order they are specified in the request. The `sort` and `size`
    #   options are not valid if you specify `buckets`.
    # - `size` specifies the maximum number of facets to include in the
    #   results. By default, Amazon CloudSearch returns counts for the top
    #   10. The `size` parameter is only valid when you specify the `sort`
    #   option; it cannot be used in conjunction with `buckets`.
    # - `sort` specifies how you want to sort the facets in the results:
    #   `bucket` or `count`. Specify `bucket` to sort alphabetically or
    #   numerically by facet value (in ascending order). Specify `count` to
    #   sort by the facet counts computed for each facet value (in
    #   descending order). To retrieve facet counts for particular values or
    #   ranges of values, use the `buckets` option instead of `sort`.
    #
    # If no facet options are specified, facet counts are computed for all
    # field values, the facets are sorted by facet count, and the top 10
    # facets are returned in the results.
    #
    # To count particular buckets of values, use the `buckets` option. For
    # example, the following request uses the `buckets` option to calculate
    # and return facet counts by decade.
    #
    # `{"year":{"buckets":["[1970,1979]","[1980,1989]","[1990,1999]","[2000,2009]","[2010,}"]}}`
    #
    # To sort facets by facet count, use the `count` option. For example,
    # the following request sets the `sort` option to `count` to sort the
    # facet values by facet count, with the facet values that have the most
    # matching documents listed first. Setting the `size` option to 3
    # returns only the top three facet values.
    #
    # `{"year":{"sort":"count","size":3}}`
    #
    # To sort the facets by value, use the `bucket` option. For example, the
    # following request sets the `sort` option to `bucket` to sort the facet
    # values numerically by year, with earliest year listed first.
    #
    # `{"year":{"sort":"bucket"}}`
    #
    # For more information, see [Getting and Using Facet
    # Information](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/faceting.html)
    # in the *Amazon CloudSearch Developer Guide*.
    member facet : ::String, "facet", ignore_serialize: true, http: {location: :query, wire: "facet"}

    # Specifies a structured query that filters the results of a search
    # without affecting how the results are scored and sorted. You use
    # `filterQuery` in conjunction with the `query` parameter to filter the
    # documents that match the constraints specified in the `query`
    # parameter. Specifying a filter controls only which matching documents
    # are included in the results, it has no effect on how they are scored
    # and sorted. The `filterQuery` parameter supports the full structured
    # query syntax.
    #
    # For more information about using filters, see [Filtering Matching
    # Documents](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/filtering-results.html)
    # in the *Amazon CloudSearch Developer Guide*.
    member filter_query : ::String, "filterQuery", ignore_serialize: true, http: {location: :query, wire: "fq"}

    # Retrieves highlights for matches in the specified `text` or
    # `text-array` fields. Each specified field must be highlight enabled in
    # the domain configuration. The fields and options are specified in JSON
    # using the form
    # `{"FIELD":{"OPTION":VALUE,"OPTION:"STRING"},"FIELD":{"OPTION":VALUE,"OPTION":"STRING"}}`.
    #
    # You can specify the following highlight options:
    #
    # - `format`: specifies the format of the data in the text field: `text`
    #   or `html`. When data is returned as HTML, all non-alphanumeric
    #   characters are encoded. The default is `html`.
    # - `max_phrases`: specifies the maximum number of occurrences of the
    #   search term(s) you want to highlight. By default, the first
    #   occurrence is highlighted.
    # - `pre_tag`: specifies the string to prepend to an occurrence of a
    #   search term. The default for HTML highlights is `*`. The default for
    #   text highlights is `*`. `post_tag`: specifies the string to append
    #   to an occurrence of a search term. The default for HTML highlights
    #   is `*`. The default for text highlights is `*`.
    #
    # If no highlight options are specified for a field, the returned field
    # text is treated as HTML and the first match is highlighted with
    # emphasis tags: `*search-term*`.
    #
    # For example, the following request retrieves highlights for the
    # `actors` and `title` fields.
    #
    # `{ "actors": {}, "title": {"format": "text","max_phrases":
    # 2,"pre_tag": "","post_tag": ""} }`
    member highlight : ::String, "highlight", ignore_serialize: true, http: {location: :query, wire: "highlight"}

    # Enables partial results to be returned if one or more index partitions
    # are unavailable. When your search index is partitioned across multiple
    # search instances, by default Amazon CloudSearch only returns results
    # if every partition can be queried. This means that the failure of a
    # single search instance can result in 5xx (internal server) errors.
    # When you enable partial results, Amazon CloudSearch returns whatever
    # results are available and includes the percentage of documents
    # searched in the search results (percent-searched). This enables you to
    # more gracefully degrade your users' search experience. For example,
    # rather than displaying no results, you could display the partial
    # results and a message indicating that the results might be incomplete
    # due to a temporary system outage.
    member partial : ::Bool, "partial", ignore_serialize: true, http: {location: :query, wire: "partial"}

    # **Required.**
    # Specifies the search criteria for the request. How you specify the
    # search criteria depends on the query parser used for the request and
    # the parser options specified in the `queryOptions` parameter. By
    # default, the `simple` query parser is used to process requests. To use
    # the `structured`, `lucene`, or `dismax` query parser, you must also
    # specify the `queryParser` parameter.
    #
    # For more information about specifying search criteria, see [Searching
    # Your
    # Data](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/searching.html)
    # in the *Amazon CloudSearch Developer Guide*.
    member query : ::String, "query", ignore_serialize: true, required: true, http: {location: :query, wire: "q"}

    # Configures options for the query parser specified in the `queryParser`
    # parameter. You specify the options in JSON using the following form
    # `{"OPTION1":"VALUE1","OPTION2":VALUE2"..."OPTIONN":"VALUEN"}.`
    #
    # The options you can configure vary according to which parser you use:
    #
    # - `defaultOperator`: The default operator used to combine individual
    #   terms in the search string. For example: `defaultOperator: 'or'`.
    #   For the `dismax` parser, you specify a percentage that represents
    #   the percentage of terms in the search string (rounded down) that
    #   must match, rather than a default operator. A value of `0%` is the
    #   equivalent to OR, and a value of `100%` is equivalent to AND. The
    #   percentage must be specified as a value in the range 0-100 followed
    #   by the percent (%) symbol. For example, `defaultOperator: 50%`.
    #   Valid values: `and`, `or`, a percentage in the range 0%-100%
    #   (`dismax`). Default: `and` (`simple`, `structured`, `lucene`) or
    #   `100` (`dismax`). Valid for: `simple`, `structured`, `lucene`, and
    #   `dismax`.
    # - `fields`: An array of the fields to search when no fields are
    #   specified in a search. If no fields are specified in a search and
    #   this option is not specified, all text and text-array fields are
    #   searched. You can specify a weight for each field to control the
    #   relative importance of each field when Amazon CloudSearch calculates
    #   relevance scores. To specify a field weight, append a caret (`^`)
    #   symbol and the weight to the field name. For example, to boost the
    #   importance of the `title` field over the `description` field you
    #   could specify: `"fields":["title^5","description"]`. Valid values:
    #   The name of any configured field and an optional numeric value
    #   greater than zero. Default: All `text` and `text-array` fields.
    #   Valid for: `simple`, `structured`, `lucene`, and `dismax`.
    # - `operators`: An array of the operators or special characters you
    #   want to disable for the simple query parser. If you disable the
    #   `and`, `or`, or `not` operators, the corresponding operators (`+`,
    #   `|`, `-`) have no special meaning and are dropped from the search
    #   string. Similarly, disabling `prefix` disables the wildcard operator
    #   (`*`) and disabling `phrase` disables the ability to search for
    #   phrases by enclosing phrases in double quotes. Disabling precedence
    #   disables the ability to control order of precedence using
    #   parentheses. Disabling `near` disables the ability to use the ~
    #   operator to perform a sloppy phrase search. Disabling the `fuzzy`
    #   operator disables the ability to use the ~ operator to perform a
    #   fuzzy search. `escape` disables the ability to use a backslash (`\`)
    #   to escape special characters within the search string. Disabling
    #   whitespace is an advanced option that prevents the parser from
    #   tokenizing on whitespace, which can be useful for Vietnamese. (It
    #   prevents Vietnamese words from being split incorrectly.) For
    #   example, you could disable all operators other than the phrase
    #   operator to support just simple term and phrase queries:
    #   `"operators":["and","not","or", "prefix"]`. Valid values: `and`,
    #   `escape`, `fuzzy`, `near`, `not`, `or`, `phrase`, `precedence`,
    #   `prefix`, `whitespace`. Default: All operators and special
    #   characters are enabled. Valid for: `simple`.
    # - `phraseFields`: An array of the `text` or `text-array` fields you
    #   want to use for phrase searches. When the terms in the search string
    #   appear in close proximity within a field, the field scores higher.
    #   You can specify a weight for each field to boost that score. The
    #   `phraseSlop` option controls how much the matches can deviate from
    #   the search string and still be boosted. To specify a field weight,
    #   append a caret (`^`) symbol and the weight to the field name. For
    #   example, to boost phrase matches in the `title` field over the
    #   `abstract` field, you could specify: `"phraseFields":["title^3",
    #   "plot"]` Valid values: The name of any `text` or `text-array` field
    #   and an optional numeric value greater than zero. Default: No fields.
    #   If you don't specify any fields with `phraseFields`, proximity
    #   scoring is disabled even if `phraseSlop` is specified. Valid for:
    #   `dismax`.
    # - `phraseSlop`: An integer value that specifies how much matches can
    #   deviate from the search phrase and still be boosted according to the
    #   weights specified in the `phraseFields` option; for example,
    #   `phraseSlop: 2`. You must also specify `phraseFields` to enable
    #   proximity scoring. Valid values: positive integers. Default: 0.
    #   Valid for: `dismax`.
    # - `explicitPhraseSlop`: An integer value that specifies how much a
    #   match can deviate from the search phrase when the phrase is enclosed
    #   in double quotes in the search string. (Phrases that exceed this
    #   proximity distance are not considered a match.) For example, to
    #   specify a slop of three for dismax phrase queries, you would specify
    #   `"explicitPhraseSlop":3`. Valid values: positive integers. Default:
    #   0. Valid for: `dismax`.
    # - `tieBreaker`: When a term in the search string is found in a
    #   document's field, a score is calculated for that field based on how
    #   common the word is in that field compared to other documents. If the
    #   term occurs in multiple fields within a document, by default only
    #   the highest scoring field contributes to the document's overall
    #   score. You can specify a `tieBreaker` value to enable the matches in
    #   lower-scoring fields to contribute to the document's score. That
    #   way, if two documents have the same max field score for a particular
    #   term, the score for the document that has matches in more fields
    #   will be higher. The formula for calculating the score with a
    #   tieBreaker is `(max field score) + (tieBreaker) * (sum of the scores
    #   for the rest of the matching fields)`. Set `tieBreaker` to 0 to
    #   disregard all but the highest scoring field (pure max):
    #   `"tieBreaker":0`. Set to 1 to sum the scores from all fields (pure
    #   sum): `"tieBreaker":1`. Valid values: 0.0 to 1.0. Default: 0.0.
    #   Valid for: `dismax`.
    member query_options : ::String, "queryOptions", ignore_serialize: true, http: {location: :query, wire: "q.options"}

    # Specifies which query parser to use to process the request. If
    # `queryParser` is not specified, Amazon CloudSearch uses the `simple`
    # query parser.
    #
    # Amazon CloudSearch supports four query parsers:
    #
    # - `simple`: perform simple searches of `text` and `text-array` fields.
    #   By default, the `simple` query parser searches all `text` and
    #   `text-array` fields. You can specify which fields to search by with
    #   the `queryOptions` parameter. If you prefix a search term with a
    #   plus sign (+) documents must contain the term to be considered a
    #   match. (This is the default, unless you configure the default
    #   operator with the `queryOptions` parameter.) You can use the `-`
    #   (NOT), `|` (OR), and `*` (wildcard) operators to exclude particular
    #   terms, find results that match any of the specified terms, or search
    #   for a prefix. To search for a phrase rather than individual terms,
    #   enclose the phrase in double quotes. For more information, see
    #   [Searching for
    #   Text](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/searching-text.html)
    #   in the *Amazon CloudSearch Developer Guide*.
    # - `structured`: perform advanced searches by combining multiple
    #   expressions to define the search criteria. You can also search
    #   within particular fields, search for values and ranges of values,
    #   and use advanced options such as term boosting, `matchall`, and
    #   `near`. For more information, see [Constructing Compound
    #   Queries](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/searching-compound-queries.html)
    #   in the *Amazon CloudSearch Developer Guide*.
    # - `lucene`: search using the Apache Lucene query parser syntax. For
    #   more information, see [Apache Lucene Query Parser
    #   Syntax](http://lucene.apache.org/core/4_6_0/queryparser/org/apache/lucene/queryparser/classic/package-summary.html#package_description).
    # - `dismax`: search using the simplified subset of the Apache Lucene
    #   query parser syntax defined by the DisMax query parser. For more
    #   information, see [DisMax Query Parser
    #   Syntax](http://wiki.apache.org/solr/DisMaxQParserPlugin#Query_Syntax).
    member query_parser : (AWS::CloudSearchDomain::QueryParser | ::String), "queryParser", converter: AWS::CloudSearchDomain::Converters::QueryParser, ignore_serialize: true, http: {location: :query, wire: "q.parser"}

    # Specifies the field and expression values to include in the response.
    # Multiple fields or expressions are specified as a comma-separated
    # list. By default, a search response includes all return enabled fields
    # (`_all_fields`). To return only the document IDs for the matching
    # documents, specify `_no_fields`. To retrieve the relevance score
    # calculated for each document, specify `_score`.
    member return_ : ::String, "return", ignore_serialize: true, http: {location: :query, wire: "return"}

    # Specifies the maximum number of search hits to include in the
    # response.
    member size : ::Int64, "size", ignore_serialize: true, http: {location: :query, wire: "size"}

    # Specifies the fields or custom expressions to use to sort the search
    # results. Multiple fields or expressions are specified as a
    # comma-separated list. You must specify the sort direction (`asc` or
    # `desc`) for each field; for example, `year desc,title asc`. To use a
    # field to sort results, the field must be sort-enabled in the domain
    # configuration. Array type fields cannot be used for sorting. If no
    # `sort` parameter is specified, results are sorted by their default
    # relevance scores in descending order: `_score desc`. You can also sort
    # by document ID (`_id asc`) and version (`_version desc`).
    #
    # For more information, see [Sorting
    # Results](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/sorting-results.html)
    # in the *Amazon CloudSearch Developer Guide*.
    member sort : ::String, "sort", ignore_serialize: true, http: {location: :query, wire: "sort"}

    # Specifies the offset of the first search hit you want to return. Note
    # that the result set is zero-based; the first result is at index 0. You
    # can specify either the `start` or `cursor` parameter in a request,
    # they are mutually exclusive.
    #
    # For more information, see [Paginating
    # Results](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/paginating-results.html)
    # in the *Amazon CloudSearch Developer Guide*.
    member start : ::Int64, "start", ignore_serialize: true, http: {location: :query, wire: "start"}

    # Specifies one or more fields for which to get statistics information.
    # Each specified field must be facet-enabled in the domain
    # configuration. The fields are specified in JSON using the form:
    #
    # `{"FIELD-A":{},"FIELD-B":{}}`
    #
    # There are currently no options supported for statistics.
    member stats : ::String, "stats", ignore_serialize: true, http: {location: :query, wire: "stats"}

    define_shape_methods
  end

  # The result of a `Search` request. Contains the documents that match the
  # specified search criteria and any requested fields, highlights, and
  # facet information.
  class SearchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status information returned for the search request.
    member status : AWS::CloudSearchDomain::SearchStatus, "status"

    # The documents that match the search criteria.
    member hits : AWS::CloudSearchDomain::Hits, "hits"

    # The requested facet information.
    member facets : ::Hash(::String, AWS::CloudSearchDomain::BucketInfo), "facets"

    # The requested field statistics information.
    member stats : ::Hash(::String, AWS::CloudSearchDomain::FieldStats), "stats"

    define_shape_methods
  end

  # Contains the resource id (`rid`) and the time it took to process the
  # request (`timems`).
  class SearchStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # How long it took to process the request, in milliseconds.
    member timems : ::Int64, "timems", default: 0_i64

    # The encrypted resource ID for the request.
    member rid : ::String, "rid"

    define_shape_methods
  end

  # Container for the suggestion information returned in a
  # `SuggestResponse`.
  class SuggestModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query string specified in the suggest request.
    member query : ::String, "query"

    # The number of documents that were found to match the query string.
    member found : ::Int64, "found", default: 0_i64

    # The documents that match the query string.
    member suggestions : ::Array(AWS::CloudSearchDomain::SuggestionMatch), "suggestions"

    define_shape_methods
  end

  # Container for the parameters to the `Suggest` request.
  class SuggestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the string for which you want to get suggestions.
    member query : ::String, "query", ignore_serialize: true, required: true, http: {location: :query, wire: "q"}

    # **Required.**
    # Specifies the name of the suggester to use to find suggested matches.
    member suggester : ::String, "suggester", ignore_serialize: true, required: true, http: {location: :query, wire: "suggester"}

    # Specifies the maximum number of suggestions to return.
    member size : ::Int64, "size", ignore_serialize: true, http: {location: :query, wire: "size"}

    define_shape_methods
  end

  # Contains the response to a `Suggest` request.
  class SuggestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of a `SuggestRequest`. Contains the resource ID (`rid`) and
    # how long it took to process the request (`timems`).
    member status : AWS::CloudSearchDomain::SuggestStatus, "status"

    # Container for the matching search suggestion information.
    member suggest : AWS::CloudSearchDomain::SuggestModel, "suggest"

    define_shape_methods
  end

  # Contains the resource id (`rid`) and the time it took to process the
  # request (`timems`).
  class SuggestStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # How long it took to process the request, in milliseconds.
    member timems : ::Int64, "timems", default: 0_i64

    # The encrypted resource ID for the request.
    member rid : ::String, "rid"

    define_shape_methods
  end

  # An autocomplete suggestion that matches the query string specified in a
  # `SuggestRequest`.
  class SuggestionMatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The string that matches the query string specified in the
    # `SuggestRequest`.
    member suggestion : ::String, "suggestion"

    # The relevance score of a suggested match.
    member score : ::Int64, "score", default: 0_i64

    # The document ID of the suggested document.
    member id : ::String, "id"

    define_shape_methods
  end

  # Container for the parameters to the `UploadDocuments` request.
  class UploadDocumentsRequest
    include ::JSON::Serializable

    # **Required.**
    # A batch of documents formatted in JSON or HTML.
    @[::JSON::Field(key: "documents", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @documents : ::IO? = nil
    define_field_accessors(documents, ::IO)

    # **Required.**
    # The format of the batch you are uploading. Amazon CloudSearch supports
    # two document batch formats:
    #
    # - application/json
    # - application/xml
    @[::JSON::Field(key: "contentType", ignore_serialize: true, converter: AWS::CloudSearchDomain::Converters::ContentType)]
    @content_type : (AWS::CloudSearchDomain::ContentType | ::String)? = nil
    define_field_accessors(content_type, (AWS::CloudSearchDomain::ContentType | ::String))

    def initialize(
      @documents : ::IO? = nil,
      @content_type : (AWS::CloudSearchDomain::ContentType | ::String)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __content_type = @content_type
      headers.add("Content-Type", AWS::Core::HttpField.to_header(__content_type)) unless __content_type.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("UploadDocumentsRequest", "documents") if @documents.nil?
      raise ::AWS::MissingRequiredFieldError.new("UploadDocumentsRequest", "content_type") if @content_type.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.documents = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, (AWS::CloudSearchDomain::ContentType | ::String))
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.documents = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, (AWS::CloudSearchDomain::ContentType | ::String))
      result
    end
  end

  # Contains the response to an `UploadDocuments` request.
  class UploadDocumentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of an `UploadDocumentsRequest`.
    member status : ::String, "status"

    # The number of documents that were added to the search domain.
    member adds : ::Int64, "adds", default: 0_i64

    # The number of documents that were deleted from the search domain.
    member deletes : ::Int64, "deletes", default: 0_i64

    # Any warnings returned by the document service about the documents
    # being uploaded.
    member warnings : ::Array(AWS::CloudSearchDomain::DocumentServiceWarning), "warnings"

    define_shape_methods
  end
end
