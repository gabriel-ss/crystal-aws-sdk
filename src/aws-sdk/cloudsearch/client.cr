require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::CloudSearch
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("cloudsearch", "2013-01-01", config, sdk_id: "CloudSearch")
    end

    # Indexes the search suggestions. For more information, see [Configuring
    # Suggesters](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/getting-suggestions.html#configuring-suggesters)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation build_suggesters, "BuildSuggesters", ::AWS::CloudSearch::BuildSuggestersRequest, ::AWS::CloudSearch::BuildSuggestersResponse,
      errors: [BaseException, InternalException, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Creates a new search domain. For more information, see [Creating a
    # Search
    # Domain](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/creating-domains.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation create_domain, "CreateDomain", ::AWS::CloudSearch::CreateDomainRequest, ::AWS::CloudSearch::CreateDomainResponse,
      errors: [BaseException, InternalException, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceAlreadyExistsException, "ResourceAlreadyExists", "ResourceAlreadyExistsException"}, ValidationException]

    # Configures an analysis scheme that can be applied to a `text` or
    # `text-array` field to define language-specific text processing
    # options. For more information, see [Configuring Analysis
    # Schemes](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-analysis-schemes.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation define_analysis_scheme, "DefineAnalysisScheme", ::AWS::CloudSearch::DefineAnalysisSchemeRequest, ::AWS::CloudSearch::DefineAnalysisSchemeResponse,
      errors: [BaseException, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Configures an `Expression` for the search domain. Used to create new
    # expressions and modify existing ones. If the expression exists, the
    # new configuration replaces the old one. For more information, see
    # [Configuring
    # Expressions](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-expressions.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation define_expression, "DefineExpression", ::AWS::CloudSearch::DefineExpressionRequest, ::AWS::CloudSearch::DefineExpressionResponse,
      errors: [BaseException, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Configures an `IndexField` for the search domain. Used to create new
    # fields and modify existing ones. You must specify the name of the
    # domain you are configuring and an index field configuration. The index
    # field configuration specifies a unique name, the index field type, and
    # the options you want to configure for the field. The options you can
    # specify depend on the `IndexFieldType`. If the field exists, the new
    # configuration replaces the old one. For more information, see
    # [Configuring Index
    # Fields](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-index-fields.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation define_index_field, "DefineIndexField", ::AWS::CloudSearch::DefineIndexFieldRequest, ::AWS::CloudSearch::DefineIndexFieldResponse,
      errors: [BaseException, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Configures a suggester for a domain. A suggester enables you to
    # display possible matches before users finish typing their queries.
    # When you configure a suggester, you must specify the name of the text
    # field you want to search for possible matches and a unique name for
    # the suggester. For more information, see [Getting Search
    # Suggestions](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/getting-suggestions.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation define_suggester, "DefineSuggester", ::AWS::CloudSearch::DefineSuggesterRequest, ::AWS::CloudSearch::DefineSuggesterResponse,
      errors: [BaseException, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Deletes an analysis scheme. For more information, see [Configuring
    # Analysis
    # Schemes](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-analysis-schemes.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation delete_analysis_scheme, "DeleteAnalysisScheme", ::AWS::CloudSearch::DeleteAnalysisSchemeRequest, ::AWS::CloudSearch::DeleteAnalysisSchemeResponse,
      errors: [BaseException, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Permanently deletes a search domain and all of its data. Once a domain
    # has been deleted, it cannot be recovered. For more information, see
    # [Deleting a Search
    # Domain](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/deleting-domains.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation delete_domain, "DeleteDomain", ::AWS::CloudSearch::DeleteDomainRequest, ::AWS::CloudSearch::DeleteDomainResponse,
      errors: [BaseException, InternalException]

    # Removes an `Expression` from the search domain. For more information,
    # see [Configuring
    # Expressions](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-expressions.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation delete_expression, "DeleteExpression", ::AWS::CloudSearch::DeleteExpressionRequest, ::AWS::CloudSearch::DeleteExpressionResponse,
      errors: [BaseException, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Removes an `IndexField` from the search domain. For more information,
    # see [Configuring Index
    # Fields](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-index-fields.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation delete_index_field, "DeleteIndexField", ::AWS::CloudSearch::DeleteIndexFieldRequest, ::AWS::CloudSearch::DeleteIndexFieldResponse,
      errors: [BaseException, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Deletes a suggester. For more information, see [Getting Search
    # Suggestions](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/getting-suggestions.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation delete_suggester, "DeleteSuggester", ::AWS::CloudSearch::DeleteSuggesterRequest, ::AWS::CloudSearch::DeleteSuggesterResponse,
      errors: [BaseException, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Gets the analysis schemes configured for a domain. An analysis scheme
    # defines language-specific text processing options for a `text` field.
    # Can be limited to specific analysis schemes by name. By default, shows
    # all analysis schemes and includes any pending changes to the
    # configuration. Set the `Deployed` option to `true` to show the active
    # configuration and exclude pending changes. For more information, see
    # [Configuring Analysis
    # Schemes](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-analysis-schemes.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation describe_analysis_schemes, "DescribeAnalysisSchemes", ::AWS::CloudSearch::DescribeAnalysisSchemesRequest, ::AWS::CloudSearch::DescribeAnalysisSchemesResponse,
      errors: [BaseException, InternalException, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}]

    # Gets the availability options configured for a domain. By default,
    # shows the configuration with any pending changes. Set the `Deployed`
    # option to `true` to show the active configuration and exclude pending
    # changes. For more information, see [Configuring Availability
    # Options](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-availability-options.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation describe_availability_options, "DescribeAvailabilityOptions", ::AWS::CloudSearch::DescribeAvailabilityOptionsRequest, ::AWS::CloudSearch::DescribeAvailabilityOptionsResponse,
      errors: [BaseException, {DisabledOperationException, "DisabledAction", "DisabledOperationException"}, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}]

    # Returns the domain's endpoint options, specifically whether all
    # requests to the domain must arrive over HTTPS. For more information,
    # see [Configuring Domain Endpoint
    # Options](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-domain-endpoint-options.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation describe_domain_endpoint_options, "DescribeDomainEndpointOptions", ::AWS::CloudSearch::DescribeDomainEndpointOptionsRequest, ::AWS::CloudSearch::DescribeDomainEndpointOptionsResponse,
      errors: [BaseException, {DisabledOperationException, "DisabledAction", "DisabledOperationException"}, InternalException, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}]

    # Gets information about the search domains owned by this account. Can
    # be limited to specific domains. Shows all domains by default. To get
    # the number of searchable documents in a domain, use the console or
    # submit a `matchall` request to your domain's search endpoint:
    # `q=matchall&q.parser=structured&size=0`. For more information, see
    # [Getting Information about a Search
    # Domain](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/getting-domain-info.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation describe_domains, "DescribeDomains", ::AWS::CloudSearch::DescribeDomainsRequest, ::AWS::CloudSearch::DescribeDomainsResponse,
      errors: [BaseException, InternalException]

    # Gets the expressions configured for the search domain. Can be limited
    # to specific expressions by name. By default, shows all expressions and
    # includes any pending changes to the configuration. Set the `Deployed`
    # option to `true` to show the active configuration and exclude pending
    # changes. For more information, see [Configuring
    # Expressions](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-expressions.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation describe_expressions, "DescribeExpressions", ::AWS::CloudSearch::DescribeExpressionsRequest, ::AWS::CloudSearch::DescribeExpressionsResponse,
      errors: [BaseException, InternalException, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}]

    # Gets information about the index fields configured for the search
    # domain. Can be limited to specific fields by name. By default, shows
    # all fields and includes any pending changes to the configuration. Set
    # the `Deployed` option to `true` to show the active configuration and
    # exclude pending changes. For more information, see [Getting Domain
    # Information](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/getting-domain-info.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation describe_index_fields, "DescribeIndexFields", ::AWS::CloudSearch::DescribeIndexFieldsRequest, ::AWS::CloudSearch::DescribeIndexFieldsResponse,
      errors: [BaseException, InternalException, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}]

    # Gets the scaling parameters configured for a domain. A domain's
    # scaling parameters specify the desired search instance type and
    # replication count. For more information, see [Configuring Scaling
    # Options](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-scaling-options.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation describe_scaling_parameters, "DescribeScalingParameters", ::AWS::CloudSearch::DescribeScalingParametersRequest, ::AWS::CloudSearch::DescribeScalingParametersResponse,
      errors: [BaseException, InternalException, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}]

    # Gets information about the access policies that control access to the
    # domain's document and search endpoints. By default, shows the
    # configuration with any pending changes. Set the `Deployed` option to
    # `true` to show the active configuration and exclude pending changes.
    # For more information, see [Configuring Access for a Search
    # Domain](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-access.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation describe_service_access_policies, "DescribeServiceAccessPolicies", ::AWS::CloudSearch::DescribeServiceAccessPoliciesRequest, ::AWS::CloudSearch::DescribeServiceAccessPoliciesResponse,
      errors: [BaseException, InternalException, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}]

    # Gets the suggesters configured for a domain. A suggester enables you
    # to display possible matches before users finish typing their queries.
    # Can be limited to specific suggesters by name. By default, shows all
    # suggesters and includes any pending changes to the configuration. Set
    # the `Deployed` option to `true` to show the active configuration and
    # exclude pending changes. For more information, see [Getting Search
    # Suggestions](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/getting-suggestions.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation describe_suggesters, "DescribeSuggesters", ::AWS::CloudSearch::DescribeSuggestersRequest, ::AWS::CloudSearch::DescribeSuggestersResponse,
      errors: [BaseException, InternalException, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}]

    # Tells the search domain to start indexing its documents using the
    # latest indexing options. This operation must be invoked to activate
    # options whose OptionStatus is `RequiresIndexDocuments`.
    query_operation index_documents, "IndexDocuments", ::AWS::CloudSearch::IndexDocumentsRequest, ::AWS::CloudSearch::IndexDocumentsResponse,
      errors: [BaseException, InternalException, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Lists all search domains owned by an account.
    query_operation list_domain_names, "ListDomainNames", nil, ::AWS::CloudSearch::ListDomainNamesResponse,
      errors: [BaseException]

    # Configures the availability options for a domain. Enabling the
    # Multi-AZ option expands an Amazon CloudSearch domain to an additional
    # Availability Zone in the same Region to increase fault tolerance in
    # the event of a service disruption. Changes to the Multi-AZ option can
    # take about half an hour to become active. For more information, see
    # [Configuring Availability
    # Options](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-availability-options.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation update_availability_options, "UpdateAvailabilityOptions", ::AWS::CloudSearch::UpdateAvailabilityOptionsRequest, ::AWS::CloudSearch::UpdateAvailabilityOptionsResponse,
      errors: [BaseException, {DisabledOperationException, "DisabledAction", "DisabledOperationException"}, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Updates the domain's endpoint options, specifically whether all
    # requests to the domain must arrive over HTTPS. For more information,
    # see [Configuring Domain Endpoint
    # Options](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-domain-endpoint-options.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation update_domain_endpoint_options, "UpdateDomainEndpointOptions", ::AWS::CloudSearch::UpdateDomainEndpointOptionsRequest, ::AWS::CloudSearch::UpdateDomainEndpointOptionsResponse,
      errors: [BaseException, {DisabledOperationException, "DisabledAction", "DisabledOperationException"}, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Configures scaling parameters for a domain. A domain's scaling
    # parameters specify the desired search instance type and replication
    # count. Amazon CloudSearch will still automatically scale your domain
    # based on the volume of data and traffic, but not below the desired
    # instance type and replication count. If the Multi-AZ option is
    # enabled, these values control the resources used per Availability
    # Zone. For more information, see [Configuring Scaling
    # Options](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-scaling-options.html)
    # in the *Amazon CloudSearch Developer Guide*.
    query_operation update_scaling_parameters, "UpdateScalingParameters", ::AWS::CloudSearch::UpdateScalingParametersRequest, ::AWS::CloudSearch::UpdateScalingParametersResponse,
      errors: [BaseException, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    # Configures the access rules that control access to the domain's
    # document and search endpoints. For more information, see [Configuring
    # Access for an Amazon CloudSearch
    # Domain](http://docs.aws.amazon.com/cloudsearch/latest/developerguide/configuring-access.html).
    query_operation update_service_access_policies, "UpdateServiceAccessPolicies", ::AWS::CloudSearch::UpdateServiceAccessPoliciesRequest, ::AWS::CloudSearch::UpdateServiceAccessPoliciesResponse,
      errors: [BaseException, InternalException, {InvalidTypeException, "InvalidType", "InvalidTypeException"}, {LimitExceededException, "LimitExceeded", "LimitExceededException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, ValidationException]

    OPERATIONS = {
      {name: :build_suggesters, input: BuildSuggestersRequest, output: BuildSuggestersResponse, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :define_analysis_scheme, input: DefineAnalysisSchemeRequest, output: DefineAnalysisSchemeResponse, kind: :request},
      {name: :define_expression, input: DefineExpressionRequest, output: DefineExpressionResponse, kind: :request},
      {name: :define_index_field, input: DefineIndexFieldRequest, output: DefineIndexFieldResponse, kind: :request},
      {name: :define_suggester, input: DefineSuggesterRequest, output: DefineSuggesterResponse, kind: :request},
      {name: :delete_analysis_scheme, input: DeleteAnalysisSchemeRequest, output: DeleteAnalysisSchemeResponse, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: DeleteDomainResponse, kind: :request},
      {name: :delete_expression, input: DeleteExpressionRequest, output: DeleteExpressionResponse, kind: :request},
      {name: :delete_index_field, input: DeleteIndexFieldRequest, output: DeleteIndexFieldResponse, kind: :request},
      {name: :delete_suggester, input: DeleteSuggesterRequest, output: DeleteSuggesterResponse, kind: :request},
      {name: :describe_analysis_schemes, input: DescribeAnalysisSchemesRequest, output: DescribeAnalysisSchemesResponse, kind: :request},
      {name: :describe_availability_options, input: DescribeAvailabilityOptionsRequest, output: DescribeAvailabilityOptionsResponse, kind: :request},
      {name: :describe_domain_endpoint_options, input: DescribeDomainEndpointOptionsRequest, output: DescribeDomainEndpointOptionsResponse, kind: :request},
      {name: :describe_domains, input: DescribeDomainsRequest, output: DescribeDomainsResponse, kind: :request},
      {name: :describe_expressions, input: DescribeExpressionsRequest, output: DescribeExpressionsResponse, kind: :request},
      {name: :describe_index_fields, input: DescribeIndexFieldsRequest, output: DescribeIndexFieldsResponse, kind: :request},
      {name: :describe_scaling_parameters, input: DescribeScalingParametersRequest, output: DescribeScalingParametersResponse, kind: :request},
      {name: :describe_service_access_policies, input: DescribeServiceAccessPoliciesRequest, output: DescribeServiceAccessPoliciesResponse, kind: :request},
      {name: :describe_suggesters, input: DescribeSuggestersRequest, output: DescribeSuggestersResponse, kind: :request},
      {name: :index_documents, input: IndexDocumentsRequest, output: IndexDocumentsResponse, kind: :request},
      {name: :list_domain_names, input: ::Nil, output: ListDomainNamesResponse, kind: :unit_input},
      {name: :update_availability_options, input: UpdateAvailabilityOptionsRequest, output: UpdateAvailabilityOptionsResponse, kind: :request},
      {name: :update_domain_endpoint_options, input: UpdateDomainEndpointOptionsRequest, output: UpdateDomainEndpointOptionsResponse, kind: :request},
      {name: :update_scaling_parameters, input: UpdateScalingParametersRequest, output: UpdateScalingParametersResponse, kind: :request},
      {name: :update_service_access_policies, input: UpdateServiceAccessPoliciesRequest, output: UpdateServiceAccessPoliciesResponse, kind: :request},
    }
  end
end
