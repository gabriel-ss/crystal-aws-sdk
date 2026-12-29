require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Kendra
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSKendraFrontendService", "kendra", "1.1", config, sdk_id: "kendra")
    end

    # Grants users or groups in your IAM Identity Center identity source
    # access to your Amazon Kendra experience. You can create an Amazon
    # Kendra experience such as a search application. For more information
    # on creating a search application experience, see [Building a search
    # experience with no
    # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
    json_operation associate_entities_to_experience, "AssociateEntitiesToExperience", ::AWS::Kendra::AssociateEntitiesToExperienceRequest, ::AWS::Kendra::AssociateEntitiesToExperienceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceAlreadyExistException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Defines the specific permissions of users or groups in your IAM
    # Identity Center identity source with access to your Amazon Kendra
    # experience. You can create an Amazon Kendra experience such as a
    # search application. For more information on creating a search
    # application experience, see [Building a search experience with no
    # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
    json_operation associate_personas_to_entities, "AssociatePersonasToEntities", ::AWS::Kendra::AssociatePersonasToEntitiesRequest, ::AWS::Kendra::AssociatePersonasToEntitiesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceAlreadyExistException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes one or more documents from an index. The documents must have
    # been added with the `BatchPutDocument` API.
    #
    # The documents are deleted asynchronously. You can see the progress of
    # the deletion by using Amazon Web Services CloudWatch. Any error
    # messages related to the processing of the batch are sent to your
    # Amazon Web Services CloudWatch log. You can also use the
    # `BatchGetDocumentStatus` API to monitor the progress of deleting your
    # documents.
    #
    # Deleting documents from an index using `BatchDeleteDocument` could
    # take up to an hour or more, depending on the number of documents you
    # want to delete.
    json_operation batch_delete_document, "BatchDeleteDocument", ::AWS::Kendra::BatchDeleteDocumentRequest, ::AWS::Kendra::BatchDeleteDocumentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes one or more sets of featured results. Features results are
    # placed above all other results for certain queries. If there's an
    # exact match of a query, then one or more specific documents are
    # featured in the search results.
    json_operation batch_delete_featured_results_set, "BatchDeleteFeaturedResultsSet", ::AWS::Kendra::BatchDeleteFeaturedResultsSetRequest, ::AWS::Kendra::BatchDeleteFeaturedResultsSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the indexing status for one or more documents submitted with
    # the
    # [BatchPutDocument](https://docs.aws.amazon.com/kendra/latest/dg/API_BatchPutDocument.html)
    # API.
    #
    # When you use the `BatchPutDocument` API, documents are indexed
    # asynchronously. You can use the `BatchGetDocumentStatus` API to get
    # the current status of a list of documents so that you can determine if
    # they have been successfully indexed.
    #
    # You can also use the `BatchGetDocumentStatus` API to check the status
    # of the
    # [BatchDeleteDocument](https://docs.aws.amazon.com/kendra/latest/dg/API_BatchDeleteDocument.html)
    # API. When a document is deleted from the index, Amazon Kendra returns
    # `NOT_FOUND` as the status.
    json_operation batch_get_document_status, "BatchGetDocumentStatus", ::AWS::Kendra::BatchGetDocumentStatusRequest, ::AWS::Kendra::BatchGetDocumentStatusResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds one or more documents to an index.
    #
    # The `BatchPutDocument` API enables you to ingest inline documents or a
    # set of documents stored in an Amazon S3 bucket. Use this API to ingest
    # your text and unstructured text into an index, add custom attributes
    # to the documents, and to attach an access control list to the
    # documents added to the index.
    #
    # The documents are indexed asynchronously. You can see the progress of
    # the batch using Amazon Web Services CloudWatch. Any error messages
    # related to processing the batch are sent to your Amazon Web Services
    # CloudWatch log. You can also use the `BatchGetDocumentStatus` API to
    # monitor the progress of indexing your documents.
    #
    # For an example of ingesting inline documents using Python and Java
    # SDKs, see [Adding files directly to an
    # index](https://docs.aws.amazon.com/kendra/latest/dg/in-adding-binary-doc.html).
    json_operation batch_put_document, "BatchPutDocument", ::AWS::Kendra::BatchPutDocumentRequest, ::AWS::Kendra::BatchPutDocumentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Clears existing query suggestions from an index.
    #
    # This deletes existing suggestions only, not the queries in the query
    # log. After you clear suggestions, Amazon Kendra learns new suggestions
    # based on new queries added to the query log from the time you cleared
    # suggestions. If you do not see any new suggestions, then please allow
    # Amazon Kendra to collect enough queries to learn new suggestions.
    #
    # `ClearQuerySuggestions` is currently not supported in the Amazon Web
    # Services GovCloud (US-West) region.
    json_operation clear_query_suggestions, "ClearQuerySuggestions", ::AWS::Kendra::ClearQuerySuggestionsRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an access configuration for your documents. This includes user
    # and group access information for your documents. This is useful for
    # user context filtering, where search results are filtered based on the
    # user or their group access to documents.
    #
    # You can use this to re-configure your existing document level access
    # control without indexing all of your documents again. For example,
    # your index contains top-secret company documents that only certain
    # employees or users should access. One of these users leaves the
    # company or switches to a team that should be blocked from accessing
    # top-secret documents. The user still has access to top-secret
    # documents because the user had access when your documents were
    # previously indexed. You can create a specific access control
    # configuration for the user with deny access. You can later update the
    # access control configuration to allow access if the user returns to
    # the company and re-joins the 'top-secret' team. You can re-configure
    # access control for your documents as circumstances change.
    #
    # To apply your access control configuration to certain documents, you
    # call the
    # [BatchPutDocument](https://docs.aws.amazon.com/kendra/latest/dg/API_BatchPutDocument.html)
    # API with the `AccessControlConfigurationId` included in the
    # [Document](https://docs.aws.amazon.com/kendra/latest/dg/API_Document.html)
    # object. If you use an S3 bucket as a data source, you update the
    # `.metadata.json` with the `AccessControlConfigurationId` and
    # synchronize your data source. Amazon Kendra currently only supports
    # access control configuration for S3 data sources and documents indexed
    # using the `BatchPutDocument` API.
    #
    # **Important:**
    #
    # You can't configure access control using
    # `CreateAccessControlConfiguration` for an Amazon Kendra Gen AI
    # Enterprise Edition index. Amazon Kendra will return a
    # `ValidationException` error for a `Gen_AI_ENTERPRISE_EDITION` index.
    json_operation create_access_control_configuration, "CreateAccessControlConfiguration", ::AWS::Kendra::CreateAccessControlConfigurationRequest, ::AWS::Kendra::CreateAccessControlConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a data source connector that you want to use with an Amazon
    # Kendra index.
    #
    # You specify a name, data source connector type and description for
    # your data source. You also specify configuration information for the
    # data source connector.
    #
    # `CreateDataSource` is a synchronous operation. The operation returns
    # 200 if the data source was successfully created. Otherwise, an
    # exception is raised.
    #
    # For an example of creating an index and data source using the Python
    # SDK, see [Getting started with Python
    # SDK](https://docs.aws.amazon.com/kendra/latest/dg/gs-python.html). For
    # an example of creating an index and data source using the Java SDK,
    # see [Getting started with Java
    # SDK](https://docs.aws.amazon.com/kendra/latest/dg/gs-java.html).
    json_operation create_data_source, "CreateDataSource", ::AWS::Kendra::CreateDataSourceRequest, ::AWS::Kendra::CreateDataSourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceAlreadyExistException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates an Amazon Kendra experience such as a search application. For
    # more information on creating a search application experience,
    # including using the Python and Java SDKs, see [Building a search
    # experience with no
    # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
    json_operation create_experience, "CreateExperience", ::AWS::Kendra::CreateExperienceRequest, ::AWS::Kendra::CreateExperienceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a set of frequently ask questions (FAQs) using a specified FAQ
    # file stored in an Amazon S3 bucket.
    #
    # Adding FAQs to an index is an asynchronous operation.
    #
    # For an example of adding an FAQ to an index using Python and Java
    # SDKs, see [Using your FAQ
    # file](https://docs.aws.amazon.com/kendra/latest/dg/in-creating-faq.html#using-faq-file).
    json_operation create_faq, "CreateFaq", ::AWS::Kendra::CreateFaqRequest, ::AWS::Kendra::CreateFaqResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a set of featured results to display at the top of the search
    # results page. Featured results are placed above all other results for
    # certain queries. You map specific queries to specific documents for
    # featuring in the results. If a query contains an exact match, then one
    # or more specific documents are featured in the search results.
    #
    # You can create up to 50 sets of featured results per index. You can
    # request to increase this limit by contacting
    # [Support](http://aws.amazon.com/contact-us/).
    json_operation create_featured_results_set, "CreateFeaturedResultsSet", ::AWS::Kendra::CreateFeaturedResultsSetRequest, ::AWS::Kendra::CreateFeaturedResultsSetResponse,
      errors: [AccessDeniedException, ConflictException, FeaturedResultsConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an Amazon Kendra index. Index creation is an asynchronous API.
    # To determine if index creation has completed, check the `Status` field
    # returned from a call to `DescribeIndex`. The `Status` field is set to
    # `ACTIVE` when the index is ready to use.
    #
    # Once the index is active, you can index your documents using the
    # `BatchPutDocument` API or using one of the supported [data
    # sources](https://docs.aws.amazon.com/kendra/latest/dg/data-sources.html).
    #
    # For an example of creating an index and data source using the Python
    # SDK, see [Getting started with Python
    # SDK](https://docs.aws.amazon.com/kendra/latest/dg/gs-python.html). For
    # an example of creating an index and data source using the Java SDK,
    # see [Getting started with Java
    # SDK](https://docs.aws.amazon.com/kendra/latest/dg/gs-java.html).
    json_operation create_index, "CreateIndex", ::AWS::Kendra::CreateIndexRequest, ::AWS::Kendra::CreateIndexResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceAlreadyExistException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a block list to exlcude certain queries from suggestions.
    #
    # Any query that contains words or phrases specified in the block list
    # is blocked or filtered out from being shown as a suggestion.
    #
    # You need to provide the file location of your block list text file in
    # your S3 bucket. In your text file, enter each block word or phrase on
    # a separate line.
    #
    # For information on the current quota limits for block lists, see
    # [Quotas for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html).
    #
    # `CreateQuerySuggestionsBlockList` is currently not supported in the
    # Amazon Web Services GovCloud (US-West) region.
    #
    # For an example of creating a block list for query suggestions using
    # the Python SDK, see [Query suggestions block
    # list](https://docs.aws.amazon.com/kendra/latest/dg/query-suggestions.html#query-suggestions-blocklist).
    json_operation create_query_suggestions_block_list, "CreateQuerySuggestionsBlockList", ::AWS::Kendra::CreateQuerySuggestionsBlockListRequest, ::AWS::Kendra::CreateQuerySuggestionsBlockListResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a thesaurus for an index. The thesaurus contains a list of
    # synonyms in Solr format.
    #
    # For an example of adding a thesaurus file to an index, see [Adding
    # custom synonyms to an
    # index](https://docs.aws.amazon.com/kendra/latest/dg/index-synonyms-adding-thesaurus-file.html).
    json_operation create_thesaurus, "CreateThesaurus", ::AWS::Kendra::CreateThesaurusRequest, ::AWS::Kendra::CreateThesaurusResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an access control configuration that you created for your
    # documents in an index. This includes user and group access information
    # for your documents. This is useful for user context filtering, where
    # search results are filtered based on the user or their group access to
    # documents.
    json_operation delete_access_control_configuration, "DeleteAccessControlConfiguration", ::AWS::Kendra::DeleteAccessControlConfigurationRequest, ::AWS::Kendra::DeleteAccessControlConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Kendra data source connector. An exception is not
    # thrown if the data source is already being deleted. While the data
    # source is being deleted, the `Status` field returned by a call to the
    # `DescribeDataSource` API is set to `DELETING`. For more information,
    # see [Deleting Data
    # Sources](https://docs.aws.amazon.com/kendra/latest/dg/delete-data-source.html).
    #
    # Deleting an entire data source or re-syncing your index after deleting
    # specific documents from a data source could take up to an hour or
    # more, depending on the number of documents you want to delete.
    json_operation delete_data_source, "DeleteDataSource", ::AWS::Kendra::DeleteDataSourceRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes your Amazon Kendra experience such as a search application.
    # For more information on creating a search application experience, see
    # [Building a search experience with no
    # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
    json_operation delete_experience, "DeleteExperience", ::AWS::Kendra::DeleteExperienceRequest, ::AWS::Kendra::DeleteExperienceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes a FAQ from an index.
    json_operation delete_faq, "DeleteFaq", ::AWS::Kendra::DeleteFaqRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Kendra index. An exception is not thrown if the
    # index is already being deleted. While the index is being deleted, the
    # `Status` field returned by a call to the `DescribeIndex` API is set to
    # `DELETING`.
    json_operation delete_index, "DeleteIndex", ::AWS::Kendra::DeleteIndexRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a group so that all users that belong to the group can no
    # longer access documents only available to that group.
    #
    # For example, after deleting the group "Summer Interns", all interns
    # who belonged to that group no longer see intern-only documents in
    # their search results.
    #
    # If you want to delete or replace users or sub groups of a group, you
    # need to use the `PutPrincipalMapping` operation. For example, if a
    # user in the group "Engineering" leaves the engineering team and
    # another user takes their place, you provide an updated list of users
    # or sub groups that belong to the "Engineering" group when calling
    # `PutPrincipalMapping`. You can update your internal list of users or
    # sub groups and input this list when calling `PutPrincipalMapping`.
    #
    # `DeletePrincipalMapping` is currently not supported in the Amazon Web
    # Services GovCloud (US-West) region.
    json_operation delete_principal_mapping, "DeletePrincipalMapping", ::AWS::Kendra::DeletePrincipalMappingRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a block list used for query suggestions for an index.
    #
    # A deleted block list might not take effect right away. Amazon Kendra
    # needs to refresh the entire suggestions list to add back the queries
    # that were previously blocked.
    #
    # `DeleteQuerySuggestionsBlockList` is currently not supported in the
    # Amazon Web Services GovCloud (US-West) region.
    json_operation delete_query_suggestions_block_list, "DeleteQuerySuggestionsBlockList", ::AWS::Kendra::DeleteQuerySuggestionsBlockListRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an Amazon Kendra thesaurus.
    json_operation delete_thesaurus, "DeleteThesaurus", ::AWS::Kendra::DeleteThesaurusRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about an access control configuration that you
    # created for your documents in an index. This includes user and group
    # access information for your documents. This is useful for user context
    # filtering, where search results are filtered based on the user or
    # their group access to documents.
    json_operation describe_access_control_configuration, "DescribeAccessControlConfiguration", ::AWS::Kendra::DescribeAccessControlConfigurationRequest, ::AWS::Kendra::DescribeAccessControlConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about an Amazon Kendra data source connector.
    json_operation describe_data_source, "DescribeDataSource", ::AWS::Kendra::DescribeDataSourceRequest, ::AWS::Kendra::DescribeDataSourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about your Amazon Kendra experience such as a search
    # application. For more information on creating a search application
    # experience, see [Building a search experience with no
    # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
    json_operation describe_experience, "DescribeExperience", ::AWS::Kendra::DescribeExperienceRequest, ::AWS::Kendra::DescribeExperienceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a FAQ.
    json_operation describe_faq, "DescribeFaq", ::AWS::Kendra::DescribeFaqRequest, ::AWS::Kendra::DescribeFaqResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a set of featured results. Features results are
    # placed above all other results for certain queries. If there's an
    # exact match of a query, then one or more specific documents are
    # featured in the search results.
    json_operation describe_featured_results_set, "DescribeFeaturedResultsSet", ::AWS::Kendra::DescribeFeaturedResultsSetRequest, ::AWS::Kendra::DescribeFeaturedResultsSetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about an Amazon Kendra index.
    json_operation describe_index, "DescribeIndex", ::AWS::Kendra::DescribeIndexRequest, ::AWS::Kendra::DescribeIndexResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Describes the processing of `PUT` and `DELETE` actions for mapping
    # users to their groups. This includes information on the status of
    # actions currently processing or yet to be processed, when actions were
    # last updated, when actions were received by Amazon Kendra, the latest
    # action that should process and apply after other actions, and useful
    # error messages if an action could not be processed.
    #
    # `DescribePrincipalMapping` is currently not supported in the Amazon
    # Web Services GovCloud (US-West) region.
    json_operation describe_principal_mapping, "DescribePrincipalMapping", ::AWS::Kendra::DescribePrincipalMappingRequest, ::AWS::Kendra::DescribePrincipalMappingResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a block list used for query suggestions for an
    # index.
    #
    # This is used to check the current settings that are applied to a block
    # list.
    #
    # `DescribeQuerySuggestionsBlockList` is currently not supported in the
    # Amazon Web Services GovCloud (US-West) region.
    json_operation describe_query_suggestions_block_list, "DescribeQuerySuggestionsBlockList", ::AWS::Kendra::DescribeQuerySuggestionsBlockListRequest, ::AWS::Kendra::DescribeQuerySuggestionsBlockListResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information on the settings of query suggestions for an index.
    #
    # This is used to check the current settings applied to query
    # suggestions.
    #
    # `DescribeQuerySuggestionsConfig` is currently not supported in the
    # Amazon Web Services GovCloud (US-West) region.
    json_operation describe_query_suggestions_config, "DescribeQuerySuggestionsConfig", ::AWS::Kendra::DescribeQuerySuggestionsConfigRequest, ::AWS::Kendra::DescribeQuerySuggestionsConfigResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about an Amazon Kendra thesaurus.
    json_operation describe_thesaurus, "DescribeThesaurus", ::AWS::Kendra::DescribeThesaurusRequest, ::AWS::Kendra::DescribeThesaurusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Prevents users or groups in your IAM Identity Center identity source
    # from accessing your Amazon Kendra experience. You can create an Amazon
    # Kendra experience such as a search application. For more information
    # on creating a search application experience, see [Building a search
    # experience with no
    # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
    json_operation disassociate_entities_from_experience, "DisassociateEntitiesFromExperience", ::AWS::Kendra::DisassociateEntitiesFromExperienceRequest, ::AWS::Kendra::DisassociateEntitiesFromExperienceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes the specific permissions of users or groups in your IAM
    # Identity Center identity source with access to your Amazon Kendra
    # experience. You can create an Amazon Kendra experience such as a
    # search application. For more information on creating a search
    # application experience, see [Building a search experience with no
    # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
    json_operation disassociate_personas_from_entities, "DisassociatePersonasFromEntities", ::AWS::Kendra::DisassociatePersonasFromEntitiesRequest, ::AWS::Kendra::DisassociatePersonasFromEntitiesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Fetches the queries that are suggested to your users.
    #
    # `GetQuerySuggestions` is currently not supported in the Amazon Web
    # Services GovCloud (US-West) region.
    json_operation get_query_suggestions, "GetQuerySuggestions", ::AWS::Kendra::GetQuerySuggestionsRequest, ::AWS::Kendra::GetQuerySuggestionsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves search metrics data. The data provides a snapshot of how
    # your users interact with your search application and how effective the
    # application is.
    json_operation get_snapshots, "GetSnapshots", ::AWS::Kendra::GetSnapshotsRequest, ::AWS::Kendra::GetSnapshotsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Lists one or more access control configurations for an index. This
    # includes user and group access information for your documents. This is
    # useful for user context filtering, where search results are filtered
    # based on the user or their group access to documents.
    json_operation list_access_control_configurations, "ListAccessControlConfigurations", ::AWS::Kendra::ListAccessControlConfigurationsRequest, ::AWS::Kendra::ListAccessControlConfigurationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the data source connectors that you have created.
    json_operation list_data_sources, "ListDataSources", ::AWS::Kendra::ListDataSourcesRequest, ::AWS::Kendra::ListDataSourcesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets statistics about synchronizing a data source connector.
    json_operation list_data_source_sync_jobs, "ListDataSourceSyncJobs", ::AWS::Kendra::ListDataSourceSyncJobsRequest, ::AWS::Kendra::ListDataSourceSyncJobsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists specific permissions of users and groups with access to your
    # Amazon Kendra experience.
    json_operation list_entity_personas, "ListEntityPersonas", ::AWS::Kendra::ListEntityPersonasRequest, ::AWS::Kendra::ListEntityPersonasResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists users or groups in your IAM Identity Center identity source that
    # are granted access to your Amazon Kendra experience. You can create an
    # Amazon Kendra experience such as a search application. For more
    # information on creating a search application experience, see [Building
    # a search experience with no
    # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
    json_operation list_experience_entities, "ListExperienceEntities", ::AWS::Kendra::ListExperienceEntitiesRequest, ::AWS::Kendra::ListExperienceEntitiesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists one or more Amazon Kendra experiences. You can create an Amazon
    # Kendra experience such as a search application. For more information
    # on creating a search application experience, see [Building a search
    # experience with no
    # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
    json_operation list_experiences, "ListExperiences", ::AWS::Kendra::ListExperiencesRequest, ::AWS::Kendra::ListExperiencesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a list of FAQs associated with an index.
    json_operation list_faqs, "ListFaqs", ::AWS::Kendra::ListFaqsRequest, ::AWS::Kendra::ListFaqsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all your sets of featured results for a given index. Features
    # results are placed above all other results for certain queries. If
    # there's an exact match of a query, then one or more specific documents
    # are featured in the search results.
    json_operation list_featured_results_sets, "ListFeaturedResultsSets", ::AWS::Kendra::ListFeaturedResultsSetsRequest, ::AWS::Kendra::ListFeaturedResultsSetsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Provides a list of groups that are mapped to users before a given
    # ordering or timestamp identifier.
    #
    # `ListGroupsOlderThanOrderingId` is currently not supported in the
    # Amazon Web Services GovCloud (US-West) region.
    json_operation list_groups_older_than_ordering_id, "ListGroupsOlderThanOrderingId", ::AWS::Kendra::ListGroupsOlderThanOrderingIdRequest, ::AWS::Kendra::ListGroupsOlderThanOrderingIdResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the Amazon Kendra indexes that you created.
    json_operation list_indices, "ListIndices", ::AWS::Kendra::ListIndicesRequest, ::AWS::Kendra::ListIndicesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the block lists used for query suggestions for an index.
    #
    # For information on the current quota limits for block lists, see
    # [Quotas for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html).
    #
    # `ListQuerySuggestionsBlockLists` is currently not supported in the
    # Amazon Web Services GovCloud (US-West) region.
    json_operation list_query_suggestions_block_lists, "ListQuerySuggestionsBlockLists", ::AWS::Kendra::ListQuerySuggestionsBlockListsRequest, ::AWS::Kendra::ListQuerySuggestionsBlockListsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a list of tags associated with a resource. Indexes, FAQs, data
    # sources, and other resources can have tags associated with them.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Kendra::ListTagsForResourceRequest, ::AWS::Kendra::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceUnavailableException, ThrottlingException, ValidationException]

    # Lists the thesauri for an index.
    json_operation list_thesauri, "ListThesauri", ::AWS::Kendra::ListThesauriRequest, ::AWS::Kendra::ListThesauriResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Maps users to their groups so that you only need to provide the user
    # ID when you issue the query.
    #
    # You can also map sub groups to groups. For example, the group "Company
    # Intellectual Property Teams" includes sub groups "Research" and
    # "Engineering". These sub groups include their own list of users or
    # people who work in these teams. Only users who work in research and
    # engineering, and therefore belong in the intellectual property group,
    # can see top-secret company documents in their search results.
    #
    # This is useful for user context filtering, where search results are
    # filtered based on the user or their group access to documents. For
    # more information, see [Filtering on user
    # context](https://docs.aws.amazon.com/kendra/latest/dg/user-context-filter.html).
    #
    # If more than five `PUT` actions for a group are currently processing,
    # a validation exception is thrown.
    json_operation put_principal_mapping, "PutPrincipalMapping", ::AWS::Kendra::PutPrincipalMappingRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Searches an index given an input query.
    #
    # **Note:**
    #
    # If you are working with large language models (LLMs) or implementing
    # retrieval augmented generation (RAG) systems, you can use Amazon
    # Kendra's
    # [Retrieve](https://docs.aws.amazon.com/kendra/latest/APIReference/API_Retrieve.html)
    # API, which can return longer semantically relevant passages. We
    # recommend using the `Retrieve` API instead of filing a service limit
    # increase to increase the `Query` API document excerpt length.
    #
    # You can configure boosting or relevance tuning at the query level to
    # override boosting at the index level, filter based on document
    # fields/attributes and faceted search, and filter based on the user or
    # their group access to documents. You can also include certain fields
    # in the response that might provide useful additional information.
    #
    # A query response contains three types of results.
    #
    # - Relevant suggested answers. The answers can be either a text excerpt
    #   or table excerpt. The answer can be highlighted in the excerpt.
    # - Matching FAQs or questions-answer from your FAQ file.
    # - Relevant documents. This result type includes an excerpt of the
    #   document with the document title. The searched terms can be
    #   highlighted in the excerpt.
    #
    # You can specify that the query return only one type of result using
    # the `QueryResultTypeFilter` parameter. Each query returns the 100 most
    # relevant results. If you filter result type to only question-answers,
    # a maximum of four results are returned. If you filter result type to
    # only answers, a maximum of three results are returned.
    #
    # **Important:**
    #
    # If you're using an Amazon Kendra Gen AI Enterprise Edition index, you
    # can only use `ATTRIBUTE_FILTER` to filter search results by user
    # context. If you're using an Amazon Kendra Gen AI Enterprise Edition
    # index and you try to use `USER_TOKEN` to configure user context
    # policy, Amazon Kendra returns a `ValidationException` error.
    json_operation query, "Query", ::AWS::Kendra::QueryRequest, ::AWS::Kendra::QueryResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Retrieves relevant passages or text excerpts given an input query.
    #
    # This API is similar to the
    # [Query](https://docs.aws.amazon.com/kendra/latest/APIReference/API_Query.html)
    # API. However, by default, the `Query` API only returns excerpt
    # passages of up to 100 token words. With the `Retrieve` API, you can
    # retrieve longer passages of up to 200 token words and up to 100
    # semantically relevant passages. This doesn't include question-answer
    # or FAQ type responses from your index. The passages are text excerpts
    # that can be semantically extracted from multiple documents and
    # multiple parts of the same document. If in extreme cases your
    # documents produce zero passages using the `Retrieve` API, you can
    # alternatively use the `Query` API and its types of responses.
    #
    # You can also do the following:
    #
    # - Override boosting at the index level
    # - Filter based on document fields or attributes
    # - Filter based on the user or their group access to documents
    # - View the confidence score bucket for a retrieved passage result. The
    #   confidence bucket provides a relative ranking that indicates how
    #   confident Amazon Kendra is that the response is relevant to the
    #   query. Confidence score buckets are currently available only for
    #   English.
    #
    # You can also include certain fields in the response that might provide
    # useful additional information.
    #
    # The `Retrieve` API shares the number of [query capacity
    # units](https://docs.aws.amazon.com/kendra/latest/APIReference/API_CapacityUnitsConfiguration.html)
    # that you set for your index. For more information on what's included
    # in a single capacity unit and the default base capacity for an index,
    # see [Adjusting
    # capacity](https://docs.aws.amazon.com/kendra/latest/dg/adjusting-capacity.html).
    #
    # **Important:**
    #
    # If you're using an Amazon Kendra Gen AI Enterprise Edition index, you
    # can only use `ATTRIBUTE_FILTER` to filter search results by user
    # context. If you're using an Amazon Kendra Gen AI Enterprise Edition
    # index and you try to use `USER_TOKEN` to configure user context
    # policy, Amazon Kendra returns a `ValidationException` error.
    json_operation retrieve, "Retrieve", ::AWS::Kendra::RetrieveRequest, ::AWS::Kendra::RetrieveResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts a synchronization job for a data source connector. If a
    # synchronization job is already in progress, Amazon Kendra returns a
    # `ResourceInUseException` exception.
    #
    # Re-syncing your data source with your index after modifying, adding,
    # or deleting documents from your data source respository could take up
    # to an hour or more, depending on the number of documents to sync.
    json_operation start_data_source_sync_job, "StartDataSourceSyncJob", ::AWS::Kendra::StartDataSourceSyncJobRequest, ::AWS::Kendra::StartDataSourceSyncJobResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceInUseException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Stops a synchronization job that is currently running. You can't stop
    # a scheduled synchronization job.
    json_operation stop_data_source_sync_job, "StopDataSourceSyncJob", ::AWS::Kendra::StopDataSourceSyncJobRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Enables you to provide feedback to Amazon Kendra to improve the
    # performance of your index.
    #
    # `SubmitFeedback` is currently not supported in the Amazon Web Services
    # GovCloud (US-West) region.
    json_operation submit_feedback, "SubmitFeedback", ::AWS::Kendra::SubmitFeedbackRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ResourceUnavailableException, ThrottlingException, ValidationException]

    # Adds the specified tag to the specified index, FAQ, data source, or
    # other resource. If the tag already exists, the existing value is
    # replaced with the new value.
    json_operation tag_resource, "TagResource", ::AWS::Kendra::TagResourceRequest, ::AWS::Kendra::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceUnavailableException, ThrottlingException, ValidationException]

    # Removes a tag from an index, FAQ, data source, or other resource.
    json_operation untag_resource, "UntagResource", ::AWS::Kendra::UntagResourceRequest, ::AWS::Kendra::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceUnavailableException, ThrottlingException, ValidationException]

    # Updates an access control configuration for your documents in an
    # index. This includes user and group access information for your
    # documents. This is useful for user context filtering, where search
    # results are filtered based on the user or their group access to
    # documents.
    #
    # You can update an access control configuration you created without
    # indexing all of your documents again. For example, your index contains
    # top-secret company documents that only certain employees or users
    # should access. You created an 'allow' access control configuration for
    # one user who recently joined the 'top-secret' team, switching from a
    # team with 'deny' access to top-secret documents. However, the user
    # suddenly returns to their previous team and should no longer have
    # access to top secret documents. You can update the access control
    # configuration to re-configure access control for your documents as
    # circumstances change.
    #
    # You call the
    # [BatchPutDocument](https://docs.aws.amazon.com/kendra/latest/dg/API_BatchPutDocument.html)
    # API to apply the updated access control configuration, with the
    # `AccessControlConfigurationId` included in the
    # [Document](https://docs.aws.amazon.com/kendra/latest/dg/API_Document.html)
    # object. If you use an S3 bucket as a data source, you synchronize your
    # data source to apply the `AccessControlConfigurationId` in the
    # `.metadata.json` file. Amazon Kendra currently only supports access
    # control configuration for S3 data sources and documents indexed using
    # the `BatchPutDocument` API.
    #
    # **Important:**
    #
    # You can't configure access control using
    # `CreateAccessControlConfiguration` for an Amazon Kendra Gen AI
    # Enterprise Edition index. Amazon Kendra will return a
    # `ValidationException` error for a `Gen_AI_ENTERPRISE_EDITION` index.
    json_operation update_access_control_configuration, "UpdateAccessControlConfiguration", ::AWS::Kendra::UpdateAccessControlConfigurationRequest, ::AWS::Kendra::UpdateAccessControlConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates an Amazon Kendra data source connector.
    json_operation update_data_source, "UpdateDataSource", ::AWS::Kendra::UpdateDataSourceRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates your Amazon Kendra experience such as a search application.
    # For more information on creating a search application experience, see
    # [Building a search experience with no
    # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
    json_operation update_experience, "UpdateExperience", ::AWS::Kendra::UpdateExperienceRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a set of featured results. Features results are placed above
    # all other results for certain queries. You map specific queries to
    # specific documents for featuring in the results. If a query contains
    # an exact match of a query, then one or more specific documents are
    # featured in the search results.
    json_operation update_featured_results_set, "UpdateFeaturedResultsSet", ::AWS::Kendra::UpdateFeaturedResultsSetRequest, ::AWS::Kendra::UpdateFeaturedResultsSetResponse,
      errors: [AccessDeniedException, FeaturedResultsConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an Amazon Kendra index.
    json_operation update_index, "UpdateIndex", ::AWS::Kendra::UpdateIndexRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates a block list used for query suggestions for an index.
    #
    # Updates to a block list might not take effect right away. Amazon
    # Kendra needs to refresh the entire suggestions list to apply any
    # updates to the block list. Other changes not related to the block list
    # apply immediately.
    #
    # If a block list is updating, then you need to wait for the first
    # update to finish before submitting another update.
    #
    # Amazon Kendra supports partial updates, so you only need to provide
    # the fields you want to update.
    #
    # `UpdateQuerySuggestionsBlockList` is currently not supported in the
    # Amazon Web Services GovCloud (US-West) region.
    json_operation update_query_suggestions_block_list, "UpdateQuerySuggestionsBlockList", ::AWS::Kendra::UpdateQuerySuggestionsBlockListRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the settings of query suggestions for an index.
    #
    # Amazon Kendra supports partial updates, so you only need to provide
    # the fields you want to update.
    #
    # If an update is currently processing, you need to wait for the update
    # to finish before making another update.
    #
    # Updates to query suggestions settings might not take effect right
    # away. The time for your updated settings to take effect depends on the
    # updates made and the number of search queries in your index.
    #
    # You can still enable/disable query suggestions at any time.
    #
    # `UpdateQuerySuggestionsConfig` is currently not supported in the
    # Amazon Web Services GovCloud (US-West) region.
    json_operation update_query_suggestions_config, "UpdateQuerySuggestionsConfig", ::AWS::Kendra::UpdateQuerySuggestionsConfigRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a thesaurus for an index.
    json_operation update_thesaurus, "UpdateThesaurus", ::AWS::Kendra::UpdateThesaurusRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_snapshots_pages(input : GetSnapshotsRequest) : ::Iterator(GetSnapshotsResponse)
      Paginators::GetSnapshots.new(self, input)
    end

    define_kwargs_overload(:get_snapshots_pages, GetSnapshotsRequest, ::Iterator(GetSnapshotsResponse))

    def list_access_control_configurations_pages(input : ListAccessControlConfigurationsRequest) : ::Iterator(ListAccessControlConfigurationsResponse)
      Paginators::ListAccessControlConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_access_control_configurations_pages, ListAccessControlConfigurationsRequest, ::Iterator(ListAccessControlConfigurationsResponse))

    def list_access_control_configurations_each_item(input : ListAccessControlConfigurationsRequest) : ::Iterator(AccessControlConfigurationSummary)
      list_access_control_configurations_pages(input).flat_map do |page|
        page.access_control_configurations || ::Array(AccessControlConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_control_configurations_each_item, ListAccessControlConfigurationsRequest, ::Iterator(AccessControlConfigurationSummary))

    def list_data_sources_pages(input : ListDataSourcesRequest) : ::Iterator(ListDataSourcesResponse)
      Paginators::ListDataSources.new(self, input)
    end

    define_kwargs_overload(:list_data_sources_pages, ListDataSourcesRequest, ::Iterator(ListDataSourcesResponse))

    def list_data_sources_each_item(input : ListDataSourcesRequest) : ::Iterator(DataSourceSummary)
      list_data_sources_pages(input).flat_map do |page|
        page.summary_items || ::Array(DataSourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_sources_each_item, ListDataSourcesRequest, ::Iterator(DataSourceSummary))

    def list_data_source_sync_jobs_pages(input : ListDataSourceSyncJobsRequest) : ::Iterator(ListDataSourceSyncJobsResponse)
      Paginators::ListDataSourceSyncJobs.new(self, input)
    end

    define_kwargs_overload(:list_data_source_sync_jobs_pages, ListDataSourceSyncJobsRequest, ::Iterator(ListDataSourceSyncJobsResponse))

    def list_data_source_sync_jobs_each_item(input : ListDataSourceSyncJobsRequest) : ::Iterator(DataSourceSyncJob)
      list_data_source_sync_jobs_pages(input).flat_map do |page|
        page.history || ::Array(DataSourceSyncJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_source_sync_jobs_each_item, ListDataSourceSyncJobsRequest, ::Iterator(DataSourceSyncJob))

    def list_entity_personas_pages(input : ListEntityPersonasRequest) : ::Iterator(ListEntityPersonasResponse)
      Paginators::ListEntityPersonas.new(self, input)
    end

    define_kwargs_overload(:list_entity_personas_pages, ListEntityPersonasRequest, ::Iterator(ListEntityPersonasResponse))

    def list_entity_personas_each_item(input : ListEntityPersonasRequest) : ::Iterator(PersonasSummary)
      list_entity_personas_pages(input).flat_map do |page|
        page.summary_items || ::Array(PersonasSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entity_personas_each_item, ListEntityPersonasRequest, ::Iterator(PersonasSummary))

    def list_experience_entities_pages(input : ListExperienceEntitiesRequest) : ::Iterator(ListExperienceEntitiesResponse)
      Paginators::ListExperienceEntities.new(self, input)
    end

    define_kwargs_overload(:list_experience_entities_pages, ListExperienceEntitiesRequest, ::Iterator(ListExperienceEntitiesResponse))

    def list_experience_entities_each_item(input : ListExperienceEntitiesRequest) : ::Iterator(ExperienceEntitiesSummary)
      list_experience_entities_pages(input).flat_map do |page|
        page.summary_items || ::Array(ExperienceEntitiesSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experience_entities_each_item, ListExperienceEntitiesRequest, ::Iterator(ExperienceEntitiesSummary))

    def list_experiences_pages(input : ListExperiencesRequest) : ::Iterator(ListExperiencesResponse)
      Paginators::ListExperiences.new(self, input)
    end

    define_kwargs_overload(:list_experiences_pages, ListExperiencesRequest, ::Iterator(ListExperiencesResponse))

    def list_experiences_each_item(input : ListExperiencesRequest) : ::Iterator(ExperiencesSummary)
      list_experiences_pages(input).flat_map do |page|
        page.summary_items || ::Array(ExperiencesSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experiences_each_item, ListExperiencesRequest, ::Iterator(ExperiencesSummary))

    def list_faqs_pages(input : ListFaqsRequest) : ::Iterator(ListFaqsResponse)
      Paginators::ListFaqs.new(self, input)
    end

    define_kwargs_overload(:list_faqs_pages, ListFaqsRequest, ::Iterator(ListFaqsResponse))

    def list_faqs_each_item(input : ListFaqsRequest) : ::Iterator(FaqSummary)
      list_faqs_pages(input).flat_map do |page|
        page.faq_summary_items || ::Array(FaqSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_faqs_each_item, ListFaqsRequest, ::Iterator(FaqSummary))

    def list_groups_older_than_ordering_id_pages(input : ListGroupsOlderThanOrderingIdRequest) : ::Iterator(ListGroupsOlderThanOrderingIdResponse)
      Paginators::ListGroupsOlderThanOrderingId.new(self, input)
    end

    define_kwargs_overload(:list_groups_older_than_ordering_id_pages, ListGroupsOlderThanOrderingIdRequest, ::Iterator(ListGroupsOlderThanOrderingIdResponse))

    def list_groups_older_than_ordering_id_each_item(input : ListGroupsOlderThanOrderingIdRequest) : ::Iterator(GroupSummary)
      list_groups_older_than_ordering_id_pages(input).flat_map do |page|
        page.groups_summaries || ::Array(GroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_older_than_ordering_id_each_item, ListGroupsOlderThanOrderingIdRequest, ::Iterator(GroupSummary))

    def list_indices_pages(input : ListIndicesRequest) : ::Iterator(ListIndicesResponse)
      Paginators::ListIndices.new(self, input)
    end

    define_kwargs_overload(:list_indices_pages, ListIndicesRequest, ::Iterator(ListIndicesResponse))

    def list_indices_each_item(input : ListIndicesRequest) : ::Iterator(IndexConfigurationSummary)
      list_indices_pages(input).flat_map do |page|
        page.index_configuration_summary_items || ::Array(IndexConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_indices_each_item, ListIndicesRequest, ::Iterator(IndexConfigurationSummary))

    def list_query_suggestions_block_lists_pages(input : ListQuerySuggestionsBlockListsRequest) : ::Iterator(ListQuerySuggestionsBlockListsResponse)
      Paginators::ListQuerySuggestionsBlockLists.new(self, input)
    end

    define_kwargs_overload(:list_query_suggestions_block_lists_pages, ListQuerySuggestionsBlockListsRequest, ::Iterator(ListQuerySuggestionsBlockListsResponse))

    def list_query_suggestions_block_lists_each_item(input : ListQuerySuggestionsBlockListsRequest) : ::Iterator(QuerySuggestionsBlockListSummary)
      list_query_suggestions_block_lists_pages(input).flat_map do |page|
        page.block_list_summary_items || ::Array(QuerySuggestionsBlockListSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_query_suggestions_block_lists_each_item, ListQuerySuggestionsBlockListsRequest, ::Iterator(QuerySuggestionsBlockListSummary))

    def list_thesauri_pages(input : ListThesauriRequest) : ::Iterator(ListThesauriResponse)
      Paginators::ListThesauri.new(self, input)
    end

    define_kwargs_overload(:list_thesauri_pages, ListThesauriRequest, ::Iterator(ListThesauriResponse))

    def list_thesauri_each_item(input : ListThesauriRequest) : ::Iterator(ThesaurusSummary)
      list_thesauri_pages(input).flat_map do |page|
        page.thesaurus_summary_items || ::Array(ThesaurusSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_thesauri_each_item, ListThesauriRequest, ::Iterator(ThesaurusSummary))
    OPERATIONS = {
      {name: :associate_entities_to_experience, input: AssociateEntitiesToExperienceRequest, output: AssociateEntitiesToExperienceResponse, kind: :request},
      {name: :associate_personas_to_entities, input: AssociatePersonasToEntitiesRequest, output: AssociatePersonasToEntitiesResponse, kind: :request},
      {name: :batch_delete_document, input: BatchDeleteDocumentRequest, output: BatchDeleteDocumentResponse, kind: :request},
      {name: :batch_delete_featured_results_set, input: BatchDeleteFeaturedResultsSetRequest, output: BatchDeleteFeaturedResultsSetResponse, kind: :request},
      {name: :batch_get_document_status, input: BatchGetDocumentStatusRequest, output: BatchGetDocumentStatusResponse, kind: :request},
      {name: :batch_put_document, input: BatchPutDocumentRequest, output: BatchPutDocumentResponse, kind: :request},
      {name: :clear_query_suggestions, input: ClearQuerySuggestionsRequest, output: Nil, kind: :request},
      {name: :create_access_control_configuration, input: CreateAccessControlConfigurationRequest, output: CreateAccessControlConfigurationResponse, kind: :request},
      {name: :create_data_source, input: CreateDataSourceRequest, output: CreateDataSourceResponse, kind: :request},
      {name: :create_experience, input: CreateExperienceRequest, output: CreateExperienceResponse, kind: :request},
      {name: :create_faq, input: CreateFaqRequest, output: CreateFaqResponse, kind: :request},
      {name: :create_featured_results_set, input: CreateFeaturedResultsSetRequest, output: CreateFeaturedResultsSetResponse, kind: :request},
      {name: :create_index, input: CreateIndexRequest, output: CreateIndexResponse, kind: :request},
      {name: :create_query_suggestions_block_list, input: CreateQuerySuggestionsBlockListRequest, output: CreateQuerySuggestionsBlockListResponse, kind: :request},
      {name: :create_thesaurus, input: CreateThesaurusRequest, output: CreateThesaurusResponse, kind: :request},
      {name: :delete_access_control_configuration, input: DeleteAccessControlConfigurationRequest, output: DeleteAccessControlConfigurationResponse, kind: :request},
      {name: :delete_data_source, input: DeleteDataSourceRequest, output: Nil, kind: :request},
      {name: :delete_experience, input: DeleteExperienceRequest, output: DeleteExperienceResponse, kind: :request},
      {name: :delete_faq, input: DeleteFaqRequest, output: Nil, kind: :request},
      {name: :delete_index, input: DeleteIndexRequest, output: Nil, kind: :request},
      {name: :delete_principal_mapping, input: DeletePrincipalMappingRequest, output: Nil, kind: :request},
      {name: :delete_query_suggestions_block_list, input: DeleteQuerySuggestionsBlockListRequest, output: Nil, kind: :request},
      {name: :delete_thesaurus, input: DeleteThesaurusRequest, output: Nil, kind: :request},
      {name: :describe_access_control_configuration, input: DescribeAccessControlConfigurationRequest, output: DescribeAccessControlConfigurationResponse, kind: :request},
      {name: :describe_data_source, input: DescribeDataSourceRequest, output: DescribeDataSourceResponse, kind: :request},
      {name: :describe_experience, input: DescribeExperienceRequest, output: DescribeExperienceResponse, kind: :request},
      {name: :describe_faq, input: DescribeFaqRequest, output: DescribeFaqResponse, kind: :request},
      {name: :describe_featured_results_set, input: DescribeFeaturedResultsSetRequest, output: DescribeFeaturedResultsSetResponse, kind: :request},
      {name: :describe_index, input: DescribeIndexRequest, output: DescribeIndexResponse, kind: :request},
      {name: :describe_principal_mapping, input: DescribePrincipalMappingRequest, output: DescribePrincipalMappingResponse, kind: :request},
      {name: :describe_query_suggestions_block_list, input: DescribeQuerySuggestionsBlockListRequest, output: DescribeQuerySuggestionsBlockListResponse, kind: :request},
      {name: :describe_query_suggestions_config, input: DescribeQuerySuggestionsConfigRequest, output: DescribeQuerySuggestionsConfigResponse, kind: :request},
      {name: :describe_thesaurus, input: DescribeThesaurusRequest, output: DescribeThesaurusResponse, kind: :request},
      {name: :disassociate_entities_from_experience, input: DisassociateEntitiesFromExperienceRequest, output: DisassociateEntitiesFromExperienceResponse, kind: :request},
      {name: :disassociate_personas_from_entities, input: DisassociatePersonasFromEntitiesRequest, output: DisassociatePersonasFromEntitiesResponse, kind: :request},
      {name: :get_query_suggestions, input: GetQuerySuggestionsRequest, output: GetQuerySuggestionsResponse, kind: :request},
      {name: :get_snapshots, input: GetSnapshotsRequest, output: GetSnapshotsResponse, kind: :request},
      {name: :list_access_control_configurations, input: ListAccessControlConfigurationsRequest, output: ListAccessControlConfigurationsResponse, kind: :request},
      {name: :list_data_sources, input: ListDataSourcesRequest, output: ListDataSourcesResponse, kind: :request},
      {name: :list_data_source_sync_jobs, input: ListDataSourceSyncJobsRequest, output: ListDataSourceSyncJobsResponse, kind: :request},
      {name: :list_entity_personas, input: ListEntityPersonasRequest, output: ListEntityPersonasResponse, kind: :request},
      {name: :list_experience_entities, input: ListExperienceEntitiesRequest, output: ListExperienceEntitiesResponse, kind: :request},
      {name: :list_experiences, input: ListExperiencesRequest, output: ListExperiencesResponse, kind: :request},
      {name: :list_faqs, input: ListFaqsRequest, output: ListFaqsResponse, kind: :request},
      {name: :list_featured_results_sets, input: ListFeaturedResultsSetsRequest, output: ListFeaturedResultsSetsResponse, kind: :request},
      {name: :list_groups_older_than_ordering_id, input: ListGroupsOlderThanOrderingIdRequest, output: ListGroupsOlderThanOrderingIdResponse, kind: :request},
      {name: :list_indices, input: ListIndicesRequest, output: ListIndicesResponse, kind: :request},
      {name: :list_query_suggestions_block_lists, input: ListQuerySuggestionsBlockListsRequest, output: ListQuerySuggestionsBlockListsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_thesauri, input: ListThesauriRequest, output: ListThesauriResponse, kind: :request},
      {name: :put_principal_mapping, input: PutPrincipalMappingRequest, output: Nil, kind: :request},
      {name: :query, input: QueryRequest, output: QueryResponse, kind: :request},
      {name: :retrieve, input: RetrieveRequest, output: RetrieveResponse, kind: :request},
      {name: :start_data_source_sync_job, input: StartDataSourceSyncJobRequest, output: StartDataSourceSyncJobResponse, kind: :request},
      {name: :stop_data_source_sync_job, input: StopDataSourceSyncJobRequest, output: Nil, kind: :request},
      {name: :submit_feedback, input: SubmitFeedbackRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_access_control_configuration, input: UpdateAccessControlConfigurationRequest, output: UpdateAccessControlConfigurationResponse, kind: :request},
      {name: :update_data_source, input: UpdateDataSourceRequest, output: Nil, kind: :request},
      {name: :update_experience, input: UpdateExperienceRequest, output: Nil, kind: :request},
      {name: :update_featured_results_set, input: UpdateFeaturedResultsSetRequest, output: UpdateFeaturedResultsSetResponse, kind: :request},
      {name: :update_index, input: UpdateIndexRequest, output: Nil, kind: :request},
      {name: :update_query_suggestions_block_list, input: UpdateQuerySuggestionsBlockListRequest, output: Nil, kind: :request},
      {name: :update_query_suggestions_config, input: UpdateQuerySuggestionsConfigRequest, output: Nil, kind: :request},
      {name: :update_thesaurus, input: UpdateThesaurusRequest, output: Nil, kind: :request},
    }
  end
end
