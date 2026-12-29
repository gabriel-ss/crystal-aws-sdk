require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Kendra
  # Summary information on an access control configuration that you created
  # for your documents in an index.
  class AccessControlConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the access control configuration.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  # Access Control List files for the documents in a data source. For the
  # format of the file, see [Access control for S3 data
  # sources](https://docs.aws.amazon.com/kendra/latest/dg/s3-acl.html).
  class AccessControlListConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Path to the Amazon S3 bucket that contains the ACL files.
    member key_path : ::String, "KeyPath"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action. Please ensure
  # you have the required permission policies and user accounts and try
  # again.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Provides information about the column that should be used for filtering
  # the query response by groups.
  class AclConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of groups, separated by semi-colons, that filters a query
    # response based on user context. The document is only returned to users
    # that are in one of the groups specified in the `UserContext` field of
    # the `Query` API.
    member allowed_groups_column_name : ::String, "AllowedGroupsColumnName", required: true

    define_shape_methods
  end

  # An attribute returned from an index query.
  class AdditionalResultAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key that identifies the attribute.
    member key : ::String, "Key", required: true

    # **Required.**
    # The data type of the `Value` property.
    member value_type : (AWS::Kendra::AdditionalResultAttributeValueType | ::String), "ValueType", converter: AWS::Kendra::Converters::AdditionalResultAttributeValueType, required: true

    # **Required.**
    # An object that contains the attribute value.
    member value : AWS::Kendra::AdditionalResultAttributeValue, "Value", required: true

    define_shape_methods
  end

  # An attribute returned with a document from a search.
  class AdditionalResultAttributeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text associated with the attribute and information about the
    # highlight to apply to the text.
    member text_with_highlights_value : AWS::Kendra::TextWithHighlights, "TextWithHighlightsValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::AdditionalResultAttributeValueType, AdditionalResultAttributeValueType,
    {TextWithHighlightsValue, "TEXT_WITH_HIGHLIGHTS_VALUE", ""},
  )

  # Provides the configuration information to connect to Alfresco as your
  # data source.
  #
  # **Note:**
  #
  # Support for `AlfrescoConfiguration` ended May 2023. We recommend
  # migrating to or using the Alfresco data source template schema /
  # [TemplateConfiguration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_TemplateConfiguration.html)
  # API.
  class AlfrescoConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the Alfresco site. For example, *https://hostname:8080*.
    member site_url : ::String, "SiteUrl", required: true

    # **Required.**
    # The identifier of the Alfresco site. For example, *my-site*.
    member site_id : ::String, "SiteId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Manager secret that
    # contains the key-value pairs required to connect to your Alfresco data
    # source. The secret must contain a JSON structure with the following
    # keys:
    #
    # - username—The user name of the Alfresco account.
    # - password—The password of the Alfresco account.
    member secret_arn : ::String, "SecretArn", required: true

    # **Required.**
    # The path to the SSL certificate stored in an Amazon S3 bucket. You use
    # this to connect to Alfresco if you require a secure SSL connection.
    #
    # You can simply generate a self-signed X509 certificate on any computer
    # using OpenSSL. For an example of using OpenSSL to create an X509
    # certificate, see [Create and sign an X509
    # certificate](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/configuring-https-ssl.html).
    member ssl_certificate_s3_path : AWS::Kendra::S3Path, "SslCertificateS3Path", required: true

    # `TRUE` to index shared files.
    member crawl_system_folders : ::Bool, "CrawlSystemFolders", default: false

    # `TRUE` to index comments of blogs and other content.
    member crawl_comments : ::Bool, "CrawlComments", default: false

    # Specify whether to index document libraries, wikis, or blogs. You can
    # specify one or more of these options.
    member entity_filter : ::Array((AWS::Kendra::AlfrescoEntity | ::String)), "EntityFilter", converter: ::JSON::ArrayConverter(AWS::Kendra::Converters::AlfrescoEntity)

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Alfresco document libraries to Amazon Kendra index
    # field names. To create custom fields, use the `UpdateIndex` API before
    # you map to Alfresco fields. For more information, see [Mapping data
    # source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Alfresco data source field names must exist in your Alfresco
    # custom metadata.
    member document_library_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "DocumentLibraryFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Alfresco blogs to Amazon Kendra index field names.
    # To create custom fields, use the `UpdateIndex` API before you map to
    # Alfresco fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Alfresco data source field names must exist in your Alfresco
    # custom metadata.
    member blog_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "BlogFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Alfresco wikis to Amazon Kendra index field names.
    # To create custom fields, use the `UpdateIndex` API before you map to
    # Alfresco fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Alfresco data source field names must exist in your Alfresco
    # custom metadata.
    member wiki_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "WikiFieldMappings"

    # A list of regular expression patterns to include certain files in your
    # Alfresco data source. Files that match the patterns are included in
    # the index. Files that don't match the patterns are excluded from the
    # index. If a file matches both an inclusion pattern and an exclusion
    # pattern, the exclusion pattern takes precedence and the file isn't
    # included in the index.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain files in your
    # Alfresco data source. Files that match the patterns are excluded from
    # the index. Files that don't match the patterns are included in the
    # index. If a file matches both an inclusion pattern and an exclusion
    # pattern, the exclusion pattern takes precedence and the file isn't
    # included in the index.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # Configuration information for an Amazon Virtual Private Cloud to
    # connect to your Alfresco. For more information, see [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::AlfrescoEntity, AlfrescoEntity,
    {Wiki, "wiki", ""},
    {Blog, "blog", ""},
    {DocumentLibrary, "documentLibrary", ""},
  )

  class AssociateEntitiesToExperienceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of your Amazon Kendra experience.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # Lists users or groups in your IAM Identity Center identity source.
    member entity_list : ::Array(AWS::Kendra::EntityConfiguration), "EntityList", required: true

    define_shape_methods
  end

  class AssociateEntitiesToExperienceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the users or groups in your IAM Identity Center identity source
    # that failed to properly configure with your Amazon Kendra experience.
    member failed_entity_list : ::Array(AWS::Kendra::FailedEntity), "FailedEntityList"

    define_shape_methods
  end

  class AssociatePersonasToEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of your Amazon Kendra experience.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The personas that define the specific permissions of users or groups
    # in your IAM Identity Center identity source. The available personas or
    # access roles are `Owner` and `Viewer`. For more information on these
    # personas, see [Providing access to your search
    # page](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html#access-search-experience).
    member personas : ::Array(AWS::Kendra::EntityPersonaConfiguration), "Personas", required: true

    define_shape_methods
  end

  class AssociatePersonasToEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the users or groups in your IAM Identity Center identity source
    # that failed to properly configure with your Amazon Kendra experience.
    member failed_entity_list : ::Array(AWS::Kendra::FailedEntity), "FailedEntityList"

    define_shape_methods
  end

  # Filters the search results based on document attributes or fields.
  #
  # You can filter results using attributes for your particular documents.
  # The attributes must exist in your index. For example, if your documents
  # include the custom attribute "Department", you can filter documents that
  # belong to the "HR" department. You would use the `EqualsTo` operation to
  # filter results or documents with "Department" equals to "HR".
  #
  # You can use `AndAllFilters` and `OrAllFilters` in combination with each
  # other or with other operations such as `EqualsTo`. For example:
  #
  # `AndAllFilters`
  #
  # - `EqualsTo`: "Department", "HR"
  # - `OrAllFilters` `ContainsAny`: "Project Name", ["new hires", "new
  #   hiring"]
  #
  # This example filters results or documents that belong to the HR
  # department `AND` belong to projects that contain "new hires" `OR` "new
  # hiring" in the project name (must use `ContainAny` with
  # `StringListValue`). This example is filtering with a depth of 2.
  #
  # You cannot filter more than a depth of 2, otherwise you receive a
  # `ValidationException` exception with the message "AttributeFilter cannot
  # have a depth of more than 2." Also, if you use more than 10 attribute
  # filters in a given list for `AndAllFilters` or `OrAllFilters`, you
  # receive a `ValidationException` with the message "AttributeFilter cannot
  # have a length of more than 10".
  #
  # For examples of using `AttributeFilter`, see [Using document attributes
  # to filter search
  # results](https://docs.aws.amazon.com/kendra/latest/dg/filtering.html#search-filtering).
  class AttributeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Performs a logical `AND` operation on all filters that you specify.
    member and_all_filters : ::Array(AWS::Kendra::AttributeFilter), "AndAllFilters"

    # Performs a logical `OR` operation on all filters that you specify.
    member or_all_filters : ::Array(AWS::Kendra::AttributeFilter), "OrAllFilters"

    # Performs a logical `NOT` operation on all filters that you specify.
    member not_filter : AWS::Kendra::AttributeFilter, "NotFilter"

    # Performs an equals operation on document attributes/fields and their
    # values.
    member equals_to : AWS::Kendra::DocumentAttribute, "EqualsTo"

    # Returns true when a document contains all of the specified document
    # attributes/fields. This filter is only applicable to
    # [StringListValue](https://docs.aws.amazon.com/kendra/latest/APIReference/API_DocumentAttributeValue.html).
    member contains_all : AWS::Kendra::DocumentAttribute, "ContainsAll"

    # Returns true when a document contains any of the specified document
    # attributes/fields. This filter is only applicable to
    # [StringListValue](https://docs.aws.amazon.com/kendra/latest/APIReference/API_DocumentAttributeValue.html).
    member contains_any : AWS::Kendra::DocumentAttribute, "ContainsAny"

    # Performs a greater than operation on document attributes/fields and
    # their values. Use with the [document attribute
    # type](https://docs.aws.amazon.com/kendra/latest/APIReference/API_DocumentAttributeValue.html)
    # `Date` or `Long`.
    member greater_than : AWS::Kendra::DocumentAttribute, "GreaterThan"

    # Performs a greater or equals than operation on document
    # attributes/fields and their values. Use with the [document attribute
    # type](https://docs.aws.amazon.com/kendra/latest/APIReference/API_DocumentAttributeValue.html)
    # `Date` or `Long`.
    member greater_than_or_equals : AWS::Kendra::DocumentAttribute, "GreaterThanOrEquals"

    # Performs a less than operation on document attributes/fields and their
    # values. Use with the [document attribute
    # type](https://docs.aws.amazon.com/kendra/latest/APIReference/API_DocumentAttributeValue.html)
    # `Date` or `Long`.
    member less_than : AWS::Kendra::DocumentAttribute, "LessThan"

    # Performs a less than or equals operation on document attributes/fields
    # and their values. Use with the [document attribute
    # type](https://docs.aws.amazon.com/kendra/latest/APIReference/API_DocumentAttributeValue.html)
    # `Date` or `Long`.
    member less_than_or_equals : AWS::Kendra::DocumentAttribute, "LessThanOrEquals"

    define_shape_methods
  end

  # Gets information on the configuration of document fields/attributes that
  # you want to base query suggestions on. To change your configuration, use
  # [AttributeSuggestionsUpdateConfig](https://docs.aws.amazon.com/kendra/latest/dg/API_AttributeSuggestionsUpdateConfig.html)
  # and then call
  # [UpdateQuerySuggestionsConfig](https://docs.aws.amazon.com/kendra/latest/dg/API_UpdateQuerySuggestionsConfig.html).
  class AttributeSuggestionsDescribeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of fields/attributes that you want to set as suggestible for
    # query suggestions.
    member suggestable_config_list : ::Array(AWS::Kendra::SuggestableConfig), "SuggestableConfigList"

    # The mode is set to either `ACTIVE` or `INACTIVE`. If the `Mode` for
    # query history is set to `ENABLED` when calling
    # [UpdateQuerySuggestionsConfig](https://docs.aws.amazon.com/kendra/latest/dg/API_UpdateQuerySuggestionsConfig.html)
    # and `AttributeSuggestionsMode` to use fields/attributes is set to
    # `ACTIVE`, and you haven't set your `SuggestionTypes` preference to
    # `DOCUMENT_ATTRIBUTES`, then Amazon Kendra uses the query history.
    member attribute_suggestions_mode : (AWS::Kendra::AttributeSuggestionsMode | ::String), "AttributeSuggestionsMode", converter: AWS::Kendra::Converters::AttributeSuggestionsMode

    define_shape_methods
  end

  # Provides the configuration information for the document
  # fields/attributes that you want to base query suggestions on.
  class AttributeSuggestionsGetConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of document field/attribute keys or field names to use for
    # query suggestions. If the content within any of the fields match what
    # your user starts typing as their query, then the field content is
    # returned as a query suggestion.
    member suggestion_attributes : ::Array(::String), "SuggestionAttributes"

    # The list of additional document field/attribute keys or field names to
    # include in the response. You can use additional fields to provide
    # extra information in the response. Additional fields are not used to
    # based suggestions on.
    member additional_response_attributes : ::Array(::String), "AdditionalResponseAttributes"

    # Filters the search results based on document fields/attributes.
    member attribute_filter : AWS::Kendra::AttributeFilter, "AttributeFilter"

    # Applies user context filtering so that only users who are given access
    # to certain documents see these document in their search results.
    member user_context : AWS::Kendra::UserContext, "UserContext"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::AttributeSuggestionsMode, AttributeSuggestionsMode,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Updates the configuration information for the document fields/attributes
  # that you want to base query suggestions on.
  #
  # To deactivate using documents fields for query suggestions, set the mode
  # to `INACTIVE`. You must also set `SuggestionTypes` as either `QUERY` or
  # `DOCUMENT_ATTRIBUTES` and then call
  # [GetQuerySuggestions](https://docs.aws.amazon.com/kendra/latest/dg/API_GetQuerySuggestions.html).
  # If you set to `QUERY`, then Amazon Kendra uses the query history to base
  # suggestions on. If you set to `DOCUMENT_ATTRIBUTES`, then Amazon Kendra
  # uses the contents of document fields to base suggestions on.
  class AttributeSuggestionsUpdateConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of fields/attributes that you want to set as suggestible for
    # query suggestions.
    member suggestable_config_list : ::Array(AWS::Kendra::SuggestableConfig), "SuggestableConfigList"

    # You can set the mode to `ACTIVE` or `INACTIVE`. You must also set
    # `SuggestionTypes` as either `QUERY` or `DOCUMENT_ATTRIBUTES` and then
    # call
    # [GetQuerySuggestions](https://docs.aws.amazon.com/kendra/latest/dg/API_GetQuerySuggestions.html).
    # If `Mode` to use query history is set to `ENABLED` when calling
    # [UpdateQuerySuggestionsConfig](https://docs.aws.amazon.com/kendra/latest/dg/API_UpdateQuerySuggestionsConfig.html)
    # and `AttributeSuggestionsMode` to use fields/attributes is set to
    # `ACTIVE`, and you haven't set your `SuggestionTypes` preference to
    # `DOCUMENT_ATTRIBUTES`, then Amazon Kendra uses the query history.
    member attribute_suggestions_mode : (AWS::Kendra::AttributeSuggestionsMode | ::String), "AttributeSuggestionsMode", converter: AWS::Kendra::Converters::AttributeSuggestionsMode

    define_shape_methods
  end

  # Provides the configuration information to connect to websites that
  # require user authentication.
  class AuthenticationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of configuration information that's required to connect to
    # and crawl a website host using basic authentication credentials.
    #
    # The list includes the name and port number of the website host.
    member basic_authentication : ::Array(AWS::Kendra::BasicAuthenticationConfiguration), "BasicAuthentication"

    define_shape_methods
  end

  # Provides the configuration information to connect to websites that
  # require basic user authentication.
  class BasicAuthenticationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the website host you want to connect to using
    # authentication credentials.
    #
    # For example, the host name of https://a.example.com/page1.html is
    # "a.example.com".
    member host : ::String, "Host", required: true

    # **Required.**
    # The port number of the website host you want to connect to using
    # authentication credentials.
    #
    # For example, the port for https://a.example.com/page1.html is 443, the
    # standard port for HTTPS.
    member port : ::Int32, "Port", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Manager secret. You
    # create a secret to store your credentials in [Secrets
    # Manager](https://docs.aws.amazon.com/secretsmanager/latest/userguide/intro.html)
    #
    # You use a secret if basic authentication credentials are required to
    # connect to a website. The secret stores your credentials of user name
    # and password.
    member credentials : ::String, "Credentials", required: true

    define_shape_methods
  end

  class BatchDeleteDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index that contains the documents to delete.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # One or more identifiers for documents to delete from the index.
    member document_id_list : ::Array(::String), "DocumentIdList", required: true

    member data_source_sync_job_metric_target : AWS::Kendra::DataSourceSyncJobMetricTarget, "DataSourceSyncJobMetricTarget"

    define_shape_methods
  end

  class BatchDeleteDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of documents that could not be removed from the index. Each
    # entry contains an error message that indicates why the document
    # couldn't be removed from the index.
    member failed_documents : ::Array(AWS::Kendra::BatchDeleteDocumentResponseFailedDocument), "FailedDocuments"

    define_shape_methods
  end

  # Provides information about documents that could not be removed from an
  # index by the `BatchDeleteDocument` API.
  class BatchDeleteDocumentResponseFailedDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document that couldn't be removed from the
    # index.
    member id : ::String, "Id"

    # The identifier of the data source connector that the document belongs
    # to.
    member data_source_id : ::String, "DataSourceId"

    # The error code for why the document couldn't be removed from the
    # index.
    member error_code : (AWS::Kendra::ErrorCode | ::String), "ErrorCode", converter: AWS::Kendra::Converters::ErrorCode

    # An explanation for why the document couldn't be removed from the
    # index.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Provides information about a set of featured results that couldn't be
  # removed from an index by the
  # [BatchDeleteFeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_BatchDeleteFeaturedResultsSet.html)
  # API.
  class BatchDeleteFeaturedResultsSetError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the set of featured results that couldn't be removed
    # from the index.
    member id : ::String, "Id", required: true

    # **Required.**
    # The error code for why the set of featured results couldn't be removed
    # from the index.
    member error_code : (AWS::Kendra::ErrorCode | ::String), "ErrorCode", converter: AWS::Kendra::Converters::ErrorCode, required: true

    # **Required.**
    # An explanation for why the set of featured results couldn't be removed
    # from the index.
    member error_message : ::String, "ErrorMessage", required: true

    define_shape_methods
  end

  class BatchDeleteFeaturedResultsSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index used for featuring results.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifiers of the featured results sets that you want to delete.
    member featured_results_set_ids : ::Array(::String), "FeaturedResultsSetIds", required: true

    define_shape_methods
  end

  class BatchDeleteFeaturedResultsSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of errors for the featured results set IDs, explaining why
    # they couldn't be removed from the index.
    member errors : ::Array(AWS::Kendra::BatchDeleteFeaturedResultsSetError), "Errors", required: true

    define_shape_methods
  end

  class BatchGetDocumentStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index to add documents to. The index ID is
    # returned by the
    # [CreateIndex](https://docs.aws.amazon.com/kendra/latest/dg/API_CreateIndex.html)
    # API.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # A list of `DocumentInfo` objects that identify the documents for which
    # to get the status. You identify the documents by their document ID and
    # optional attributes.
    member document_info_list : ::Array(AWS::Kendra::DocumentInfo), "DocumentInfoList", required: true

    define_shape_methods
  end

  class BatchGetDocumentStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of documents that Amazon Kendra couldn't get the status for.
    # The list includes the ID of the document and the reason that the
    # status couldn't be found.
    member errors : ::Array(AWS::Kendra::BatchGetDocumentStatusResponseError), "Errors"

    # The status of documents. The status indicates if the document is
    # waiting to be indexed, is in the process of indexing, has completed
    # indexing, or failed indexing. If a document failed indexing, the
    # status provides the reason why.
    member document_status_list : ::Array(AWS::Kendra::Status), "DocumentStatusList"

    define_shape_methods
  end

  # Provides a response when the status of a document could not be
  # retrieved.
  class BatchGetDocumentStatusResponseError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document whose status could not be retrieved.
    member document_id : ::String, "DocumentId"

    # The identifier of the data source connector that the failed document
    # belongs to.
    member data_source_id : ::String, "DataSourceId"

    # Indicates the source of the error.
    member error_code : (AWS::Kendra::ErrorCode | ::String), "ErrorCode", converter: AWS::Kendra::Converters::ErrorCode

    # States that the API could not get the status of a document. This could
    # be because the request is not valid or there is a system error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class BatchPutDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index to add the documents to. You need to
    # create the index first using the `CreateIndex` API.
    member index_id : ::String, "IndexId", required: true

    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access your S3 bucket. For more information, see [IAM access roles for
    # Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    member role_arn : ::String, "RoleArn"

    # **Required.**
    # One or more documents to add to the index.
    #
    # Documents have the following file size limits.
    #
    # - 50 MB total size for any file
    # - 5 MB extracted text for any file
    #
    # For more information, see
    # [Quotas](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html).
    member documents : ::Array(AWS::Kendra::Document), "Documents", required: true

    # Configuration information for altering your document metadata and
    # content during the document ingestion process when you use the
    # `BatchPutDocument` API.
    #
    # For more information on how to create, modify and delete document
    # metadata, or make other content alterations when you ingest documents
    # into Amazon Kendra, see [Customizing document metadata during the
    # ingestion
    # process](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html).
    member custom_document_enrichment_configuration : AWS::Kendra::CustomDocumentEnrichmentConfiguration, "CustomDocumentEnrichmentConfiguration"

    define_shape_methods
  end

  class BatchPutDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of documents that were not added to the index because the
    # document failed a validation check. Each document contains an error
    # message that indicates why the document couldn't be added to the
    # index.
    #
    # If there was an error adding a document to an index the error is
    # reported in your Amazon Web Services CloudWatch log. For more
    # information, see [Monitoring Amazon Kendra with Amazon CloudWatch
    # logs](https://docs.aws.amazon.com/kendra/latest/dg/cloudwatch-logs.html).
    member failed_documents : ::Array(AWS::Kendra::BatchPutDocumentResponseFailedDocument), "FailedDocuments"

    define_shape_methods
  end

  # Provides information about a document that could not be indexed.
  class BatchPutDocumentResponseFailedDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document.
    member id : ::String, "Id"

    # The identifier of the data source connector that the failed document
    # belongs to.
    member data_source_id : ::String, "DataSourceId"

    # The type of error that caused the document to fail to be indexed.
    member error_code : (AWS::Kendra::ErrorCode | ::String), "ErrorCode", converter: AWS::Kendra::Converters::ErrorCode

    # A description of the reason why the document could not be indexed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Provides the configuration information to connect to Box as your data
  # source.
  class BoxConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Box Enterprise platform. You can find the
    # enterprise ID in the Box Developer Console settings or when you create
    # an app in Box and download your authentication credentials. For
    # example, *801234567*.
    member enterprise_id : ::String, "EnterpriseId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Manager secret that
    # contains the key-value pairs required to connect to your Box platform.
    # The secret must contain a JSON structure with the following keys:
    #
    # - clientID—The identifier of the client OAuth 2.0 authentication
    #   application created in Box.
    # - clientSecret—A set of characters known only to the OAuth 2.0
    #   authentication application created in Box.
    # - publicKeyId—The identifier of the public key contained within an
    #   identity certificate.
    # - privateKey—A set of characters that make up an encryption key.
    # - passphrase—A set of characters that act like a password.
    #
    # You create an application in Box to generate the keys or credentials
    # required for the secret. For more information, see [Using a Box data
    # source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-box.html).
    member secret_arn : ::String, "SecretArn", required: true

    # `TRUE` to use the Slack change log to determine which documents
    # require updating in the index. Depending on the data source change
    # log's size, it may take longer for Amazon Kendra to use the change log
    # than to scan all of your documents.
    member use_change_log : ::Bool, "UseChangeLog", default: false

    # `TRUE` to index comments.
    member crawl_comments : ::Bool, "CrawlComments", default: false

    # `TRUE` to index the contents of tasks.
    member crawl_tasks : ::Bool, "CrawlTasks", default: false

    # `TRUE` to index web links.
    member crawl_web_links : ::Bool, "CrawlWebLinks", default: false

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Box files to Amazon Kendra index field names. To
    # create custom fields, use the `UpdateIndex` API before you map to Box
    # fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Box field names must exist in your Box custom metadata.
    member file_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FileFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Box tasks to Amazon Kendra index field names. To
    # create custom fields, use the `UpdateIndex` API before you map to Box
    # fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Box field names must exist in your Box custom metadata.
    member task_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "TaskFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Box comments to Amazon Kendra index field names. To
    # create custom fields, use the `UpdateIndex` API before you map to Box
    # fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Box field names must exist in your Box custom metadata.
    member comment_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "CommentFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Box web links to Amazon Kendra index field names. To
    # create custom fields, use the `UpdateIndex` API before you map to Box
    # fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Box field names must exist in your Box custom metadata.
    member web_link_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "WebLinkFieldMappings"

    # A list of regular expression patterns to include certain files and
    # folders in your Box platform. Files and folders that match the
    # patterns are included in the index. Files and folders that don't match
    # the patterns are excluded from the index. If a file or folder matches
    # both an inclusion and exclusion pattern, the exclusion pattern takes
    # precedence and the file or folder isn't included in the index.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain files and
    # folders from your Box platform. Files and folders that match the
    # patterns are excluded from the index.Files and folders that don't
    # match the patterns are included in the index. If a file or folder
    # matches both an inclusion and exclusion pattern, the exclusion pattern
    # takes precedence and the file or folder isn't included in the index.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # Configuration information for an Amazon VPC to connect to your Box.
    # For more information, see [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    define_shape_methods
  end

  # Specifies additional capacity units configured for your Enterprise
  # Edition index. You can add and remove capacity units to fit your usage
  # requirements.
  class CapacityUnitsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount of extra storage capacity for an index. A single capacity
    # unit provides 30 GB of storage space or 100,000 documents, whichever
    # is reached first. You can add up to 100 extra capacity units.
    member storage_capacity_units : ::Int32, "StorageCapacityUnits", required: true

    # **Required.**
    # The amount of extra query capacity for an index and
    # [GetQuerySuggestions](https://docs.aws.amazon.com/kendra/latest/dg/API_GetQuerySuggestions.html)
    # capacity.
    #
    # A single extra capacity unit for an index provides 0.1 queries per
    # second or approximately 8,000 queries per day. You can add up to 100
    # extra capacity units.
    #
    # `GetQuerySuggestions` capacity is five times the provisioned query
    # capacity for an index, or the base capacity of 2.5 calls per second,
    # whichever is higher. For example, the base capacity for an index is
    # 0.1 queries per second, and `GetQuerySuggestions` capacity has a base
    # of 2.5 calls per second. If you add another 0.1 queries per second to
    # total 0.2 queries per second for an index, the `GetQuerySuggestions`
    # capacity is 2.5 calls per second (higher than five times 0.2 queries
    # per second).
    member query_capacity_units : ::Int32, "QueryCapacityUnits", required: true

    define_shape_methods
  end

  class ClearQuerySuggestionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index you want to clear query suggestions from.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  # Gathers information about when a particular result was clicked by a
  # user. Your application uses the `SubmitFeedback` API to provide click
  # information.
  class ClickFeedback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the search result that was clicked.
    member result_id : ::String, "ResultId", required: true

    # **Required.**
    # The Unix timestamp when the result was clicked.
    member click_time : ::Time, "ClickTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Specifies how to group results by document attribute value, and how to
  # display them collapsed/expanded under a designated primary document for
  # each group.
  class CollapseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The document attribute used to group search results. You can use any
    # attribute that has the `Sortable` flag set to true. You can also sort
    # by any of the following built-in attributes:"_category","_created_at",
    # "_last_updated_at", "_version", "_view_count".
    member document_attribute_key : ::String, "DocumentAttributeKey", required: true

    # A prioritized list of document attributes/fields that determine the
    # primary document among those in a collapsed group.
    member sorting_configurations : ::Array(AWS::Kendra::SortingConfiguration), "SortingConfigurations"

    # Specifies the behavior for documents without a value for the collapse
    # attribute.
    #
    # Amazon Kendra offers three customization options:
    #
    # - Choose to `COLLAPSE` all documents with null or missing values in
    #   one group. This is the default configuration.
    # - Choose to `IGNORE` documents with null or missing values. Ignored
    #   documents will not appear in query results.
    # - Choose to `EXPAND` each document with a null or missing value into a
    #   group of its own.
    member missing_attribute_key_strategy : (AWS::Kendra::MissingAttributeKeyStrategy | ::String), "MissingAttributeKeyStrategy", converter: AWS::Kendra::Converters::MissingAttributeKeyStrategy

    # Specifies whether to expand the collapsed results.
    member expand : ::Bool, "Expand", default: false

    # Provides configuration information to customize expansion options for
    # a collapsed group.
    member expand_configuration : AWS::Kendra::ExpandConfiguration, "ExpandConfiguration"

    define_shape_methods
  end

  # Provides details about a collapsed group of search results.
  class CollapsedResultDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the document attribute that results are collapsed on.
    member document_attribute : AWS::Kendra::DocumentAttribute, "DocumentAttribute", required: true

    # A list of results in the collapsed group.
    member expanded_results : ::Array(AWS::Kendra::ExpandedResultItem), "ExpandedResults"

    define_shape_methods
  end

  # Provides information about how Amazon Kendra should use the columns of a
  # database in an index.
  class ColumnConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The column that provides the document's identifier.
    member document_id_column_name : ::String, "DocumentIdColumnName", required: true

    # **Required.**
    # The column that contains the contents of the document.
    member document_data_column_name : ::String, "DocumentDataColumnName", required: true

    # **Required.**
    # One to five columns that indicate when a document in the database has
    # changed.
    member change_detecting_columns : ::Array(::String), "ChangeDetectingColumns", required: true

    # The column that contains the title of the document.
    member document_title_column_name : ::String, "DocumentTitleColumnName"

    # An array of objects that map database column names to the
    # corresponding fields in an index. You must first create the fields in
    # the index using the `UpdateIndex` API.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ConditionOperator, ConditionOperator,
    {GreaterThan, "GreaterThan", ""},
    {GreaterThanOrEquals, "GreaterThanOrEquals", ""},
    {LessThan, "LessThan", ""},
    {LessThanOrEquals, "LessThanOrEquals", ""},
    {Equals, "Equals", ""},
    {NotEquals, "NotEquals", ""},
    {Contains, "Contains", ""},
    {NotContains, "NotContains", ""},
    {Exists, "Exists", ""},
    {NotExists, "NotExists", ""},
    {BeginsWith, "BeginsWith", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A conflict occurred with the request. Please fix any inconsistences with
  # your resources and try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a conflicting query used across different sets of
  # featured results. When you create a featured results set, you must check
  # that the queries are unique per featured results set for each index.
  class ConflictingItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text of the conflicting query.
    member query_text : ::String, "QueryText"

    # The name for the set of featured results that the conflicting query
    # belongs to.
    member set_name : ::String, "SetName"

    # The identifier of the set of featured results that the conflicting
    # query belongs to.
    member set_id : ::String, "SetId"

    define_shape_methods
  end

  # Configuration of attachment settings for the Confluence data source.
  # Attachment settings are optional, if you don't specify settings
  # attachments, Amazon Kendra won't index them.
  class ConfluenceAttachmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # `TRUE` to index attachments of pages and blogs in Confluence.
    member crawl_attachments : ::Bool, "CrawlAttachments", default: false

    # Maps attributes or field names of Confluence attachments to Amazon
    # Kendra index field names. To create custom fields, use the
    # `UpdateIndex` API before you map to Confluence fields. For more
    # information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Confluence data source field names must exist in your Confluence
    # custom metadata.
    #
    # If you specify the `AttachentFieldMappings` parameter, you must
    # specify at least one field mapping.
    member attachment_field_mappings : ::Array(AWS::Kendra::ConfluenceAttachmentToIndexFieldMapping), "AttachmentFieldMappings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ConfluenceAttachmentFieldName, ConfluenceAttachmentFieldName,
    {Author, "AUTHOR", ""},
    {ContentType, "CONTENT_TYPE", ""},
    {CreatedDate, "CREATED_DATE", ""},
    {DisplayUrl, "DISPLAY_URL", ""},
    {FileSize, "FILE_SIZE", ""},
    {ItemType, "ITEM_TYPE", ""},
    {ParentId, "PARENT_ID", ""},
    {SpaceKey, "SPACE_KEY", ""},
    {SpaceName, "SPACE_NAME", ""},
    {Url, "URL", ""},
    {Version, "VERSION", ""},
  )

  # Maps attributes or field names of Confluence attachments to Amazon
  # Kendra index field names. To create custom fields, use the `UpdateIndex`
  # API before you map to Confluence fields. For more information, see
  # [Mapping data source
  # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
  # The Confuence data source field names must exist in your Confluence
  # custom metadata.
  class ConfluenceAttachmentToIndexFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the field in the data source.
    #
    # You must first create the index field using the `UpdateIndex` API.
    member data_source_field_name : (AWS::Kendra::ConfluenceAttachmentFieldName | ::String), "DataSourceFieldName", converter: AWS::Kendra::Converters::ConfluenceAttachmentFieldName

    # The format for date fields in the data source. If the field specified
    # in `DataSourceFieldName` is a date field you must specify the date
    # format. If the field is not a date field, an exception is thrown.
    member date_field_format : ::String, "DateFieldFormat"

    # The name of the index field to map to the Confluence data source
    # field. The index field type must match the Confluence field type.
    member index_field_name : ::String, "IndexFieldName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ConfluenceAuthenticationType, ConfluenceAuthenticationType,
    {HttpBasic, "HTTP_BASIC", ""},
    {Pat, "PAT", ""},
  )

  # Configuration of blog settings for the Confluence data source. Blogs are
  # always indexed unless filtered from the index by the `ExclusionPatterns`
  # or `InclusionPatterns` fields in the `ConfluenceConfiguration` object.
  class ConfluenceBlogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Maps attributes or field names of Confluence blogs to Amazon Kendra
    # index field names. To create custom fields, use the `UpdateIndex` API
    # before you map to Confluence fields. For more information, see
    # [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Confluence data source field names must exist in your Confluence
    # custom metadata.
    #
    # If you specify the `BlogFieldMappings` parameter, you must specify at
    # least one field mapping.
    member blog_field_mappings : ::Array(AWS::Kendra::ConfluenceBlogToIndexFieldMapping), "BlogFieldMappings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ConfluenceBlogFieldName, ConfluenceBlogFieldName,
    {Author, "AUTHOR", ""},
    {DisplayUrl, "DISPLAY_URL", ""},
    {ItemType, "ITEM_TYPE", ""},
    {Labels, "LABELS", ""},
    {PublishDate, "PUBLISH_DATE", ""},
    {SpaceKey, "SPACE_KEY", ""},
    {SpaceName, "SPACE_NAME", ""},
    {Url, "URL", ""},
    {Version, "VERSION", ""},
  )

  # Maps attributes or field names of Confluence blog to Amazon Kendra index
  # field names. To create custom fields, use the `UpdateIndex` API before
  # you map to Confluence fields. For more information, see [Mapping data
  # source
  # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
  # The Confluence data source field names must exist in your Confluence
  # custom metadata.
  class ConfluenceBlogToIndexFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the field in the data source.
    member data_source_field_name : (AWS::Kendra::ConfluenceBlogFieldName | ::String), "DataSourceFieldName", converter: AWS::Kendra::Converters::ConfluenceBlogFieldName

    # The format for date fields in the data source. If the field specified
    # in `DataSourceFieldName` is a date field you must specify the date
    # format. If the field is not a date field, an exception is thrown.
    member date_field_format : ::String, "DateFieldFormat"

    # The name of the index field to map to the Confluence data source
    # field. The index field type must match the Confluence field type.
    member index_field_name : ::String, "IndexFieldName"

    define_shape_methods
  end

  # Provides the configuration information to connect to Confluence as your
  # data source.
  class ConfluenceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of your Confluence instance. Use the full URL of the server.
    # For example, *https://server.example.com:port/*. You can also use an
    # IP address, for example, *https://192.168.1.113/*.
    member server_url : ::String, "ServerUrl", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Manager secret that
    # contains the user name and password required to connect to the
    # Confluence instance. If you use Confluence Cloud, you use a generated
    # API token as the password.
    #
    # You can also provide authentication credentials in the form of a
    # personal access token. For more information, see [Using a Confluence
    # data
    # source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-confluence.html).
    member secret_arn : ::String, "SecretArn", required: true

    # **Required.**
    # The version or the type of Confluence installation to connect to.
    member version : (AWS::Kendra::ConfluenceVersion | ::String), "Version", converter: AWS::Kendra::Converters::ConfluenceVersion, required: true

    # Configuration information for indexing Confluence spaces.
    member space_configuration : AWS::Kendra::ConfluenceSpaceConfiguration, "SpaceConfiguration"

    # Configuration information for indexing Confluence pages.
    member page_configuration : AWS::Kendra::ConfluencePageConfiguration, "PageConfiguration"

    # Configuration information for indexing Confluence blogs.
    member blog_configuration : AWS::Kendra::ConfluenceBlogConfiguration, "BlogConfiguration"

    # Configuration information for indexing attachments to Confluence blogs
    # and pages.
    member attachment_configuration : AWS::Kendra::ConfluenceAttachmentConfiguration, "AttachmentConfiguration"

    # Configuration information for an Amazon Virtual Private Cloud to
    # connect to your Confluence. For more information, see [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    # A list of regular expression patterns to include certain blog posts,
    # pages, spaces, or attachments in your Confluence. Content that matches
    # the patterns are included in the index. Content that doesn't match the
    # patterns is excluded from the index. If content matches both an
    # inclusion and exclusion pattern, the exclusion pattern takes
    # precedence and the content isn't included in the index.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain blog posts,
    # pages, spaces, or attachments in your Confluence. Content that matches
    # the patterns are excluded from the index. Content that doesn't match
    # the patterns is included in the index. If content matches both an
    # inclusion and exclusion pattern, the exclusion pattern takes
    # precedence and the content isn't included in the index.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # Configuration information to connect to your Confluence URL instance
    # via a web proxy. You can use this option for Confluence Server.
    #
    # You must provide the website host name and port number. For example,
    # the host name of *https://a.example.com/page1.html* is "a.example.com"
    # and the port is 443, the standard port for HTTPS.
    #
    # Web proxy credentials are optional and you can use them to connect to
    # a web proxy server that requires basic authentication of user name and
    # password. To store web proxy credentials, you use a secret in Secrets
    # Manager.
    #
    # It is recommended that you follow best security practices when
    # configuring your web proxy. This includes setting up throttling,
    # setting up logging and monitoring, and applying security patches on a
    # regular basis. If you use your web proxy with multiple data sources,
    # sync jobs that occur at the same time could strain the load on your
    # proxy. It is recommended you prepare your proxy beforehand for any
    # security and load requirements.
    member proxy_configuration : AWS::Kendra::ProxyConfiguration, "ProxyConfiguration"

    # Whether you want to connect to Confluence using basic authentication
    # of user name and password, or a personal access token. You can use a
    # personal access token for Confluence Server.
    member authentication_type : (AWS::Kendra::ConfluenceAuthenticationType | ::String), "AuthenticationType", converter: AWS::Kendra::Converters::ConfluenceAuthenticationType

    define_shape_methods
  end

  # Configuration of the page settings for the Confluence data source.
  class ConfluencePageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Maps attributes or field names of Confluence pages to Amazon Kendra
    # index field names. To create custom fields, use the `UpdateIndex` API
    # before you map to Confluence fields. For more information, see
    # [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Confluence data source field names must exist in your Confluence
    # custom metadata.
    #
    # If you specify the `PageFieldMappings` parameter, you must specify at
    # least one field mapping.
    member page_field_mappings : ::Array(AWS::Kendra::ConfluencePageToIndexFieldMapping), "PageFieldMappings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ConfluencePageFieldName, ConfluencePageFieldName,
    {Author, "AUTHOR", ""},
    {ContentStatus, "CONTENT_STATUS", ""},
    {CreatedDate, "CREATED_DATE", ""},
    {DisplayUrl, "DISPLAY_URL", ""},
    {ItemType, "ITEM_TYPE", ""},
    {Labels, "LABELS", ""},
    {ModifiedDate, "MODIFIED_DATE", ""},
    {ParentId, "PARENT_ID", ""},
    {SpaceKey, "SPACE_KEY", ""},
    {SpaceName, "SPACE_NAME", ""},
    {Url, "URL", ""},
    {Version, "VERSION", ""},
  )

  # Maps attributes or field names of Confluence pages to Amazon Kendra
  # index field names. To create custom fields, use the `UpdateIndex` API
  # before you map to Confluence fields. For more information, see [Mapping
  # data source
  # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
  # The Confluence data source field names must exist in your Confluence
  # custom metadata.
  class ConfluencePageToIndexFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the field in the data source.
    member data_source_field_name : (AWS::Kendra::ConfluencePageFieldName | ::String), "DataSourceFieldName", converter: AWS::Kendra::Converters::ConfluencePageFieldName

    # The format for date fields in the data source. If the field specified
    # in `DataSourceFieldName` is a date field you must specify the date
    # format. If the field is not a date field, an exception is thrown.
    member date_field_format : ::String, "DateFieldFormat"

    # The name of the index field to map to the Confluence data source
    # field. The index field type must match the Confluence field type.
    member index_field_name : ::String, "IndexFieldName"

    define_shape_methods
  end

  # Configuration information for indexing Confluence spaces.
  class ConfluenceSpaceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # `TRUE` to index personal spaces. You can add restrictions to items in
    # personal spaces. If personal spaces are indexed, queries without user
    # context information may return restricted items from a personal space
    # in their results. For more information, see [Filtering on user
    # context](https://docs.aws.amazon.com/kendra/latest/dg/user-context-filter.html).
    member crawl_personal_spaces : ::Bool, "CrawlPersonalSpaces", default: false

    # `TRUE` to index archived spaces.
    member crawl_archived_spaces : ::Bool, "CrawlArchivedSpaces", default: false

    # A list of space keys for Confluence spaces. If you include a key, the
    # blogs, documents, and attachments in the space are indexed. Spaces
    # that aren't in the list aren't indexed. A space in the list must
    # exist. Otherwise, Amazon Kendra logs an error when the data source is
    # synchronized. If a space is in both the `IncludeSpaces` and the
    # `ExcludeSpaces` list, the space is excluded.
    member include_spaces : ::Array(::String), "IncludeSpaces"

    # A list of space keys of Confluence spaces. If you include a key, the
    # blogs, documents, and attachments in the space are not indexed. If a
    # space is in both the `ExcludeSpaces` and the `IncludeSpaces` list, the
    # space is excluded.
    member exclude_spaces : ::Array(::String), "ExcludeSpaces"

    # Maps attributes or field names of Confluence spaces to Amazon Kendra
    # index field names. To create custom fields, use the `UpdateIndex` API
    # before you map to Confluence fields. For more information, see
    # [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Confluence data source field names must exist in your Confluence
    # custom metadata.
    #
    # If you specify the `SpaceFieldMappings` parameter, you must specify at
    # least one field mapping.
    member space_field_mappings : ::Array(AWS::Kendra::ConfluenceSpaceToIndexFieldMapping), "SpaceFieldMappings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ConfluenceSpaceFieldName, ConfluenceSpaceFieldName,
    {DisplayUrl, "DISPLAY_URL", ""},
    {ItemType, "ITEM_TYPE", ""},
    {SpaceKey, "SPACE_KEY", ""},
    {Url, "URL", ""},
  )

  # Maps attributes or field names of Confluence spaces to Amazon Kendra
  # index field names. To create custom fields, use the `UpdateIndex` API
  # before you map to Confluence fields. For more information, see [Mapping
  # data source
  # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
  # The Confluence data source field names must exist in your Confluence
  # custom metadata.
  class ConfluenceSpaceToIndexFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the field in the data source.
    member data_source_field_name : (AWS::Kendra::ConfluenceSpaceFieldName | ::String), "DataSourceFieldName", converter: AWS::Kendra::Converters::ConfluenceSpaceFieldName

    # The format for date fields in the data source. If the field specified
    # in `DataSourceFieldName` is a date field you must specify the date
    # format. If the field is not a date field, an exception is thrown.
    member date_field_format : ::String, "DateFieldFormat"

    # The name of the index field to map to the Confluence data source
    # field. The index field type must match the Confluence field type.
    member index_field_name : ::String, "IndexFieldName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ConfluenceVersion, ConfluenceVersion,
    {Cloud, "CLOUD", ""},
    {Server, "SERVER", ""},
  )

  # Provides the configuration information that's required to connect to a
  # database.
  class ConnectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the host for the database. Can be either a string
    # (host.subdomain.domain.tld) or an IPv4 or IPv6 address.
    member database_host : ::String, "DatabaseHost", required: true

    # **Required.**
    # The port that the database uses for connections.
    member database_port : ::Int32, "DatabasePort", required: true

    # **Required.**
    # The name of the database containing the document data.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The name of the table that contains the document data.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Manager secret that
    # stores the credentials. The credentials should be a user-password
    # pair. For more information, see [Using a Database Data
    # Source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-database.html).
    # For more information about Secrets Manager, see [What Is Secrets
    # Manager](https://docs.aws.amazon.com/secretsmanager/latest/userguide/intro.html)
    # in the *Secrets Manager* user guide.
    member secret_arn : ::String, "SecretArn", required: true

    define_shape_methods
  end

  # Provides the configuration information for your content sources, such as
  # data sources, FAQs, and content indexed directly via
  # [BatchPutDocument](https://docs.aws.amazon.com/kendra/latest/dg/API_BatchPutDocument.html).
  class ContentSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the data sources you want to use for your Amazon
    # Kendra experience.
    member data_source_ids : ::Array(::String), "DataSourceIds"

    # The identifier of the FAQs that you want to use for your Amazon Kendra
    # experience.
    member faq_ids : ::Array(::String), "FaqIds"

    # `TRUE` to use documents you indexed directly using the
    # `BatchPutDocument` API.
    member direct_put_content : ::Bool, "DirectPutContent", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ContentType, ContentType,
    {Pdf, "PDF", ""},
    {Html, "HTML", ""},
    {MsWord, "MS_WORD", ""},
    {PlainText, "PLAIN_TEXT", ""},
    {Ppt, "PPT", ""},
    {Rtf, "RTF", ""},
    {Xml, "XML", ""},
    {Xslt, "XSLT", ""},
    {MsExcel, "MS_EXCEL", ""},
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
    {Md, "MD", ""},
  )

  # A corrected misspelled word in a query.
  class Correction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The zero-based location in the response string or text where the
    # corrected word starts.
    member begin_offset : ::Int32, "BeginOffset"

    # The zero-based location in the response string or text where the
    # corrected word ends.
    member end_offset : ::Int32, "EndOffset"

    # The string or text of a misspelled word in a query.
    member term : ::String, "Term"

    # The string or text of a corrected misspelled word in a query.
    member corrected_term : ::String, "CorrectedTerm"

    define_shape_methods
  end

  class CreateAccessControlConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index to create an access control configuration
    # for your documents.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # A name for the access control configuration.
    member name : ::String, "Name", required: true

    # A description for the access control configuration.
    member description : ::String, "Description"

    # Information on principals (users and/or groups) and which documents
    # they should have access to. This is useful for user context filtering,
    # where search results are filtered based on the user or their group
    # access to documents.
    member access_control_list : ::Array(AWS::Kendra::Principal), "AccessControlList"

    # The list of
    # [principal](https://docs.aws.amazon.com/kendra/latest/dg/API_Principal.html)
    # lists that define the hierarchy for which documents users should have
    # access to.
    member hierarchical_access_control_list : ::Array(AWS::Kendra::HierarchicalPrincipal), "HierarchicalAccessControlList"

    # A token that you provide to identify the request to create an access
    # control configuration. Multiple calls to the
    # `CreateAccessControlConfiguration` API with the same client token will
    # create only one access control configuration.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessControlConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the access control configuration for your documents
    # in an index.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class CreateDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the data source connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # The identifier of the index you want to use with the data source
    # connector.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The type of data source repository. For example, `SHAREPOINT`.
    member type_ : (AWS::Kendra::DataSourceType | ::String), "Type", converter: AWS::Kendra::Converters::DataSourceType, required: true

    # Configuration information to connect to your data source repository.
    #
    # You can't specify the `Configuration` parameter when the `Type`
    # parameter is set to `CUSTOM`. If you do, you receive a
    # `ValidationException` exception.
    #
    # The `Configuration` parameter is required for all other data sources.
    member configuration : AWS::Kendra::DataSourceConfiguration, "Configuration"

    # Configuration information for an Amazon Virtual Private Cloud to
    # connect to your data source. For more information, see [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    # A description for the data source connector.
    member description : ::String, "Description"

    # Sets the frequency for Amazon Kendra to check the documents in your
    # data source repository and update the index. If you don't set a
    # schedule Amazon Kendra will not periodically update the index. You can
    # call the `StartDataSourceSyncJob` API to update the index.
    #
    # Specify a `cron-` format schedule string or an empty string to
    # indicate that the index is updated on demand.
    #
    # You can't specify the `Schedule` parameter when the `Type` parameter
    # is set to `CUSTOM`. If you do, you receive a `ValidationException`
    # exception.
    member schedule : ::String, "Schedule"

    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access the data source and required resources. For more information,
    # see [IAM access roles for Amazon
    # Kendra.](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    #
    # You can't specify the `RoleArn` parameter when the `Type` parameter is
    # set to `CUSTOM`. If you do, you receive a `ValidationException`
    # exception.
    #
    # The `RoleArn` parameter is required for all other data sources.
    member role_arn : ::String, "RoleArn"

    # A list of key-value pairs that identify or categorize the data source
    # connector. You can also use tags to help control access to the data
    # source connector. Tag keys and values can consist of Unicode letters,
    # digits, white space, and any of the following symbols: _ . : / = + -
    # @.
    member tags : ::Array(AWS::Kendra::Tag), "Tags"

    # A token that you provide to identify the request to create a data
    # source connector. Multiple calls to the `CreateDataSource` API with
    # the same client token will create only one data source connector.
    member client_token : ::String, "ClientToken"

    # The code for a language. This allows you to support a language for all
    # documents when creating the data source connector. English is
    # supported by default. For more information on supported languages,
    # including their codes, see [Adding documents in languages other than
    # English](https://docs.aws.amazon.com/kendra/latest/dg/in-adding-languages.html).
    member language_code : ::String, "LanguageCode"

    # Configuration information for altering document metadata and content
    # during the document ingestion process.
    #
    # For more information on how to create, modify and delete document
    # metadata, or make other content alterations when you ingest documents
    # into Amazon Kendra, see [Customizing document metadata during the
    # ingestion
    # process](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html).
    member custom_document_enrichment_configuration : AWS::Kendra::CustomDocumentEnrichmentConfiguration, "CustomDocumentEnrichmentConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data source connector.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class CreateExperienceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for your Amazon Kendra experience.
    member name : ::String, "Name", required: true

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access `Query` API, `GetQuerySuggestions` API, and other required
    # APIs. The role also must include permission to access IAM Identity
    # Center that stores your user and group information. For more
    # information, see [IAM access roles for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    member role_arn : ::String, "RoleArn"

    # Configuration information for your Amazon Kendra experience. This
    # includes `ContentSourceConfiguration`, which specifies the data source
    # IDs and/or FAQ IDs, and `UserIdentityConfiguration`, which specifies
    # the user or group information to grant access to your Amazon Kendra
    # experience.
    member configuration : AWS::Kendra::ExperienceConfiguration, "Configuration"

    # A description for your Amazon Kendra experience.
    member description : ::String, "Description"

    # A token that you provide to identify the request to create your Amazon
    # Kendra experience. Multiple calls to the `CreateExperience` API with
    # the same client token creates only one Amazon Kendra experience.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateExperienceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of your Amazon Kendra experience.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class CreateFaqRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for the FAQ.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # A name for the FAQ.
    member name : ::String, "Name", required: true

    # A description for the FAQ.
    member description : ::String, "Description"

    # **Required.**
    # The path to the FAQ file in S3.
    member s3_path : AWS::Kendra::S3Path, "S3Path", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access the S3 bucket that contains the FAQ file. For more information,
    # see [IAM access roles for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    member role_arn : ::String, "RoleArn", required: true

    # A list of key-value pairs that identify the FAQ. You can use the tags
    # to identify and organize your resources and to control access to
    # resources.
    member tags : ::Array(AWS::Kendra::Tag), "Tags"

    # The format of the FAQ input file. You can choose between a basic CSV
    # format, a CSV format that includes customs attributes in a header, and
    # a JSON format that includes custom attributes.
    #
    # The default format is CSV.
    #
    # The format must match the format of the file stored in the S3 bucket
    # identified in the `S3Path` parameter.
    #
    # For more information, see [Adding questions and
    # answers](https://docs.aws.amazon.com/kendra/latest/dg/in-creating-faq.html).
    member file_format : (AWS::Kendra::FaqFileFormat | ::String), "FileFormat", converter: AWS::Kendra::Converters::FaqFileFormat

    # A token that you provide to identify the request to create a FAQ.
    # Multiple calls to the `CreateFaqRequest` API with the same client
    # token will create only one FAQ.
    member client_token : ::String, "ClientToken"

    # The code for a language. This allows you to support a language for the
    # FAQ document. English is supported by default. For more information on
    # supported languages, including their codes, see [Adding documents in
    # languages other than
    # English](https://docs.aws.amazon.com/kendra/latest/dg/in-adding-languages.html).
    member language_code : ::String, "LanguageCode"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFaqResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the FAQ.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateFeaturedResultsSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index that you want to use for featuring
    # results.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # A name for the set of featured results.
    member featured_results_set_name : ::String, "FeaturedResultsSetName", required: true

    # A description for the set of featured results.
    member description : ::String, "Description"

    # A token that you provide to identify the request to create a set of
    # featured results. Multiple calls to the `CreateFeaturedResultsSet` API
    # with the same client token will create only one featured results set.
    member client_token : ::String, "ClientToken"

    # The current status of the set of featured results. When the value is
    # `ACTIVE`, featured results are ready for use. You can still configure
    # your settings before setting the status to `ACTIVE`. You can set the
    # status to `ACTIVE` or `INACTIVE` using the
    # [UpdateFeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_UpdateFeaturedResultsSet.html)
    # API. The queries you specify for featured results must be unique per
    # featured results set for each index, whether the status is `ACTIVE` or
    # `INACTIVE`.
    member status : (AWS::Kendra::FeaturedResultsSetStatus | ::String), "Status", converter: AWS::Kendra::Converters::FeaturedResultsSetStatus

    # A list of queries for featuring results. For more information on the
    # list of queries, see
    # [FeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_FeaturedResultsSet.html).
    member query_texts : ::Array(::String), "QueryTexts"

    # A list of document IDs for the documents you want to feature at the
    # top of the search results page. For more information on the list of
    # documents, see
    # [FeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_FeaturedResultsSet.html).
    member featured_documents : ::Array(AWS::Kendra::FeaturedDocument), "FeaturedDocuments"

    # A list of key-value pairs that identify or categorize the featured
    # results set. You can also use tags to help control access to the
    # featured results set. Tag keys and values can consist of Unicode
    # letters, digits, white space, and any of the following symbols:_ . : /
    # = + - @.
    member tags : ::Array(AWS::Kendra::Tag), "Tags"

    define_shape_methods
  end

  class CreateFeaturedResultsSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information on the set of featured results. This includes the
    # identifier of the featured results set, whether the featured results
    # set is active or inactive, when the featured results set was created,
    # and more.
    member featured_results_set : AWS::Kendra::FeaturedResultsSet, "FeaturedResultsSet"

    define_shape_methods
  end

  class CreateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the index.
    member name : ::String, "Name", required: true

    # The Amazon Kendra edition to use for the index. Choose
    # `DEVELOPER_EDITION` for indexes intended for development, testing, or
    # proof of concept. Use `ENTERPRISE_EDITION` for production. Use
    # `GEN_AI_ENTERPRISE_EDITION` for creating generative AI applications.
    # Once you set the edition for an index, it can't be changed.
    #
    # The `Edition` parameter is optional. If you don't supply a value, the
    # default is `ENTERPRISE_EDITION`.
    #
    # For more information on quota limits for Gen AI Enterprise Edition,
    # Enterprise Edition, and Developer Edition indices, see
    # [Quotas](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html).
    member edition : (AWS::Kendra::IndexEdition | ::String), "Edition", converter: AWS::Kendra::Converters::IndexEdition

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access your Amazon CloudWatch logs and metrics. For more information,
    # see [IAM access roles for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    member role_arn : ::String, "RoleArn", required: true

    # The identifier of the KMS customer managed key (CMK) that's used to
    # encrypt data indexed by Amazon Kendra. Amazon Kendra doesn't support
    # asymmetric CMKs.
    member server_side_encryption_configuration : AWS::Kendra::ServerSideEncryptionConfiguration, "ServerSideEncryptionConfiguration"

    # A description for the index.
    member description : ::String, "Description"

    # A token that you provide to identify the request to create an index.
    # Multiple calls to the `CreateIndex` API with the same client token
    # will create only one index.
    member client_token : ::String, "ClientToken"

    # A list of key-value pairs that identify or categorize the index. You
    # can also use tags to help control access to the index. Tag keys and
    # values can consist of Unicode letters, digits, white space, and any of
    # the following symbols: _ . : / = + - @.
    member tags : ::Array(AWS::Kendra::Tag), "Tags"

    # The user token configuration.
    #
    # **Important:**
    #
    # If you're using an Amazon Kendra Gen AI Enterprise Edition index and
    # you try to use `UserTokenConfigurations` to configure user context
    # policy, Amazon Kendra returns a `ValidationException` error.
    member user_token_configurations : ::Array(AWS::Kendra::UserTokenConfiguration), "UserTokenConfigurations"

    # The user context policy.
    #
    # **Important:**
    #
    # If you're using an Amazon Kendra Gen AI Enterprise Edition index, you
    # can only use `ATTRIBUTE_FILTER` to filter search results by user
    # context. If you're using an Amazon Kendra Gen AI Enterprise Edition
    # index and you try to use `USER_TOKEN` to configure user context
    # policy, Amazon Kendra returns a `ValidationException` error.
    #
    # ATTRIBUTE_FILTER
    #
    # All indexed content is searchable and displayable for all users. If
    # you want to filter search results on user context, you can use the
    # attribute filters of `_user_id` and `_group_ids` or you can provide
    # user and group information in `UserContext`.
    #
    # USER_TOKEN
    #
    # Enables token-based user access control to filter search results on
    # user context. All documents with no access control and all documents
    # accessible to the user will be searchable and displayable.
    member user_context_policy : (AWS::Kendra::UserContextPolicy | ::String), "UserContextPolicy", converter: AWS::Kendra::Converters::UserContextPolicy

    # Gets users and groups from IAM Identity Center identity source. To
    # configure this, see
    # [UserGroupResolutionConfiguration](https://docs.aws.amazon.com/kendra/latest/dg/API_UserGroupResolutionConfiguration.html).
    # This is useful for user context filtering, where search results are
    # filtered based on the user or their group access to documents.
    #
    # **Important:**
    #
    # If you're using an Amazon Kendra Gen AI Enterprise Edition index,
    # `UserGroupResolutionConfiguration` isn't supported.
    member user_group_resolution_configuration : AWS::Kendra::UserGroupResolutionConfiguration, "UserGroupResolutionConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", edition="
      @edition.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", server_side_encryption_configuration="
      io << "[REDACTED]"
      io << ", description="
      @description.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", user_token_configurations="
      @user_token_configurations.inspect(io)
      io << ", user_context_policy="
      @user_context_policy.inspect(io)
      io << ", user_group_resolution_configuration="
      @user_group_resolution_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the index. Use this identifier when you query an
    # index, set up a data source, or index a document.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateQuerySuggestionsBlockListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index you want to create a query suggestions
    # block list for.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # A name for the block list.
    #
    # For example, the name 'offensive-words', which includes all offensive
    # words that could appear in user queries and need to be blocked from
    # suggestions.
    member name : ::String, "Name", required: true

    # A description for the block list.
    #
    # For example, the description "List of all offensive words that can
    # appear in user queries and need to be blocked from suggestions."
    member description : ::String, "Description"

    # **Required.**
    # The S3 path to your block list text file in your S3 bucket.
    #
    # Each block word or phrase should be on a separate line in a text file.
    #
    # For information on the current quota limits for block lists, see
    # [Quotas for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html).
    member source_s3_path : AWS::Kendra::S3Path, "SourceS3Path", required: true

    # A token that you provide to identify the request to create a query
    # suggestions block list.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access your S3 bucket that contains the block list text file. For more
    # information, see [IAM access roles for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    member role_arn : ::String, "RoleArn", required: true

    # A list of key-value pairs that identify or categorize the block list.
    # Tag keys and values can consist of Unicode letters, digits, white
    # space, and any of the following symbols: _ . : / = + - @.
    member tags : ::Array(AWS::Kendra::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateQuerySuggestionsBlockListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the block list.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateThesaurusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for the thesaurus.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # A name for the thesaurus.
    member name : ::String, "Name", required: true

    # A description for the thesaurus.
    member description : ::String, "Description"

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access your S3 bucket that contains the thesaurus file. For more
    # information, see [IAM access roles for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    member role_arn : ::String, "RoleArn", required: true

    # A list of key-value pairs that identify or categorize the thesaurus.
    # You can also use tags to help control access to the thesaurus. Tag
    # keys and values can consist of Unicode letters, digits, white space,
    # and any of the following symbols: _ . : / = + - @.
    member tags : ::Array(AWS::Kendra::Tag), "Tags"

    # **Required.**
    # The path to the thesaurus file in S3.
    member source_s3_path : AWS::Kendra::S3Path, "SourceS3Path", required: true

    # A token that you provide to identify the request to create a
    # thesaurus. Multiple calls to the `CreateThesaurus` API with the same
    # client token will create only one thesaurus.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateThesaurusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the thesaurus.
    member id : ::String, "Id"

    define_shape_methods
  end

  # Provides the configuration information for altering document metadata
  # and content during the document ingestion process.
  #
  # For more information, see [Customizing document metadata during the
  # ingestion
  # process](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html).
  class CustomDocumentEnrichmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration information to alter document attributes or metadata
    # fields and content when ingesting documents into Amazon Kendra.
    member inline_configurations : ::Array(AWS::Kendra::InlineCustomDocumentEnrichmentConfiguration), "InlineConfigurations"

    # Configuration information for invoking a Lambda function in Lambda on
    # the original or raw documents before extracting their metadata and
    # text. You can use a Lambda function to apply advanced logic for
    # creating, modifying, or deleting document metadata and content. For
    # more information, see [Advanced data
    # manipulation](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html#advanced-data-manipulation).
    member pre_extraction_hook_configuration : AWS::Kendra::HookConfiguration, "PreExtractionHookConfiguration"

    # Configuration information for invoking a Lambda function in Lambda on
    # the structured documents with their metadata and text extracted. You
    # can use a Lambda function to apply advanced logic for creating,
    # modifying, or deleting document metadata and content. For more
    # information, see [Advanced data
    # manipulation](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html#advanced-data-manipulation).
    member post_extraction_hook_configuration : AWS::Kendra::HookConfiguration, "PostExtractionHookConfiguration"

    # The Amazon Resource Name (ARN) of an IAM role with permission to run
    # `PreExtractionHookConfiguration` and `PostExtractionHookConfiguration`
    # for altering document metadata and content during the document
    # ingestion process. For more information, see [an IAM roles for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # Provides the configuration information for an Amazon Kendra data source.
  class DataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides the configuration information to connect to an Amazon S3
    # bucket as your data source.
    #
    # **Note:**
    #
    # Amazon Kendra now supports an upgraded Amazon S3 connector.
    #
    # You must now use the
    # [TemplateConfiguration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_TemplateConfiguration.html)
    # object instead of the `S3DataSourceConfiguration` object to configure
    # your connector.
    #
    # Connectors configured using the older console and API architecture
    # will continue to function as configured. However, you won't be able to
    # edit or update them. If you want to edit or update your connector
    # configuration, you must create a new connector.
    #
    # We recommended migrating your connector workflow to the upgraded
    # version. Support for connectors configured using the older
    # architecture is scheduled to end by June 2024.
    member s3_configuration : AWS::Kendra::S3DataSourceConfiguration, "S3Configuration"

    # Provides the configuration information to connect to Microsoft
    # SharePoint as your data source.
    member share_point_configuration : AWS::Kendra::SharePointConfiguration, "SharePointConfiguration"

    # Provides the configuration information to connect to a database as
    # your data source.
    member database_configuration : AWS::Kendra::DatabaseConfiguration, "DatabaseConfiguration"

    # Provides the configuration information to connect to Salesforce as
    # your data source.
    member salesforce_configuration : AWS::Kendra::SalesforceConfiguration, "SalesforceConfiguration"

    # Provides the configuration information to connect to Microsoft
    # OneDrive as your data source.
    member one_drive_configuration : AWS::Kendra::OneDriveConfiguration, "OneDriveConfiguration"

    # Provides the configuration information to connect to ServiceNow as
    # your data source.
    member service_now_configuration : AWS::Kendra::ServiceNowConfiguration, "ServiceNowConfiguration"

    # Provides the configuration information to connect to Confluence as
    # your data source.
    member confluence_configuration : AWS::Kendra::ConfluenceConfiguration, "ConfluenceConfiguration"

    # Provides the configuration information to connect to Google Drive as
    # your data source.
    member google_drive_configuration : AWS::Kendra::GoogleDriveConfiguration, "GoogleDriveConfiguration"

    member web_crawler_configuration : AWS::Kendra::WebCrawlerConfiguration, "WebCrawlerConfiguration"

    # Provides the configuration information to connect to WorkDocs as your
    # data source.
    member work_docs_configuration : AWS::Kendra::WorkDocsConfiguration, "WorkDocsConfiguration"

    # Provides the configuration information to connect to Amazon FSx as
    # your data source.
    #
    # **Note:**
    #
    # Amazon Kendra now supports an upgraded Amazon FSx Windows connector.
    #
    # You must now use the
    # [TemplateConfiguration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_TemplateConfiguration.html)
    # object instead of the `FsxConfiguration` object to configure your
    # connector.
    #
    # Connectors configured using the older console and API architecture
    # will continue to function as configured. However, you won't be able to
    # edit or update them. If you want to edit or update your connector
    # configuration, you must create a new connector.
    #
    # We recommended migrating your connector workflow to the upgraded
    # version. Support for connectors configured using the older
    # architecture is scheduled to end by June 2024.
    member fsx_configuration : AWS::Kendra::FsxConfiguration, "FsxConfiguration"

    # Provides the configuration information to connect to Slack as your
    # data source.
    #
    # **Note:**
    #
    # Amazon Kendra now supports an upgraded Slack connector.
    #
    # You must now use the
    # [TemplateConfiguration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_TemplateConfiguration.html)
    # object instead of the `SlackConfiguration` object to configure your
    # connector.
    #
    # Connectors configured using the older console and API architecture
    # will continue to function as configured. However, you won't be able to
    # edit or update them. If you want to edit or update your connector
    # configuration, you must create a new connector.
    #
    # We recommended migrating your connector workflow to the upgraded
    # version. Support for connectors configured using the older
    # architecture is scheduled to end by June 2024.
    member slack_configuration : AWS::Kendra::SlackConfiguration, "SlackConfiguration"

    # Provides the configuration information to connect to Box as your data
    # source.
    member box_configuration : AWS::Kendra::BoxConfiguration, "BoxConfiguration"

    # Provides the configuration information to connect to Quip as your data
    # source.
    member quip_configuration : AWS::Kendra::QuipConfiguration, "QuipConfiguration"

    # Provides the configuration information to connect to Jira as your data
    # source.
    member jira_configuration : AWS::Kendra::JiraConfiguration, "JiraConfiguration"

    # Provides the configuration information to connect to GitHub as your
    # data source.
    #
    # **Note:**
    #
    # Amazon Kendra now supports an upgraded GitHub connector.
    #
    # You must now use the
    # [TemplateConfiguration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_TemplateConfiguration.html)
    # object instead of the `GitHubConfiguration` object to configure your
    # connector.
    #
    # Connectors configured using the older console and API architecture
    # will continue to function as configured. However, you won’t be able
    # to edit or update them. If you want to edit or update your connector
    # configuration, you must create a new connector.
    #
    # We recommended migrating your connector workflow to the upgraded
    # version. Support for connectors configured using the older
    # architecture is scheduled to end by June 2024.
    member git_hub_configuration : AWS::Kendra::GitHubConfiguration, "GitHubConfiguration"

    # **Deprecated.** Deprecated AlfrescoConfiguration in favor of
    # TemplateConfiguration
    #
    # Provides the configuration information to connect to Alfresco as your
    # data source.
    #
    # **Note:**
    #
    # Support for `AlfrescoConfiguration` ended May 2023. We recommend
    # migrating to or using the Alfresco data source template schema /
    # [TemplateConfiguration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_TemplateConfiguration.html)
    # API.
    member alfresco_configuration : AWS::Kendra::AlfrescoConfiguration, "AlfrescoConfiguration"

    # Provides a template for the configuration information to connect to
    # your data source.
    member template_configuration : AWS::Kendra::TemplateConfiguration, "TemplateConfiguration"

    define_shape_methods
  end

  # Data source information for user context filtering.
  class DataSourceGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the group you want to add to your list of groups.
    # This is for filtering search results based on the groups' access to
    # documents.
    member group_id : ::String, "GroupId", required: true

    # **Required.**
    # The identifier of the data source group you want to add to your list
    # of data source groups. This is for filtering search results based on
    # the groups' access to documents in that data source.
    member data_source_id : ::String, "DataSourceId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::DataSourceStatus, DataSourceStatus,
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
    {Active, "ACTIVE", ""},
  )

  # Summary information for a Amazon Kendra data source.
  class DataSourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the data source.
    member name : ::String, "Name"

    # The identifier for the data source.
    member id : ::String, "Id"

    # The type of the data source.
    member type_ : (AWS::Kendra::DataSourceType | ::String), "Type", converter: AWS::Kendra::Converters::DataSourceType

    # The Unix timestamp when the data source connector was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the data source connector was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the data source. When the status is `ACTIVE` the data
    # source is ready to use.
    member status : (AWS::Kendra::DataSourceStatus | ::String), "Status", converter: AWS::Kendra::Converters::DataSourceStatus

    # The code for a language. This shows a supported language for all
    # documents in the data source. English is supported by default. For
    # more information on supported languages, including their codes, see
    # [Adding documents in languages other than
    # English](https://docs.aws.amazon.com/kendra/latest/dg/in-adding-languages.html).
    member language_code : ::String, "LanguageCode"

    define_shape_methods
  end

  # Provides information about a data source synchronization job.
  class DataSourceSyncJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A identifier for the synchronization job.
    member execution_id : ::String, "ExecutionId"

    # The Unix timestamp when the synchronization job started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the synchronization job completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The execution status of the synchronization job. When the `Status`
    # field is set to `SUCCEEDED`, the synchronization job is done. If the
    # status code is set to `FAILED`, the `ErrorCode` and `ErrorMessage`
    # fields give you the reason for the failure.
    member status : (AWS::Kendra::DataSourceSyncJobStatus | ::String), "Status", converter: AWS::Kendra::Converters::DataSourceSyncJobStatus

    # If the `Status` field is set to `ERROR`, the `ErrorMessage` field
    # contains a description of the error that caused the synchronization to
    # fail.
    member error_message : ::String, "ErrorMessage"

    # If the `Status` field is set to `FAILED`, the `ErrorCode` field
    # indicates the reason the synchronization failed.
    member error_code : (AWS::Kendra::ErrorCode | ::String), "ErrorCode", converter: AWS::Kendra::Converters::ErrorCode

    # If the reason that the synchronization failed is due to an error with
    # the underlying data source, this field contains a code that identifies
    # the error.
    member data_source_error_code : ::String, "DataSourceErrorCode"

    # Maps a batch delete document request to a specific data source sync
    # job. This is optional and should only be supplied when documents are
    # deleted by a data source connector.
    member metrics : AWS::Kendra::DataSourceSyncJobMetrics, "Metrics"

    define_shape_methods
  end

  # Maps a particular data source sync job to a particular data source.
  class DataSourceSyncJobMetricTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the data source that is running the sync job.
    member data_source_id : ::String, "DataSourceId", required: true

    # The ID of the sync job that is running on the data source.
    #
    # If the ID of a sync job is not provided and there is a sync job
    # running, then the ID of this sync job is used and metrics are
    # generated for this sync job.
    #
    # If the ID of a sync job is not provided and there is no sync job
    # running, then no metrics are generated and documents are
    # indexed/deleted at the index level without sync job metrics included.
    member data_source_sync_job_id : ::String, "DataSourceSyncJobId"

    define_shape_methods
  end

  # Maps a batch delete document request to a specific data source sync job.
  # This is optional and should only be supplied when documents are deleted
  # by a data source connector.
  class DataSourceSyncJobMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of documents added from the data source up to now in the
    # data source sync.
    member documents_added : ::String, "DocumentsAdded"

    # The number of documents modified in the data source up to now in the
    # data source sync run.
    member documents_modified : ::String, "DocumentsModified"

    # The number of documents deleted from the data source up to now in the
    # data source sync run.
    member documents_deleted : ::String, "DocumentsDeleted"

    # The number of documents that failed to sync from the data source up to
    # now in the data source sync run.
    member documents_failed : ::String, "DocumentsFailed"

    # The current number of documents crawled by the current sync job in the
    # data source.
    member documents_scanned : ::String, "DocumentsScanned"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::DataSourceSyncJobStatus, DataSourceSyncJobStatus,
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Syncing, "SYNCING", ""},
    {Incomplete, "INCOMPLETE", ""},
    {Stopping, "STOPPING", ""},
    {Aborted, "ABORTED", ""},
    {SyncingIndexing, "SYNCING_INDEXING", ""},
  )

  # Maps attributes or field names of the documents synced from the data
  # source to Amazon Kendra index field names. You can set up field mappings
  # for each data source when calling
  # [CreateDataSource](https://docs.aws.amazon.com/kendra/latest/APIReference/API_CreateDataSource.html)
  # or
  # [UpdateDataSource](https://docs.aws.amazon.com/kendra/latest/APIReference/API_UpdateDataSource.html)
  # API. To create custom fields, use the `UpdateIndex` API to first create
  # an index field and then map to the data source field. For more
  # information, see [Mapping data source
  # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
  class DataSourceToIndexFieldMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field in the data source. You must first create the
    # index field using the `UpdateIndex` API.
    member data_source_field_name : ::String, "DataSourceFieldName", required: true

    # **Required.**
    # The name of the index field to map to the data source field. The index
    # field type must match the data source field type.
    member index_field_name : ::String, "IndexFieldName", required: true

    # The format for date fields in the data source. If the field specified
    # in `DataSourceFieldName` is a date field, you must specify the date
    # format. If the field is not a date field, an exception is thrown.
    member date_field_format : ::String, "DateFieldFormat"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::DataSourceType, DataSourceType,
    {S3, "S3", ""},
    {Sharepoint, "SHAREPOINT", ""},
    {Database, "DATABASE", ""},
    {Salesforce, "SALESFORCE", ""},
    {Onedrive, "ONEDRIVE", ""},
    {Servicenow, "SERVICENOW", ""},
    {Custom, "CUSTOM", ""},
    {Confluence, "CONFLUENCE", ""},
    {Googledrive, "GOOGLEDRIVE", ""},
    {Webcrawler, "WEBCRAWLER", ""},
    {Workdocs, "WORKDOCS", ""},
    {Fsx, "FSX", ""},
    {Slack, "SLACK", ""},
    {Box, "BOX", ""},
    {Quip, "QUIP", ""},
    {Jira, "JIRA", ""},
    {Github, "GITHUB", ""},
    {Alfresco, "ALFRESCO", ""},
    {Template, "TEMPLATE", ""},
  )

  # Provides the configuration information to connect to an Amazon VPC.
  class DataSourceVpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of identifiers for subnets within your Amazon VPC. The subnets
    # should be able to connect to each other in the VPC, and they should
    # have outgoing access to the Internet through a NAT device.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # A list of identifiers of security groups within your Amazon VPC. The
    # security groups should enable Amazon Kendra to connect to the data
    # source.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    define_shape_methods
  end

  # Provides the configuration information to an [Amazon Kendra supported
  # database](https://docs.aws.amazon.com/kendra/latest/dg/data-source-database.html).
  class DatabaseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of database engine that runs the database.
    member database_engine_type : (AWS::Kendra::DatabaseEngineType | ::String), "DatabaseEngineType", converter: AWS::Kendra::Converters::DatabaseEngineType, required: true

    # **Required.**
    # Configuration information that's required to connect to a database.
    member connection_configuration : AWS::Kendra::ConnectionConfiguration, "ConnectionConfiguration", required: true

    # **Required.**
    # Information about where the index should get the document information
    # from the database.
    member column_configuration : AWS::Kendra::ColumnConfiguration, "ColumnConfiguration", required: true

    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    # Information about the database column that provides information for
    # user context filtering.
    member acl_configuration : AWS::Kendra::AclConfiguration, "AclConfiguration"

    # Provides information about how Amazon Kendra uses quote marks around
    # SQL identifiers when querying a database data source.
    member sql_configuration : AWS::Kendra::SqlConfiguration, "SqlConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::DatabaseEngineType, DatabaseEngineType,
    {RdsAuroraMysql, "RDS_AURORA_MYSQL", ""},
    {RdsAuroraPostgresql, "RDS_AURORA_POSTGRESQL", ""},
    {RdsMysql, "RDS_MYSQL", ""},
    {RdsPostgresql, "RDS_POSTGRESQL", ""},
  )

  class DeleteAccessControlConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for an access control configuration.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifier of the access control configuration you want to delete.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeleteAccessControlConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data source connector you want to delete.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index used with the data source connector.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class DeleteExperienceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of your Amazon Kendra experience you want to delete.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class DeleteExperienceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFaqRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the FAQ you want to remove.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for the FAQ.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class DeleteIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index you want to delete.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeletePrincipalMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index you want to delete a group from.
    member index_id : ::String, "IndexId", required: true

    # The identifier of the data source you want to delete a group from.
    #
    # A group can be tied to multiple data sources. You can delete a group
    # from accessing documents in a certain data source. For example, the
    # groups "Research", "Engineering", and "Sales and Marketing" are all
    # tied to the company's documents stored in the data sources Confluence
    # and Salesforce. You want to delete "Research" and "Engineering" groups
    # from Salesforce, so that these groups cannot access customer-related
    # documents stored in Salesforce. Only "Sales and Marketing" should
    # access documents in the Salesforce data source.
    member data_source_id : ::String, "DataSourceId"

    # **Required.**
    # The identifier of the group you want to delete.
    member group_id : ::String, "GroupId", required: true

    # The timestamp identifier you specify to ensure Amazon Kendra does not
    # override the latest `DELETE` action with previous actions. The highest
    # number ID, which is the ordering ID, is the latest action you want to
    # process and apply on top of other actions with lower number IDs. This
    # prevents previous actions with lower number IDs from possibly
    # overriding the latest action.
    #
    # The ordering ID can be the Unix time of the last update you made to a
    # group members list. You would then provide this list when calling
    # `PutPrincipalMapping`. This ensures your `DELETE` action for that
    # updated group with the latest members list doesn't get overwritten by
    # earlier `DELETE` actions for the same group which are yet to be
    # processed.
    #
    # The default ordering ID is the current Unix time in milliseconds that
    # the action was received by Amazon Kendra.
    member ordering_id : ::Int64, "OrderingId"

    define_shape_methods
  end

  class DeleteQuerySuggestionsBlockListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for the block list.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifier of the block list you want to delete.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeleteThesaurusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the thesaurus you want to delete.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for the thesaurus.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class DescribeAccessControlConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for an access control configuration.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifier of the access control configuration you want to get
    # information on.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DescribeAccessControlConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the access control configuration.
    member name : ::String, "Name", required: true

    # The description for the access control configuration.
    member description : ::String, "Description"

    # The error message containing details if there are issues processing
    # the access control configuration.
    member error_message : ::String, "ErrorMessage"

    # Information on principals (users and/or groups) and which documents
    # they should have access to. This is useful for user context filtering,
    # where search results are filtered based on the user or their group
    # access to documents.
    member access_control_list : ::Array(AWS::Kendra::Principal), "AccessControlList"

    # The list of
    # [principal](https://docs.aws.amazon.com/kendra/latest/dg/API_Principal.html)
    # lists that define the hierarchy for which documents users should have
    # access to.
    member hierarchical_access_control_list : ::Array(AWS::Kendra::HierarchicalPrincipal), "HierarchicalAccessControlList"

    define_shape_methods
  end

  class DescribeDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data source connector.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index used with the data source connector.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class DescribeDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the data source connector.
    member id : ::String, "Id"

    # The identifier of the index used with the data source connector.
    member index_id : ::String, "IndexId"

    # The name for the data source connector.
    member name : ::String, "Name"

    # The type of the data source. For example, `SHAREPOINT`.
    member type_ : (AWS::Kendra::DataSourceType | ::String), "Type", converter: AWS::Kendra::Converters::DataSourceType

    # Configuration details for the data source connector. This shows how
    # the data source is configured. The configuration options for a data
    # source depend on the data source provider.
    member configuration : AWS::Kendra::DataSourceConfiguration, "Configuration"

    # Configuration information for an Amazon Virtual Private Cloud to
    # connect to your data source. For more information, see [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    # The Unix timestamp when the data source connector was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the data source connector was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The description for the data source connector.
    member description : ::String, "Description"

    # The current status of the data source connector. When the status is
    # `ACTIVE` the data source is ready to use. When the status is `FAILED`,
    # the `ErrorMessage` field contains the reason that the data source
    # failed.
    member status : (AWS::Kendra::DataSourceStatus | ::String), "Status", converter: AWS::Kendra::Converters::DataSourceStatus

    # The schedule for Amazon Kendra to update the index.
    member schedule : ::String, "Schedule"

    # The Amazon Resource Name (ARN) of the IAM role with permission to
    # access the data source and required resources.
    member role_arn : ::String, "RoleArn"

    # When the `Status` field value is `FAILED`, the `ErrorMessage` field
    # contains a description of the error that caused the data source to
    # fail.
    member error_message : ::String, "ErrorMessage"

    # The code for a language. This shows a supported language for all
    # documents in the data source. English is supported by default. For
    # more information on supported languages, including their codes, see
    # [Adding documents in languages other than
    # English](https://docs.aws.amazon.com/kendra/latest/dg/in-adding-languages.html).
    member language_code : ::String, "LanguageCode"

    # Configuration information for altering document metadata and content
    # during the document ingestion process when you describe a data source.
    #
    # For more information on how to create, modify and delete document
    # metadata, or make other content alterations when you ingest documents
    # into Amazon Kendra, see [Customizing document metadata during the
    # ingestion
    # process](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html).
    member custom_document_enrichment_configuration : AWS::Kendra::CustomDocumentEnrichmentConfiguration, "CustomDocumentEnrichmentConfiguration"

    define_shape_methods
  end

  class DescribeExperienceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of your Amazon Kendra experience you want to get
    # information on.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class DescribeExperienceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Shows the identifier of your Amazon Kendra experience.
    member id : ::String, "Id"

    # Shows the identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId"

    # Shows the name of your Amazon Kendra experience.
    member name : ::String, "Name"

    # Shows the endpoint URLs for your Amazon Kendra experiences. The URLs
    # are unique and fully hosted by Amazon Web Services.
    member endpoints : ::Array(AWS::Kendra::ExperienceEndpoint), "Endpoints"

    # Shows the configuration information for your Amazon Kendra experience.
    # This includes `ContentSourceConfiguration`, which specifies the data
    # source IDs and/or FAQ IDs, and `UserIdentityConfiguration`, which
    # specifies the user or group information to grant access to your Amazon
    # Kendra experience.
    member configuration : AWS::Kendra::ExperienceConfiguration, "Configuration"

    # The Unix timestamp when your Amazon Kendra experience was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when your Amazon Kendra experience was last
    # updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Shows the description for your Amazon Kendra experience.
    member description : ::String, "Description"

    # The current processing status of your Amazon Kendra experience. When
    # the status is `ACTIVE`, your Amazon Kendra experience is ready to use.
    # When the status is `FAILED`, the `ErrorMessage` field contains the
    # reason that this failed.
    member status : (AWS::Kendra::ExperienceStatus | ::String), "Status", converter: AWS::Kendra::Converters::ExperienceStatus

    # The Amazon Resource Name (ARN) of the IAM role with permission to
    # access the `Query` API, `QuerySuggestions` API, `SubmitFeedback` API,
    # and IAM Identity Center that stores your users and groups information.
    member role_arn : ::String, "RoleArn"

    # The reason your Amazon Kendra experience could not properly process.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class DescribeFaqRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the FAQ you want to get information on.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for the FAQ.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class DescribeFaqResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the FAQ.
    member id : ::String, "Id"

    # The identifier of the index for the FAQ.
    member index_id : ::String, "IndexId"

    # The name that you gave the FAQ when it was created.
    member name : ::String, "Name"

    # The description of the FAQ that you provided when it was created.
    member description : ::String, "Description"

    # The Unix timestamp when the FAQ was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the FAQ was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    member s3_path : AWS::Kendra::S3Path, "S3Path"

    # The status of the FAQ. It is ready to use when the status is `ACTIVE`.
    member status : (AWS::Kendra::FaqStatus | ::String), "Status", converter: AWS::Kendra::Converters::FaqStatus

    # The Amazon Resource Name (ARN) of the IAM role that provides access to
    # the S3 bucket containing the FAQ file.
    member role_arn : ::String, "RoleArn"

    # If the `Status` field is `FAILED`, the `ErrorMessage` field contains
    # the reason why the FAQ failed.
    member error_message : ::String, "ErrorMessage"

    # The file format used for the FAQ file.
    member file_format : (AWS::Kendra::FaqFileFormat | ::String), "FileFormat", converter: AWS::Kendra::Converters::FaqFileFormat

    # The code for a language. This shows a supported language for the FAQ
    # document. English is supported by default. For more information on
    # supported languages, including their codes, see [Adding documents in
    # languages other than
    # English](https://docs.aws.amazon.com/kendra/latest/dg/in-adding-languages.html).
    member language_code : ::String, "LanguageCode"

    define_shape_methods
  end

  class DescribeFeaturedResultsSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index used for featuring results.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifier of the set of featured results that you want to get
    # information on.
    member featured_results_set_id : ::String, "FeaturedResultsSetId", required: true

    define_shape_methods
  end

  class DescribeFeaturedResultsSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the set of featured results.
    member featured_results_set_id : ::String, "FeaturedResultsSetId"

    # The name for the set of featured results.
    member featured_results_set_name : ::String, "FeaturedResultsSetName"

    # The description for the set of featured results.
    member description : ::String, "Description"

    # The current status of the set of featured results. When the value is
    # `ACTIVE`, featured results are ready for use. You can still configure
    # your settings before setting the status to `ACTIVE`. You can set the
    # status to `ACTIVE` or `INACTIVE` using the
    # [UpdateFeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_UpdateFeaturedResultsSet.html)
    # API. The queries you specify for featured results must be unique per
    # featured results set for each index, whether the status is `ACTIVE` or
    # `INACTIVE`.
    member status : (AWS::Kendra::FeaturedResultsSetStatus | ::String), "Status", converter: AWS::Kendra::Converters::FeaturedResultsSetStatus

    # The list of queries for featuring results. For more information on the
    # list of queries, see
    # [FeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_FeaturedResultsSet.html).
    member query_texts : ::Array(::String), "QueryTexts"

    # The list of document IDs for the documents you want to feature with
    # their metadata information. For more information on the list of
    # featured documents, see
    # [FeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_FeaturedResultsSet.html).
    member featured_documents_with_metadata : ::Array(AWS::Kendra::FeaturedDocumentWithMetadata), "FeaturedDocumentsWithMetadata"

    # The list of document IDs that don't exist but you have specified as
    # featured documents. Amazon Kendra cannot feature these documents if
    # they don't exist in the index. You can check the status of a document
    # and its ID or check for documents with status errors using the
    # [BatchGetDocumentStatus](https://docs.aws.amazon.com/kendra/latest/dg/API_BatchGetDocumentStatus.html)
    # API.
    member featured_documents_missing : ::Array(AWS::Kendra::FeaturedDocumentMissing), "FeaturedDocumentsMissing"

    # The timestamp when the set of featured results was last updated.
    member last_updated_timestamp : ::Int64, "LastUpdatedTimestamp"

    # The Unix timestamp when the set of the featured results was created.
    member creation_timestamp : ::Int64, "CreationTimestamp"

    define_shape_methods
  end

  class DescribeIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index you want to get information on.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DescribeIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the index.
    member name : ::String, "Name"

    # The identifier of the index.
    member id : ::String, "Id"

    # The Amazon Kendra edition used for the index. You decide the edition
    # when you create the index.
    member edition : (AWS::Kendra::IndexEdition | ::String), "Edition", converter: AWS::Kendra::Converters::IndexEdition

    # The Amazon Resource Name (ARN) of the IAM role that gives Amazon
    # Kendra permission to write to your Amazon CloudWatch logs.
    member role_arn : ::String, "RoleArn"

    # The identifier of the KMS customer master key (CMK) that is used to
    # encrypt your data. Amazon Kendra doesn't support asymmetric CMKs.
    member server_side_encryption_configuration : AWS::Kendra::ServerSideEncryptionConfiguration, "ServerSideEncryptionConfiguration"

    # The current status of the index. When the value is `ACTIVE`, the index
    # is ready for use. If the `Status` field value is `FAILED`, the
    # `ErrorMessage` field contains a message that explains why.
    member status : (AWS::Kendra::IndexStatus | ::String), "Status", converter: AWS::Kendra::Converters::IndexStatus

    # The description for the index.
    member description : ::String, "Description"

    # The Unix timestamp when the index was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the index was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Configuration information for document metadata or fields. Document
    # metadata are fields or attributes associated with your documents. For
    # example, the company department name associated with each document.
    member document_metadata_configurations : ::Array(AWS::Kendra::DocumentMetadataConfiguration), "DocumentMetadataConfigurations"

    # Provides information about the number of FAQ questions and answers and
    # the number of text documents indexed.
    member index_statistics : AWS::Kendra::IndexStatistics, "IndexStatistics"

    # When the `Status` field value is `FAILED`, the `ErrorMessage` field
    # contains a message that explains why.
    member error_message : ::String, "ErrorMessage"

    # For Enterprise Edition indexes, you can choose to use additional
    # capacity to meet the needs of your application. This contains the
    # capacity units used for the index. A query or document storage
    # capacity of zero indicates that the index is using the default
    # capacity. For more information on the default capacity for an index
    # and adjusting this, see [Adjusting
    # capacity](https://docs.aws.amazon.com/kendra/latest/dg/adjusting-capacity.html).
    member capacity_units : AWS::Kendra::CapacityUnitsConfiguration, "CapacityUnits"

    # The user token configuration for the Amazon Kendra index.
    member user_token_configurations : ::Array(AWS::Kendra::UserTokenConfiguration), "UserTokenConfigurations"

    # The user context policy for the Amazon Kendra index.
    member user_context_policy : (AWS::Kendra::UserContextPolicy | ::String), "UserContextPolicy", converter: AWS::Kendra::Converters::UserContextPolicy

    # Whether you have enabled IAM Identity Center identity source for your
    # users and groups. This is useful for user context filtering, where
    # search results are filtered based on the user or their group access to
    # documents.
    member user_group_resolution_configuration : AWS::Kendra::UserGroupResolutionConfiguration, "UserGroupResolutionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", edition="
      @edition.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", server_side_encryption_configuration="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", document_metadata_configurations="
      @document_metadata_configurations.inspect(io)
      io << ", index_statistics="
      @index_statistics.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ", capacity_units="
      @capacity_units.inspect(io)
      io << ", user_token_configurations="
      @user_token_configurations.inspect(io)
      io << ", user_context_policy="
      @user_context_policy.inspect(io)
      io << ", user_group_resolution_configuration="
      @user_group_resolution_configuration.inspect(io)
      io << ">"
    end
  end

  class DescribePrincipalMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index required to check the processing of `PUT`
    # and `DELETE` actions for mapping users to their groups.
    member index_id : ::String, "IndexId", required: true

    # The identifier of the data source to check the processing of `PUT` and
    # `DELETE` actions for mapping users to their groups.
    member data_source_id : ::String, "DataSourceId"

    # **Required.**
    # The identifier of the group required to check the processing of `PUT`
    # and `DELETE` actions for mapping users to their groups.
    member group_id : ::String, "GroupId", required: true

    define_shape_methods
  end

  class DescribePrincipalMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Shows the identifier of the index to see information on the processing
    # of `PUT` and `DELETE` actions for mapping users to their groups.
    member index_id : ::String, "IndexId"

    # Shows the identifier of the data source to see information on the
    # processing of `PUT` and `DELETE` actions for mapping users to their
    # groups.
    member data_source_id : ::String, "DataSourceId"

    # Shows the identifier of the group to see information on the processing
    # of `PUT` and `DELETE` actions for mapping users to their groups.
    member group_id : ::String, "GroupId"

    # Shows the following information on the processing of `PUT` and
    # `DELETE` actions for mapping users to their groups:
    #
    # - Status—the status can be either `PROCESSING`, `SUCCEEDED`,
    #   `DELETING`, `DELETED`, or `FAILED`.
    # - Last updated—the last date-time an action was updated.
    # - Received—the last date-time an action was received or submitted.
    # - Ordering ID—the latest action that should process and apply after
    #   other actions.
    # - Failure reason—the reason an action could not be processed.
    member group_ordering_id_summaries : ::Array(AWS::Kendra::GroupOrderingIdSummary), "GroupOrderingIdSummaries"

    define_shape_methods
  end

  class DescribeQuerySuggestionsBlockListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for the block list.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifier of the block list you want to get information on.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DescribeQuerySuggestionsBlockListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the index for the block list.
    member index_id : ::String, "IndexId"

    # The identifier of the block list.
    member id : ::String, "Id"

    # The name of the block list.
    member name : ::String, "Name"

    # The description for the block list.
    member description : ::String, "Description"

    # The current status of the block list. When the value is `ACTIVE`, the
    # block list is ready for use.
    member status : (AWS::Kendra::QuerySuggestionsBlockListStatus | ::String), "Status", converter: AWS::Kendra::Converters::QuerySuggestionsBlockListStatus

    # The error message containing details if there are issues processing
    # the block list.
    member error_message : ::String, "ErrorMessage"

    # The Unix timestamp when a block list for query suggestions was
    # created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when a block list for query suggestions was last
    # updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Shows the current S3 path to your block list text file in your S3
    # bucket.
    #
    # Each block word or phrase should be on a separate line in a text file.
    #
    # For information on the current quota limits for block lists, see
    # [Quotas for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html).
    member source_s3_path : AWS::Kendra::S3Path, "SourceS3Path"

    # The current number of valid, non-empty words or phrases in the block
    # list text file.
    member item_count : ::Int32, "ItemCount"

    # The current size of the block list text file in S3.
    member file_size_bytes : ::Int64, "FileSizeBytes"

    # The IAM (Identity and Access Management) role used by Amazon Kendra to
    # access the block list text file in S3.
    #
    # The role needs S3 read permissions to your file in S3 and needs to
    # give STS (Security Token Service) assume role permissions to Amazon
    # Kendra.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class DescribeQuerySuggestionsConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index with query suggestions that you want to
    # get information on.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class DescribeQuerySuggestionsConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether query suggestions are currently in `ENABLED` mode or
    # `LEARN_ONLY` mode.
    #
    # By default, Amazon Kendra enables query suggestions.`LEARN_ONLY` turns
    # off query suggestions for your users. You can change the mode using
    # the
    # [UpdateQuerySuggestionsConfig](https://docs.aws.amazon.com/kendra/latest/dg/API_UpdateQuerySuggestionsConfig.html)
    # API.
    member mode : (AWS::Kendra::Mode | ::String), "Mode", converter: AWS::Kendra::Converters::Mode

    # Whether the status of query suggestions settings is currently `ACTIVE`
    # or `UPDATING`.
    #
    # Active means the current settings apply and Updating means your
    # changed settings are in the process of applying.
    member status : (AWS::Kendra::QuerySuggestionsStatus | ::String), "Status", converter: AWS::Kendra::Converters::QuerySuggestionsStatus

    # How recent your queries are in your query log time window (in days).
    member query_log_look_back_window_in_days : ::Int32, "QueryLogLookBackWindowInDays"

    # `TRUE` to use all queries, otherwise use only queries that include
    # user information to generate the query suggestions.
    member include_queries_without_user_information : ::Bool, "IncludeQueriesWithoutUserInformation"

    # The minimum number of unique users who must search a query in order
    # for the query to be eligible to suggest to your users.
    member minimum_number_of_querying_users : ::Int32, "MinimumNumberOfQueryingUsers"

    # The minimum number of times a query must be searched in order for the
    # query to be eligible to suggest to your users.
    member minimum_query_count : ::Int32, "MinimumQueryCount"

    # The Unix timestamp when query suggestions for an index was last
    # updated.
    #
    # Amazon Kendra automatically updates suggestions every 24 hours, after
    # you change a setting or after you apply a [block
    # list](https://docs.aws.amazon.com/kendra/latest/dg/query-suggestions.html#query-suggestions-blocklist).
    member last_suggestions_build_time : ::Time, "LastSuggestionsBuildTime", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when query suggestions for an index was last
    # cleared.
    #
    # After you clear suggestions, Amazon Kendra learns new suggestions
    # based on new queries added to the query log from the time you cleared
    # suggestions. Amazon Kendra only considers re-occurences of a query
    # from the time you cleared suggestions.
    member last_clear_time : ::Time, "LastClearTime", converter: AWS::JSON::EpochSecondsConverter

    # The current total count of query suggestions for an index.
    #
    # This count can change when you update your query suggestions settings,
    # if you filter out certain queries from suggestions using a block list,
    # and as the query log accumulates more queries for Amazon Kendra to
    # learn from.
    #
    # If the count is much lower than you expected, it could be because
    # Amazon Kendra needs more queries in the query history to learn from or
    # your current query suggestions settings are too strict.
    member total_suggestions_count : ::Int32, "TotalSuggestionsCount"

    # Configuration information for the document fields/attributes that you
    # want to base query suggestions on.
    member attribute_suggestions_config : AWS::Kendra::AttributeSuggestionsDescribeConfig, "AttributeSuggestionsConfig"

    define_shape_methods
  end

  class DescribeThesaurusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the thesaurus you want to get information on.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for the thesaurus.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class DescribeThesaurusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the thesaurus.
    member id : ::String, "Id"

    # The identifier of the index for the thesaurus.
    member index_id : ::String, "IndexId"

    # The thesaurus name.
    member name : ::String, "Name"

    # The thesaurus description.
    member description : ::String, "Description"

    # The current status of the thesaurus. When the value is `ACTIVE`,
    # queries are able to use the thesaurus. If the `Status` field value is
    # `FAILED`, the `ErrorMessage` field provides more information.
    #
    # If the status is `ACTIVE_BUT_UPDATE_FAILED`, it means that Amazon
    # Kendra could not ingest the new thesaurus file. The old thesaurus file
    # is still active.
    member status : (AWS::Kendra::ThesaurusStatus | ::String), "Status", converter: AWS::Kendra::Converters::ThesaurusStatus

    # When the `Status` field value is `FAILED`, the `ErrorMessage` field
    # provides more information.
    member error_message : ::String, "ErrorMessage"

    # The Unix timestamp when the thesaurus was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the thesaurus was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # An IAM role that gives Amazon Kendra permissions to access thesaurus
    # file specified in `SourceS3Path`.
    member role_arn : ::String, "RoleArn"

    member source_s3_path : AWS::Kendra::S3Path, "SourceS3Path"

    # The size of the thesaurus file in bytes.
    member file_size_bytes : ::Int64, "FileSizeBytes"

    # The number of unique terms in the thesaurus file. For example, the
    # synonyms `a,b,c` and `a=>d`, the term count would be 4.
    member term_count : ::Int64, "TermCount"

    # The number of synonym rules in the thesaurus file.
    member synonym_rule_count : ::Int64, "SynonymRuleCount"

    define_shape_methods
  end

  class DisassociateEntitiesFromExperienceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of your Amazon Kendra experience.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # Lists users or groups in your IAM Identity Center identity source.
    member entity_list : ::Array(AWS::Kendra::EntityConfiguration), "EntityList", required: true

    define_shape_methods
  end

  class DisassociateEntitiesFromExperienceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the users or groups in your IAM Identity Center identity source
    # that failed to properly remove access to your Amazon Kendra
    # experience.
    member failed_entity_list : ::Array(AWS::Kendra::FailedEntity), "FailedEntityList"

    define_shape_methods
  end

  class DisassociatePersonasFromEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of your Amazon Kendra experience.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifiers of users or groups in your IAM Identity Center
    # identity source. For example, user IDs could be user emails.
    member entity_ids : ::Array(::String), "EntityIds", required: true

    define_shape_methods
  end

  class DisassociatePersonasFromEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the users or groups in your IAM Identity Center identity source
    # that failed to properly remove access to your Amazon Kendra
    # experience.
    member failed_entity_list : ::Array(AWS::Kendra::FailedEntity), "FailedEntityList"

    define_shape_methods
  end

  # A document in an index.
  class Document
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A identifier of the document in the index.
    #
    # Note, each document ID must be unique per index. You cannot create a
    # data source to index your documents with their unique IDs and then use
    # the `BatchPutDocument` API to index the same documents, or vice versa.
    # You can delete a data source and then use the `BatchPutDocument` API
    # to index the same documents, or vice versa.
    member id : ::String, "Id", required: true

    # The title of the document.
    member title : ::String, "Title"

    # The contents of the document.
    #
    # Documents passed to the `Blob` parameter must be base64 encoded. Your
    # code might not need to encode the document file bytes if you're using
    # an Amazon Web Services SDK to call Amazon Kendra APIs. If you are
    # calling the Amazon Kendra endpoint directly using REST, you must
    # base64 encode the contents before sending.
    member blob : ::Bytes, "Blob", converter: AWS::JSON::Base64Converter

    member s3_path : AWS::Kendra::S3Path, "S3Path"

    # Custom attributes to apply to the document. Use the custom attributes
    # to provide additional information for searching, to provide facets for
    # refining searches, and to provide additional information in the query
    # response.
    #
    # For example, 'DataSourceId' and 'DataSourceSyncJobId' are custom
    # attributes that provide information on the synchronization of
    # documents running on a data source. Note, 'DataSourceSyncJobId' could
    # be an optional custom attribute as Amazon Kendra will use the ID of a
    # running sync job.
    member attributes : ::Array(AWS::Kendra::DocumentAttribute), "Attributes"

    # Information on principals (users and/or groups) and which documents
    # they should have access to. This is useful for user context filtering,
    # where search results are filtered based on the user or their group
    # access to documents.
    member access_control_list : ::Array(AWS::Kendra::Principal), "AccessControlList"

    # The list of
    # [principal](https://docs.aws.amazon.com/kendra/latest/dg/API_Principal.html)
    # lists that define the hierarchy for which documents users should have
    # access to.
    member hierarchical_access_control_list : ::Array(AWS::Kendra::HierarchicalPrincipal), "HierarchicalAccessControlList"

    # The file type of the document in the `Blob` field.
    #
    # If you want to index snippets or subsets of HTML documents instead of
    # the entirety of the HTML documents, you must add the `HTML` start and
    # closing tags (`content`) around the content.
    member content_type : (AWS::Kendra::ContentType | ::String), "ContentType", converter: AWS::Kendra::Converters::ContentType

    # The identifier of the access control configuration that you want to
    # apply to the document.
    member access_control_configuration_id : ::String, "AccessControlConfigurationId"

    define_shape_methods
  end

  # A document attribute or metadata field. To create custom document
  # attributes, see [Custom
  # attributes](https://docs.aws.amazon.com/kendra/latest/dg/custom-attributes.html).
  class DocumentAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the attribute.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the attribute.
    member value : AWS::Kendra::DocumentAttributeValue, "Value", required: true

    define_shape_methods
  end

  # The condition used for the target document attribute or metadata field
  # when ingesting documents into Amazon Kendra. You use this with
  # [DocumentAttributeTarget to apply the
  # condition](https://docs.aws.amazon.com/kendra/latest/dg/API_DocumentAttributeTarget.html).
  #
  # For example, you can create the 'Department' target field and have it
  # prefill department names associated with the documents based on
  # information in the 'Source_URI' field. Set the condition that if the
  # 'Source_URI' field contains 'financial' in its URI value, then prefill
  # the target field 'Department' with the target value 'Finance' for the
  # document.
  #
  # Amazon Kendra cannot create a target field if it has not already been
  # created as an index field. After you create your index field, you can
  # create a document metadata field using `DocumentAttributeTarget`. Amazon
  # Kendra then will map your newly created metadata field to your index
  # field.
  class DocumentAttributeCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the document attribute used for the condition.
    #
    # For example, 'Source_URI' could be an identifier for the attribute or
    # metadata field that contains source URIs associated with the
    # documents.
    #
    # Amazon Kendra currently does not support `_document_body` as an
    # attribute key used for the condition.
    member condition_document_attribute_key : ::String, "ConditionDocumentAttributeKey", required: true

    # **Required.**
    # The condition operator.
    #
    # For example, you can use 'Contains' to partially match a string.
    member operator : (AWS::Kendra::ConditionOperator | ::String), "Operator", converter: AWS::Kendra::Converters::ConditionOperator, required: true

    # The value used by the operator.
    #
    # For example, you can specify the value 'financial' for strings in the
    # 'Source_URI' field that partially match or contain this value.
    member condition_on_value : AWS::Kendra::DocumentAttributeValue, "ConditionOnValue"

    define_shape_methods
  end

  # The target document attribute or metadata field you want to alter when
  # ingesting documents into Amazon Kendra.
  #
  # For example, you can delete customer identification numbers associated
  # with the documents, stored in the document metadata field called
  # 'Customer_ID'. You set the target key as 'Customer_ID' and the deletion
  # flag to `TRUE`. This removes all customer ID values in the field
  # 'Customer_ID'. This would scrub personally identifiable information from
  # each document's metadata.
  #
  # Amazon Kendra cannot create a target field if it has not already been
  # created as an index field. After you create your index field, you can
  # create a document metadata field using `DocumentAttributeTarget`. Amazon
  # Kendra then will map your newly created metadata field to your index
  # field.
  #
  # You can also use this with
  # [DocumentAttributeCondition](https://docs.aws.amazon.com/kendra/latest/dg/API_DocumentAttributeCondition.html).
  class DocumentAttributeTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the target document attribute or metadata field.
    #
    # For example, 'Department' could be an identifier for the target
    # attribute or metadata field that includes the department names
    # associated with the documents.
    member target_document_attribute_key : ::String, "TargetDocumentAttributeKey"

    # `TRUE` to delete the existing target value for your specified target
    # attribute key. You cannot create a target value and set this to
    # `TRUE`. To create a target value (`TargetDocumentAttributeValue`), set
    # this to `FALSE`.
    member target_document_attribute_value_deletion : ::Bool, "TargetDocumentAttributeValueDeletion", default: false

    # The target value you want to create for the target attribute.
    #
    # For example, 'Finance' could be the target value for the target
    # attribute key 'Department'.
    member target_document_attribute_value : AWS::Kendra::DocumentAttributeValue, "TargetDocumentAttributeValue"

    define_shape_methods
  end

  # The value of a document attribute. You can only provide one value for a
  # document attribute.
  class DocumentAttributeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string, such as "department".
    member string_value : ::String, "StringValue"

    # A list of strings. The default maximum length or number of strings is
    # 10.
    member string_list_value : ::Array(::String), "StringListValue"

    # A long integer value.
    member long_value : ::Int64, "LongValue"

    # A date expressed as an ISO 8601 string.
    #
    # It is important for the time zone to be included in the ISO 8601
    # date-time format. For example, 2012-03-25T12:30:10+01:00 is the ISO
    # 8601 date-time format for March 25th 2012 at 12:30PM (plus 10 seconds)
    # in Central European Time.
    member date_value : ::Time, "DateValue", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides the count of documents that match a particular document
  # attribute or field when doing a faceted search.
  class DocumentAttributeValueCountPair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value of the attribute/field. For example, "HR".
    member document_attribute_value : AWS::Kendra::DocumentAttributeValue, "DocumentAttributeValue"

    # The number of documents in the response that have the attribute/field
    # value for the key.
    member count : ::Int32, "Count"

    # Contains the results of a document attribute/field that is a nested
    # facet. A `FacetResult` contains the counts for each facet nested
    # within a facet.
    #
    # For example, the document attribute or facet "Department" includes a
    # value called "Engineering". In addition, the document attribute or
    # facet "SubDepartment" includes the values "Frontend" and "Backend" for
    # documents assigned to "Engineering". You can display nested facets in
    # the search results so that documents can be searched not only by
    # department but also by a sub department within a department. The
    # counts for documents that belong to "Frontend" and "Backend" within
    # "Engineering" are returned for a query.
    member facet_results : ::Array(AWS::Kendra::FacetResult), "FacetResults"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::DocumentAttributeValueType, DocumentAttributeValueType,
    {StringValue, "STRING_VALUE", ""},
    {StringListValue, "STRING_LIST_VALUE", ""},
    {LongValue, "LONG_VALUE", ""},
    {DateValue, "DATE_VALUE", ""},
  )

  # Identifies a document for which to retrieve status information
  class DocumentInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the document.
    member document_id : ::String, "DocumentId", required: true

    # Attributes that identify a specific version of a document to check.
    #
    # The only valid attributes are:
    #
    # - version
    # - datasourceId
    # - jobExecutionId
    #
    # The attributes follow these rules:
    #
    # - `dataSourceId` and `jobExecutionId` must be used together.
    # - `version` is ignored if `dataSourceId` and `jobExecutionId` are not
    #   provided.
    # - If `dataSourceId` and `jobExecutionId` are provided, but `version`
    #   is not, the version defaults to "0".
    member attributes : ::Array(AWS::Kendra::DocumentAttribute), "Attributes"

    define_shape_methods
  end

  # Specifies the properties, such as relevance tuning and searchability, of
  # an index field.
  class DocumentMetadataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the index field.
    member name : ::String, "Name", required: true

    # **Required.**
    # The data type of the index field.
    member type_ : (AWS::Kendra::DocumentAttributeValueType | ::String), "Type", converter: AWS::Kendra::Converters::DocumentAttributeValueType, required: true

    # Provides tuning parameters to determine how the field affects the
    # search results.
    member relevance : AWS::Kendra::Relevance, "Relevance"

    # Provides information about how the field is used during a search.
    member search : AWS::Kendra::Search, "Search"

    define_shape_methods
  end

  # Overrides the document relevance properties of a custom index field.
  class DocumentRelevanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the index field.
    member name : ::String, "Name", required: true

    # **Required.**
    # Provides information for tuning the relevance of a field in a search.
    # When a query includes terms that match the field, the results are
    # given a boost in the response based on these tuning parameters.
    member relevance : AWS::Kendra::Relevance, "Relevance", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::DocumentStatus, DocumentStatus,
    {NotFound, "NOT_FOUND", ""},
    {Processing, "PROCESSING", ""},
    {Indexed, "INDEXED", ""},
    {Updated, "UPDATED", ""},
    {Failed, "FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Document metadata files that contain information such as the document
  # access control information, source URI, document author, and custom
  # attributes. Each metadata file contains metadata about a single
  # document.
  class DocumentsMetadataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A prefix used to filter metadata configuration files in the Amazon Web
    # Services S3 bucket. The S3 bucket might contain multiple metadata
    # files. Use `S3Prefix` to include only the desired metadata files.
    member s3_prefix : ::String, "S3Prefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::EndpointType, EndpointType,
    {Home, "HOME", ""},
  )

  # Provides the configuration information for users or groups in your IAM
  # Identity Center identity source to grant access your Amazon Kendra
  # experience.
  class EntityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of a user or group in your IAM Identity Center identity
    # source. For example, a user ID could be an email.
    member entity_id : ::String, "EntityId", required: true

    # **Required.**
    # Specifies whether you are configuring a `User` or a `Group`.
    member entity_type : (AWS::Kendra::EntityType | ::String), "EntityType", converter: AWS::Kendra::Converters::EntityType, required: true

    define_shape_methods
  end

  # Information about the user entity.
  class EntityDisplayData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the user.
    member user_name : ::String, "UserName"

    # The name of the group.
    member group_name : ::String, "GroupName"

    # The user name of the user.
    member identified_user_name : ::String, "IdentifiedUserName"

    # The first name of the user.
    member first_name : ::String, "FirstName"

    # The last name of the user.
    member last_name : ::String, "LastName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_name="
      io << "[REDACTED]"
      io << ", group_name="
      io << "[REDACTED]"
      io << ", identified_user_name="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides the configuration information for users or groups in your IAM
  # Identity Center identity source for access to your Amazon Kendra
  # experience. Specific permissions are defined for each user or group once
  # they are granted access to your Amazon Kendra experience.
  class EntityPersonaConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of a user or group in your IAM Identity Center identity
    # source. For example, a user ID could be an email.
    member entity_id : ::String, "EntityId", required: true

    # **Required.**
    # The persona that defines the specific permissions of the user or group
    # in your IAM Identity Center identity source. The available personas or
    # access roles are `Owner` and `Viewer`. For more information on these
    # personas, see [Providing access to your search
    # page](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html#access-search-experience).
    member persona : (AWS::Kendra::Persona | ::String), "Persona", converter: AWS::Kendra::Converters::Persona, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::EntityType, EntityType,
    {User, "USER", ""},
    {Group, "GROUP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ErrorCode, ErrorCode,
    {InternalError, "InternalError", ""},
    {InvalidRequest, "InvalidRequest", ""},
  )

  # Specifies the configuration information needed to customize how
  # collapsed search result groups expand.
  class ExpandConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of collapsed search result groups to expand. If you set
    # this value to 10, for example, only the first 10 out of 100 result
    # groups will have expand functionality.
    member max_result_items_to_expand : ::Int32, "MaxResultItemsToExpand"

    # The number of expanded results to show per collapsed primary document.
    # For instance, if you set this value to 3, then at most 3 results per
    # collapsed group will be displayed.
    member max_expanded_results_per_item : ::Int32, "MaxExpandedResultsPerItem"

    define_shape_methods
  end

  # A single expanded result in a collapsed group of search results.
  #
  # An expanded result item contains information about an expanded result
  # document within a collapsed group of search results. This includes the
  # original location of the document, a list of attributes assigned to the
  # document, and relevant text from the document that satisfies the query.
  class ExpandedResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the expanded result.
    member id : ::String, "Id"

    # The idenitifier of the document.
    member document_id : ::String, "DocumentId"

    member document_title : AWS::Kendra::TextWithHighlights, "DocumentTitle"

    member document_excerpt : AWS::Kendra::TextWithHighlights, "DocumentExcerpt"

    # The URI of the original location of the document.
    member document_uri : ::String, "DocumentURI"

    # An array of document attributes assigned to a document in the search
    # results. For example, the document author ("_author") or the source
    # URI ("_source_uri") of the document.
    member document_attributes : ::Array(AWS::Kendra::DocumentAttribute), "DocumentAttributes"

    define_shape_methods
  end

  # Provides the configuration information for your Amazon Kendra
  # experience. This includes the data source IDs and/or FAQ IDs, and user
  # or group information to grant access to your Amazon Kendra experience.
  class ExperienceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifiers of your data sources and FAQs. Or, you can specify
    # that you want to use documents indexed via the `BatchPutDocument` API.
    # This is the content you want to use for your Amazon Kendra experience.
    member content_source_configuration : AWS::Kendra::ContentSourceConfiguration, "ContentSourceConfiguration"

    # The IAM Identity Center field name that contains the identifiers of
    # your users, such as their emails.
    member user_identity_configuration : AWS::Kendra::UserIdentityConfiguration, "UserIdentityConfiguration"

    define_shape_methods
  end

  # Provides the configuration information for the endpoint for your Amazon
  # Kendra experience.
  class ExperienceEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of endpoint for your Amazon Kendra experience. The type
    # currently available is `HOME`, which is a unique and fully hosted URL
    # to the home page of your Amazon Kendra experience.
    member endpoint_type : (AWS::Kendra::EndpointType | ::String), "EndpointType", converter: AWS::Kendra::Converters::EndpointType

    # The endpoint of your Amazon Kendra experience.
    member endpoint : ::String, "Endpoint"

    define_shape_methods
  end

  # Summary information for users or groups in your IAM Identity Center
  # identity source with granted access to your Amazon Kendra experience.
  # You can create an Amazon Kendra experience such as a search application.
  # For more information on creating a search application experience, see
  # [Building a search experience with no
  # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
  class ExperienceEntitiesSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of a user or group in your IAM Identity Center identity
    # source. For example, a user ID could be an email.
    member entity_id : ::String, "EntityId"

    # Shows the type as `User` or `Group`.
    member entity_type : (AWS::Kendra::EntityType | ::String), "EntityType", converter: AWS::Kendra::Converters::EntityType

    # Information about the user entity.
    member display_data : AWS::Kendra::EntityDisplayData, "DisplayData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_id="
      @entity_id.inspect(io)
      io << ", entity_type="
      @entity_type.inspect(io)
      io << ", display_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ExperienceStatus, ExperienceStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Summary information for your Amazon Kendra experience. You can create an
  # Amazon Kendra experience such as a search application. For more
  # information on creating a search application experience, see [Building a
  # search experience with no
  # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
  class ExperiencesSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of your Amazon Kendra experience.
    member name : ::String, "Name"

    # The identifier of your Amazon Kendra experience.
    member id : ::String, "Id"

    # The Unix timestamp when your Amazon Kendra experience was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The processing status of your Amazon Kendra experience.
    member status : (AWS::Kendra::ExperienceStatus | ::String), "Status", converter: AWS::Kendra::Converters::ExperienceStatus

    # The endpoint URLs for your Amazon Kendra experiences. The URLs are
    # unique and fully hosted by Amazon Web Services.
    member endpoints : ::Array(AWS::Kendra::ExperienceEndpoint), "Endpoints"

    define_shape_methods
  end

  # Information about a document attribute or field. You can use document
  # attributes as facets.
  #
  # For example, the document attribute or facet "Department" includes the
  # values "HR", "Engineering", and "Accounting". You can display these
  # values in the search results so that documents can be searched by
  # department.
  #
  # You can display up to 10 facet values per facet for a query. If you want
  # to increase this limit, contact
  # [Support](http://aws.amazon.com/contact-us/).
  class Facet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique key for the document attribute.
    member document_attribute_key : ::String, "DocumentAttributeKey"

    # An array of document attributes that are nested facets within a facet.
    #
    # For example, the document attribute or facet "Department" includes a
    # value called "Engineering". In addition, the document attribute or
    # facet "SubDepartment" includes the values "Frontend" and "Backend" for
    # documents assigned to "Engineering". You can display nested facets in
    # the search results so that documents can be searched not only by
    # department but also by a sub department within a department. This
    # helps your users further narrow their search.
    #
    # You can only have one nested facet within a facet. If you want to
    # increase this limit, contact
    # [Support](http://aws.amazon.com/contact-us/).
    member facets : ::Array(AWS::Kendra::Facet), "Facets"

    # Maximum number of facet values per facet. The default is 10. You can
    # use this to limit the number of facet values to less than 10. If you
    # want to increase the default, contact
    # [Support](http://aws.amazon.com/contact-us/).
    member max_results : ::Int32, "MaxResults", default: 0

    define_shape_methods
  end

  # The facet values for the documents in the response.
  class FacetResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for the facet values. This is the same as the
    # `DocumentAttributeKey` provided in the query.
    member document_attribute_key : ::String, "DocumentAttributeKey"

    # The data type of the facet value. This is the same as the type defined
    # for the index field when it was created.
    member document_attribute_value_type : (AWS::Kendra::DocumentAttributeValueType | ::String), "DocumentAttributeValueType", converter: AWS::Kendra::Converters::DocumentAttributeValueType

    # An array of key/value pairs, where the key is the value of the
    # attribute and the count is the number of documents that share the key
    # value.
    member document_attribute_value_count_pairs : ::Array(AWS::Kendra::DocumentAttributeValueCountPair), "DocumentAttributeValueCountPairs"

    define_shape_methods
  end

  # Information on the users or groups in your IAM Identity Center identity
  # source that failed to properly configure with your Amazon Kendra
  # experience.
  class FailedEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the user or group in your IAM Identity Center
    # identity source. For example, a user ID could be an email.
    member entity_id : ::String, "EntityId"

    # The reason the user or group in your IAM Identity Center identity
    # source failed to properly configure with your Amazon Kendra
    # experience.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::FaqFileFormat, FaqFileFormat,
    {Csv, "CSV", ""},
    {CsvWithHeader, "CSV_WITH_HEADER", ""},
    {Json, "JSON", ""},
  )

  # Provides statistical information about the FAQ questions and answers for
  # an index.
  class FaqStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of FAQ questions and answers for an index.
    member indexed_question_answers_count : ::Int32, "IndexedQuestionAnswersCount", default: 0, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::FaqStatus, FaqStatus,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
  )

  # Summary information for frequently asked questions and answers included
  # in an index.
  class FaqSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the FAQ.
    member id : ::String, "Id"

    # The name that you assigned the FAQ when you created or updated the
    # FAQ.
    member name : ::String, "Name"

    # The current status of the FAQ. When the status is `ACTIVE` the FAQ is
    # ready for use.
    member status : (AWS::Kendra::FaqStatus | ::String), "Status", converter: AWS::Kendra::Converters::FaqStatus

    # The Unix timestamp when the FAQ was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the FAQ was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The file type used to create the FAQ.
    member file_format : (AWS::Kendra::FaqFileFormat | ::String), "FileFormat", converter: AWS::Kendra::Converters::FaqFileFormat

    # The code for a language. This shows a supported language for the FAQ
    # document as part of the summary information for FAQs. English is
    # supported by default. For more information on supported languages,
    # including their codes, see [Adding documents in languages other than
    # English](https://docs.aws.amazon.com/kendra/latest/dg/in-adding-languages.html).
    member language_code : ::String, "LanguageCode"

    define_shape_methods
  end

  # A featured document. This document is displayed at the top of the search
  # results page, placed above all other results for certain queries. If
  # there's an exact match of a query, then the document is featured in the
  # search results.
  class FeaturedDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document to feature in the search results. You
    # can use the
    # [Query](https://docs.aws.amazon.com/kendra/latest/dg/API_Query.html)
    # API to search for specific documents with their document IDs included
    # in the result items, or you can use the console.
    member id : ::String, "Id"

    define_shape_methods
  end

  # A document ID doesn't exist but you have specified as a featured
  # document. Amazon Kendra cannot feature the document if it doesn't exist
  # in the index. You can check the status of a document and its ID or check
  # for documents with status errors using the
  # [BatchGetDocumentStatus](https://docs.aws.amazon.com/kendra/latest/dg/API_BatchGetDocumentStatus.html)
  # API.
  class FeaturedDocumentMissing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document that doesn't exist but you have
    # specified as a featured document.
    member id : ::String, "Id"

    define_shape_methods
  end

  # A featured document with its metadata information. This document is
  # displayed at the top of the search results page, placed above all other
  # results for certain queries. If there's an exact match of a query, then
  # the document is featured in the search results.
  class FeaturedDocumentWithMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the featured document with its metadata. You can use
    # the
    # [Query](https://docs.aws.amazon.com/kendra/latest/dg/API_Query.html)
    # API to search for specific documents with their document IDs included
    # in the result items, or you can use the console.
    member id : ::String, "Id"

    # The main title of the featured document.
    member title : ::String, "Title"

    # The source URI location of the featured document.
    member uri : ::String, "URI"

    define_shape_methods
  end

  struct FeaturedResultsConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An explanation for the conflicting queries.
    member message : ::String, "Message"

    # A list of the conflicting queries, including the query text, the name
    # for the featured results set, and the identifier of the featured
    # results set.
    member conflicting_items : ::Array(AWS::Kendra::ConflictingItem), "ConflictingItems"

    define_shape_methods
  end

  # An error message with a list of conflicting queries used across
  # different sets of featured results. This occurred with the request for a
  # new featured results set. Check that the queries you specified for
  # featured results are unique per featured results set for each index.
  class FeaturedResultsConflictException < ServiceError
    json_error FeaturedResultsConflictExceptionPayload, message: message, message_key: "Message"
  end

  # A single featured result item. A featured result is displayed at the top
  # of the search results page, placed above all other results for certain
  # queries. If there's an exact match of a query, then certain documents
  # are featured in the search results.
  class FeaturedResultsItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the featured result.
    member id : ::String, "Id"

    # The type of document within the featured result response. For example,
    # a response could include a question-answer type that's relevant to the
    # query.
    member type_ : (AWS::Kendra::QueryResultType | ::String), "Type", converter: AWS::Kendra::Converters::QueryResultType

    # One or more additional attributes associated with the featured result.
    member additional_attributes : ::Array(AWS::Kendra::AdditionalResultAttribute), "AdditionalAttributes"

    # The identifier of the featured document.
    member document_id : ::String, "DocumentId"

    member document_title : AWS::Kendra::TextWithHighlights, "DocumentTitle"

    member document_excerpt : AWS::Kendra::TextWithHighlights, "DocumentExcerpt"

    # The source URI location of the featured document.
    member document_uri : ::String, "DocumentURI"

    # An array of document attributes assigned to a featured document in the
    # search results. For example, the document author (`_author`) or the
    # source URI (`_source_uri`) of the document.
    member document_attributes : ::Array(AWS::Kendra::DocumentAttribute), "DocumentAttributes"

    # A token that identifies a particular featured result from a particular
    # query. Use this token to provide click-through feedback for the
    # result. For more information, see [Submitting
    # feedback](https://docs.aws.amazon.com/kendra/latest/dg/submitting-feedback.html).
    member feedback_token : ::String, "FeedbackToken"

    define_shape_methods
  end

  # A set of featured results that are displayed at the top of your search
  # results. Featured results are placed above all other results for certain
  # queries. If there's an exact match of a query, then one or more specific
  # documents are featured in the search results.
  class FeaturedResultsSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the set of featured results.
    member featured_results_set_id : ::String, "FeaturedResultsSetId"

    # The name for the set of featured results.
    member featured_results_set_name : ::String, "FeaturedResultsSetName"

    # The description for the set of featured results.
    member description : ::String, "Description"

    # The current status of the set of featured results. When the value is
    # `ACTIVE`, featured results are ready for use. You can still configure
    # your settings before setting the status to `ACTIVE`. You can set the
    # status to `ACTIVE` or `INACTIVE` using the
    # [UpdateFeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_UpdateFeaturedResultsSet.html)
    # API. The queries you specify for featured results must be unique per
    # featured results set for each index, whether the status is `ACTIVE` or
    # `INACTIVE`.
    member status : (AWS::Kendra::FeaturedResultsSetStatus | ::String), "Status", converter: AWS::Kendra::Converters::FeaturedResultsSetStatus

    # The list of queries for featuring results.
    #
    # Specific queries are mapped to specific documents for featuring in the
    # results. If a query contains an exact match, then one or more specific
    # documents are featured in the results. The exact match applies to the
    # full query. For example, if you only specify 'Kendra', queries such as
    # 'How does kendra semantically rank results?' will not render the
    # featured results. Featured results are designed for specific queries,
    # rather than queries that are too broad in scope.
    member query_texts : ::Array(::String), "QueryTexts"

    # The list of document IDs for the documents you want to feature at the
    # top of the search results page. You can use the
    # [Query](https://docs.aws.amazon.com/kendra/latest/dg/API_Query.html)
    # API to search for specific documents with their document IDs included
    # in the result items, or you can use the console.
    #
    # You can add up to four featured documents. You can request to increase
    # this limit by contacting [Support](http://aws.amazon.com/contact-us/).
    #
    # Specific queries are mapped to specific documents for featuring in the
    # results. If a query contains an exact match, then one or more specific
    # documents are featured in the results. The exact match applies to the
    # full query. For example, if you only specify 'Kendra', queries such as
    # 'How does kendra semantically rank results?' will not render the
    # featured results. Featured results are designed for specific queries,
    # rather than queries that are too broad in scope.
    member featured_documents : ::Array(AWS::Kendra::FeaturedDocument), "FeaturedDocuments"

    # The Unix timestamp when the set of featured results was last updated.
    member last_updated_timestamp : ::Int64, "LastUpdatedTimestamp"

    # The Unix timestamp when the set of featured results was created.
    member creation_timestamp : ::Int64, "CreationTimestamp"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::FeaturedResultsSetStatus, FeaturedResultsSetStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Summary information for a set of featured results. Featured results are
  # placed above all other results for certain queries. If there's an exact
  # match of a query, then one or more specific documents are featured in
  # the search results.
  class FeaturedResultsSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the set of featured results.
    member featured_results_set_id : ::String, "FeaturedResultsSetId"

    # The name for the set of featured results.
    member featured_results_set_name : ::String, "FeaturedResultsSetName"

    # The current status of the set of featured results. When the value is
    # `ACTIVE`, featured results are ready for use. You can still configure
    # your settings before setting the status to `ACTIVE`. You can set the
    # status to `ACTIVE` or `INACTIVE` using the
    # [UpdateFeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_UpdateFeaturedResultsSet.html)
    # API. The queries you specify for featured results must be unique per
    # featured results set for each index, whether the status is `ACTIVE` or
    # `INACTIVE`.
    member status : (AWS::Kendra::FeaturedResultsSetStatus | ::String), "Status", converter: AWS::Kendra::Converters::FeaturedResultsSetStatus

    # The Unix timestamp when the set of featured results was last updated.
    member last_updated_timestamp : ::Int64, "LastUpdatedTimestamp"

    # The Unix timestamp when the set of featured results was created.
    member creation_timestamp : ::Int64, "CreationTimestamp"

    define_shape_methods
  end

  # Provides the configuration information to connect to Amazon FSx as your
  # data source.
  #
  # **Note:**
  #
  # Amazon Kendra now supports an upgraded Amazon FSx Windows connector.
  #
  # You must now use the
  # [TemplateConfiguration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_TemplateConfiguration.html)
  # object instead of the `FsxConfiguration` object to configure your
  # connector.
  #
  # Connectors configured using the older console and API architecture will
  # continue to function as configured. However, you won't be able to edit
  # or update them. If you want to edit or update your connector
  # configuration, you must create a new connector.
  #
  # We recommended migrating your connector workflow to the upgraded
  # version. Support for connectors configured using the older architecture
  # is scheduled to end by June 2024.
  class FsxConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the Amazon FSx file system.
    #
    # You can find your file system ID on the file system dashboard in the
    # Amazon FSx console. For information on how to create a file system in
    # Amazon FSx console, using Windows File Server as an example, see
    # [Amazon FSx Getting started
    # guide](https://docs.aws.amazon.com/fsx/latest/WindowsGuide/getting-started-step1.html).
    member file_system_id : ::String, "FileSystemId", required: true

    # **Required.**
    # The Amazon FSx file system type. Windows is currently the only
    # supported type.
    member file_system_type : (AWS::Kendra::FsxFileSystemType | ::String), "FileSystemType", converter: AWS::Kendra::Converters::FsxFileSystemType, required: true

    # **Required.**
    # Configuration information for an Amazon Virtual Private Cloud to
    # connect to your Amazon FSx. Your Amazon FSx instance must reside
    # inside your VPC.
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration", required: true

    # The Amazon Resource Name (ARN) of an Secrets Manager secret that
    # contains the key-value pairs required to connect to your Amazon FSx
    # file system. Windows is currently the only supported type. The secret
    # must contain a JSON structure with the following keys:
    #
    # - username—The Active Directory user name, along with the Domain
    #   Name System (DNS) domain name. For example, *user@corp.example.com*.
    #   The Active Directory user account must have read and mounting access
    #   to the Amazon FSx file system for Windows.
    # - password—The password of the Active Directory user account with
    #   read and mounting access to the Amazon FSx Windows file system.
    member secret_arn : ::String, "SecretArn"

    # A list of regular expression patterns to include certain files in your
    # Amazon FSx file system. Files that match the patterns are included in
    # the index. Files that don't match the patterns are excluded from the
    # index. If a file matches both an inclusion and exclusion pattern, the
    # exclusion pattern takes precedence and the file isn't included in the
    # index.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain files in your
    # Amazon FSx file system. Files that match the patterns are excluded
    # from the index. Files that don't match the patterns are included in
    # the index. If a file matches both an inclusion and exclusion pattern,
    # the exclusion pattern takes precedence and the file isn't included in
    # the index.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # A list of `DataSourceToIndexFieldMapping` objects that map Amazon FSx
    # data source attributes or field names to Amazon Kendra index field
    # names. To create custom fields, use the `UpdateIndex` API before you
    # map to Amazon FSx fields. For more information, see [Mapping data
    # source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Amazon FSx data source field names must exist in your Amazon FSx
    # custom metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::FsxFileSystemType, FsxFileSystemType,
    {Windows, "WINDOWS", ""},
  )

  class GetQuerySuggestionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index you want to get query suggestions from.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The text of a user's query to generate query suggestions.
    #
    # A query is suggested if the query prefix matches what a user starts to
    # type as their query.
    #
    # Amazon Kendra does not show any suggestions if a user types fewer than
    # two characters or more than 60 characters. A query must also have at
    # least one search result and contain at least one word of more than
    # four characters.
    member query_text : ::String, "QueryText", required: true

    # The maximum number of query suggestions you want to show to your
    # users.
    member max_suggestions_count : ::Int32, "MaxSuggestionsCount"

    # The suggestions type to base query suggestions on. The suggestion
    # types are query history or document fields/attributes. You can set one
    # type or the other.
    #
    # If you set query history as your suggestions type, Amazon Kendra
    # suggests queries relevant to your users based on popular queries in
    # the query history.
    #
    # If you set document fields/attributes as your suggestions type, Amazon
    # Kendra suggests queries relevant to your users based on the contents
    # of document fields.
    member suggestion_types : ::Array((AWS::Kendra::SuggestionType | ::String)), "SuggestionTypes", converter: ::JSON::ArrayConverter(AWS::Kendra::Converters::SuggestionType)

    # Configuration information for the document fields/attributes that you
    # want to base query suggestions on.
    member attribute_suggestions_config : AWS::Kendra::AttributeSuggestionsGetConfig, "AttributeSuggestionsConfig"

    define_shape_methods
  end

  class GetQuerySuggestionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for a list of query suggestions for an index.
    member query_suggestions_id : ::String, "QuerySuggestionsId"

    # A list of query suggestions for an index.
    member suggestions : ::Array(AWS::Kendra::Suggestion), "Suggestions"

    define_shape_methods
  end

  class GetSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index to get search metrics data.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The time interval or time window to get search metrics data. The time
    # interval uses the time zone of your index. You can view data in the
    # following time windows:
    #
    # - `THIS_WEEK`: The current week, starting on the Sunday and ending on
    #   the day before the current date.
    # - `ONE_WEEK_AGO`: The previous week, starting on the Sunday and ending
    #   on the following Saturday.
    # - `TWO_WEEKS_AGO`: The week before the previous week, starting on the
    #   Sunday and ending on the following Saturday.
    # - `THIS_MONTH`: The current month, starting on the first day of the
    #   month and ending on the day before the current date.
    # - `ONE_MONTH_AGO`: The previous month, starting on the first day of
    #   the month and ending on the last day of the month.
    # - `TWO_MONTHS_AGO`: The month before the previous month, starting on
    #   the first day of the month and ending on last day of the month.
    member interval : (AWS::Kendra::Interval | ::String), "Interval", converter: AWS::Kendra::Converters::Interval, required: true

    # **Required.**
    # The metric you want to retrieve. You can specify only one metric per
    # call.
    #
    # For more information about the metrics you can view, see [Gaining
    # insights with search
    # analytics](https://docs.aws.amazon.com/kendra/latest/dg/search-analytics.html).
    member metric_type : (AWS::Kendra::MetricType | ::String), "MetricType", converter: AWS::Kendra::Converters::MetricType, required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of search
    # metrics data.
    member next_token : ::String, "NextToken"

    # The maximum number of returned data for the metric.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Unix timestamp for the beginning and end of the time window for
    # the search metrics data.
    member snap_shot_time_filter : AWS::Kendra::TimeRange, "SnapShotTimeFilter"

    # The column headers for the search metrics data.
    member snapshots_data_header : ::Array(::String), "SnapshotsDataHeader"

    # The search metrics data. The data returned depends on the metric type
    # you requested.
    member snapshots_data : ::Array(::Array(::String)), "SnapshotsData"

    # If the response is truncated, Amazon Kendra returns this token, which
    # you can use in a later request to retrieve the next set of search
    # metrics data.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Provides the configuration information to connect to GitHub as your data
  # source.
  #
  # **Note:**
  #
  # Amazon Kendra now supports an upgraded GitHub connector.
  #
  # You must now use the
  # [TemplateConfiguration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_TemplateConfiguration.html)
  # object instead of the `GitHubConfiguration` object to configure your
  # connector.
  #
  # Connectors configured using the older console and API architecture will
  # continue to function as configured. However, you won’t be able to edit
  # or update them. If you want to edit or update your connector
  # configuration, you must create a new connector.
  #
  # We recommended migrating your connector workflow to the upgraded
  # version. Support for connectors configured using the older architecture
  # is scheduled to end by June 2024.
  class GitHubConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Manager secret that
    # contains the key-value pairs required to connect to your GitHub. The
    # secret must contain a JSON structure with the following keys:
    #
    # - personalToken—The access token created in GitHub. For more
    #   information on creating a token in GitHub, see [Using a GitHub data
    #   source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-github.html).
    member secret_arn : ::String, "SecretArn", required: true

    # Configuration information to connect to GitHub Enterprise Cloud
    # (SaaS).
    member saa_s_configuration : AWS::Kendra::SaaSConfiguration, "SaaSConfiguration"

    # Configuration information to connect to GitHub Enterprise Server (on
    # premises).
    member on_premise_configuration : AWS::Kendra::OnPremiseConfiguration, "OnPremiseConfiguration"

    # The type of GitHub service you want to connect to—GitHub Enterprise
    # Cloud (SaaS) or GitHub Enterprise Server (on premises).
    member type_ : (AWS::Kendra::Type | ::String), "Type", converter: AWS::Kendra::Converters::Type

    # `TRUE` to use the GitHub change log to determine which documents
    # require updating in the index. Depending on the GitHub change log's
    # size, it may take longer for Amazon Kendra to use the change log than
    # to scan all of your documents in GitHub.
    member use_change_log : ::Bool, "UseChangeLog", default: false

    # Configuration information to include certain types of GitHub content.
    # You can configure to index repository files only, or also include
    # issues and pull requests, comments, and comment attachments.
    member git_hub_document_crawl_properties : AWS::Kendra::GitHubDocumentCrawlProperties, "GitHubDocumentCrawlProperties"

    # A list of names of the specific repositories you want to index.
    member repository_filter : ::Array(::String), "RepositoryFilter"

    # A list of regular expression patterns to include certain folder names
    # in your GitHub repository or repositories. Folder names that match the
    # patterns are included in the index. Folder names that don't match the
    # patterns are excluded from the index. If a folder matches both an
    # inclusion and exclusion pattern, the exclusion pattern takes
    # precedence and the folder isn't included in the index.
    member inclusion_folder_name_patterns : ::Array(::String), "InclusionFolderNamePatterns"

    # A list of regular expression patterns to include certain file types in
    # your GitHub repository or repositories. File types that match the
    # patterns are included in the index. File types that don't match the
    # patterns are excluded from the index. If a file matches both an
    # inclusion and exclusion pattern, the exclusion pattern takes
    # precedence and the file isn't included in the index.
    member inclusion_file_type_patterns : ::Array(::String), "InclusionFileTypePatterns"

    # A list of regular expression patterns to include certain file names in
    # your GitHub repository or repositories. File names that match the
    # patterns are included in the index. File names that don't match the
    # patterns are excluded from the index. If a file matches both an
    # inclusion and exclusion pattern, the exclusion pattern takes
    # precedence and the file isn't included in the index.
    member inclusion_file_name_patterns : ::Array(::String), "InclusionFileNamePatterns"

    # A list of regular expression patterns to exclude certain folder names
    # in your GitHub repository or repositories. Folder names that match the
    # patterns are excluded from the index. Folder names that don't match
    # the patterns are included in the index. If a folder matches both an
    # exclusion and inclusion pattern, the exclusion pattern takes
    # precedence and the folder isn't included in the index.
    member exclusion_folder_name_patterns : ::Array(::String), "ExclusionFolderNamePatterns"

    # A list of regular expression patterns to exclude certain file types in
    # your GitHub repository or repositories. File types that match the
    # patterns are excluded from the index. File types that don't match the
    # patterns are included in the index. If a file matches both an
    # exclusion and inclusion pattern, the exclusion pattern takes
    # precedence and the file isn't included in the index.
    member exclusion_file_type_patterns : ::Array(::String), "ExclusionFileTypePatterns"

    # A list of regular expression patterns to exclude certain file names in
    # your GitHub repository or repositories. File names that match the
    # patterns are excluded from the index. File names that don't match the
    # patterns are included in the index. If a file matches both an
    # exclusion and inclusion pattern, the exclusion pattern takes
    # precedence and the file isn't included in the index.
    member exclusion_file_name_patterns : ::Array(::String), "ExclusionFileNamePatterns"

    # Configuration information of an Amazon Virtual Private Cloud to
    # connect to your GitHub. For more information, see [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    # A list of `DataSourceToIndexFieldMapping` objects that map GitHub
    # repository attributes or field names to Amazon Kendra index field
    # names. To create custom fields, use the `UpdateIndex` API before you
    # map to GitHub fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The GitHub data source field names must exist in your GitHub custom
    # metadata.
    member git_hub_repository_configuration_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "GitHubRepositoryConfigurationFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of GitHub commits to Amazon Kendra index field names.
    # To create custom fields, use the `UpdateIndex` API before you map to
    # GitHub fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The GitHub data source field names must exist in your GitHub custom
    # metadata.
    member git_hub_commit_configuration_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "GitHubCommitConfigurationFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of GitHub issues to Amazon Kendra index field names. To
    # create custom fields, use the `UpdateIndex` API before you map to
    # GitHub fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The GitHub data source field names must exist in your GitHub custom
    # metadata.
    member git_hub_issue_document_configuration_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "GitHubIssueDocumentConfigurationFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of GitHub issue comments to Amazon Kendra index field
    # names. To create custom fields, use the `UpdateIndex` API before you
    # map to GitHub fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The GitHub data source field names must exist in your GitHub custom
    # metadata.
    member git_hub_issue_comment_configuration_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "GitHubIssueCommentConfigurationFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of GitHub issue attachments to Amazon Kendra index
    # field names. To create custom fields, use the `UpdateIndex` API before
    # you map to GitHub fields. For more information, see [Mapping data
    # source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The GitHub data source field names must exist in your GitHub custom
    # metadata.
    member git_hub_issue_attachment_configuration_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "GitHubIssueAttachmentConfigurationFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of GitHub pull request comments to Amazon Kendra index
    # field names. To create custom fields, use the `UpdateIndex` API before
    # you map to GitHub fields. For more information, see [Mapping data
    # source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The GitHub data source field names must exist in your GitHub custom
    # metadata.
    member git_hub_pull_request_comment_configuration_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "GitHubPullRequestCommentConfigurationFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of GitHub pull requests to Amazon Kendra index field
    # names. To create custom fields, use the `UpdateIndex` API before you
    # map to GitHub fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The GitHub data source field names must exist in your GitHub custom
    # metadata.
    member git_hub_pull_request_document_configuration_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "GitHubPullRequestDocumentConfigurationFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of GitHub pull request attachments to Amazon Kendra
    # index field names. To create custom fields, use the `UpdateIndex` API
    # before you map to GitHub fields. For more information, see [Mapping
    # data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The GitHub data source field names must exist in your GitHub custom
    # metadata.
    member git_hub_pull_request_document_attachment_configuration_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "GitHubPullRequestDocumentAttachmentConfigurationFieldMappings"

    define_shape_methods
  end

  # Provides the configuration information to include certain types of
  # GitHub content. You can configure to index repository files only, or
  # also include issues and pull requests, comments, and comment
  # attachments.
  class GitHubDocumentCrawlProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # `TRUE` to index all files with a repository.
    member crawl_repository_documents : ::Bool, "CrawlRepositoryDocuments", default: false

    # `TRUE` to index all issues within a repository.
    member crawl_issue : ::Bool, "CrawlIssue", default: false

    # `TRUE` to index all comments on issues.
    member crawl_issue_comment : ::Bool, "CrawlIssueComment", default: false

    # `TRUE` to include all comment attachments for issues.
    member crawl_issue_comment_attachment : ::Bool, "CrawlIssueCommentAttachment", default: false

    # `TRUE` to index all pull requests within a repository.
    member crawl_pull_request : ::Bool, "CrawlPullRequest", default: false

    # `TRUE` to index all comments on pull requests.
    member crawl_pull_request_comment : ::Bool, "CrawlPullRequestComment", default: false

    # `TRUE` to include all comment attachments for pull requests.
    member crawl_pull_request_comment_attachment : ::Bool, "CrawlPullRequestCommentAttachment", default: false

    define_shape_methods
  end

  # Provides the configuration information to connect to Google Drive as
  # your data source.
  class GoogleDriveConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of a Secrets Managersecret that
    # contains the credentials required to connect to Google Drive. For more
    # information, see [Using a Google Workspace Drive data
    # source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-google-drive.html).
    member secret_arn : ::String, "SecretArn", required: true

    # A list of regular expression patterns to include certain items in your
    # Google Drive, including shared drives and users' My Drives. Items that
    # match the patterns are included in the index. Items that don't match
    # the patterns are excluded from the index. If an item matches both an
    # inclusion and exclusion pattern, the exclusion pattern takes
    # precedence and the item isn't included in the index.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain items in your
    # Google Drive, including shared drives and users' My Drives. Items that
    # match the patterns are excluded from the index. Items that don't match
    # the patterns are included in the index. If an item matches both an
    # inclusion and exclusion pattern, the exclusion pattern takes
    # precedence and the item isn't included in the index.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # Maps Google Drive data source attributes or field names to Amazon
    # Kendra index field names. To create custom fields, use the
    # `UpdateIndex` API before you map to Google Drive fields. For more
    # information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Google Drive data source field names must exist in your Google
    # Drive custom metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    # A list of MIME types to exclude from the index. All documents matching
    # the specified MIME type are excluded.
    #
    # For a list of MIME types, see [Using a Google Workspace Drive data
    # source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-google-drive.html).
    member exclude_mime_types : ::Array(::String), "ExcludeMimeTypes"

    # A list of email addresses of the users. Documents owned by these users
    # are excluded from the index. Documents shared with excluded users are
    # indexed unless they are excluded in another way.
    member exclude_user_accounts : ::Array(::String), "ExcludeUserAccounts"

    # A list of identifiers or shared drives to exclude from the index. All
    # files and folders stored on the shared drive are excluded.
    member exclude_shared_drives : ::Array(::String), "ExcludeSharedDrives"

    define_shape_methods
  end

  # A list of users that belong to a group. This is useful for user context
  # filtering, where search results are filtered based on the user or their
  # group access to documents.
  class GroupMembers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of users that belong to a group. This can also include sub
    # groups. For example, the sub groups "Research", "Engineering", and
    # "Sales and Marketing" all belong to the group "Company A".
    member member_groups : ::Array(AWS::Kendra::MemberGroup), "MemberGroups"

    # A list of users that belong to a group. For example, a list of interns
    # all belong to the "Interns" group.
    member member_users : ::Array(AWS::Kendra::MemberUser), "MemberUsers"

    # If you have more than 1000 users and/or sub groups for a single group,
    # you need to provide the path to the S3 file that lists your users and
    # sub groups for a group. Your sub groups can contain more than 1000
    # users, but the list of sub groups that belong to a group (and/or
    # users) must be no more than 1000.
    #
    # You can download this [example S3
    # file](https://docs.aws.amazon.com/kendra/latest/dg/samples/group_members.zip)
    # that uses the correct format for listing group members. Note,
    # `dataSourceId` is optional. The value of `type` for a group is always
    # `GROUP` and for a user it is always `USER`.
    member s3_pathfor_group_members : AWS::Kendra::S3Path, "S3PathforGroupMembers"

    define_shape_methods
  end

  # Summary information on the processing of `PUT` and `DELETE` actions for
  # mapping users to their groups.
  class GroupOrderingIdSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current processing status of actions for mapping users to their
    # groups. The status can be either `PROCESSING`, `SUCCEEDED`,
    # `DELETING`, `DELETED`, or `FAILED`.
    member status : (AWS::Kendra::PrincipalMappingStatus | ::String), "Status", converter: AWS::Kendra::Converters::PrincipalMappingStatus

    # The Unix timestamp when an action was last updated. An action can be a
    # `PUT` or `DELETE` action for mapping users to their groups.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when an action was received by Amazon Kendra. An
    # action can be a `PUT` or `DELETE` action for mapping users to their
    # groups.
    member received_at : ::Time, "ReceivedAt", converter: AWS::JSON::EpochSecondsConverter

    # The order in which actions should complete processing. An action can
    # be a `PUT` or `DELETE` action for mapping users to their groups.
    member ordering_id : ::Int64, "OrderingId"

    # The reason an action could not be processed. An action can be a `PUT`
    # or `DELETE` action for mapping users to their groups.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  # Summary information for groups.
  class GroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the group you want group summary information on.
    member group_id : ::String, "GroupId"

    # The timestamp identifier used for the latest `PUT` or `DELETE` action.
    member ordering_id : ::Int64, "OrderingId"

    define_shape_methods
  end

  # Information to define the hierarchy for which documents users should
  # have access to.
  class HierarchicalPrincipal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of
    # [principal](https://docs.aws.amazon.com/kendra/latest/dg/API_Principal.html)
    # lists that define the hierarchy for which documents users should have
    # access to. Each hierarchical list specifies which user or group has
    # allow or deny access for each document.
    member principal_list : ::Array(AWS::Kendra::Principal), "PrincipalList", required: true

    define_shape_methods
  end

  # Provides information that you can use to highlight a search result so
  # that your users can quickly identify terms in the response.
  class Highlight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The zero-based location in the response string where the highlight
    # starts.
    member begin_offset : ::Int32, "BeginOffset", required: true

    # **Required.**
    # The zero-based location in the response string where the highlight
    # ends.
    member end_offset : ::Int32, "EndOffset", required: true

    # Indicates whether the response is the best response. True if this is
    # the best response; otherwise, false.
    member top_answer : ::Bool, "TopAnswer", default: false

    # The highlight type.
    member type_ : (AWS::Kendra::HighlightType | ::String), "Type", converter: AWS::Kendra::Converters::HighlightType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::HighlightType, HighlightType,
    {Standard, "STANDARD", ""},
    {ThesaurusSynonym, "THESAURUS_SYNONYM", ""},
  )

  # Provides the configuration information for invoking a Lambda function in
  # Lambda to alter document metadata and content when ingesting documents
  # into Amazon Kendra. You can configure your Lambda function using
  # [PreExtractionHookConfiguration](https://docs.aws.amazon.com/kendra/latest/dg/API_CustomDocumentEnrichmentConfiguration.html)
  # if you want to apply advanced alterations on the original or raw
  # documents. If you want to apply advanced alterations on the Amazon
  # Kendra structured documents, you must configure your Lambda function
  # using
  # [PostExtractionHookConfiguration](https://docs.aws.amazon.com/kendra/latest/dg/API_CustomDocumentEnrichmentConfiguration.html).
  # You can only invoke one Lambda function. However, this function can
  # invoke other functions it requires.
  #
  # For more information, see [Customizing document metadata during the
  # ingestion
  # process](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html).
  class HookConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role with permission to run a
    # Lambda function during ingestion. For more information, see [an IAM
    # roles for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    member lambda_arn : ::String, "LambdaArn", required: true

    # **Required.**
    # Stores the original, raw documents or the structured, parsed documents
    # before and after altering them. For more information, see [Data
    # contracts for Lambda
    # functions](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html#cde-data-contracts-lambda).
    member s3_bucket : ::String, "S3Bucket", required: true

    # The condition used for when a Lambda function should be invoked.
    #
    # For example, you can specify a condition that if there are empty
    # date-time values, then Amazon Kendra should invoke a function that
    # inserts the current date-time.
    member invocation_condition : AWS::Kendra::DocumentAttributeCondition, "InvocationCondition"

    define_shape_methods
  end

  # Summary information on the configuration of an index.
  class IndexConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Unix timestamp when the index was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Unix timestamp when the index was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the index. When the status is `ACTIVE`, the
    # index is ready to search.
    member status : (AWS::Kendra::IndexStatus | ::String), "Status", converter: AWS::Kendra::Converters::IndexStatus, required: true

    # The name of the index.
    member name : ::String, "Name"

    # A identifier for the index. Use this to identify the index when you
    # are using APIs such as `Query`, `DescribeIndex`, `UpdateIndex`, and
    # `DeleteIndex`.
    member id : ::String, "Id"

    # Indicates whether the index is a Enterprise Edition index or a
    # Developer Edition index.
    member edition : (AWS::Kendra::IndexEdition | ::String), "Edition", converter: AWS::Kendra::Converters::IndexEdition

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::IndexEdition, IndexEdition,
    {DeveloperEdition, "DEVELOPER_EDITION", ""},
    {EnterpriseEdition, "ENTERPRISE_EDITION", ""},
    {GenAiEnterpriseEdition, "GEN_AI_ENTERPRISE_EDITION", ""},
  )

  # Provides information about the number of documents and the number of
  # questions and answers in an index.
  class IndexStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of question and answer topics in the index.
    member faq_statistics : AWS::Kendra::FaqStatistics, "FaqStatistics", required: true

    # **Required.**
    # The number of text documents indexed.
    member text_document_statistics : AWS::Kendra::TextDocumentStatistics, "TextDocumentStatistics", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::IndexStatus, IndexStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
    {SystemUpdating, "SYSTEM_UPDATING", ""},
  )

  # Provides the configuration information for applying basic logic to alter
  # document metadata and content when ingesting documents into Amazon
  # Kendra. To apply advanced logic, to go beyond what you can do with basic
  # logic, see
  # [HookConfiguration](https://docs.aws.amazon.com/kendra/latest/dg/API_HookConfiguration.html).
  #
  # For more information, see [Customizing document metadata during the
  # ingestion
  # process](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html).
  class InlineCustomDocumentEnrichmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration of the condition used for the target document attribute
    # or metadata field when ingesting documents into Amazon Kendra.
    member condition : AWS::Kendra::DocumentAttributeCondition, "Condition"

    # Configuration of the target document attribute or metadata field when
    # ingesting documents into Amazon Kendra. You can also include a value.
    member target : AWS::Kendra::DocumentAttributeTarget, "Target"

    # `TRUE` to delete content if the condition used for the target
    # attribute is met.
    member document_content_deletion : ::Bool, "DocumentContentDeletion", default: false

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An issue occurred with the internal server used for your Amazon Kendra
  # service. Please wait a few minutes and try again, or contact
  # [Support](http://aws.amazon.com/contact-us/) for help.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::Interval, Interval,
    {ThisMonth, "THIS_MONTH", ""},
    {ThisWeek, "THIS_WEEK", ""},
    {OneWeekAgo, "ONE_WEEK_AGO", ""},
    {TwoWeeksAgo, "TWO_WEEKS_AGO", ""},
    {OneMonthAgo, "ONE_MONTH_AGO", ""},
    {TwoMonthsAgo, "TWO_MONTHS_AGO", ""},
  )

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input to the request is not valid. Please provide the correct input
  # and try again.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::IssueSubEntity, IssueSubEntity,
    {Comments, "COMMENTS", ""},
    {Attachments, "ATTACHMENTS", ""},
    {Worklogs, "WORKLOGS", ""},
  )

  # Provides the configuration information to connect to Jira as your data
  # source.
  class JiraConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the Jira account. For example, *company.atlassian.net*.
    member jira_account_url : ::String, "JiraAccountUrl", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of a secret in Secrets Manager contains
    # the key-value pairs required to connect to your Jira data source. The
    # secret must contain a JSON structure with the following keys:
    #
    # - jiraId—The Jira user name or email.
    # - jiraCredentials—The Jira API token. For more information, see
    #   [Using a Jira data
    #   source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-jira.html).
    member secret_arn : ::String, "SecretArn", required: true

    # `TRUE` to use the Jira change log to determine which documents require
    # updating in the index. Depending on the change log's size, it may take
    # longer for Amazon Kendra to use the change log than to scan all of
    # your documents in Jira.
    member use_change_log : ::Bool, "UseChangeLog", default: false

    # Specify which projects to crawl in your Jira data source. You can
    # specify one or more Jira project IDs.
    member project : ::Array(::String), "Project"

    # Specify which issue types to crawl in your Jira data source. You can
    # specify one or more of these options to crawl.
    member issue_type : ::Array(::String), "IssueType"

    # Specify which statuses to crawl in your Jira data source. You can
    # specify one or more of these options to crawl.
    member status : ::Array(::String), "Status"

    # Specify whether to crawl comments, attachments, and work logs. You can
    # specify one or more of these options.
    member issue_sub_entity_filter : ::Array((AWS::Kendra::IssueSubEntity | ::String)), "IssueSubEntityFilter", converter: ::JSON::ArrayConverter(AWS::Kendra::Converters::IssueSubEntity)

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Jira attachments to Amazon Kendra index field names.
    # To create custom fields, use the `UpdateIndex` API before you map to
    # Jira fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Jira data source field names must exist in your Jira custom
    # metadata.
    member attachment_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "AttachmentFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Jira comments to Amazon Kendra index field names. To
    # create custom fields, use the `UpdateIndex` API before you map to Jira
    # fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Jira data source field names must exist in your Jira custom
    # metadata.
    member comment_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "CommentFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Jira issues to Amazon Kendra index field names. To
    # create custom fields, use the `UpdateIndex` API before you map to Jira
    # fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Jira data source field names must exist in your Jira custom
    # metadata.
    member issue_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "IssueFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Jira projects to Amazon Kendra index field names. To
    # create custom fields, use the `UpdateIndex` API before you map to Jira
    # fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Jira data source field names must exist in your Jira custom
    # metadata.
    member project_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "ProjectFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Jira work logs to Amazon Kendra index field names.
    # To create custom fields, use the `UpdateIndex` API before you map to
    # Jira fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Jira data source field names must exist in your Jira custom
    # metadata.
    member work_log_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "WorkLogFieldMappings"

    # A list of regular expression patterns to include certain file paths,
    # file names, and file types in your Jira data source. Files that match
    # the patterns are included in the index. Files that don't match the
    # patterns are excluded from the index. If a file matches both an
    # inclusion pattern and an exclusion pattern, the exclusion pattern
    # takes precedence and the file isn't included in the index.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain file paths,
    # file names, and file types in your Jira data source. Files that match
    # the patterns are excluded from the index. Files that don’t match the
    # patterns are included in the index. If a file matches both an
    # inclusion pattern and an exclusion pattern, the exclusion pattern
    # takes precedence and the file isn't included in the index.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # Configuration information for an Amazon Virtual Private Cloud to
    # connect to your Jira. For more information, see [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    define_shape_methods
  end

  # Provides the configuration information for the JSON token type.
  class JsonTokenTypeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user name attribute field.
    member user_name_attribute_field : ::String, "UserNameAttributeField", required: true

    # **Required.**
    # The group attribute field.
    member group_attribute_field : ::String, "GroupAttributeField", required: true

    define_shape_methods
  end

  # Provides the configuration information for the JWT token type.
  class JwtTokenTypeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The location of the key.
    member key_location : (AWS::Kendra::KeyLocation | ::String), "KeyLocation", converter: AWS::Kendra::Converters::KeyLocation, required: true

    # The signing key URL.
    member url : ::String, "URL"

    # The Amazon Resource Name (arn) of the secret.
    member secret_manager_arn : ::String, "SecretManagerArn"

    # The user name attribute field.
    member user_name_attribute_field : ::String, "UserNameAttributeField"

    # The group attribute field.
    member group_attribute_field : ::String, "GroupAttributeField"

    # The issuer of the token.
    member issuer : ::String, "Issuer"

    # The regular expression that identifies the claim.
    member claim_regex : ::String, "ClaimRegex"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::KeyLocation, KeyLocation,
    {Url, "URL", ""},
    {SecretManager, "SECRET_MANAGER", ""},
  )

  class ListAccessControlConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for the access control configuration.
    member index_id : ::String, "IndexId", required: true

    # If the previous response was incomplete (because there's more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of access
    # control configurations.
    member next_token : ::String, "NextToken"

    # The maximum number of access control configurations to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAccessControlConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of your access control configurations.
    member access_control_configurations : ::Array(AWS::Kendra::AccessControlConfigurationSummary), "AccessControlConfigurations", required: true

    # If the response is truncated, Amazon Kendra returns this token, which
    # you can use in the subsequent request to retrieve the next set of
    # access control configurations.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDataSourceSyncJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data source connector.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index used with the data source connector.
    member index_id : ::String, "IndexId", required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of jobs.
    member next_token : ::String, "NextToken"

    # The maximum number of synchronization jobs to return in the response.
    # If there are fewer results in the list, this response contains only
    # the actual results.
    member max_results : ::Int32, "MaxResults"

    # When specified, the synchronization jobs returned in the list are
    # limited to jobs between the specified dates.
    member start_time_filter : AWS::Kendra::TimeRange, "StartTimeFilter"

    # Only returns synchronization jobs with the `Status` field equal to the
    # specified status.
    member status_filter : (AWS::Kendra::DataSourceSyncJobStatus | ::String), "StatusFilter", converter: AWS::Kendra::Converters::DataSourceSyncJobStatus

    define_shape_methods
  end

  class ListDataSourceSyncJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A history of synchronization jobs for the data source connector.
    member history : ::Array(AWS::Kendra::DataSourceSyncJob), "History"

    # If the response is truncated, Amazon Kendra returns this token that
    # you can use in the subsequent request to retrieve the next set of
    # jobs.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDataSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index used with one or more data source
    # connectors.
    member index_id : ::String, "IndexId", required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of data
    # source connectors.
    member next_token : ::String, "NextToken"

    # The maximum number of data source connectors to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDataSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summary information for one or more data source connector.
    member summary_items : ::Array(AWS::Kendra::DataSourceSummary), "SummaryItems"

    # If the response is truncated, Amazon Kendra returns this token that
    # you can use in the subsequent request to retrieve the next set of data
    # source connectors.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEntityPersonasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of your Amazon Kendra experience.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of users or
    # groups.
    member next_token : ::String, "NextToken"

    # The maximum number of returned users or groups.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEntityPersonasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summary information for one or more users or groups.
    member summary_items : ::Array(AWS::Kendra::PersonasSummary), "SummaryItems"

    # If the response is truncated, Amazon Kendra returns this token, which
    # you can use in a later request to retrieve the next set of users or
    # groups.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExperienceEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of your Amazon Kendra experience.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of users or
    # groups.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExperienceEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summary information for one or more users or groups.
    member summary_items : ::Array(AWS::Kendra::ExperienceEntitiesSummary), "SummaryItems"

    # If the response is truncated, Amazon Kendra returns this token, which
    # you can use in a later request to retrieve the next set of users or
    # groups.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " summary_items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListExperiencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of Amazon
    # Kendra experiences.
    member next_token : ::String, "NextToken"

    # The maximum number of returned Amazon Kendra experiences.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListExperiencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summary information for one or more Amazon Kendra
    # experiences.
    member summary_items : ::Array(AWS::Kendra::ExperiencesSummary), "SummaryItems"

    # If the response is truncated, Amazon Kendra returns this token, which
    # you can use in a later request to retrieve the next set of Amazon
    # Kendra experiences.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFaqsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The index for the FAQs.
    member index_id : ::String, "IndexId", required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of FAQs.
    member next_token : ::String, "NextToken"

    # The maximum number of FAQs to return in the response. If there are
    # fewer results in the list, this response contains only the actual
    # results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFaqsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Kendra returns this token that
    # you can use in the subsequent request to retrieve the next set of
    # FAQs.
    member next_token : ::String, "NextToken"

    # Summary information about the FAQs for a specified index.
    member faq_summary_items : ::Array(AWS::Kendra::FaqSummary), "FaqSummaryItems"

    define_shape_methods
  end

  class ListFeaturedResultsSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index used for featuring results.
    member index_id : ::String, "IndexId", required: true

    # If the response is truncated, Amazon Kendra returns a pagination token
    # in the response. You can use this pagination token to retrieve the
    # next set of featured results sets.
    member next_token : ::String, "NextToken"

    # The maximum number of featured results sets to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListFeaturedResultsSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summary information for one or more featured results sets.
    member featured_results_set_summary_items : ::Array(AWS::Kendra::FeaturedResultsSetSummary), "FeaturedResultsSetSummaryItems"

    # If the response is truncated, Amazon Kendra returns a pagination token
    # in the response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGroupsOlderThanOrderingIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for getting a list of groups mapped to
    # users before a given ordering or timestamp identifier.
    member index_id : ::String, "IndexId", required: true

    # The identifier of the data source for getting a list of groups mapped
    # to users before a given ordering timestamp identifier.
    member data_source_id : ::String, "DataSourceId"

    # **Required.**
    # The timestamp identifier used for the latest `PUT` or `DELETE` action
    # for mapping users to their groups.
    member ordering_id : ::Int64, "OrderingId", required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of groups
    # that are mapped to users before a given ordering or timestamp
    # identifier.
    member next_token : ::String, "NextToken"

    # The maximum number of returned groups that are mapped to users before
    # a given ordering or timestamp identifier.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListGroupsOlderThanOrderingIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information for list of groups that are mapped to users before
    # a given ordering or timestamp identifier.
    member groups_summaries : ::Array(AWS::Kendra::GroupSummary), "GroupsSummaries"

    # If the response is truncated, Amazon Kendra returns this token that
    # you can use in the subsequent request to retrieve the next set of
    # groups that are mapped to users before a given ordering or timestamp
    # identifier.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIndicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of indexes.
    member next_token : ::String, "NextToken"

    # The maximum number of indices to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListIndicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summary information on the configuration of one or more
    # indexes.
    member index_configuration_summary_items : ::Array(AWS::Kendra::IndexConfigurationSummary), "IndexConfigurationSummaryItems"

    # If the response is truncated, Amazon Kendra returns this token that
    # you can use in the subsequent request to retrieve the next set of
    # indexes.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListQuerySuggestionsBlockListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for a list of all block lists that exist
    # for that index.
    #
    # For information on the current quota limits for block lists, see
    # [Quotas for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html).
    member index_id : ::String, "IndexId", required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of block
    # lists (`BlockListSummaryItems`).
    member next_token : ::String, "NextToken"

    # The maximum number of block lists to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListQuerySuggestionsBlockListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary items for a block list.
    #
    # This includes summary items on the block list ID, block list name,
    # when the block list was created, when the block list was last updated,
    # and the count of block words/phrases in the block list.
    #
    # For information on the current quota limits for block lists, see
    # [Quotas for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html).
    member block_list_summary_items : ::Array(AWS::Kendra::QuerySuggestionsBlockListSummary), "BlockListSummaryItems"

    # If the response is truncated, Amazon Kendra returns this token that
    # you can use in the subsequent request to retrieve the next set of
    # block lists.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the index, FAQ, data source, or
    # other resource to get a list of tags for. For example, the ARN of an
    # index is constructed as follows:
    # *arn:aws:kendra:your-region:your-account-id:index/index-id* For
    # information on how to construct an ARN for all types of Amazon Kendra
    # resources, see [Resource
    # types](https://docs.aws.amazon.com/service-authorization/latest/reference/list_amazonkendra.html#amazonkendra-resources-for-iam-policies).
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags associated with the index, FAQ, data source, or other
    # resource.
    member tags : ::Array(AWS::Kendra::Tag), "Tags"

    define_shape_methods
  end

  class ListThesauriRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index with one or more thesauri.
    member index_id : ::String, "IndexId", required: true

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Kendra returns a pagination token in the response.
    # You can use this pagination token to retrieve the next set of thesauri
    # (`ThesaurusSummaryItems`).
    member next_token : ::String, "NextToken"

    # The maximum number of thesauri to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListThesauriResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Kendra returns this token that
    # you can use in the subsequent request to retrieve the next set of
    # thesauri.
    member next_token : ::String, "NextToken"

    # An array of summary information for a thesaurus or multiple thesauri.
    member thesaurus_summary_items : ::Array(AWS::Kendra::ThesaurusSummary), "ThesaurusSummaryItems"

    define_shape_methods
  end

  # The sub groups that belong to a group.
  class MemberGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the sub group you want to map to a group.
    member group_id : ::String, "GroupId", required: true

    # The identifier of the data source for the sub group you want to map to
    # a group.
    member data_source_id : ::String, "DataSourceId"

    define_shape_methods
  end

  # The users that belong to a group.
  class MemberUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the user you want to map to a group.
    member user_id : ::String, "UserId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::MetricType, MetricType,
    {QueriesByCount, "QUERIES_BY_COUNT", ""},
    {QueriesByZeroClickRate, "QUERIES_BY_ZERO_CLICK_RATE", ""},
    {QueriesByZeroResultRate, "QUERIES_BY_ZERO_RESULT_RATE", ""},
    {DocsByClickCount, "DOCS_BY_CLICK_COUNT", ""},
    {AggQueryDocMetrics, "AGG_QUERY_DOC_METRICS", ""},
    {TrendQueryDocMetrics, "TREND_QUERY_DOC_METRICS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kendra::MissingAttributeKeyStrategy, MissingAttributeKeyStrategy,
    {Ignore, "IGNORE", ""},
    {Collapse, "COLLAPSE", ""},
    {Expand, "EXPAND", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kendra::Mode, Mode,
    {Enabled, "ENABLED", ""},
    {LearnOnly, "LEARN_ONLY", ""},
  )

  # Provides the configuration information to connect to GitHub Enterprise
  # Server (on premises).
  class OnPremiseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The GitHub host URL or API endpoint URL. For example,
    # *https://on-prem-host-url/api/v3/*
    member host_url : ::String, "HostUrl", required: true

    # **Required.**
    # The name of the organization of the GitHub Enterprise Server
    # (on-premises) account you want to connect to. You can find your
    # organization name by logging into GitHub desktop and selecting **Your
    # organizations** under your profile picture dropdown.
    member organization_name : ::String, "OrganizationName", required: true

    # **Required.**
    # The path to the SSL certificate stored in an Amazon S3 bucket. You use
    # this to connect to GitHub if you require a secure SSL connection.
    #
    # You can simply generate a self-signed X509 certificate on any computer
    # using OpenSSL. For an example of using OpenSSL to create an X509
    # certificate, see [Create and sign an X509
    # certificate](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/configuring-https-ssl.html).
    member ssl_certificate_s3_path : AWS::Kendra::S3Path, "SslCertificateS3Path", required: true

    define_shape_methods
  end

  # Provides the configuration information to connect to OneDrive as your
  # data source.
  class OneDriveConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Azure Active Directory domain of the organization.
    member tenant_domain : ::String, "TenantDomain", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Managersecret that
    # contains the user name and password to connect to OneDrive. The user
    # name should be the application ID for the OneDrive application, and
    # the password is the application key for the OneDrive application.
    member secret_arn : ::String, "SecretArn", required: true

    # **Required.**
    # A list of user accounts whose documents should be indexed.
    member one_drive_users : AWS::Kendra::OneDriveUsers, "OneDriveUsers", required: true

    # A list of regular expression patterns to include certain documents in
    # your OneDrive. Documents that match the patterns are included in the
    # index. Documents that don't match the patterns are excluded from the
    # index. If a document matches both an inclusion and exclusion pattern,
    # the exclusion pattern takes precedence and the document isn't included
    # in the index.
    #
    # The pattern is applied to the file name.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain documents in
    # your OneDrive. Documents that match the patterns are excluded from the
    # index. Documents that don't match the patterns are included in the
    # index. If a document matches both an inclusion and exclusion pattern,
    # the exclusion pattern takes precedence and the document isn't included
    # in the index.
    #
    # The pattern is applied to the file name.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # A list of `DataSourceToIndexFieldMapping` objects that map OneDrive
    # data source attributes or field names to Amazon Kendra index field
    # names. To create custom fields, use the `UpdateIndex` API before you
    # map to OneDrive fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The OneDrive data source field names must exist in your OneDrive
    # custom metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    # `TRUE` to disable local groups information.
    member disable_local_groups : ::Bool, "DisableLocalGroups", default: false

    define_shape_methods
  end

  # User accounts whose documents should be indexed.
  class OneDriveUsers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of users whose documents should be indexed. Specify the user
    # names in email format, for example, `username@tenantdomain`. If you
    # need to index the documents of more than 10 users, use the
    # `OneDriveUserS3Path` field to specify the location of a file
    # containing a list of users.
    member one_drive_user_list : ::Array(::String), "OneDriveUserList"

    # The S3 bucket location of a file containing a list of users whose
    # documents should be indexed.
    member one_drive_user_s3_path : AWS::Kendra::S3Path, "OneDriveUserS3Path"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::Order, Order,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kendra::Persona, Persona,
    {Owner, "OWNER", ""},
    {Viewer, "VIEWER", ""},
  )

  # Summary information for users or groups in your IAM Identity Center
  # identity source. This applies to users and groups with specific
  # permissions that define their level of access to your Amazon Kendra
  # experience. You can create an Amazon Kendra experience such as a search
  # application. For more information on creating a search application
  # experience, see [Building a search experience with no
  # code](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html).
  class PersonasSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of a user or group in your IAM Identity Center identity
    # source. For example, a user ID could be an email.
    member entity_id : ::String, "EntityId"

    # The persona that defines the specific permissions of the user or group
    # in your IAM Identity Center identity source. The available personas or
    # access roles are `Owner` and `Viewer`. For more information on these
    # personas, see [Providing access to your search
    # page](https://docs.aws.amazon.com/kendra/latest/dg/deploying-search-experience-no-code.html#access-search-experience).
    member persona : (AWS::Kendra::Persona | ::String), "Persona", converter: AWS::Kendra::Converters::Persona

    # The Unix timestamp when the summary information was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the summary information was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides user and group information for [user context
  # filtering](https://docs.aws.amazon.com/kendra/latest/dg/user-context-filter.html).
  class Principal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the user or group.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of principal.
    member type_ : (AWS::Kendra::PrincipalType | ::String), "Type", converter: AWS::Kendra::Converters::PrincipalType, required: true

    # **Required.**
    # Whether to allow or deny document access to the principal.
    member access : (AWS::Kendra::ReadAccessType | ::String), "Access", converter: AWS::Kendra::Converters::ReadAccessType, required: true

    # The identifier of the data source the principal should access
    # documents from.
    member data_source_id : ::String, "DataSourceId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::PrincipalMappingStatus, PrincipalMappingStatus,
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Processing, "PROCESSING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kendra::PrincipalType, PrincipalType,
    {User, "USER", ""},
    {Group, "GROUP", ""},
  )

  # Provides the configuration information for a web proxy to connect to
  # website hosts.
  class ProxyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the website host you want to connect to via a web proxy
    # server.
    #
    # For example, the host name of https://a.example.com/page1.html is
    # "a.example.com".
    member host : ::String, "Host", required: true

    # **Required.**
    # The port number of the website host you want to connect to via a web
    # proxy server.
    #
    # For example, the port for https://a.example.com/page1.html is 443, the
    # standard port for HTTPS.
    member port : ::Int32, "Port", required: true

    # The Amazon Resource Name (ARN) of an Secrets Manager secret. You
    # create a secret to store your credentials in [Secrets
    # Manager](https://docs.aws.amazon.com/secretsmanager/latest/userguide/intro.html)
    #
    # The credentials are optional. You use a secret if web proxy
    # credentials are required to connect to a website host. Amazon Kendra
    # currently support basic authentication to connect to a web proxy
    # server. The secret stores your credentials.
    member credentials : ::String, "Credentials"

    define_shape_methods
  end

  class PutPrincipalMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index you want to map users to their groups.
    member index_id : ::String, "IndexId", required: true

    # The identifier of the data source you want to map users to their
    # groups.
    #
    # This is useful if a group is tied to multiple data sources, but you
    # only want the group to access documents of a certain data source. For
    # example, the groups "Research", "Engineering", and "Sales and
    # Marketing" are all tied to the company's documents stored in the data
    # sources Confluence and Salesforce. However, "Sales and Marketing" team
    # only needs access to customer-related documents stored in Salesforce.
    member data_source_id : ::String, "DataSourceId"

    # **Required.**
    # The identifier of the group you want to map its users to.
    member group_id : ::String, "GroupId", required: true

    # **Required.**
    # The list that contains your users that belong the same group. This can
    # include sub groups that belong to a group.
    #
    # For example, the group "Company A" includes the user "CEO" and the sub
    # groups "Research", "Engineering", and "Sales and Marketing".
    #
    # If you have more than 1000 users and/or sub groups for a single group,
    # you need to provide the path to the S3 file that lists your users and
    # sub groups for a group. Your sub groups can contain more than 1000
    # users, but the list of sub groups that belong to a group (and/or
    # users) must be no more than 1000.
    member group_members : AWS::Kendra::GroupMembers, "GroupMembers", required: true

    # The timestamp identifier you specify to ensure Amazon Kendra doesn't
    # override the latest `PUT` action with previous actions. The highest
    # number ID, which is the ordering ID, is the latest action you want to
    # process and apply on top of other actions with lower number IDs. This
    # prevents previous actions with lower number IDs from possibly
    # overriding the latest action.
    #
    # The ordering ID can be the Unix time of the last update you made to a
    # group members list. You would then provide this list when calling
    # `PutPrincipalMapping`. This ensures your `PUT` action for that updated
    # group with the latest members list doesn't get overwritten by earlier
    # `PUT` actions for the same group which are yet to be processed.
    #
    # The default ordering ID is the current Unix time in milliseconds that
    # the action was received by Amazon Kendra.
    member ordering_id : ::Int64, "OrderingId"

    # The Amazon Resource Name (ARN) of an IAM role that has access to the
    # S3 file that contains your list of users that belong to a group.
    #
    # For more information, see [IAM roles for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html#iam-roles-ds).
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::QueryIdentifiersEnclosingOption, QueryIdentifiersEnclosingOption,
    {DoubleQuotes, "DOUBLE_QUOTES", ""},
    {None, "NONE", ""},
  )

  class QueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for the search.
    member index_id : ::String, "IndexId", required: true

    # The input query text for the search. Amazon Kendra truncates queries
    # at 30 token words, which excludes punctuation and stop words.
    # Truncation still applies if you use Boolean or more advanced, complex
    # queries. For example, `Timeoff AND October AND Category:HR` is counted
    # as 3 tokens: `timeoff`, `october`, `hr`. For more information, see
    # [Searching with advanced query
    # syntax](https://docs.aws.amazon.com/kendra/latest/dg/searching-example.html#searching-index-query-syntax)
    # in the Amazon Kendra Developer Guide.
    member query_text : ::String, "QueryText"

    # Filters search results by document fields/attributes. You can only
    # provide one attribute filter; however, the `AndAllFilters`,
    # `NotFilter`, and `OrAllFilters` parameters contain a list of other
    # filters.
    #
    # The `AttributeFilter` parameter means you can create a set of
    # filtering rules that a document must satisfy to be included in the
    # query results.
    #
    # **Note:**
    #
    # For Amazon Kendra Gen AI Enterprise Edition indices use
    # `AttributeFilter` to enable document filtering for end users using
    # `_email_id` or include public documents (`_email_id=null`).
    member attribute_filter : AWS::Kendra::AttributeFilter, "AttributeFilter"

    # An array of documents fields/attributes for faceted search. Amazon
    # Kendra returns a count for each field key specified. This helps your
    # users narrow their search.
    member facets : ::Array(AWS::Kendra::Facet), "Facets"

    # An array of document fields/attributes to include in the response. You
    # can limit the response to include certain document fields. By default,
    # all document attributes are included in the response.
    member requested_document_attributes : ::Array(::String), "RequestedDocumentAttributes"

    # Sets the type of query result or response. Only results for the
    # specified type are returned.
    member query_result_type_filter : (AWS::Kendra::QueryResultType | ::String), "QueryResultTypeFilter", converter: AWS::Kendra::Converters::QueryResultType

    # Overrides relevance tuning configurations of fields/attributes set at
    # the index level.
    #
    # If you use this API to override the relevance tuning configured at the
    # index level, but there is no relevance tuning configured at the index
    # level, then Amazon Kendra does not apply any relevance tuning.
    #
    # If there is relevance tuning configured for fields at the index level,
    # and you use this API to override only some of these fields, then for
    # the fields you did not override, the importance is set to 1.
    member document_relevance_override_configurations : ::Array(AWS::Kendra::DocumentRelevanceConfiguration), "DocumentRelevanceOverrideConfigurations"

    # Query results are returned in pages the size of the `PageSize`
    # parameter. By default, Amazon Kendra returns the first page of
    # results. Use this parameter to get result pages after the first one.
    member page_number : ::Int32, "PageNumber"

    # Sets the number of results that are returned in each page of results.
    # The default page size is 10. The maximum number of results returned is
    # 100. If you ask for more than 100 results, only 100 are returned.
    member page_size : ::Int32, "PageSize"

    # Provides information that determines how the results of the query are
    # sorted. You can set the field that Amazon Kendra should sort the
    # results on, and specify whether the results should be sorted in
    # ascending or descending order. In the case of ties in sorting the
    # results, the results are sorted by relevance.
    #
    # If you don't provide sorting configuration, the results are sorted by
    # the relevance that Amazon Kendra determines for the result.
    member sorting_configuration : AWS::Kendra::SortingConfiguration, "SortingConfiguration"

    # Provides configuration information to determine how the results of a
    # query are sorted.
    #
    # You can set upto 3 fields that Amazon Kendra should sort the results
    # on, and specify whether the results should be sorted in ascending or
    # descending order. The sort field quota can be increased.
    #
    # If you don't provide a sorting configuration, the results are sorted
    # by the relevance that Amazon Kendra determines for the result. In the
    # case of ties in sorting the results, the results are sorted by
    # relevance.
    member sorting_configurations : ::Array(AWS::Kendra::SortingConfiguration), "SortingConfigurations"

    # The user context token or user and group information.
    member user_context : AWS::Kendra::UserContext, "UserContext"

    # Provides an identifier for a specific user. The `VisitorId` should be
    # a unique identifier, such as a GUID. Don't use personally identifiable
    # information, such as the user's email address, as the `VisitorId`.
    member visitor_id : ::String, "VisitorId"

    # Enables suggested spell corrections for queries.
    member spell_correction_configuration : AWS::Kendra::SpellCorrectionConfiguration, "SpellCorrectionConfiguration"

    # Provides configuration to determine how to group results by document
    # attribute value, and how to display them (collapsed or expanded) under
    # a designated primary document for each group.
    member collapse_configuration : AWS::Kendra::CollapseConfiguration, "CollapseConfiguration"

    define_shape_methods
  end

  class QueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the search. You also use `QueryId` to identify the
    # search when using the
    # [SubmitFeedback](https://docs.aws.amazon.com/kendra/latest/APIReference/API_SubmitFeedback.html)
    # API.
    member query_id : ::String, "QueryId"

    # The results of the search.
    member result_items : ::Array(AWS::Kendra::QueryResultItem), "ResultItems"

    # Contains the facet results. A `FacetResult` contains the counts for
    # each field/attribute key that was specified in the `Facets` input
    # parameter.
    member facet_results : ::Array(AWS::Kendra::FacetResult), "FacetResults"

    # The total number of items found by the search. However, you can only
    # retrieve up to 100 items. For example, if the search found 192 items,
    # you can only retrieve the first 100 of the items.
    member total_number_of_results : ::Int32, "TotalNumberOfResults"

    # A list of warning codes and their messages on problems with your
    # query.
    #
    # Amazon Kendra currently only supports one type of warning, which is a
    # warning on invalid syntax used in the query. For examples of invalid
    # query syntax, see [Searching with advanced query
    # syntax](https://docs.aws.amazon.com/kendra/latest/dg/searching-example.html#searching-index-query-syntax).
    member warnings : ::Array(AWS::Kendra::Warning), "Warnings"

    # A list of information related to suggested spell corrections for a
    # query.
    member spell_corrected_queries : ::Array(AWS::Kendra::SpellCorrectedQuery), "SpellCorrectedQueries"

    # The list of featured result items. Featured results are displayed at
    # the top of the search results page, placed above all other results for
    # certain queries. If there's an exact match of a query, then certain
    # documents are featured in the search results.
    member featured_results_items : ::Array(AWS::Kendra::FeaturedResultsItem), "FeaturedResultsItems"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::QueryResultFormat, QueryResultFormat,
    {Table, "TABLE", ""},
    {Text, "TEXT", ""},
  )

  # A single query result.
  #
  # A query result contains information about a document returned by the
  # query. This includes the original location of the document, a list of
  # attributes assigned to the document, and relevant text from the document
  # that satisfies the query.
  class QueryResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the query result item id (`Id`) and the
    # query result item document id (`DocumentId`) combined. The value of
    # this field changes with every request, even when you have the same
    # documents.
    member id : ::String, "Id"

    # The type of document within the response. For example, a response
    # could include a question-answer that's relevant to the query.
    member type_ : (AWS::Kendra::QueryResultType | ::String), "Type", converter: AWS::Kendra::Converters::QueryResultType

    # If the `Type` of document within the response is `ANSWER`, then it is
    # either a `TABLE` answer or `TEXT` answer. If it's a table answer, a
    # table excerpt is returned in `TableExcerpt`. If it's a text answer, a
    # text excerpt is returned in `DocumentExcerpt`.
    member format : (AWS::Kendra::QueryResultFormat | ::String), "Format", converter: AWS::Kendra::Converters::QueryResultFormat

    # One or more additional fields/attributes associated with the query
    # result.
    member additional_attributes : ::Array(AWS::Kendra::AdditionalResultAttribute), "AdditionalAttributes"

    # The identifier for the document.
    member document_id : ::String, "DocumentId"

    # The title of the document. Contains the text of the title and
    # information for highlighting the relevant terms in the title.
    member document_title : AWS::Kendra::TextWithHighlights, "DocumentTitle"

    # An extract of the text in the document. Contains information about
    # highlighting the relevant terms in the excerpt.
    member document_excerpt : AWS::Kendra::TextWithHighlights, "DocumentExcerpt"

    # The URI of the original location of the document.
    member document_uri : ::String, "DocumentURI"

    # An array of document fields/attributes assigned to a document in the
    # search results. For example, the document author (`_author`) or the
    # source URI (`_source_uri`) of the document.
    member document_attributes : ::Array(AWS::Kendra::DocumentAttribute), "DocumentAttributes"

    # Indicates the confidence level of Amazon Kendra providing a relevant
    # result for the query. Each result is placed into a bin that indicates
    # the confidence, `VERY_HIGH`, `HIGH`, `MEDIUM` and `LOW`. You can use
    # the score to determine if a response meets the confidence needed for
    # your application.
    #
    # The field is only set to `LOW` when the `Type` field is set to
    # `DOCUMENT` and Amazon Kendra is not confident that the result is
    # relevant to the query.
    member score_attributes : AWS::Kendra::ScoreAttributes, "ScoreAttributes"

    # A token that identifies a particular result from a particular query.
    # Use this token to provide click-through feedback for the result. For
    # more information, see [Submitting
    # feedback](https://docs.aws.amazon.com/kendra/latest/dg/submitting-feedback.html).
    member feedback_token : ::String, "FeedbackToken"

    # An excerpt from a table within a document.
    member table_excerpt : AWS::Kendra::TableExcerpt, "TableExcerpt"

    # Provides details about a collapsed group of search results.
    member collapsed_result_detail : AWS::Kendra::CollapsedResultDetail, "CollapsedResultDetail"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::QueryResultType, QueryResultType,
    {Document, "DOCUMENT", ""},
    {QuestionAnswer, "QUESTION_ANSWER", ""},
    {Answer, "ANSWER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kendra::QuerySuggestionsBlockListStatus, QuerySuggestionsBlockListStatus,
    {Active, "ACTIVE", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {ActiveButUpdateFailed, "ACTIVE_BUT_UPDATE_FAILED", ""},
    {Failed, "FAILED", ""},
  )

  # Summary information on a query suggestions block list.
  #
  # This includes information on the block list ID, block list name, when
  # the block list was created, when the block list was last updated, and
  # the count of block words/phrases in the block list.
  #
  # For information on the current quota limits for block lists, see [Quotas
  # for Amazon
  # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html).
  class QuerySuggestionsBlockListSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of a block list.
    member id : ::String, "Id"

    # The name of the block list.
    member name : ::String, "Name"

    # The status of the block list.
    member status : (AWS::Kendra::QuerySuggestionsBlockListStatus | ::String), "Status", converter: AWS::Kendra::Converters::QuerySuggestionsBlockListStatus

    # The Unix timestamp when the block list was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the block list was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of items in the block list file.
    member item_count : ::Int32, "ItemCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::QuerySuggestionsStatus, QuerySuggestionsStatus,
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
  )

  # Provides the configuration information to connect to Quip as your data
  # source.
  class QuipConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Quip site domain. For example,
    # *https://quip-company.quipdomain.com/browse*. The domain in this
    # example is "quipdomain".
    member domain : ::String, "Domain", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Manager secret that
    # contains the key-value pairs that are required to connect to your
    # Quip. The secret must contain a JSON structure with the following
    # keys:
    #
    # - accessToken—The token created in Quip. For more information, see
    #   [Using a Quip data
    #   source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-slack.html).
    member secret_arn : ::String, "SecretArn", required: true

    # `TRUE` to index file comments.
    member crawl_file_comments : ::Bool, "CrawlFileComments", default: false

    # `TRUE` to index the contents of chat rooms.
    member crawl_chat_rooms : ::Bool, "CrawlChatRooms", default: false

    # `TRUE` to index attachments.
    member crawl_attachments : ::Bool, "CrawlAttachments", default: false

    # The identifiers of the Quip folders you want to index. You can find
    # the folder ID in your browser URL when you access your folder in Quip.
    # For example,
    # *https://quip-company.quipdomain.com/zlLuOVNSarTL/folder-name*. The
    # folder ID in this example is "zlLuOVNSarTL".
    member folder_ids : ::Array(::String), "FolderIds"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Quip threads to Amazon Kendra index field names. To
    # create custom fields, use the `UpdateIndex` API before you map to Quip
    # fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Quip field names must exist in your Quip custom metadata.
    member thread_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "ThreadFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Quip messages to Amazon Kendra index field names. To
    # create custom fields, use the `UpdateIndex` API before you map to Quip
    # fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Quip field names must exist in your Quip custom metadata.
    member message_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "MessageFieldMappings"

    # A list of `DataSourceToIndexFieldMapping` objects that map attributes
    # or field names of Quip attachments to Amazon Kendra index field names.
    # To create custom fields, use the `UpdateIndex` API before you map to
    # Quip fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Quip field names must exist in your Quip custom metadata.
    member attachment_field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "AttachmentFieldMappings"

    # A list of regular expression patterns to include certain files in your
    # Quip file system. Files that match the patterns are included in the
    # index. Files that don't match the patterns are excluded from the
    # index. If a file matches both an inclusion pattern and an exclusion
    # pattern, the exclusion pattern takes precedence, and the file isn't
    # included in the index.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain files in your
    # Quip file system. Files that match the patterns are excluded from the
    # index. Files that don’t match the patterns are included in the
    # index. If a file matches both an inclusion pattern and an exclusion
    # pattern, the exclusion pattern takes precedence, and the file isn't
    # included in the index.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # Configuration information for an Amazon Virtual Private Cloud (VPC) to
    # connect to your Quip. For more information, see [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ReadAccessType, ReadAccessType,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  # Provides information for tuning the relevance of a field in a search.
  # When a query includes terms that match the field, the results are given
  # a boost in the response based on these tuning parameters.
  class Relevance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates that this field determines how "fresh" a document is. For
    # example, if document 1 was created on November 5, and document 2 was
    # created on October 31, document 1 is "fresher" than document 2. Only
    # applies to `DATE` fields.
    member freshness : ::Bool, "Freshness"

    # The relative importance of the field in the search. Larger numbers
    # provide more of a boost than smaller numbers.
    member importance : ::Int32, "Importance"

    # Specifies the time period that the boost applies to. For example, to
    # make the boost apply to documents with the field value within the last
    # month, you would use "2628000s". Once the field value is beyond the
    # specified range, the effect of the boost drops off. The higher the
    # importance, the faster the effect drops off. If you don't specify a
    # value, the default is 3 months. The value of the field is a numeric
    # string followed by the character "s", for example "86400s" for one
    # day, or "604800s" for one week.
    #
    # Only applies to `DATE` fields.
    member duration : ::String, "Duration"

    # Determines how values should be interpreted.
    #
    # When the `RankOrder` field is `ASCENDING`, higher numbers are better.
    # For example, a document with a rating score of 10 is higher ranking
    # than a document with a rating score of 1.
    #
    # When the `RankOrder` field is `DESCENDING`, lower numbers are better.
    # For example, in a task tracking application, a priority 1 task is more
    # important than a priority 5 task.
    #
    # Only applies to `LONG` fields.
    member rank_order : (AWS::Kendra::Order | ::String), "RankOrder", converter: AWS::Kendra::Converters::Order

    # A list of values that should be given a different boost when they
    # appear in the result list. For example, if you are boosting a field
    # called "department", query terms that match the department field are
    # boosted in the result. However, you can add entries from the
    # department field to boost documents with those values higher.
    #
    # For example, you can add entries to the map with names of departments.
    # If you add "HR",5 and "Legal",3 those departments are given special
    # attention when they appear in the metadata of a document. When those
    # terms appear they are given the specified importance instead of the
    # regular importance for the boost.
    member value_importance_map : ::Hash(::String, ::Int32), "ValueImportanceMap"

    define_shape_methods
  end

  # Provides feedback on how relevant a document is to a search. Your
  # application uses the `SubmitFeedback` API to provide relevance
  # information.
  class RelevanceFeedback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the search result that the user provided relevance
    # feedback for.
    member result_id : ::String, "ResultId", required: true

    # **Required.**
    # Whether the document was relevant or not relevant to the search.
    member relevance_value : (AWS::Kendra::RelevanceType | ::String), "RelevanceValue", converter: AWS::Kendra::Converters::RelevanceType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::RelevanceType, RelevanceType,
    {Relevant, "RELEVANT", ""},
    {NotRelevant, "NOT_RELEVANT", ""},
  )

  struct ResourceAlreadyExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource you want to use already exists. Please check you have
  # provided the correct resource and try again.
  class ResourceAlreadyExistException < ServiceError
    json_error ResourceAlreadyExistExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource you want to use is currently in use. Please check you have
  # provided the correct resource and try again.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource you want to use doesn’t exist. Please check you have
  # provided the correct resource and try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource you want to use isn't available. Please check you have
  # provided the correct resource and try again.
  class ResourceUnavailableException < ServiceError
    json_error ResourceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  class RetrieveRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index to retrieve relevant passages for the
    # search.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The input query text to retrieve relevant passages for the search.
    # Amazon Kendra truncates queries at 30 token words, which excludes
    # punctuation and stop words. Truncation still applies if you use
    # Boolean or more advanced, complex queries. For example, `Timeoff AND
    # October AND Category:HR` is counted as 3 tokens: `timeoff`, `october`,
    # `hr`. For more information, see [Searching with advanced query
    # syntax](https://docs.aws.amazon.com/kendra/latest/dg/searching-example.html#searching-index-query-syntax)
    # in the Amazon Kendra Developer Guide.
    member query_text : ::String, "QueryText", required: true

    # Filters search results by document fields/attributes. You can only
    # provide one attribute filter; however, the `AndAllFilters`,
    # `NotFilter`, and `OrAllFilters` parameters contain a list of other
    # filters.
    #
    # The `AttributeFilter` parameter means you can create a set of
    # filtering rules that a document must satisfy to be included in the
    # query results.
    #
    # **Note:**
    #
    # For Amazon Kendra Gen AI Enterprise Edition indices use
    # `AttributeFilter` to enable document filtering for end users using
    # `_email_id` or include public documents (`_email_id=null`).
    member attribute_filter : AWS::Kendra::AttributeFilter, "AttributeFilter"

    # A list of document fields/attributes to include in the response. You
    # can limit the response to include certain document fields. By default,
    # all document fields are included in the response.
    member requested_document_attributes : ::Array(::String), "RequestedDocumentAttributes"

    # Overrides relevance tuning configurations of fields/attributes set at
    # the index level.
    #
    # If you use this API to override the relevance tuning configured at the
    # index level, but there is no relevance tuning configured at the index
    # level, then Amazon Kendra does not apply any relevance tuning.
    #
    # If there is relevance tuning configured for fields at the index level,
    # and you use this API to override only some of these fields, then for
    # the fields you did not override, the importance is set to 1.
    member document_relevance_override_configurations : ::Array(AWS::Kendra::DocumentRelevanceConfiguration), "DocumentRelevanceOverrideConfigurations"

    # Retrieved relevant passages are returned in pages the size of the
    # `PageSize` parameter. By default, Amazon Kendra returns the first page
    # of results. Use this parameter to get result pages after the first
    # one.
    member page_number : ::Int32, "PageNumber"

    # Sets the number of retrieved relevant passages that are returned in
    # each page of results. The default page size is 10. The maximum number
    # of results returned is 100. If you ask for more than 100 results, only
    # 100 are returned.
    member page_size : ::Int32, "PageSize"

    # The user context token or user and group information.
    member user_context : AWS::Kendra::UserContext, "UserContext"

    define_shape_methods
  end

  class RetrieveResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of query used for the search. You also use `QueryId` to
    # identify the search when using the
    # [Submitfeedback](https://docs.aws.amazon.com/kendra/latest/APIReference/API_SubmitFeedback.html)
    # API.
    member query_id : ::String, "QueryId"

    # The results of the retrieved relevant passages for the search.
    member result_items : ::Array(AWS::Kendra::RetrieveResultItem), "ResultItems"

    define_shape_methods
  end

  # A single retrieved relevant passage result.
  class RetrieveResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the relevant passage result.
    member id : ::String, "Id"

    # The identifier of the document.
    member document_id : ::String, "DocumentId"

    # The title of the document.
    member document_title : ::String, "DocumentTitle"

    # The contents of the relevant passage.
    member content : ::String, "Content"

    # The URI of the original location of the document.
    member document_uri : ::String, "DocumentURI"

    # An array of document fields/attributes assigned to a document in the
    # search results. For example, the document author (`_author`) or the
    # source URI (`_source_uri`) of the document.
    member document_attributes : ::Array(AWS::Kendra::DocumentAttribute), "DocumentAttributes"

    # The confidence score bucket for a retrieved passage result. The
    # confidence bucket provides a relative ranking that indicates how
    # confident Amazon Kendra is that the response is relevant to the query.
    member score_attributes : AWS::Kendra::ScoreAttributes, "ScoreAttributes"

    define_shape_methods
  end

  # Provides the configuration information to connect to an Amazon S3
  # bucket.
  #
  # **Note:**
  #
  # Amazon Kendra now supports an upgraded Amazon S3 connector.
  #
  # You must now use the
  # [TemplateConfiguration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_TemplateConfiguration.html)
  # object instead of the `S3DataSourceConfiguration` object to configure
  # your connector.
  #
  # Connectors configured using the older console and API architecture will
  # continue to function as configured. However, you won't be able to edit
  # or update them. If you want to edit or update your connector
  # configuration, you must create a new connector.
  #
  # We recommended migrating your connector workflow to the upgraded
  # version. Support for connectors configured using the older architecture
  # is scheduled to end by June 2024.
  class S3DataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the bucket that contains the documents.
    member bucket_name : ::String, "BucketName", required: true

    # A list of S3 prefixes for the documents that should be included in the
    # index.
    member inclusion_prefixes : ::Array(::String), "InclusionPrefixes"

    # A list of glob patterns (patterns that can expand a wildcard pattern
    # into a list of path names that match the given pattern) for certain
    # file names and file types to include in your index. If a document
    # matches both an inclusion and exclusion prefix or pattern, the
    # exclusion prefix takes precendence and the document is not indexed.
    # Examples of glob patterns include:
    #
    # - */myapp/config/**—All files inside config directory.
    # - ***/*.png*—All .png files in all directories.
    # - ***/*.{png, ico, md}*—All .png, .ico or .md files in all
    #   directories.
    # - */myapp/src/**/*.ts*—All .ts files inside src directory (and all
    #   its subdirectories).
    # - ***/!(*.module).ts*—All .ts files but not .module.ts
    # - **.png , *.jpg*—All PNG and JPEG image files in a directory (files
    #   with the extensions .png and .jpg).
    # - **internal**—All files in a directory that contain 'internal' in
    #   the file name, such as 'internal', 'internal_only',
    #   'company_internal'.
    # - ***/*internal**—All internal-related files in a directory and its
    #   subdirectories.
    #
    # For more examples, see [Use of Exclude and Include
    # Filters](https://docs.aws.amazon.com/cli/latest/reference/s3/#use-of-exclude-and-include-filters)
    # in the Amazon Web Services CLI Command Reference.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of glob patterns (patterns that can expand a wildcard pattern
    # into a list of path names that match the given pattern) for certain
    # file names and file types to exclude from your index. If a document
    # matches both an inclusion and exclusion prefix or pattern, the
    # exclusion prefix takes precendence and the document is not indexed.
    # Examples of glob patterns include:
    #
    # - */myapp/config/**—All files inside config directory.
    # - ***/*.png*—All .png files in all directories.
    # - ***/*.{png, ico, md}*—All .png, .ico or .md files in all
    #   directories.
    # - */myapp/src/**/*.ts*—All .ts files inside src directory (and all
    #   its subdirectories).
    # - ***/!(*.module).ts*—All .ts files but not .module.ts
    # - **.png , *.jpg*—All PNG and JPEG image files in a directory (files
    #   with the extensions .png and .jpg).
    # - **internal**—All files in a directory that contain 'internal' in
    #   the file name, such as 'internal', 'internal_only',
    #   'company_internal'.
    # - ***/*internal**—All internal-related files in a directory and its
    #   subdirectories.
    #
    # For more examples, see [Use of Exclude and Include
    # Filters](https://docs.aws.amazon.com/cli/latest/reference/s3/#use-of-exclude-and-include-filters)
    # in the Amazon Web Services CLI Command Reference.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    member documents_metadata_configuration : AWS::Kendra::DocumentsMetadataConfiguration, "DocumentsMetadataConfiguration"

    # Provides the path to the S3 bucket that contains the user context
    # filtering files for the data source. For the format of the file, see
    # [Access control for S3 data
    # sources](https://docs.aws.amazon.com/kendra/latest/dg/s3-acl.html).
    member access_control_list_configuration : AWS::Kendra::AccessControlListConfiguration, "AccessControlListConfiguration"

    define_shape_methods
  end

  # Information required to find a specific file in an Amazon S3 bucket.
  class S3Path
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the S3 bucket that contains the file.
    member bucket : ::String, "Bucket", required: true

    # **Required.**
    # The name of the file.
    member key : ::String, "Key", required: true

    define_shape_methods
  end

  # Provides the configuration information to connect to GitHub Enterprise
  # Cloud (SaaS).
  class SaaSConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the organization of the GitHub Enterprise Cloud (SaaS)
    # account you want to connect to. You can find your organization name by
    # logging into GitHub desktop and selecting **Your organizations** under
    # your profile picture dropdown.
    member organization_name : ::String, "OrganizationName", required: true

    # **Required.**
    # The GitHub host URL or API endpoint URL. For example,
    # *https://api.github.com*.
    member host_url : ::String, "HostUrl", required: true

    define_shape_methods
  end

  # The configuration information for syncing a Salesforce chatter feed. The
  # contents of the object comes from the Salesforce FeedItem table.
  class SalesforceChatterFeedConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the column in the Salesforce FeedItem table that contains
    # the content to index. Typically this is the `Body` column.
    member document_data_field_name : ::String, "DocumentDataFieldName", required: true

    # The name of the column in the Salesforce FeedItem table that contains
    # the title of the document. This is typically the `Title` column.
    member document_title_field_name : ::String, "DocumentTitleFieldName"

    # Maps fields from a Salesforce chatter feed into Amazon Kendra index
    # fields.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    # Filters the documents in the feed based on status of the user. When
    # you specify `ACTIVE_USERS` only documents from users who have an
    # active account are indexed. When you specify `STANDARD_USER` only
    # documents for Salesforce standard users are documented. You can
    # specify both.
    member include_filter_types : ::Array((AWS::Kendra::SalesforceChatterFeedIncludeFilterType | ::String)), "IncludeFilterTypes", converter: ::JSON::ArrayConverter(AWS::Kendra::Converters::SalesforceChatterFeedIncludeFilterType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::SalesforceChatterFeedIncludeFilterType, SalesforceChatterFeedIncludeFilterType,
    {ActiveUser, "ACTIVE_USER", ""},
    {StandardUser, "STANDARD_USER", ""},
  )

  # Provides the configuration information to connect to Salesforce as your
  # data source.
  class SalesforceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The instance URL for the Salesforce site that you want to index.
    member server_url : ::String, "ServerUrl", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Managersecret that
    # contains the key/value pairs required to connect to your Salesforce
    # instance. The secret must contain a JSON structure with the following
    # keys:
    #
    # - authenticationUrl - The OAUTH endpoint that Amazon Kendra connects
    #   to get an OAUTH token.
    # - consumerKey - The application public key generated when you created
    #   your Salesforce application.
    # - consumerSecret - The application private key generated when you
    #   created your Salesforce application.
    # - password - The password associated with the user logging in to the
    #   Salesforce instance.
    # - securityToken - The token associated with the user logging in to the
    #   Salesforce instance.
    # - username - The user name of the user logging in to the Salesforce
    #   instance.
    member secret_arn : ::String, "SecretArn", required: true

    # Configuration of the Salesforce standard objects that Amazon Kendra
    # indexes.
    member standard_object_configurations : ::Array(AWS::Kendra::SalesforceStandardObjectConfiguration), "StandardObjectConfigurations"

    # Configuration information for the knowledge article types that Amazon
    # Kendra indexes. Amazon Kendra indexes standard knowledge articles and
    # the standard fields of knowledge articles, or the custom fields of
    # custom knowledge articles, but not both.
    member knowledge_article_configuration : AWS::Kendra::SalesforceKnowledgeArticleConfiguration, "KnowledgeArticleConfiguration"

    # Configuration information for Salesforce chatter feeds.
    member chatter_feed_configuration : AWS::Kendra::SalesforceChatterFeedConfiguration, "ChatterFeedConfiguration"

    # Indicates whether Amazon Kendra should index attachments to Salesforce
    # objects.
    member crawl_attachments : ::Bool, "CrawlAttachments", default: false

    # Configuration information for processing attachments to Salesforce
    # standard objects.
    member standard_object_attachment_configuration : AWS::Kendra::SalesforceStandardObjectAttachmentConfiguration, "StandardObjectAttachmentConfiguration"

    # A list of regular expression patterns to include certain documents in
    # your Salesforce. Documents that match the patterns are included in the
    # index. Documents that don't match the patterns are excluded from the
    # index. If a document matches both an inclusion and exclusion pattern,
    # the exclusion pattern takes precedence and the document isn't included
    # in the index.
    #
    # The pattern is applied to the name of the attached file.
    member include_attachment_file_patterns : ::Array(::String), "IncludeAttachmentFilePatterns"

    # A list of regular expression patterns to exclude certain documents in
    # your Salesforce. Documents that match the patterns are excluded from
    # the index. Documents that don't match the patterns are included in the
    # index. If a document matches both an inclusion and exclusion pattern,
    # the exclusion pattern takes precedence and the document isn't included
    # in the index.
    #
    # The pattern is applied to the name of the attached file.
    member exclude_attachment_file_patterns : ::Array(::String), "ExcludeAttachmentFilePatterns"

    define_shape_methods
  end

  # Provides the configuration information for indexing Salesforce custom
  # articles.
  class SalesforceCustomKnowledgeArticleTypeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of the field in the custom knowledge article that contains
    # the document data to index.
    member document_data_field_name : ::String, "DocumentDataFieldName", required: true

    # The name of the field in the custom knowledge article that contains
    # the document title.
    member document_title_field_name : ::String, "DocumentTitleFieldName"

    # Maps attributes or field names of the custom knowledge article to
    # Amazon Kendra index field names. To create custom fields, use the
    # `UpdateIndex` API before you map to Salesforce fields. For more
    # information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Salesforce data source field names must exist in your Salesforce
    # custom metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    define_shape_methods
  end

  # Provides the configuration information for the knowledge article types
  # that Amazon Kendra indexes. Amazon Kendra indexes standard knowledge
  # articles and the standard fields of knowledge articles, or the custom
  # fields of custom knowledge articles, but not both
  class SalesforceKnowledgeArticleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the document states that should be included when Amazon
    # Kendra indexes knowledge articles. You must specify at least one
    # state.
    member included_states : ::Array((AWS::Kendra::SalesforceKnowledgeArticleState | ::String)), "IncludedStates", converter: ::JSON::ArrayConverter(AWS::Kendra::Converters::SalesforceKnowledgeArticleState), required: true

    # Configuration information for standard Salesforce knowledge articles.
    member standard_knowledge_article_type_configuration : AWS::Kendra::SalesforceStandardKnowledgeArticleTypeConfiguration, "StandardKnowledgeArticleTypeConfiguration"

    # Configuration information for custom Salesforce knowledge articles.
    member custom_knowledge_article_type_configurations : ::Array(AWS::Kendra::SalesforceCustomKnowledgeArticleTypeConfiguration), "CustomKnowledgeArticleTypeConfigurations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::SalesforceKnowledgeArticleState, SalesforceKnowledgeArticleState,
    {Draft, "DRAFT", ""},
    {Published, "PUBLISHED", ""},
    {Archived, "ARCHIVED", ""},
  )

  # Provides the configuration information for standard Salesforce knowledge
  # articles.
  class SalesforceStandardKnowledgeArticleTypeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that contains the document data to index.
    member document_data_field_name : ::String, "DocumentDataFieldName", required: true

    # The name of the field that contains the document title.
    member document_title_field_name : ::String, "DocumentTitleFieldName"

    # Maps attributes or field names of the knowledge article to Amazon
    # Kendra index field names. To create custom fields, use the
    # `UpdateIndex` API before you map to Salesforce fields. For more
    # information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Salesforce data source field names must exist in your Salesforce
    # custom metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    define_shape_methods
  end

  # Provides the configuration information for processing attachments to
  # Salesforce standard objects.
  class SalesforceStandardObjectAttachmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the field used for the document title.
    member document_title_field_name : ::String, "DocumentTitleFieldName"

    # One or more objects that map fields in attachments to Amazon Kendra
    # index fields.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    define_shape_methods
  end

  # Provides the configuration information for indexing a single standard
  # object.
  class SalesforceStandardObjectConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the standard object.
    member name : (AWS::Kendra::SalesforceStandardObjectName | ::String), "Name", converter: AWS::Kendra::Converters::SalesforceStandardObjectName, required: true

    # **Required.**
    # The name of the field in the standard object table that contains the
    # document contents.
    member document_data_field_name : ::String, "DocumentDataFieldName", required: true

    # The name of the field in the standard object table that contains the
    # document title.
    member document_title_field_name : ::String, "DocumentTitleFieldName"

    # Maps attributes or field names of the standard object to Amazon Kendra
    # index field names. To create custom fields, use the `UpdateIndex` API
    # before you map to Salesforce fields. For more information, see
    # [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Salesforce data source field names must exist in your Salesforce
    # custom metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::SalesforceStandardObjectName, SalesforceStandardObjectName,
    {Account, "ACCOUNT", ""},
    {Campaign, "CAMPAIGN", ""},
    {Case, "CASE", ""},
    {Contact, "CONTACT", ""},
    {Contract, "CONTRACT", ""},
    {Document, "DOCUMENT", ""},
    {Group, "GROUP", ""},
    {Idea, "IDEA", ""},
    {Lead, "LEAD", ""},
    {Opportunity, "OPPORTUNITY", ""},
    {Partner, "PARTNER", ""},
    {Pricebook, "PRICEBOOK", ""},
    {Product, "PRODUCT", ""},
    {Profile, "PROFILE", ""},
    {Solution, "SOLUTION", ""},
    {Task, "TASK", ""},
    {User, "USER", ""},
  )

  # Provides a relative ranking that indicates how confident Amazon Kendra
  # is that the response is relevant to the query.
  class ScoreAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A relative ranking for how relevant the response is to the query.
    member score_confidence : (AWS::Kendra::ScoreConfidence | ::String), "ScoreConfidence", converter: AWS::Kendra::Converters::ScoreConfidence

    define_shape_methods
  end

  # Enumeration for query score confidence.
  ::AWS::Core.define_aws_enum(::AWS::Kendra::ScoreConfidence, ScoreConfidence,
    {VeryHigh, "VERY_HIGH", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {NotAvailable, "NOT_AVAILABLE", ""},
  )

  # Provides information about how a custom index field is used during a
  # search.
  class Search
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates that the field can be used to create search facets, a count
    # of results for each value in the field. The default is `false` .
    member facetable : ::Bool, "Facetable", default: false

    # Determines whether the field is used in the search. If the
    # `Searchable` field is `true`, you can use relevance tuning to manually
    # tune how Amazon Kendra weights the field in the search. The default is
    # `true` for string fields and `false` for number and date fields.
    member searchable : ::Bool, "Searchable", default: false

    # Determines whether the field is returned in the query response. The
    # default is `true`.
    member displayable : ::Bool, "Displayable", default: false

    # Determines whether the field can be used to sort the results of a
    # query. If you specify sorting on a field that does not have `Sortable`
    # set to `true`, Amazon Kendra returns an exception. The default is
    # `false`.
    member sortable : ::Bool, "Sortable", default: false

    define_shape_methods
  end

  # Provides the configuration information for the seed or starting point
  # URLs to crawl.
  #
  # *When selecting websites to index, you must adhere to the [Amazon
  # Acceptable Use Policy](https://aws.amazon.com/aup/) and all other Amazon
  # terms. Remember that you must only use Amazon Kendra Web Crawler to
  # index your own web pages, or web pages that you have authorization to
  # index.*
  class SeedUrlConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of seed or starting point URLs of the websites you want to
    # crawl.
    #
    # The list can include a maximum of 100 seed URLs.
    member seed_urls : ::Array(::String), "SeedUrls", required: true

    # You can choose one of the following modes:
    #
    # - `HOST_ONLY`—crawl only the website host names. For example, if the
    #   seed URL is "abc.example.com", then only URLs with host name
    #   "abc.example.com" are crawled.
    # - `SUBDOMAINS`—crawl the website host names with subdomains. For
    #   example, if the seed URL is "abc.example.com", then
    #   "a.abc.example.com" and "b.abc.example.com" are also crawled.
    # - `EVERYTHING`—crawl the website host names with subdomains and
    #   other domains that the web pages link to.
    #
    # The default mode is set to `HOST_ONLY`.
    member web_crawler_mode : (AWS::Kendra::WebCrawlerMode | ::String), "WebCrawlerMode", converter: AWS::Kendra::Converters::WebCrawlerMode

    define_shape_methods
  end

  # Provides the identifier of the KMS key used to encrypt data indexed by
  # Amazon Kendra. Amazon Kendra doesn't support asymmetric keys.
  class ServerSideEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the KMS key. Amazon Kendra doesn't support
    # asymmetric keys.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " kms_key_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ServiceNowAuthenticationType, ServiceNowAuthenticationType,
    {HttpBasic, "HTTP_BASIC", ""},
    {Oauth2, "OAUTH2", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ServiceNowBuildVersionType, ServiceNowBuildVersionType,
    {London, "LONDON", ""},
    {Others, "OTHERS", ""},
  )

  # Provides the configuration information to connect to ServiceNow as your
  # data source.
  class ServiceNowConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ServiceNow instance that the data source connects to. The host
    # endpoint should look like the following: *{instance}.service-now.com.*
    member host_url : ::String, "HostUrl", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Secrets Manager secret that
    # contains the user name and password required to connect to the
    # ServiceNow instance. You can also provide OAuth authentication
    # credentials of user name, password, client ID, and client secret. For
    # more information, see [Using a ServiceNow data
    # source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-servicenow.html).
    member secret_arn : ::String, "SecretArn", required: true

    # **Required.**
    # The identifier of the release that the ServiceNow host is running. If
    # the host is not running the `LONDON` release, use `OTHERS`.
    member service_now_build_version : (AWS::Kendra::ServiceNowBuildVersionType | ::String), "ServiceNowBuildVersion", converter: AWS::Kendra::Converters::ServiceNowBuildVersionType, required: true

    # Configuration information for crawling knowledge articles in the
    # ServiceNow site.
    member knowledge_article_configuration : AWS::Kendra::ServiceNowKnowledgeArticleConfiguration, "KnowledgeArticleConfiguration"

    # Configuration information for crawling service catalogs in the
    # ServiceNow site.
    member service_catalog_configuration : AWS::Kendra::ServiceNowServiceCatalogConfiguration, "ServiceCatalogConfiguration"

    # The type of authentication used to connect to the ServiceNow instance.
    # If you choose `HTTP_BASIC`, Amazon Kendra is authenticated using the
    # user name and password provided in the Secrets Manager secret in the
    # `SecretArn` field. If you choose `OAUTH2`, Amazon Kendra is
    # authenticated using the credentials of client ID, client secret, user
    # name and password.
    #
    # When you use `OAUTH2` authentication, you must generate a token and a
    # client secret using the ServiceNow console. For more information, see
    # [Using a ServiceNow data
    # source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-servicenow.html).
    member authentication_type : (AWS::Kendra::ServiceNowAuthenticationType | ::String), "AuthenticationType", converter: AWS::Kendra::Converters::ServiceNowAuthenticationType

    define_shape_methods
  end

  # Provides the configuration information for crawling knowledge articles
  # in the ServiceNow site.
  class ServiceNowKnowledgeArticleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ServiceNow field that is mapped to the index document
    # contents field in the Amazon Kendra index.
    member document_data_field_name : ::String, "DocumentDataFieldName", required: true

    # `TRUE` to index attachments to knowledge articles.
    member crawl_attachments : ::Bool, "CrawlAttachments", default: false

    # A list of regular expression patterns applied to include knowledge
    # article attachments. Attachments that match the patterns are included
    # in the index. Items that don't match the patterns are excluded from
    # the index. If an item matches both an inclusion and exclusion pattern,
    # the exclusion pattern takes precedence and the item isn't included in
    # the index.
    member include_attachment_file_patterns : ::Array(::String), "IncludeAttachmentFilePatterns"

    # A list of regular expression patterns applied to exclude certain
    # knowledge article attachments. Attachments that match the patterns are
    # excluded from the index. Items that don't match the patterns are
    # included in the index. If an item matches both an inclusion and
    # exclusion pattern, the exclusion pattern takes precedence and the item
    # isn't included in the index.
    member exclude_attachment_file_patterns : ::Array(::String), "ExcludeAttachmentFilePatterns"

    # The name of the ServiceNow field that is mapped to the index document
    # title field.
    member document_title_field_name : ::String, "DocumentTitleFieldName"

    # Maps attributes or field names of knoweldge articles to Amazon Kendra
    # index field names. To create custom fields, use the `UpdateIndex` API
    # before you map to ServiceNow fields. For more information, see
    # [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The ServiceNow data source field names must exist in your ServiceNow
    # custom metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    # A query that selects the knowledge articles to index. The query can
    # return articles from multiple knowledge bases, and the knowledge bases
    # can be public or private.
    #
    # The query string must be one generated by the ServiceNow console. For
    # more information, see [Specifying documents to index with a
    # query](https://docs.aws.amazon.com/kendra/latest/dg/servicenow-query.html).
    member filter_query : ::String, "FilterQuery"

    define_shape_methods
  end

  # Provides the configuration information for crawling service catalog
  # items in the ServiceNow site
  class ServiceNowServiceCatalogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ServiceNow field that is mapped to the index document
    # contents field in the Amazon Kendra index.
    member document_data_field_name : ::String, "DocumentDataFieldName", required: true

    # `TRUE` to index attachments to service catalog items.
    member crawl_attachments : ::Bool, "CrawlAttachments", default: false

    # A list of regular expression patterns to include certain attachments
    # of catalogs in your ServiceNow. Item that match the patterns are
    # included in the index. Items that don't match the patterns are
    # excluded from the index. If an item matches both an inclusion and
    # exclusion pattern, the exclusion pattern takes precedence and the item
    # isn't included in the index.
    #
    # The regex is applied to the file name of the attachment.
    member include_attachment_file_patterns : ::Array(::String), "IncludeAttachmentFilePatterns"

    # A list of regular expression patterns to exclude certain attachments
    # of catalogs in your ServiceNow. Item that match the patterns are
    # excluded from the index. Items that don't match the patterns are
    # included in the index. If an item matches both an inclusion and
    # exclusion pattern, the exclusion pattern takes precedence and the item
    # isn't included in the index.
    #
    # The regex is applied to the file name of the attachment.
    member exclude_attachment_file_patterns : ::Array(::String), "ExcludeAttachmentFilePatterns"

    # The name of the ServiceNow field that is mapped to the index document
    # title field.
    member document_title_field_name : ::String, "DocumentTitleFieldName"

    # Maps attributes or field names of catalogs to Amazon Kendra index
    # field names. To create custom fields, use the `UpdateIndex` API before
    # you map to ServiceNow fields. For more information, see [Mapping data
    # source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The ServiceNow data source field names must exist in your ServiceNow
    # custom metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have exceeded the set limits for your Amazon Kendra service. Please
  # see [Quotas](https://docs.aws.amazon.com/kendra/latest/dg/quotas.html)
  # for more information, or contact
  # [Support](http://aws.amazon.com/contact-us/) to inquire about an
  # increase of limits.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Provides the configuration information to connect to Microsoft
  # SharePoint as your data source.
  class SharePointConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of Microsoft SharePoint that you use.
    member share_point_version : (AWS::Kendra::SharePointVersion | ::String), "SharePointVersion", converter: AWS::Kendra::Converters::SharePointVersion, required: true

    # **Required.**
    # The Microsoft SharePoint site URLs for the documents you want to
    # index.
    member urls : ::Array(::String), "Urls", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Manager secret that
    # contains the user name and password required to connect to the
    # SharePoint instance. For more information, see [Microsoft
    # SharePoint](https://docs.aws.amazon.com/kendra/latest/dg/data-source-sharepoint.html).
    member secret_arn : ::String, "SecretArn", required: true

    # `TRUE` to index document attachments.
    member crawl_attachments : ::Bool, "CrawlAttachments", default: false

    # `TRUE` to use the SharePoint change log to determine which documents
    # require updating in the index. Depending on the change log's size, it
    # may take longer for Amazon Kendra to use the change log than to scan
    # all of your documents in SharePoint.
    member use_change_log : ::Bool, "UseChangeLog", default: false

    # A list of regular expression patterns to include certain documents in
    # your SharePoint. Documents that match the patterns are included in the
    # index. Documents that don't match the patterns are excluded from the
    # index. If a document matches both an inclusion and exclusion pattern,
    # the exclusion pattern takes precedence and the document isn't included
    # in the index.
    #
    # The regex applies to the display URL of the SharePoint document.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain documents in
    # your SharePoint. Documents that match the patterns are excluded from
    # the index. Documents that don't match the patterns are included in the
    # index. If a document matches both an inclusion and exclusion pattern,
    # the exclusion pattern takes precedence and the document isn't included
    # in the index.
    #
    # The regex applies to the display URL of the SharePoint document.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # Configuration information for an Amazon Virtual Private Cloud to
    # connect to your Microsoft SharePoint. For more information, see
    # [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    # A list of `DataSourceToIndexFieldMapping` objects that map SharePoint
    # data source attributes or field names to Amazon Kendra index field
    # names. To create custom fields, use the `UpdateIndex` API before you
    # map to SharePoint fields. For more information, see [Mapping data
    # source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The SharePoint data source field names must exist in your SharePoint
    # custom metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    # The Microsoft SharePoint attribute field that contains the title of
    # the document.
    member document_title_field_name : ::String, "DocumentTitleFieldName"

    # `TRUE` to disable local groups information.
    member disable_local_groups : ::Bool, "DisableLocalGroups", default: false

    # The path to the SSL certificate stored in an Amazon S3 bucket. You use
    # this to connect to SharePoint Server if you require a secure SSL
    # connection.
    #
    # You can generate a self-signed X509 certificate on any computer using
    # OpenSSL. For an example of using OpenSSL to create an X509
    # certificate, see [Create and sign an X509
    # certificate](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/configuring-https-ssl.html).
    member ssl_certificate_s3_path : AWS::Kendra::S3Path, "SslCertificateS3Path"

    # Whether you want to connect to SharePoint Online using basic
    # authentication of user name and password, or OAuth authentication of
    # user name, password, client ID, and client secret, or AD App-only
    # authentication of client secret.
    member authentication_type : (AWS::Kendra::SharePointOnlineAuthenticationType | ::String), "AuthenticationType", converter: AWS::Kendra::Converters::SharePointOnlineAuthenticationType

    # Configuration information to connect to your Microsoft SharePoint site
    # URLs via instance via a web proxy. You can use this option for
    # SharePoint Server.
    #
    # You must provide the website host name and port number. For example,
    # the host name of *https://a.example.com/page1.html* is "a.example.com"
    # and the port is 443, the standard port for HTTPS.
    #
    # Web proxy credentials are optional and you can use them to connect to
    # a web proxy server that requires basic authentication of user name and
    # password. To store web proxy credentials, you use a secret in Secrets
    # Manager.
    #
    # It is recommended that you follow best security practices when
    # configuring your web proxy. This includes setting up throttling,
    # setting up logging and monitoring, and applying security patches on a
    # regular basis. If you use your web proxy with multiple data sources,
    # sync jobs that occur at the same time could strain the load on your
    # proxy. It is recommended you prepare your proxy beforehand for any
    # security and load requirements.
    member proxy_configuration : AWS::Kendra::ProxyConfiguration, "ProxyConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::SharePointOnlineAuthenticationType, SharePointOnlineAuthenticationType,
    {HttpBasic, "HTTP_BASIC", ""},
    {Oauth2, "OAUTH2", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kendra::SharePointVersion, SharePointVersion,
    {Sharepoint2013, "SHAREPOINT_2013", ""},
    {Sharepoint2016, "SHAREPOINT_2016", ""},
    {SharepointOnline, "SHAREPOINT_ONLINE", ""},
    {Sharepoint2019, "SHAREPOINT_2019", ""},
  )

  # Provides the configuration information for the sitemap URLs to crawl.
  #
  # *When selecting websites to index, you must adhere to the [Amazon
  # Acceptable Use Policy](https://aws.amazon.com/aup/) and all other Amazon
  # terms. Remember that you must only use Amazon Kendra Web Crawler to
  # index your own web pages, or web pages that you have authorization to
  # index.*
  class SiteMapsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of sitemap URLs of the websites you want to crawl.
    #
    # The list can include a maximum of three sitemap URLs.
    member site_maps : ::Array(::String), "SiteMaps", required: true

    define_shape_methods
  end

  # Provides the configuration information to connect to Slack as your data
  # source.
  #
  # **Note:**
  #
  # Amazon Kendra now supports an upgraded Slack connector.
  #
  # You must now use the
  # [TemplateConfiguration](https://docs.aws.amazon.com/kendra/latest/APIReference/API_TemplateConfiguration.html)
  # object instead of the `SlackConfiguration` object to configure your
  # connector.
  #
  # Connectors configured using the older console and API architecture will
  # continue to function as configured. However, you won’t be able to edit
  # or update them. If you want to edit or update your connector
  # configuration, you must create a new connector.
  #
  # We recommended migrating your connector workflow to the upgraded
  # version. Support for connectors configured using the older architecture
  # is scheduled to end by June 2024.
  class SlackConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the team in the Slack workspace. For example,
    # *T0123456789*.
    #
    # You can find your team ID in the URL of the main page of your Slack
    # workspace. When you log in to Slack via a browser, you are directed to
    # the URL of the main page. For example,
    # *https://app.slack.com/client/**T0123456789**/...*.
    member team_id : ::String, "TeamId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an Secrets Manager secret that
    # contains the key-value pairs required to connect to your Slack
    # workspace team. The secret must contain a JSON structure with the
    # following keys:
    #
    # - slackToken—The user or bot token created in Slack. For more
    #   information on creating a token in Slack, see [Authentication for a
    #   Slack data
    #   source](https://docs.aws.amazon.com/kendra/latest/dg/data-source-slack.html#slack-authentication).
    member secret_arn : ::String, "SecretArn", required: true

    # **Required.**
    # Specify whether to index public channels, private channels, group
    # messages, and direct messages. You can specify one or more of these
    # options.
    member slack_entity_list : ::Array((AWS::Kendra::SlackEntity | ::String)), "SlackEntityList", converter: ::JSON::ArrayConverter(AWS::Kendra::Converters::SlackEntity), required: true

    # **Required.**
    # The date to start crawling your data from your Slack workspace team.
    # The date must follow this format: `yyyy-mm-dd`.
    member since_crawl_date : ::String, "SinceCrawlDate", required: true

    # Configuration information for an Amazon Virtual Private Cloud to
    # connect to your Slack. For more information, see [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    # `TRUE` to use the Slack change log to determine which documents
    # require updating in the index. Depending on the Slack change log's
    # size, it may take longer for Amazon Kendra to use the change log than
    # to scan all of your documents in Slack.
    member use_change_log : ::Bool, "UseChangeLog", default: false

    # `TRUE` to index bot messages from your Slack workspace team.
    member crawl_bot_message : ::Bool, "CrawlBotMessage", default: false

    # `TRUE` to exclude archived messages to index from your Slack workspace
    # team.
    member exclude_archived : ::Bool, "ExcludeArchived", default: false

    # The number of hours for change log to look back from when you last
    # synchronized your data. You can look back up to 7 days or 168 hours.
    #
    # Change log updates your index only if new content was added since you
    # last synced your data. Updated or deleted content from before you last
    # synced does not get updated in your index. To capture updated or
    # deleted content before you last synced, set the `LookBackPeriod` to
    # the number of hours you want change log to look back.
    member look_back_period : ::Int32, "LookBackPeriod"

    # The list of private channel names from your Slack workspace team. You
    # use this if you want to index specific private channels, not all
    # private channels. You can also use regular expression patterns to
    # filter private channels.
    member private_channel_filter : ::Array(::String), "PrivateChannelFilter"

    # The list of public channel names to index from your Slack workspace
    # team. You use this if you want to index specific public channels, not
    # all public channels. You can also use regular expression patterns to
    # filter public channels.
    member public_channel_filter : ::Array(::String), "PublicChannelFilter"

    # A list of regular expression patterns to include certain attached
    # files in your Slack workspace team. Files that match the patterns are
    # included in the index. Files that don't match the patterns are
    # excluded from the index. If a file matches both an inclusion and
    # exclusion pattern, the exclusion pattern takes precedence and the file
    # isn't included in the index.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain attached
    # files in your Slack workspace team. Files that match the patterns are
    # excluded from the index. Files that don’t match the patterns are
    # included in the index. If a file matches both an inclusion and
    # exclusion pattern, the exclusion pattern takes precedence and the file
    # isn't included in the index.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # A list of `DataSourceToIndexFieldMapping` objects that map Slack data
    # source attributes or field names to Amazon Kendra index field names.
    # To create custom fields, use the `UpdateIndex` API before you map to
    # Slack fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The Slack data source field names must exist in your Slack custom
    # metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::SlackEntity, SlackEntity,
    {PublicChannel, "PUBLIC_CHANNEL", ""},
    {PrivateChannel, "PRIVATE_CHANNEL", ""},
    {GroupMessage, "GROUP_MESSAGE", ""},
    {DirectMessage, "DIRECT_MESSAGE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Kendra::SortOrder, SortOrder,
    {Desc, "DESC", ""},
    {Asc, "ASC", ""},
  )

  # Specifies the document attribute to use to sort the response to a Amazon
  # Kendra query. You can specify a single attribute for sorting. The
  # attribute must have the `Sortable` flag set to `true`, otherwise Amazon
  # Kendra returns an exception.
  #
  # You can sort attributes of the following types.
  #
  # - Date value
  # - Long value
  # - String value
  #
  # You can't sort attributes of the following type.
  #
  # - String list value
  class SortingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the document attribute used to sort the response. You can
    # use any field that has the `Sortable` flag set to true.
    #
    # You can also sort by any of the following built-in attributes:
    #
    # - _category
    # - _created_at
    # - _last_updated_at
    # - _version
    # - _view_count
    member document_attribute_key : ::String, "DocumentAttributeKey", required: true

    # **Required.**
    # The order that the results should be returned in. In case of ties, the
    # relevance assigned to the result by Amazon Kendra is used as the
    # tie-breaker.
    member sort_order : (AWS::Kendra::SortOrder | ::String), "SortOrder", converter: AWS::Kendra::Converters::SortOrder, required: true

    define_shape_methods
  end

  # The document ID and its fields/attributes that are used for a query
  # suggestion, if document fields set to use for query suggestions.
  class SourceDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document used for a query suggestion.
    member document_id : ::String, "DocumentId"

    # The document fields/attributes used for a query suggestion.
    member suggestion_attributes : ::Array(::String), "SuggestionAttributes"

    # The additional fields/attributes to include in the response. You can
    # use additional fields to provide extra information in the response.
    # Additional fields are not used to based suggestions on.
    member additional_attributes : ::Array(AWS::Kendra::DocumentAttribute), "AdditionalAttributes"

    define_shape_methods
  end

  # A query with suggested spell corrections.
  class SpellCorrectedQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query with the suggested spell corrections.
    member suggested_query_text : ::String, "SuggestedQueryText"

    # The corrected misspelled word or words in a query.
    member corrections : ::Array(AWS::Kendra::Correction), "Corrections"

    define_shape_methods
  end

  # Provides the configuration information for suggested query spell
  # corrections.
  #
  # Suggested spell corrections are based on words that appear in your
  # indexed documents and how closely a corrected word matches a misspelled
  # word.
  #
  # This feature is designed with certain defaults or limits. For
  # information on the current limits and how to request more support for
  # some limits, see the [Spell Checker
  # documentation](https://docs.aws.amazon.com/kendra/latest/dg/query-spell-check.html).
  class SpellCorrectionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # `TRUE` to suggest spell corrections for queries.
    member include_query_spell_check_suggestions : ::Bool, "IncludeQuerySpellCheckSuggestions", default: false, required: true

    define_shape_methods
  end

  # Provides the configuration information to use a SQL database.
  class SqlConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Determines whether Amazon Kendra encloses SQL identifiers for tables
    # and column names in double quotes (") when making a database query.
    #
    # By default, Amazon Kendra passes SQL identifiers the way that they are
    # entered into the data source configuration. It does not change the
    # case of identifiers or enclose them in quotes.
    #
    # PostgreSQL internally converts uppercase characters to lower case
    # characters in identifiers unless they are quoted. Choosing this option
    # encloses identifiers in quotes so that PostgreSQL does not convert the
    # character's case.
    #
    # For MySQL databases, you must enable the `ansi_quotes` option when you
    # set this field to `DOUBLE_QUOTES`.
    member query_identifiers_enclosing_option : (AWS::Kendra::QueryIdentifiersEnclosingOption | ::String), "QueryIdentifiersEnclosingOption", converter: AWS::Kendra::Converters::QueryIdentifiersEnclosingOption

    define_shape_methods
  end

  class StartDataSourceSyncJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data source connector to synchronize.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index used with the data source connector.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class StartDataSourceSyncJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifies a particular synchronization job.
    member execution_id : ::String, "ExecutionId"

    define_shape_methods
  end

  # Provides information about the status of documents submitted for
  # indexing.
  class Status
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document.
    member document_id : ::String, "DocumentId"

    # The current status of a document.
    #
    # If the document was submitted for deletion, the status is `NOT_FOUND`
    # after the document is deleted.
    member document_status : (AWS::Kendra::DocumentStatus | ::String), "DocumentStatus", converter: AWS::Kendra::Converters::DocumentStatus

    # Indicates the source of the error.
    member failure_code : ::String, "FailureCode"

    # Provides detailed information about why the document couldn't be
    # indexed. Use this information to correct the error before you resubmit
    # the document for indexing.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  class StopDataSourceSyncJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data source connector for which to stop the
    # synchronization jobs.
    member id : ::String, "Id", required: true

    # **Required.**
    # The identifier of the index used with the data source connector.
    member index_id : ::String, "IndexId", required: true

    define_shape_methods
  end

  class SubmitFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index that was queried.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifier of the specific query for which you are submitting
    # feedback. The query ID is returned in the response to the `Query` API.
    member query_id : ::String, "QueryId", required: true

    # Tells Amazon Kendra that a particular search result link was chosen by
    # the user.
    member click_feedback_items : ::Array(AWS::Kendra::ClickFeedback), "ClickFeedbackItems"

    # Provides Amazon Kendra with relevant or not relevant feedback for
    # whether a particular item was relevant to the search.
    member relevance_feedback_items : ::Array(AWS::Kendra::RelevanceFeedback), "RelevanceFeedbackItems"

    define_shape_methods
  end

  # Provides the configuration information for a document field/attribute
  # that you want to base query suggestions on.
  class SuggestableConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the document field/attribute.
    member attribute_name : ::String, "AttributeName"

    # `TRUE` means the document field/attribute is suggestible, so the
    # contents within the field can be used for query suggestions.
    member suggestable : ::Bool, "Suggestable"

    define_shape_methods
  end

  # A single query suggestion.
  class Suggestion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The UUID (universally unique identifier) of a single query suggestion.
    member id : ::String, "Id"

    # The value for the UUID (universally unique identifier) of a single
    # query suggestion.
    #
    # The value is the text string of a suggestion.
    member value : AWS::Kendra::SuggestionValue, "Value"

    # The list of document IDs and their fields/attributes that are used for
    # a single query suggestion, if document fields set to use for query
    # suggestions.
    member source_documents : ::Array(AWS::Kendra::SourceDocument), "SourceDocuments"

    define_shape_methods
  end

  # The text highlights for a single query suggestion.
  class SuggestionHighlight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The zero-based location in the response string where the highlight
    # starts.
    member begin_offset : ::Int32, "BeginOffset"

    # The zero-based location in the response string where the highlight
    # ends.
    member end_offset : ::Int32, "EndOffset"

    define_shape_methods
  end

  # Provides text and information about where to highlight the query
  # suggestion text.
  class SuggestionTextWithHighlights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query suggestion text to display to the user.
    member text : ::String, "Text"

    # The beginning and end of the query suggestion text that should be
    # highlighted.
    member highlights : ::Array(AWS::Kendra::SuggestionHighlight), "Highlights"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::SuggestionType, SuggestionType,
    {Query, "QUERY", ""},
    {DocumentAttributes, "DOCUMENT_ATTRIBUTES", ""},
  )

  # The `SuggestionTextWithHighlights` structure information.
  class SuggestionValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `SuggestionTextWithHighlights` structure that contains the query
    # suggestion text and highlights.
    member text : AWS::Kendra::SuggestionTextWithHighlights, "Text"

    define_shape_methods
  end

  # Provides information about a table cell in a table excerpt.
  class TableCell
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The actual value or content within a table cell. A table cell could
    # contain a date value of a year, or a string value of text, for
    # example.
    member value : ::String, "Value"

    # `TRUE` if the response of the table cell is the top answer. This is
    # the cell value or content with the highest confidence score or is the
    # most relevant to the query.
    member top_answer : ::Bool, "TopAnswer", default: false

    # `TRUE` means that the table cell has a high enough confidence and is
    # relevant to the query, so the value or content should be highlighted.
    member highlighted : ::Bool, "Highlighted", default: false

    # `TRUE` means that the table cell should be treated as a header.
    member header : ::Bool, "Header", default: false

    define_shape_methods
  end

  # An excerpt from a table within a document. The table excerpt displays up
  # to five columns and three rows, depending on how many table cells are
  # relevant to the query and how many columns are available in the original
  # table. The top most relevant cell is displayed in the table excerpt,
  # along with the next most relevant cells.
  class TableExcerpt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of rows in the table excerpt.
    member rows : ::Array(AWS::Kendra::TableRow), "Rows"

    # A count of the number of rows in the original table within the
    # document.
    member total_number_of_rows : ::Int32, "TotalNumberOfRows"

    define_shape_methods
  end

  # Information about a row in a table excerpt.
  class TableRow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of table cells in a row.
    member cells : ::Array(AWS::Kendra::TableCell), "Cells"

    define_shape_methods
  end

  # A key-value pair that identifies or categorizes an index, FAQ, data
  # source, or other resource. TA tag key and value can consist of Unicode
  # letters, digits, white space, and any of the following symbols: _ . : /
  # = + - @.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key for the tag. Keys are not case sensitive and must be unique
    # for the index, FAQ, data source, or other resource.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value associated with the tag. The value may be an empty string
    # but it can't be null.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the index, FAQ, data source, or
    # other resource to add a tag. For example, the ARN of an index is
    # constructed as follows:
    # *arn:aws:kendra:your-region:your-account-id:index/index-id* For
    # information on how to construct an ARN for all types of Amazon Kendra
    # resources, see [Resource
    # types](https://docs.aws.amazon.com/service-authorization/latest/reference/list_amazonkendra.html#amazonkendra-resources-for-iam-policies).
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tag keys to add to the index, FAQ, data source, or other
    # resource. If a tag already exists, the existing value is replaced with
    # the new value.
    member tags : ::Array(AWS::Kendra::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides a template for the configuration information to connect to your
  # data source.
  class TemplateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The template schema used for the data source, where templates schemas
    # are supported.
    #
    # See [Data source template
    # schemas](https://docs.aws.amazon.com/kendra/latest/dg/ds-schemas.html).
    member template : ::AWS::Document, "Template"

    define_shape_methods
  end

  # Provides information about text documents indexed in an index.
  class TextDocumentStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of text documents indexed.
    member indexed_text_documents_count : ::Int32, "IndexedTextDocumentsCount", default: 0, required: true

    # **Required.**
    # The total size, in bytes, of the indexed documents.
    member indexed_text_bytes : ::Int64, "IndexedTextBytes", default: 0_i64, required: true

    define_shape_methods
  end

  # Provides text and information about where to highlight the text.
  class TextWithHighlights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text to display to the user.
    member text : ::String, "Text"

    # The beginning and end of the text that should be highlighted.
    member highlights : ::Array(AWS::Kendra::Highlight), "Highlights"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::ThesaurusStatus, ThesaurusStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {ActiveButUpdateFailed, "ACTIVE_BUT_UPDATE_FAILED", ""},
    {Failed, "FAILED", ""},
  )

  # An array of summary information for a thesaurus or multiple thesauri.
  class ThesaurusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the thesaurus.
    member id : ::String, "Id"

    # The name of the thesaurus.
    member name : ::String, "Name"

    # The status of the thesaurus.
    member status : (AWS::Kendra::ThesaurusStatus | ::String), "Status", converter: AWS::Kendra::Converters::ThesaurusStatus

    # The Unix timestamp when the thesaurus was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the thesaurus was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling. Please reduce the
  # number of requests and try again.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # Provides a range of time.
  class TimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Unix timestamp for the beginning of the time range.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp for the end of the time range.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::Type, Type,
    {Saas, "SAAS", ""},
    {OnPremise, "ON_PREMISE", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the index, FAQ, data source, or
    # other resource to remove a tag. For example, the ARN of an index is
    # constructed as follows:
    # *arn:aws:kendra:your-region:your-account-id:index/index-id* For
    # information on how to construct an ARN for all types of Amazon Kendra
    # resources, see [Resource
    # types](https://docs.aws.amazon.com/service-authorization/latest/reference/list_amazonkendra.html#amazonkendra-resources-for-iam-policies).
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tag keys to remove from the index, FAQ, data source, or
    # other resource. If a tag key doesn't exist for the resource, it is
    # ignored.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccessControlConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for an access control configuration.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifier of the access control configuration you want to update.
    member id : ::String, "Id", required: true

    # A new name for the access control configuration.
    member name : ::String, "Name"

    # A new description for the access control configuration.
    member description : ::String, "Description"

    # Information you want to update on principals (users and/or groups) and
    # which documents they should have access to. This is useful for user
    # context filtering, where search results are filtered based on the user
    # or their group access to documents.
    member access_control_list : ::Array(AWS::Kendra::Principal), "AccessControlList"

    # The updated list of
    # [principal](https://docs.aws.amazon.com/kendra/latest/dg/API_Principal.html)
    # lists that define the hierarchy for which documents users should have
    # access to.
    member hierarchical_access_control_list : ::Array(AWS::Kendra::HierarchicalPrincipal), "HierarchicalAccessControlList"

    define_shape_methods
  end

  class UpdateAccessControlConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the data source connector you want to update.
    member id : ::String, "Id", required: true

    # A new name for the data source connector.
    member name : ::String, "Name"

    # **Required.**
    # The identifier of the index used with the data source connector.
    member index_id : ::String, "IndexId", required: true

    # Configuration information you want to update for the data source
    # connector.
    member configuration : AWS::Kendra::DataSourceConfiguration, "Configuration"

    # Configuration information for an Amazon Virtual Private Cloud to
    # connect to your data source. For more information, see [Configuring a
    # VPC](https://docs.aws.amazon.com/kendra/latest/dg/vpc-configuration.html).
    member vpc_configuration : AWS::Kendra::DataSourceVpcConfiguration, "VpcConfiguration"

    # A new description for the data source connector.
    member description : ::String, "Description"

    # The sync schedule you want to update for the data source connector.
    member schedule : ::String, "Schedule"

    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access the data source and required resources. For more information,
    # see [IAM roles for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    member role_arn : ::String, "RoleArn"

    # The code for a language you want to update for the data source
    # connector. This allows you to support a language for all documents
    # when updating the data source. English is supported by default. For
    # more information on supported languages, including their codes, see
    # [Adding documents in languages other than
    # English](https://docs.aws.amazon.com/kendra/latest/dg/in-adding-languages.html).
    member language_code : ::String, "LanguageCode"

    # Configuration information you want to update for altering document
    # metadata and content during the document ingestion process.
    #
    # For more information on how to create, modify and delete document
    # metadata, or make other content alterations when you ingest documents
    # into Amazon Kendra, see [Customizing document metadata during the
    # ingestion
    # process](https://docs.aws.amazon.com/kendra/latest/dg/custom-document-enrichment.html).
    member custom_document_enrichment_configuration : AWS::Kendra::CustomDocumentEnrichmentConfiguration, "CustomDocumentEnrichmentConfiguration"

    define_shape_methods
  end

  class UpdateExperienceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of your Amazon Kendra experience you want to update.
    member id : ::String, "Id", required: true

    # A new name for your Amazon Kendra experience.
    member name : ::String, "Name"

    # **Required.**
    # The identifier of the index for your Amazon Kendra experience.
    member index_id : ::String, "IndexId", required: true

    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access the `Query` API, `QuerySuggestions` API, `SubmitFeedback` API,
    # and IAM Identity Center that stores your users and groups information.
    # For more information, see [IAM roles for Amazon
    # Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
    member role_arn : ::String, "RoleArn"

    # Configuration information you want to update for your Amazon Kendra
    # experience.
    member configuration : AWS::Kendra::ExperienceConfiguration, "Configuration"

    # A new description for your Amazon Kendra experience.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateFeaturedResultsSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index used for featuring results.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifier of the set of featured results that you want to update.
    member featured_results_set_id : ::String, "FeaturedResultsSetId", required: true

    # A new name for the set of featured results.
    member featured_results_set_name : ::String, "FeaturedResultsSetName"

    # A new description for the set of featured results.
    member description : ::String, "Description"

    # You can set the status to `ACTIVE` or `INACTIVE`. When the value is
    # `ACTIVE`, featured results are ready for use. You can still configure
    # your settings before setting the status to `ACTIVE`. The queries you
    # specify for featured results must be unique per featured results set
    # for each index, whether the status is `ACTIVE` or `INACTIVE`.
    member status : (AWS::Kendra::FeaturedResultsSetStatus | ::String), "Status", converter: AWS::Kendra::Converters::FeaturedResultsSetStatus

    # A list of queries for featuring results. For more information on the
    # list of queries, see
    # [FeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_FeaturedResultsSet.html).
    member query_texts : ::Array(::String), "QueryTexts"

    # A list of document IDs for the documents you want to feature at the
    # top of the search results page. For more information on the list of
    # featured documents, see
    # [FeaturedResultsSet](https://docs.aws.amazon.com/kendra/latest/dg/API_FeaturedResultsSet.html).
    member featured_documents : ::Array(AWS::Kendra::FeaturedDocument), "FeaturedDocuments"

    define_shape_methods
  end

  class UpdateFeaturedResultsSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information on the set of featured results. This includes the
    # identifier of the featured results set, whether the featured results
    # set is active or inactive, when the featured results set was last
    # updated, and more.
    member featured_results_set : AWS::Kendra::FeaturedResultsSet, "FeaturedResultsSet"

    define_shape_methods
  end

  class UpdateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index you want to update.
    member id : ::String, "Id", required: true

    # A new name for the index.
    member name : ::String, "Name"

    # An Identity and Access Management (IAM) role that gives Amazon Kendra
    # permission to access Amazon CloudWatch logs and metrics.
    member role_arn : ::String, "RoleArn"

    # A new description for the index.
    member description : ::String, "Description"

    # The document metadata configuration you want to update for the index.
    # Document metadata are fields or attributes associated with your
    # documents. For example, the company department name associated with
    # each document.
    member document_metadata_configuration_updates : ::Array(AWS::Kendra::DocumentMetadataConfiguration), "DocumentMetadataConfigurationUpdates"

    # Sets the number of additional document storage and query capacity
    # units that should be used by the index. You can change the capacity of
    # the index up to 5 times per day, or make 5 API calls.
    #
    # If you are using extra storage units, you can't reduce the storage
    # capacity below what is required to meet the storage needs for your
    # index.
    member capacity_units : AWS::Kendra::CapacityUnitsConfiguration, "CapacityUnits"

    # The user token configuration.
    #
    # **Important:**
    #
    # If you're using an Amazon Kendra Gen AI Enterprise Edition index and
    # you try to use `UserTokenConfigurations` to configure user context
    # policy, Amazon Kendra returns a `ValidationException` error.
    member user_token_configurations : ::Array(AWS::Kendra::UserTokenConfiguration), "UserTokenConfigurations"

    # The user context policy.
    #
    # **Important:**
    #
    # If you're using an Amazon Kendra Gen AI Enterprise Edition index, you
    # can only use `ATTRIBUTE_FILTER` to filter search results by user
    # context. If you're using an Amazon Kendra Gen AI Enterprise Edition
    # index and you try to use `USER_TOKEN` to configure user context
    # policy, Amazon Kendra returns a `ValidationException` error.
    member user_context_policy : (AWS::Kendra::UserContextPolicy | ::String), "UserContextPolicy", converter: AWS::Kendra::Converters::UserContextPolicy

    # Gets users and groups from IAM Identity Center identity source. To
    # configure this, see
    # [UserGroupResolutionConfiguration](https://docs.aws.amazon.com/kendra/latest/dg/API_UserGroupResolutionConfiguration.html).
    # This is useful for user context filtering, where search results are
    # filtered based on the user or their group access to documents.
    #
    # **Important:**
    #
    # If you're using an Amazon Kendra Gen AI Enterprise Edition index,
    # `UserGroupResolutionConfiguration` isn't supported.
    member user_group_resolution_configuration : AWS::Kendra::UserGroupResolutionConfiguration, "UserGroupResolutionConfiguration"

    define_shape_methods
  end

  class UpdateQuerySuggestionsBlockListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index for the block list.
    member index_id : ::String, "IndexId", required: true

    # **Required.**
    # The identifier of the block list you want to update.
    member id : ::String, "Id", required: true

    # A new name for the block list.
    member name : ::String, "Name"

    # A new description for the block list.
    member description : ::String, "Description"

    # The S3 path where your block list text file sits in S3.
    #
    # If you update your block list and provide the same path to the block
    # list text file in S3, then Amazon Kendra reloads the file to refresh
    # the block list. Amazon Kendra does not automatically refresh your
    # block list. You need to call the `UpdateQuerySuggestionsBlockList` API
    # to refresh you block list.
    #
    # If you update your block list, then Amazon Kendra asynchronously
    # refreshes all query suggestions with the latest content in the S3
    # file. This means changes might not take effect immediately.
    member source_s3_path : AWS::Kendra::S3Path, "SourceS3Path"

    # The IAM (Identity and Access Management) role used to access the block
    # list text file in S3.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class UpdateQuerySuggestionsConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the index with query suggestions you want to update.
    member index_id : ::String, "IndexId", required: true

    # Set the mode to `ENABLED` or `LEARN_ONLY`.
    #
    # By default, Amazon Kendra enables query suggestions. `LEARN_ONLY` mode
    # allows you to turn off query suggestions. You can to update this at
    # any time.
    #
    # In `LEARN_ONLY` mode, Amazon Kendra continues to learn from new
    # queries to keep suggestions up to date for when you are ready to
    # switch to ENABLED mode again.
    member mode : (AWS::Kendra::Mode | ::String), "Mode", converter: AWS::Kendra::Converters::Mode

    # How recent your queries are in your query log time window.
    #
    # The time window is the number of days from current day to past days.
    #
    # By default, Amazon Kendra sets this to 180.
    member query_log_look_back_window_in_days : ::Int32, "QueryLogLookBackWindowInDays"

    # `TRUE` to include queries without user information (i.e. all queries,
    # irrespective of the user), otherwise `FALSE` to only include queries
    # with user information.
    #
    # If you pass user information to Amazon Kendra along with the queries,
    # you can set this flag to `FALSE` and instruct Amazon Kendra to only
    # consider queries with user information.
    #
    # If you set to `FALSE`, Amazon Kendra only considers queries searched
    # at least `MinimumQueryCount` times across
    # `MinimumNumberOfQueryingUsers` unique users for suggestions.
    #
    # If you set to `TRUE`, Amazon Kendra ignores all user information and
    # learns from all queries.
    member include_queries_without_user_information : ::Bool, "IncludeQueriesWithoutUserInformation"

    # The minimum number of unique users who must search a query in order
    # for the query to be eligible to suggest to your users.
    #
    # Increasing this number might decrease the number of suggestions.
    # However, this ensures a query is searched by many users and is truly
    # popular to suggest to users.
    #
    # How you tune this setting depends on your specific needs.
    member minimum_number_of_querying_users : ::Int32, "MinimumNumberOfQueryingUsers"

    # The the minimum number of times a query must be searched in order to
    # be eligible to suggest to your users.
    #
    # Decreasing this number increases the number of suggestions. However,
    # this affects the quality of suggestions as it sets a low bar for a
    # query to be considered popular to suggest to users.
    #
    # How you tune this setting depends on your specific needs.
    member minimum_query_count : ::Int32, "MinimumQueryCount"

    # Configuration information for the document fields/attributes that you
    # want to base query suggestions on.
    member attribute_suggestions_config : AWS::Kendra::AttributeSuggestionsUpdateConfig, "AttributeSuggestionsConfig"

    define_shape_methods
  end

  class UpdateThesaurusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the thesaurus you want to update.
    member id : ::String, "Id", required: true

    # A new name for the thesaurus.
    member name : ::String, "Name"

    # **Required.**
    # The identifier of the index for the thesaurus.
    member index_id : ::String, "IndexId", required: true

    # A new description for the thesaurus.
    member description : ::String, "Description"

    # An IAM role that gives Amazon Kendra permissions to access thesaurus
    # file specified in `SourceS3Path`.
    member role_arn : ::String, "RoleArn"

    member source_s3_path : AWS::Kendra::S3Path, "SourceS3Path"

    define_shape_methods
  end

  # Provides the configuration information of the URLs to crawl.
  #
  # You can only crawl websites that use the secure communication protocol,
  # Hypertext Transfer Protocol Secure (HTTPS). If you receive an error when
  # crawling a website, it could be that the website is blocked from
  # crawling.
  #
  # *When selecting websites to index, you must adhere to the [Amazon
  # Acceptable Use Policy](https://aws.amazon.com/aup/) and all other Amazon
  # terms. Remember that you must only use Amazon Kendra Web Crawler to
  # index your own web pages, or web pages that you have authorization to
  # index.*
  class Urls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration of the seed or starting point URLs of the websites you
    # want to crawl.
    #
    # You can choose to crawl only the website host names, or the website
    # host names with subdomains, or the website host names with subdomains
    # and other domains that the web pages link to.
    #
    # You can list up to 100 seed URLs.
    member seed_url_configuration : AWS::Kendra::SeedUrlConfiguration, "SeedUrlConfiguration"

    # Configuration of the sitemap URLs of the websites you want to crawl.
    #
    # Only URLs belonging to the same website host names are crawled. You
    # can list up to three sitemap URLs.
    member site_maps_configuration : AWS::Kendra::SiteMapsConfiguration, "SiteMapsConfiguration"

    define_shape_methods
  end

  # Provides information about the user context for an Amazon Kendra index.
  #
  # User context filtering is a kind of personalized search with the benefit
  # of controlling access to documents. For example, not all teams that
  # search the company portal for information should access top-secret
  # company documents, nor are these documents relevant to all users. Only
  # specific users or groups of teams given access to top-secret documents
  # should see these documents in their search results.
  #
  # You provide one of the following:
  #
  # - User token
  # - User ID, the groups the user belongs to, and any data sources the
  #   groups can access.
  #
  # If you provide both, an exception is thrown.
  #
  # **Important:**
  #
  # If you're using an Amazon Kendra Gen AI Enterprise Edition index, you
  # can use `UserId`, `Groups`, and `DataSourceGroups` to filter content. If
  # you set the `UserId` to a particular user ID, it also includes all
  # public documents.
  #
  # Amazon Kendra Gen AI Enterprise Edition indices don't support token
  # based document filtering. If you're using an Amazon Kendra Gen AI
  # Enterprise Edition index, Amazon Kendra returns a `ValidationException`
  # error if the `Token` field has a non-null value.
  class UserContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user context token for filtering search results for a user. It
    # must be a JWT or a JSON token.
    member token : ::String, "Token"

    # The identifier of the user you want to filter search results based on
    # their access to documents.
    member user_id : ::String, "UserId"

    # The list of groups you want to filter search results based on the
    # groups' access to documents.
    member groups : ::Array(::String), "Groups"

    # The list of data source groups you want to filter search results based
    # on groups' access to documents in that data source.
    member data_source_groups : ::Array(AWS::Kendra::DataSourceGroup), "DataSourceGroups"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::UserContextPolicy, UserContextPolicy,
    {AttributeFilter, "ATTRIBUTE_FILTER", ""},
    {UserToken, "USER_TOKEN", ""},
  )

  # Provides the configuration information to get users and groups from an
  # IAM Identity Center identity source. This is useful for user context
  # filtering, where search results are filtered based on the user or their
  # group access to documents. You can also use the
  # [PutPrincipalMapping](https://docs.aws.amazon.com/kendra/latest/dg/API_PutPrincipalMapping.html)
  # API to map users to their groups so that you only need to provide the
  # user ID when you issue the query.
  #
  # To set up an IAM Identity Center identity source in the console to use
  # with Amazon Kendra, see [Getting started with an IAM Identity Center
  # identity
  # source](https://docs.aws.amazon.com/kendra/latest/dg/getting-started-aws-sso.html).
  # You must also grant the required permissions to use IAM Identity Center
  # with Amazon Kendra. For more information, see [IAM roles for IAM
  # Identity
  # Center](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html#iam-roles-aws-sso).
  #
  # Amazon Kendra currently does not support using
  # `UserGroupResolutionConfiguration` with an Amazon Web Services
  # organization member account for your IAM Identity Center identify
  # source. You must create your index in the management account for the
  # organization in order to use `UserGroupResolutionConfiguration`.
  #
  # **Important:**
  #
  # If you're using an Amazon Kendra Gen AI Enterprise Edition index,
  # `UserGroupResolutionConfiguration` isn't supported.
  class UserGroupResolutionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identity store provider (mode) you want to use to get users and
    # groups. IAM Identity Center is currently the only available mode. Your
    # users and groups must exist in an IAM Identity Center identity source
    # in order to use this mode.
    member user_group_resolution_mode : (AWS::Kendra::UserGroupResolutionMode | ::String), "UserGroupResolutionMode", converter: AWS::Kendra::Converters::UserGroupResolutionMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::UserGroupResolutionMode, UserGroupResolutionMode,
    {AwsSso, "AWS_SSO", ""},
    {None, "NONE", ""},
  )

  # Provides the configuration information for the identifiers of your
  # users.
  class UserIdentityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IAM Identity Center field name that contains the identifiers of
    # your users, such as their emails. This is used for [user context
    # filtering](https://docs.aws.amazon.com/kendra/latest/dg/user-context-filter.html)
    # and for granting access to your Amazon Kendra experience. You must set
    # up IAM Identity Center with Amazon Kendra. You must include your users
    # and groups in your Access Control List when you ingest documents into
    # your index. For more information, see [Getting started with an IAM
    # Identity Center identity
    # source](https://docs.aws.amazon.com/kendra/latest/dg/getting-started-aws-sso.html).
    member identity_attribute_name : ::String, "IdentityAttributeName"

    define_shape_methods
  end

  # Provides the configuration information for a token.
  #
  # **Important:**
  #
  # If you're using an Amazon Kendra Gen AI Enterprise Edition index and you
  # try to use `UserTokenConfigurations` to configure user context policy,
  # Amazon Kendra returns a `ValidationException` error.
  class UserTokenConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the JWT token type configuration.
    member jwt_token_type_configuration : AWS::Kendra::JwtTokenTypeConfiguration, "JwtTokenTypeConfiguration"

    # Information about the JSON token type configuration.
    member json_token_type_configuration : AWS::Kendra::JsonTokenTypeConfiguration, "JsonTokenTypeConfiguration"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints set by the Amazon Kendra
  # service. Please provide the correct input and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # The warning code and message that explains a problem with a query.
  class Warning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that explains the problem with the query.
    member message : ::String, "Message"

    # The code used to show the type of warning for the query.
    member code : (AWS::Kendra::WarningCode | ::String), "Code", converter: AWS::Kendra::Converters::WarningCode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::WarningCode, WarningCode,
    {QueryLanguageInvalidSyntax, "QUERY_LANGUAGE_INVALID_SYNTAX", ""},
  )

  # Provides the configuration information required for Amazon Kendra Web
  # Crawler.
  class WebCrawlerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the seed or starting point URLs of the websites or the
    # sitemap URLs of the websites you want to crawl.
    #
    # You can include website subdomains. You can list up to 100 seed URLs
    # and up to three sitemap URLs.
    #
    # You can only crawl websites that use the secure communication
    # protocol, Hypertext Transfer Protocol Secure (HTTPS). If you receive
    # an error when crawling a website, it could be that the website is
    # blocked from crawling.
    #
    # *When selecting websites to index, you must adhere to the [Amazon
    # Acceptable Use Policy](https://aws.amazon.com/aup/) and all other
    # Amazon terms. Remember that you must only use Amazon Kendra Web
    # Crawler to index your own web pages, or web pages that you have
    # authorization to index.*
    member urls : AWS::Kendra::Urls, "Urls", required: true

    # The 'depth' or number of levels from the seed level to crawl. For
    # example, the seed URL page is depth 1 and any hyperlinks on this page
    # that are also crawled are depth 2.
    member crawl_depth : ::Int32, "CrawlDepth"

    # The maximum number of URLs on a web page to include when crawling a
    # website. This number is per web page.
    #
    # As a website’s web pages are crawled, any URLs the web pages link to
    # are also crawled. URLs on a web page are crawled in order of
    # appearance.
    #
    # The default maximum links per page is 100.
    member max_links_per_page : ::Int32, "MaxLinksPerPage"

    # The maximum size (in MB) of a web page or attachment to crawl.
    #
    # Files larger than this size (in MB) are skipped/not crawled.
    #
    # The default maximum size of a web page or attachment is set to 50 MB.
    member max_content_size_per_page_in_mega_bytes : ::Float32, "MaxContentSizePerPageInMegaBytes", converter: AWS::JSON::Float32Converter

    # The maximum number of URLs crawled per website host per minute.
    #
    # A minimum of one URL is required.
    #
    # The default maximum number of URLs crawled per website host per minute
    # is 300.
    member max_urls_per_minute_crawl_rate : ::Int32, "MaxUrlsPerMinuteCrawlRate"

    # A list of regular expression patterns to include certain URLs to
    # crawl. URLs that match the patterns are included in the index. URLs
    # that don't match the patterns are excluded from the index. If a URL
    # matches both an inclusion and exclusion pattern, the exclusion pattern
    # takes precedence and the URL file isn't included in the index.
    member url_inclusion_patterns : ::Array(::String), "UrlInclusionPatterns"

    # A list of regular expression patterns to exclude certain URLs to
    # crawl. URLs that match the patterns are excluded from the index. URLs
    # that don't match the patterns are included in the index. If a URL
    # matches both an inclusion and exclusion pattern, the exclusion pattern
    # takes precedence and the URL file isn't included in the index.
    member url_exclusion_patterns : ::Array(::String), "UrlExclusionPatterns"

    # Configuration information required to connect to your internal
    # websites via a web proxy.
    #
    # You must provide the website host name and port number. For example,
    # the host name of https://a.example.com/page1.html is "a.example.com"
    # and the port is 443, the standard port for HTTPS.
    #
    # Web proxy credentials are optional and you can use them to connect to
    # a web proxy server that requires basic authentication. To store web
    # proxy credentials, you use a secret in [Secrets
    # Manager](https://docs.aws.amazon.com/secretsmanager/latest/userguide/intro.html).
    member proxy_configuration : AWS::Kendra::ProxyConfiguration, "ProxyConfiguration"

    # Configuration information required to connect to websites using
    # authentication.
    #
    # You can connect to websites using basic authentication of user name
    # and password. You use a secret in [Secrets
    # Manager](https://docs.aws.amazon.com/secretsmanager/latest/userguide/intro.html)
    # to store your authentication credentials.
    #
    # You must provide the website host name and port number. For example,
    # the host name of https://a.example.com/page1.html is "a.example.com"
    # and the port is 443, the standard port for HTTPS.
    member authentication_configuration : AWS::Kendra::AuthenticationConfiguration, "AuthenticationConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Kendra::WebCrawlerMode, WebCrawlerMode,
    {HostOnly, "HOST_ONLY", ""},
    {Subdomains, "SUBDOMAINS", ""},
    {Everything, "EVERYTHING", ""},
  )

  # Provides the configuration information to connect to WorkDocs as your
  # data source.
  #
  # WorkDocs connector is available in Oregon, North Virginia, Sydney,
  # Singapore and Ireland regions.
  class WorkDocsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the directory corresponding to your WorkDocs site
    # repository.
    #
    # You can find the organization ID in the [Directory
    # Service](https://console.aws.amazon.com/directoryservicev2/) by going
    # to **Active Directory**, then **Directories**. Your WorkDocs site
    # directory has an ID, which is the organization ID. You can also set up
    # a new WorkDocs directory in the Directory Service console and enable a
    # WorkDocs site for the directory in the WorkDocs console.
    member organization_id : ::String, "OrganizationId", required: true

    # `TRUE` to include comments on documents in your index. Including
    # comments in your index means each comment is a document that can be
    # searched on.
    #
    # The default is set to `FALSE`.
    member crawl_comments : ::Bool, "CrawlComments", default: false

    # `TRUE` to use the WorkDocs change log to determine which documents
    # require updating in the index. Depending on the change log's size, it
    # may take longer for Amazon Kendra to use the change log than to scan
    # all of your documents in WorkDocs.
    member use_change_log : ::Bool, "UseChangeLog", default: false

    # A list of regular expression patterns to include certain files in your
    # WorkDocs site repository. Files that match the patterns are included
    # in the index. Files that don't match the patterns are excluded from
    # the index. If a file matches both an inclusion and exclusion pattern,
    # the exclusion pattern takes precedence and the file isn't included in
    # the index.
    member inclusion_patterns : ::Array(::String), "InclusionPatterns"

    # A list of regular expression patterns to exclude certain files in your
    # WorkDocs site repository. Files that match the patterns are excluded
    # from the index. Files that don’t match the patterns are included in
    # the index. If a file matches both an inclusion and exclusion pattern,
    # the exclusion pattern takes precedence and the file isn't included in
    # the index.
    member exclusion_patterns : ::Array(::String), "ExclusionPatterns"

    # A list of `DataSourceToIndexFieldMapping` objects that map WorkDocs
    # data source attributes or field names to Amazon Kendra index field
    # names. To create custom fields, use the `UpdateIndex` API before you
    # map to WorkDocs fields. For more information, see [Mapping data source
    # fields](https://docs.aws.amazon.com/kendra/latest/dg/field-mapping.html).
    # The WorkDocs data source field names must exist in your WorkDocs
    # custom metadata.
    member field_mappings : ::Array(AWS::Kendra::DataSourceToIndexFieldMapping), "FieldMappings"

    define_shape_methods
  end
end
